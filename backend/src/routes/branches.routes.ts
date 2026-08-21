import { Router } from 'express';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import { controlPool } from '../config/control-db';

import { getCurrentTenant } from '../services/current-tenant.service';

const router = Router();

/**
 * =========================================================
 * GET /api/branches
 * =========================================================
 *
 * Lista las sucursales de la empresa actual.
 */
router.get('/', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const { company } = await getCurrentTenant(user);

    const [rows]: any = await controlPool.query(
      `
          SELECT
            id,
            company_id,
            code,
            name,
            address,
            phone,
            active,
            created_at,
            updated_at
          FROM axiom_branches
          WHERE company_id = ?
          ORDER BY
            active DESC,
            name,
            code
          `,
      [company.id],
    );

    const branches = rows.map((item: any) => ({
      id: Number(item.id),

      companyId: Number(item.company_id),

      code: item.code,

      name: item.name,

      address: item.address || null,

      phone: item.phone || null,

      active: Boolean(item.active),

      createdAt: item.created_at,

      updatedAt: item.updated_at,
    }));

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      total: branches.length,

      branches,
    });
  } catch (error: any) {
    console.error('Error obteniendo sucursales:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo sucursales',
    });
  }
});

/**
 * =========================================================
 * GET /api/branches/:id
 * =========================================================
 */
router.get('/:id', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const idParam = req.params.id;

    const idValue = Array.isArray(idParam) ? idParam[0] : idParam;

    const branchId = Number(idValue);

    if (!Number.isInteger(branchId) || branchId <= 0) {
      return res.status(400).json({
        ok: false,
        message: 'ID de sucursal inválido',
      });
    }

    const { company } = await getCurrentTenant(user);

    const [rows]: any = await controlPool.query(
      `
          SELECT
            id,
            company_id,
            code,
            name,
            address,
            phone,
            active,
            created_at,
            updated_at
          FROM axiom_branches
          WHERE id = ?
            AND company_id = ?
          LIMIT 1
          `,
      [branchId, company.id],
    );

    if (rows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Sucursal no encontrada',
      });
    }

    const item = rows[0];

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      branch: {
        id: Number(item.id),

        code: item.code,

        name: item.name,

        address: item.address || null,

        phone: item.phone || null,

        active: Boolean(item.active),

        createdAt: item.created_at,

        updatedAt: item.updated_at,
      },
    });
  } catch (error: any) {
    console.error('Error obteniendo sucursal:', error);

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo sucursal',
    });
  }
});

/**
 * =========================================================
 * POST /api/branches
 * =========================================================
 *
 * Crea una sucursal para la empresa actual.
 *
 * Solo el superusuario de la empresa.
 *
 * Body:
 *
 * {
 *   "code": "MIA",
 *   "name": "Sucursal Miami",
 *   "address": "...",
 *   "phone": "..."
 * }
 */
router.post('/', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    if (!user.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede crear sucursales',
      });
    }

    const { code, name, address, phone } = req.body;

    const cleanCode = String(code || '')
      .trim()
      .toUpperCase();

    const cleanName = String(name || '').trim();

    const cleanAddress = String(address || '').trim();

    const cleanPhone = String(phone || '').trim();

    if (!cleanCode) {
      return res.status(400).json({
        ok: false,
        message: 'El código de sucursal es obligatorio',
      });
    }

    if (!cleanName) {
      return res.status(400).json({
        ok: false,
        message: 'El nombre de la sucursal es obligatorio',
      });
    }

    const { company } = await getCurrentTenant(user);

    /**
     * Contar sucursales activas.
     */
    const [countRows]: any = await controlPool.query(
      `
          SELECT COUNT(*) AS total
          FROM axiom_branches
          WHERE company_id = ?
            AND active = 1
          `,
      [company.id],
    );

    const activeBranches = Number(countRows[0].total);

    if (company.maxBranches !== null && activeBranches >= company.maxBranches) {
      return res.status(403).json({
        ok: false,

        code: 'BRANCH_LIMIT_REACHED',

        message:
          'La empresa alcanzó el límite de sucursales activas contratado',

        usage: {
          activeBranches,
          maxBranches: company.maxBranches,
        },
      });
    }

    /**
     * Verificar código duplicado
     * dentro de la misma empresa.
     */
    const [existingRows]: any = await controlPool.query(
      `
          SELECT id
          FROM axiom_branches
          WHERE company_id = ?
            AND code = ?
          LIMIT 1
          `,
      [company.id, cleanCode],
    );

    if (existingRows.length > 0) {
      return res.status(409).json({
        ok: false,
        message: 'Ya existe una sucursal con ese código',
      });
    }

    const [result]: any = await controlPool.query(
      `
          INSERT INTO axiom_branches
          (
            company_id,
            code,
            name,
            address,
            phone,
            active,
            created_at,
            updated_at
          )
          VALUES
          (
            ?, ?, ?, ?, ?,
            1,
            NOW(),
            NULL
          )
          `,
      [
        company.id,
        cleanCode,
        cleanName,
        cleanAddress || null,
        cleanPhone || null,
      ],
    );

    return res.status(201).json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      message: 'Sucursal creada correctamente',

      usage: {
        activeBranches: activeBranches + 1,

        maxBranches: company.maxBranches,
      },

      branch: {
        id: Number(result.insertId),

        code: cleanCode,

        name: cleanName,

        address: cleanAddress || null,

        phone: cleanPhone || null,

        active: true,
      },
    });
  } catch (error: any) {
    console.error('Error creando sucursal:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error creando sucursal',
    });
  }
});

export default router;
