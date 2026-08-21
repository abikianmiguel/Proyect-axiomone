import { Router } from 'express';
import bcrypt from 'bcrypt';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import { getCurrentTenant } from '../services/current-tenant.service';

import { controlPool } from '../config/control-db';

const router = Router();

/**
 * =========================================================
 * GET /api/users
 * =========================================================
 *
 * Lista usuarios de la empresa actual.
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

    if (!user.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede consultar usuarios',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const [rows]: any = await pool.query(`
        SELECT
          u.id,
          u.legacy_user_id,
          u.username,
          u.display_name,
          u.email,
          u.cod_grupo,
          g.Nombre_Grupo,
          u.deposito,
          u.enabled,
          u.is_superuser,
          u.mfa_enabled,
          u.created_at,
          u.updated_at
        FROM axiom_users u

        LEFT JOIN grupo_utilidad g
          ON g.Cod_Grupo = u.cod_grupo

        ORDER BY
          u.is_superuser DESC,
          u.display_name,
          u.username
      `);

    const users = rows.map((item: any) => ({
      id: Number(item.id),

      legacyUserId:
        item.legacy_user_id !== null ? Number(item.legacy_user_id) : null,

      username: item.username,

      displayName: item.display_name,

      email: item.email || null,

      codGrupo: item.cod_grupo,

      roleName: item.Nombre_Grupo || null,

      deposito: item.deposito,

      enabled: Boolean(item.enabled),

      isSuperuser: Boolean(item.is_superuser),

      mfaEnabled: Boolean(item.mfa_enabled),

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

      total: users.length,
      users,
    });
  } catch (error: any) {
    console.error('Error obteniendo usuarios:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo usuarios',
    });
  }
});

/**
 * =========================================================
 * GET /api/users/:id/branches
 * =========================================================
 *
 * Devuelve las sucursales asignadas a un usuario.
 */
router.get('/:id/branches', requireAuth, async (req: AuthRequest, res) => {
  try {
    const currentUser = req.user;

    if (!currentUser) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    if (!currentUser.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede consultar sucursales de usuarios',
      });
    }

    const idParam = req.params.id;

    const idValue = Array.isArray(idParam) ? idParam[0] : idParam;

    const userId = Number(idValue);

    if (!Number.isInteger(userId) || userId <= 0) {
      return res.status(400).json({
        ok: false,
        message: 'ID de usuario inválido',
      });
    }

    const { company, pool } = await getCurrentTenant(currentUser);

    /**
     * Verificar que el usuario existe
     * dentro de ESTA empresa.
     */
    const [userRows]: any = await pool.query(
      `
          SELECT
            id,
            username,
            display_name
          FROM axiom_users
          WHERE id = ?
          LIMIT 1
          `,
      [userId],
    );

    if (userRows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Usuario no encontrado',
      });
    }

    /**
     * Primero obtenemos las asignaciones
     * guardadas en la base tenant.
     */
    const [assignmentRows]: any = await pool.query(
      `
          SELECT
            branch_id,
            is_default,
            active
          FROM axiom_user_branches
          WHERE user_id = ?
            AND active = 1
          ORDER BY
            is_default DESC,
            branch_id
          `,
      [userId],
    );

    const branchIds = assignmentRows.map((item: any) => Number(item.branch_id));

    if (branchIds.length === 0) {
      return res.json({
        ok: true,

        company: {
          id: company.id,
          code: company.code,
          name: company.name,
        },

        user: {
          id: Number(userRows[0].id),

          username: userRows[0].username,

          displayName: userRows[0].display_name,
        },

        total: 0,
        branches: [],
      });
    }

    /**
     * Las sucursales viven en
     * axiomone_control.
     */
    const placeholders = branchIds.map(() => '?').join(',');

    const [branchRows]: any = await controlPool.query(
      `
          SELECT
            id,
            code,
            name,
            address,
            phone,
            active
          FROM axiom_branches
          WHERE company_id = ?
            AND id IN (${placeholders})
          ORDER BY
            name,
            code
          `,
      [company.id, ...branchIds],
    );

    const assignmentMap = new Map<
      number,
      {
        isDefault: boolean;
        active: boolean;
      }
    >();

    for (const item of assignmentRows) {
      assignmentMap.set(Number(item.branch_id), {
        isDefault: Boolean(item.is_default),

        active: Boolean(item.active),
      });
    }

    const branches = branchRows.map((item: any) => {
      const assignment = assignmentMap.get(Number(item.id));

      return {
        id: Number(item.id),

        code: item.code,

        name: item.name,

        address: item.address || null,

        phone: item.phone || null,

        active: Boolean(item.active),

        isDefault: Boolean(assignment?.isDefault),
      };
    });

    return res.json({
      ok: true,

      company: {
        id: company.id,
        code: company.code,
        name: company.name,
      },

      user: {
        id: Number(userRows[0].id),

        username: userRows[0].username,

        displayName: userRows[0].display_name,
      },

      total: branches.length,

      branches,
    });
  } catch (error: any) {
    console.error('Error obteniendo sucursales del usuario:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo sucursales del usuario',
    });
  }
});

