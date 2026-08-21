import { Router } from 'express';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import {
  getEffectivePermissions,
  hasPermission,
} from '../services/permission.service';

import { getCurrentTenant } from '../services/current-tenant.service';

const router = Router();

/**
 * GET /api/permissions/me
 */
router.get('/me', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const permissions = await getEffectivePermissions(
      pool,
      user.id,
      user.cod_grupo,
      user.is_superuser,
    );

    return res.json({
      ok: true,

      company: {
        id: company.id,
        code: company.code,
        name: company.name,
      },

      userId: user.id,
      superuser: user.is_superuser,
      total: permissions.length,
      permissions,
    });
  } catch (error: any) {
    console.error('Error obteniendo permisos:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo permisos del usuario',
    });
  }
});

/**
 * GET /api/permissions/check/:code
 */
router.get('/check/:code', requireAuth, async (req: AuthRequest, res) => {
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
        message: 'Código de permiso no proporcionado',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const permission = await hasPermission(
      pool,
      user.id,
      user.cod_grupo,
      user.is_superuser,
      code,
    );

    return res.json({
      ok: true,

      company: {
        id: company.id,
        code: company.code,
        name: company.name,
      },

      permission,
    });
  } catch (error: any) {
    console.error('Error comprobando permiso:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error comprobando permiso',
    });
  }
});

export default router;
