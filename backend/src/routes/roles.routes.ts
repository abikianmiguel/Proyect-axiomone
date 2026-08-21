import { Router } from 'express';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import { getCurrentTenant } from '../services/current-tenant.service';

const router = Router();

/**
 * =========================================================
 * GET /api/roles
 * =========================================================
 *
 * Lista perfiles/grupos de la empresa actual.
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

    const { company, pool } = await getCurrentTenant(user);

    const [rows]: any = await pool.query(`
          SELECT
            id,
            Cod_Grupo,
            Nombre_Grupo,
            Nivel_Acceso
          FROM grupo_utilidad
          ORDER BY
            Nivel_Acceso,
            Nombre_Grupo
        `);

    const roles = rows.map((item: any) => ({
      id: Number(item.id),

      code: item.Cod_Grupo,

      name: item.Nombre_Grupo,

      accessLevel: item.Nivel_Acceso,
    }));

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      total: roles.length,

      roles,
    });
  } catch (error: any) {
    console.error('Error obteniendo perfiles:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo perfiles',
    });
  }
});

/**
 * =========================================================
 * GET /api/roles/:code/permissions
 * =========================================================
 *
 * Devuelve los permisos configurados
 * para un perfil de la empresa actual.
 */
router.get('/:code/permissions', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const codeParam = req.params.code;

    const code = Array.isArray(codeParam) ? codeParam[0] : codeParam;

    if (!code) {
      return res.status(400).json({
        ok: false,
        message: 'Código de perfil no proporcionado',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const [roleRows]: any = await pool.query(
      `
          SELECT
            id,
            Cod_Grupo,
            Nombre_Grupo,
            Nivel_Acceso
          FROM grupo_utilidad
          WHERE Cod_Grupo = ?
          LIMIT 1
          `,
      [code],
    );

    if (roleRows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Perfil no encontrado',
      });
    }

    const [permissionRows]: any = await pool.query(
      `
          SELECT
            id,
            permission_code,
            allowed,
            created_at,
            updated_at
          FROM axiom_role_permissions
          WHERE cod_grupo = ?
          ORDER BY permission_code
          `,
      [code],
    );

    const permissions = permissionRows.map((item: any) => ({
      id: Number(item.id),

      permissionCode: item.permission_code,

      allowed: Boolean(item.allowed),

      createdAt: item.created_at,

      updatedAt: item.updated_at,
    }));

    const role = roleRows[0];

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      role: {
        id: Number(role.id),

        code: role.Cod_Grupo,

        name: role.Nombre_Grupo,

        accessLevel: role.Nivel_Acceso,
      },

      total: permissions.length,

      permissions,
    });
  } catch (error: any) {
    console.error('Error obteniendo permisos del perfil:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo permisos del perfil',
    });
  }
});

/**
 * =========================================================
 * PUT /api/roles/:code/permissions
 * =========================================================
 *
 * Actualiza permisos del perfil
 * dentro de la empresa actual.
 *
 * Solo el superusuario de ESA empresa.
 */
router.put('/:code/permissions', requireAuth, async (req: AuthRequest, res) => {
  let connection: any = null;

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
        message: 'Solo el superusuario puede modificar permisos de perfiles',
      });
    }

    const codeParam = req.params.code;

    const code = Array.isArray(codeParam) ? codeParam[0] : codeParam;

    if (!code) {
      return res.status(400).json({
        ok: false,
        message: 'Código de perfil no proporcionado',
      });
    }

    const permissions = req.body.permissions;

    if (!Array.isArray(permissions)) {
      return res.status(400).json({
        ok: false,
        message: 'permissions debe ser un arreglo',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    connection = await pool.getConnection();

    const [roleRows]: any = await connection.query(
      `
          SELECT id
          FROM grupo_utilidad
          WHERE Cod_Grupo = ?
          LIMIT 1
          `,
      [code],
    );

    if (roleRows.length === 0) {
      return res.status(404).json({
        ok: false,
        message: 'Perfil no encontrado',
      });
    }

    await connection.beginTransaction();

    for (const permission of permissions) {
      const permissionCode = String(permission.permissionCode || '').trim();

      const allowed = Boolean(permission.allowed);

      if (!permissionCode) {
        continue;
      }

      /**
       * Validar que el permiso
       * exista dentro de def_menu
       * de ESTA empresa.
       */
      const [menuRows]: any = await connection.query(
        `
            SELECT id
            FROM def_menu
            WHERE codigo = ?
            LIMIT 1
            `,
        [permissionCode],
      );

      if (menuRows.length === 0) {
        continue;
      }

      await connection.query(
        `
          INSERT INTO axiom_role_permissions
          (
            cod_grupo,
            permission_code,
            allowed,
            created_at,
            updated_at
          )
          VALUES
          (
            ?, ?, ?, NOW(), NOW()
          )

          ON DUPLICATE KEY UPDATE
            allowed =
              VALUES(allowed),

            updated_at =
              NOW()
          `,
        [code, permissionCode, allowed ? 1 : 0],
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

      message: 'Permisos del perfil actualizados',
    });
  } catch (error: any) {
    if (connection) {
      try {
        await connection.rollback();
      } catch {}
    }

    console.error('Error actualizando permisos del perfil:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error actualizando permisos del perfil',
    });
  } finally {
    if (connection) {
      connection.release();
    }
  }
});

export default router;