/**
 * =========================================================
 * PUT /api/users/:id/branches
 * =========================================================
 *
 * Asigna una o varias sucursales a un usuario.
 *
 * Body:
 *
 * {
 *   "branches": [
 *     {
 *       "branchId": 1,
 *       "isDefault": true
 *     },
 *     {
 *       "branchId": 2,
 *       "isDefault": false
 *     }
 *   ]
 * }
 */
router.put('/:id/branches', requireAuth, async (req: AuthRequest, res) => {
  let connection: any = null;

  try {
    const currentUser = req.user;

    if (!currentUser) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    if (!currentUser.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede asignar sucursales',
      });
    }

    const idParam = req.params.id;

    const idValue = Array.isArray(idParam) ? idParam[0] : idParam;

    const userId = Number(idValue);

    if (!Number.isInteger(userId) || userId <= 0) {
      return res.status(400).json({
        ok: false,
        message: 'ID de usuario inválido',
      });
    }

    const branches = req.body.branches;

    if (!Array.isArray(branches)) {
      return res.status(400).json({
        ok: false,
        message: 'branches debe ser un arreglo',
      });
    }

    const { company, pool } = await getCurrentTenant(currentUser);

    /**
     * Verificar usuario.
     */
    const [userRows]: any = await pool.query(
      `
          SELECT
            id,
            username,
            display_name
          FROM axiom_users
          WHERE id = ?
          LIMIT 1
          `,
      [userId],
    );

    if (userRows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Usuario no encontrado',
      });
    }

    /**
     * Normalizar sucursales.
     */
    const normalizedBranches: {
      branchId: number;
      isDefault: boolean;
    }[] = [];

    for (const item of branches) {
      const branchId = Number(item.branchId);

      if (!Number.isInteger(branchId) || branchId <= 0) {
        continue;
      }

      normalizedBranches.push({
        branchId,

        isDefault: Boolean(item.isDefault),
      });
    }

    /**
     * No permitimos duplicados.
     */
    const uniqueIds = new Set<number>();

    for (const item of normalizedBranches) {
      if (uniqueIds.has(item.branchId)) {
        return res.status(400).json({
          ok: false,
          message: 'No se puede repetir una sucursal',
        });
      }

      uniqueIds.add(item.branchId);
    }

    /**
     * Solo puede existir una
     * sucursal predeterminada.
     */
    const defaults = normalizedBranches.filter((item) => item.isDefault);

    if (defaults.length > 1) {
      return res.status(400).json({
        ok: false,
        message: 'Solo una sucursal puede ser predeterminada',
      });
    }

    /**
     * Si hay sucursales pero ninguna
     * viene como default, usamos la primera.
     */
    if (normalizedBranches.length > 0 && defaults.length === 0) {
      normalizedBranches[0].isDefault = true;
    }

    /**
     * Comprobar que TODAS las sucursales
     * pertenecen a esta empresa y están activas.
     */
    if (normalizedBranches.length > 0) {
      const ids = normalizedBranches.map((item) => item.branchId);

      const placeholders = ids.map(() => '?').join(',');

      const [validRows]: any = await controlPool.query(
        `
            SELECT id
            FROM axiom_branches
            WHERE company_id = ?
              AND active = 1
              AND id IN (${placeholders})
            `,
        [company.id, ...ids],
      );

      if (validRows.length !== ids.length) {
        return res.status(400).json({
          ok: false,
          message:
            'Una o más sucursales no pertenecen a la empresa o están deshabilitadas',
        });
      }
    }

    connection = await pool.getConnection();

    await connection.beginTransaction();

    /**
     * Desactivar asignaciones anteriores.
     *
     * Preferimos conservarlas como historial
     * en vez de eliminarlas físicamente.
     */
    await connection.query(
      `
        UPDATE axiom_user_branches
        SET
          active = 0,
          is_default = 0,
          updated_at = NOW()
        WHERE user_id = ?
        `,
      [userId],
    );

    /**
     * Crear/activar las nuevas asignaciones.
     */
    for (const item of normalizedBranches) {
      await connection.query(
        `
          INSERT INTO axiom_user_branches
          (
            user_id,
            branch_id,
            is_default,
            active,
            created_at,
            updated_at
          )
          VALUES
          (
            ?, ?, ?, 1, NOW(), NOW()
          )

          ON DUPLICATE KEY UPDATE
            is_default =
              VALUES(is_default),

            active = 1,

            updated_at =
              NOW()
          `,
        [userId, item.branchId, item.isDefault ? 1 : 0],
      );
    }

    await connection.commit();

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      message: 'Sucursales del usuario actualizadas',

      user: {
        id: Number(userRows[0].id),

        username: userRows[0].username,

        displayName: userRows[0].display_name,
      },

      total: normalizedBranches.length,

      branches: normalizedBranches,
    });
  } catch (error: any) {
    if (connection) {
      try {
        await connection.rollback();
      } catch {}
    }

    console.error('Error asignando sucursales al usuario:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error asignando sucursales al usuario',
    });
  } finally {
    if (connection) {
      connection.release();
    }
  }
});

