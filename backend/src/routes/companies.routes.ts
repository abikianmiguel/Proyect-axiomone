import { Router } from 'express';

import { getCompanyByCode, resolveTenant } from '../services/tenant.service';

const router = Router();

/**
 * GET /api/companies/:code
 *
 * Temporal para comprobar
 * resolución multiempresa.
 */
router.get('/:code', async (req, res) => {
  try {
    const codeParam = req.params.code;

    const code = Array.isArray(codeParam) ? codeParam[0] : codeParam;

    if (!code) {
      return res.status(400).json({
        ok: false,
        message: 'Código de empresa requerido',
      });
    }

    const company = await getCompanyByCode(code);

    if (!company) {
      return res.status(404).json({
        ok: false,
        message: 'Empresa no encontrada',
      });
    }

    return res.json({
      ok: true,
      company,
    });
  } catch (error) {
    console.error('Error consultando empresa:', error);

    return res.status(500).json({
      ok: false,
      message: 'Error consultando empresa',
    });
  }
});

/**
 * GET /api/companies/:code/test
 *
 * Verifica que podemos entrar
 * en la base de la empresa.
 */
router.get('/:code/test', async (req, res) => {
  try {
    const codeParam = req.params.code;

    const code = Array.isArray(codeParam) ? codeParam[0] : codeParam;

    if (!code) {
      return res.status(400).json({
        ok: false,
        message: 'Código de empresa requerido',
      });
    }

    const { company, pool } = await resolveTenant(code);

    const [rows]: any = await pool.query(`
          SELECT
            DATABASE()
            AS databaseName
        `);

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      database: rows[0].databaseName,
    });
  } catch (error: any) {
    console.error('Error resolviendo empresa:', error);

    if (error?.message === 'COMPANY_NOT_FOUND') {
      return res.status(404).json({
        ok: false,
        message: 'Empresa no encontrada',
      });
    }

    if (error?.message === 'COMPANY_DISABLED') {
      return res.status(403).json({
        ok: false,
        message: 'Empresa deshabilitada',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'No se pudo conectar con la empresa',
    });
  }
});

export default router;