/**
 * =========================================================
 * GET /api/users/:id
 * =========================================================
 */
router.get('/:id', requireAuth, async (req: AuthRequest, res) => {
  try {
    const currentUser = req.user;

    if (!currentUser) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    if (!currentUser.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede consultar usuarios',
      });
    }

    const idParam = req.params.id;

    const idValue = Array.isArray(idParam) ? idParam[0] : idParam;

    const userId = Number(idValue);

    if (!Number.isInteger(userId) || userId <= 0) {
      return res.status(400).json({
        ok: false,
        message: 'ID de usuario inválido',
      });
    }

    const { company, pool } = await getCurrentTenant(currentUser);

    const [rows]: any = await pool.query(
      `
          SELECT
            u.id,
            u.legacy_user_id,
            u.username,
            u.display_name,
            u.email,
            u.cod_grupo,
            g.Nombre_Grupo,
            u.deposito,
            u.enabled,
            u.is_superuser,
            u.mfa_enabled,
            u.created_at,
            u.updated_at
          FROM axiom_users u

          LEFT JOIN grupo_utilidad g
            ON g.Cod_Grupo =
               u.cod_grupo

          WHERE u.id = ?

          LIMIT 1
          `,
      [userId],
    );

    if (rows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Usuario no encontrado',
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

      user: {
        id: Number(item.id),

        legacyUserId:
          item.legacy_user_id !== null ? Number(item.legacy_user_id) : null,

        username: item.username,

        displayName: item.display_name,

        email: item.email || null,

        codGrupo: item.cod_grupo,

        roleName: item.Nombre_Grupo || null,

        deposito: item.deposito,

        enabled: Boolean(item.enabled),

        isSuperuser: Boolean(item.is_superuser),

        mfaEnabled: Boolean(item.mfa_enabled),

        createdAt: item.created_at,

        updatedAt: item.updated_at,
      },
    });
  } catch (error: any) {
    console.error('Error obteniendo usuario:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo usuario',
    });
  }
});

/**
 * =========================================================
 * POST /api/users
 * =========================================================
 *
 * Crea usuario dentro de la empresa actual.
 */
router.post('/', requireAuth, async (req: AuthRequest, res) => {
  try {
    const currentUser = req.user;

    if (!currentUser) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    if (!currentUser.is_superuser) {
      return res.status(403).json({
        ok: false,
        message: 'Solo el superusuario puede crear usuarios',
      });
    }

    const {
      username,
      password,
      displayName,
      email,
      codGrupo,
      deposito,
      mfaEnabled = true,
    } = req.body;

    const cleanUsername = String(username || '')
      .trim()
      .toLowerCase();

    const cleanDisplayName = String(displayName || '').trim();

    const cleanEmail = String(email || '')
      .trim()
      .toLowerCase();

    const cleanCodGrupo = String(codGrupo || '').trim();

    const cleanDeposito = String(deposito || '').trim();

    if (!cleanUsername) {
      return res.status(400).json({
        ok: false,
        message: 'El nombre de usuario es obligatorio',
      });
    }

    if (!password) {
      return res.status(400).json({
        ok: false,
        message: 'La contraseña es obligatoria',
      });
    }

    if (String(password).length < 8) {
      return res.status(400).json({
        ok: false,
        message: 'La contraseña debe tener al menos 8 caracteres',
      });
    }

    if (!cleanDisplayName) {
      return res.status(400).json({
        ok: false,
        message: 'El nombre del usuario es obligatorio',
      });
    }

    if (!cleanEmail) {
      return res.status(400).json({
        ok: false,
        message: 'El correo electrónico es obligatorio',
      });
    }

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!emailRegex.test(cleanEmail)) {
      return res.status(400).json({
        ok: false,
        message: 'El correo electrónico no es válido',
      });
    }

    if (!cleanCodGrupo) {
      return res.status(400).json({
        ok: false,
        message: 'Debe seleccionar un perfil',
      });
    }

    if (!cleanDeposito) {
      return res.status(400).json({
        ok: false,
        message: 'Debe seleccionar un depósito',
      });
    }

    const { company, pool } = await getCurrentTenant(currentUser);

    const [countRows]: any = await pool.query(`
          SELECT COUNT(*) AS total
          FROM axiom_users
          WHERE enabled = 1
        `);

    const activeUsers = Number(countRows[0].total);

    if (company.maxUsers !== null && activeUsers >= company.maxUsers) {
      return res.status(403).json({
        ok: false,

        code: 'USER_LIMIT_REACHED',

        message: 'La empresa alcanzó el límite de usuarios activos contratado',
      });
    }

    const [roleRows]: any = await pool.query(
      `
          SELECT
            Cod_Grupo,
            Nombre_Grupo
          FROM grupo_utilidad
          WHERE Cod_Grupo = ?
          LIMIT 1
          `,
      [cleanCodGrupo],
    );

    if (roleRows.length === 0) {
      return res.status(400).json({
        ok: false,
        message: 'El perfil seleccionado no existe',
      });
    }

    if (cleanCodGrupo === '999') {
      return res.status(400).json({
        ok: false,
        message: 'El perfil SUPER ADMINISTRADOR está reservado para admin',
      });
    }

    const [userRows]: any = await pool.query(
      `
          SELECT id
          FROM axiom_users
          WHERE username = ?
          LIMIT 1
          `,
      [cleanUsername],
    );

    if (userRows.length > 0) {
      return res.status(409).json({
        ok: false,
        message: 'Ese nombre de usuario ya existe',
      });
    }

    const [emailRows]: any = await pool.query(
      `
          SELECT id
          FROM axiom_users
          WHERE email = ?
          LIMIT 1
          `,
      [cleanEmail],
    );

    if (emailRows.length > 0) {
      return res.status(409).json({
        ok: false,
        message: 'Ese correo electrónico ya está asignado a otro usuario',
      });
    }

    const passwordHash = await bcrypt.hash(String(password), 12);

    const [result]: any = await pool.query(
      `
          INSERT INTO axiom_users
          (
            legacy_user_id,
            username,
            password_hash,
            display_name,
            email,
            cod_grupo,
            deposito,
            enabled,
            is_superuser,
            mfa_enabled,
            created_at,
            updated_at
          )
          VALUES
          (
            NULL,
            ?, ?, ?, ?, ?, ?,
            1,
            0,
            ?,
            NOW(),
            NULL
          )
          `,
      [
        cleanUsername,
        passwordHash,
        cleanDisplayName,
        cleanEmail,
        cleanCodGrupo,
        cleanDeposito,

        Boolean(mfaEnabled) ? 1 : 0,
      ],
    );

    const newUserId = Number(result.insertId);

    return res.status(201).json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      message: 'Usuario creado correctamente',

      usage: {
        activeUsers: activeUsers + 1,

        maxUsers: company.maxUsers,
      },

      user: {
        id: newUserId,

        username: cleanUsername,

        displayName: cleanDisplayName,

        email: cleanEmail,

        codGrupo: cleanCodGrupo,

        roleName: roleRows[0].Nombre_Grupo,

        deposito: cleanDeposito,

        enabled: true,

        isSuperuser: false,

        mfaEnabled: Boolean(mfaEnabled),
      },
    });
  } catch (error: any) {
    console.error('Error creando usuario:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error creando usuario',
    });
  }
});

export default router;
