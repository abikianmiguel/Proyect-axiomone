import { Router } from 'express';

import bcrypt from 'bcrypt';
import jwt from 'jsonwebtoken';

import { randomBytes, randomInt, createHash } from 'crypto';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import { resolveTenant } from '../services/tenant.service';

import { sendMfaCode } from '../services/email.service';

import {
  getDefaultSessionBranch,
  getUserAvailableBranches,
} from '../services/session-branch.service';

const router = Router();

const MFA_MINUTES = 10;
const MFA_MAX_ATTEMPTS = 5;
const TRUSTED_DEVICE_DAYS = 30;

/**
 * =========================================================
 * UTILIDADES
 * =========================================================
 */

function getClientIp(req: AuthRequest): string {
  const forwarded = req.headers['x-forwarded-for'];

  if (Array.isArray(forwarded)) {
    return forwarded[0] || req.socket.remoteAddress || '';
  }

  if (typeof forwarded === 'string') {
    return forwarded.split(',')[0].trim();
  }

  return req.socket.remoteAddress || '';
}

function getUserAgent(req: AuthRequest): string {
  return String(req.headers['user-agent'] || '').substring(0, 500);
}

function hashDeviceToken(token: string): string {
  return createHash('sha256').update(token).digest('hex');
}

function maskEmail(email: string): string {
  const parts = email.split('@');

  if (parts.length !== 2) {
    return '***';
  }

  const name = parts[0];

  const domain = parts[1];

  if (name.length <= 2) {
    return `**@${domain}`;
  }

  return (
    `${name.substring(0, 2)}` +
    `${'*'.repeat(Math.max(3, name.length - 2))}` +
    `@${domain}`
  );
}

/**
 * =========================================================
 * CREAR JWT
 * =========================================================
 *
 * El JWT identifica:
 *
 * - usuario
 * - empresa
 * - sucursal activa
 * - perfil
 * - depósito
 * - condición de superusuario
 */
function createJwt(
  user: {
    id: number;
    username: string;
    cod_grupo: string;
    deposito: string;
    is_superuser: boolean;
  },

  company: {
    id: number;
    code: string;
  },

  branch: {
    id: number;
    code: string;
  } | null,
) {
  const secret = process.env.JWT_SECRET;

  if (!secret) {
    throw new Error('JWT_SECRET no está configurado');
  }

  return jwt.sign(
    {
      id: user.id,

      username: user.username,

      companyId: company.id,

      companyCode: company.code,

      branchId: branch ? branch.id : null,

      branchCode: branch ? branch.code : null,

      cod_grupo: user.cod_grupo,

      deposito: user.deposito,

      is_superuser: Boolean(user.is_superuser),
    },

    secret,

    {
      expiresIn: '24h',
    },
  );
}

/**
 * =========================================================
 * HISTORIAL DE LOGIN
 * =========================================================
 */
async function saveLoginHistory(
  pool: any,

  data: {
    userId?: number | null;

    username?: string | null;

    success: boolean;

    reason: string;

    mfaRequired?: boolean;

    mfaSuccess?: boolean | null;

    trustedDevice?: boolean;

    ipAddress?: string;

    userAgent?: string;
  },
) {
  await pool.query(
    `
    INSERT INTO axiom_login_history
    (
      user_id,
      username,
      success,
      reason,
      mfa_required,
      mfa_success,
      trusted_device,
      ip_address,
      user_agent,
      created_at
    )
    VALUES
    (
      ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW()
    )
    `,

    [
      data.userId ?? null,

      data.username ?? null,

      data.success ? 1 : 0,

      data.reason,

      data.mfaRequired ? 1 : 0,

      data.mfaSuccess === undefined || data.mfaSuccess === null
        ? null
        : data.mfaSuccess
          ? 1
          : 0,

      data.trustedDevice ? 1 : 0,

      data.ipAddress || null,

      data.userAgent || null,
    ],
  );
}

/**
 * =========================================================
 * POST /api/auth/login
 * =========================================================
 *
 * Body:
 *
 * {
 *   "companyCode": "DEV",
 *   "username": "admin",
 *   "password": "...",
 *   "deviceToken": "opcional"
 * }
 */
router.post(
  '/login',

  async (req: AuthRequest, res) => {
    try {
      const { companyCode, username, password, deviceToken } = req.body;

      const cleanCompanyCode = String(companyCode || '')
        .trim()
        .toUpperCase();

      const cleanUsername = String(username || '')
        .trim()
        .toLowerCase();

      if (!cleanCompanyCode || !cleanUsername || !password) {
        return res.status(400).json({
          ok: false,

          message: 'Empresa, usuario y contraseña son obligatorios',
        });
      }

      /**
       * =====================================================
       * 1. RESOLVER EMPRESA
       * =====================================================
       */
      let tenant;

      try {
        tenant = await resolveTenant(cleanCompanyCode);
      } catch (error: any) {
        if (error?.message === 'COMPANY_NOT_FOUND') {
          return res.status(401).json({
            ok: false,

            message: 'Empresa, usuario o contraseña incorrectos',
          });
        }

        if (error?.message === 'COMPANY_DISABLED') {
          return res.status(403).json({
            ok: false,

            message: 'La empresa está suspendida',
          });
        }

        throw error;
      }

      const { company, pool } = tenant;

      const ipAddress = getClientIp(req);

      const userAgent = getUserAgent(req);

      /**
       * =====================================================
       * 2. BUSCAR USUARIO EN LA BASE DE ESA EMPRESA
       * =====================================================
       */
      const [rows]: any = await pool.query(
        `
          SELECT
            id,
            username,
            password_hash,
            display_name,
            email,
            cod_grupo,
            deposito,
            enabled,
            is_superuser,
            mfa_enabled
          FROM axiom_users
          WHERE username = ?
          LIMIT 1
          `,

        [cleanUsername],
      );

      if (rows.length === 0) {
        await saveLoginHistory(
          pool,

          {
            username: cleanUsername,

            success: false,

            reason: 'USER_NOT_FOUND',

            ipAddress,
            userAgent,
          },
        );

        return res.status(401).json({
          ok: false,

          message: 'Empresa, usuario o contraseña incorrectos',
        });
      }

      const user = rows[0];

      if (!Boolean(user.enabled)) {
        await saveLoginHistory(
          pool,

          {
            userId: Number(user.id),

            username: user.username,

            success: false,

            reason: 'USER_DISABLED',

            ipAddress,
            userAgent,
          },
        );

        return res.status(403).json({
          ok: false,

          message: 'Usuario deshabilitado',
        });
      }

      /**
       * =====================================================
       * 3. VALIDAR CONTRASEÑA
       * =====================================================
       */
      const validPassword = await bcrypt.compare(
        String(password),

        user.password_hash,
      );

      if (!validPassword) {
        await saveLoginHistory(
          pool,

          {
            userId: Number(user.id),

            username: user.username,

            success: false,

            reason: 'INVALID_PASSWORD',

            ipAddress,
            userAgent,
          },
        );

        return res.status(401).json({
          ok: false,

          message: 'Empresa, usuario o contraseña incorrectos',
        });
      }

      /**
       * =====================================================
       * 4. OBTENER SUCURSAL PREDETERMINADA
       * =====================================================
       */
      const sessionBranch = await getDefaultSessionBranch(
        pool,

        company.id,

        Number(user.id),

        Boolean(user.is_superuser),
      );

      /**
       * =====================================================
       * 5. MFA DESACTIVADO
       * =====================================================
       */
      if (!Boolean(user.mfa_enabled)) {
        const token = createJwt(
          {
            id: Number(user.id),

            username: user.username,

            cod_grupo: user.cod_grupo,

            deposito: user.deposito,

            is_superuser: Boolean(user.is_superuser),
          },

          company,

          sessionBranch,
        );

        await saveLoginHistory(
          pool,

          {
            userId: Number(user.id),

            username: user.username,

            success: true,

            reason: 'LOGIN_WITHOUT_MFA',

            mfaRequired: false,

            trustedDevice: false,

            ipAddress,
            userAgent,
          },
        );

        return res.json({
          ok: true,

          mfaRequired: false,

          token,

          company: {
            id: company.id,

            code: company.code,

            name: company.name,
          },

          branch: sessionBranch
            ? {
                id: sessionBranch.id,

                code: sessionBranch.code,

                name: sessionBranch.name,
              }
            : null,

          user: {
            id: Number(user.id),

            username: user.username,

            displayName: user.display_name,

            codGrupo: user.cod_grupo,

            deposito: user.deposito,

            enabled: true,

            isSuperuser: Boolean(user.is_superuser),
          },
        });
      }

      /**
       * =====================================================
       * 6. COMPROBAR DISPOSITIVO CONFIABLE
       * =====================================================
       */
      if (deviceToken && String(deviceToken).trim()) {
        const deviceHash = hashDeviceToken(String(deviceToken));

        const [deviceRows]: any = await pool.query(
          `
            SELECT id
            FROM axiom_trusted_devices
            WHERE user_id = ?
              AND device_token_hash = ?
              AND revoked = 0
              AND trusted_until > NOW()
            LIMIT 1
            `,

          [Number(user.id), deviceHash],
        );

        if (deviceRows.length > 0) {
          await pool.query(
            `
            UPDATE axiom_trusted_devices
            SET
              last_used_at = NOW(),
              ip_address = ?,
              user_agent = ?
            WHERE id = ?
            `,

            [ipAddress || null, userAgent || null, deviceRows[0].id],
          );

          const token = createJwt(
            {
              id: Number(user.id),

              username: user.username,

              cod_grupo: user.cod_grupo,

              deposito: user.deposito,

              is_superuser: Boolean(user.is_superuser),
            },

            company,

            sessionBranch,
          );

          await saveLoginHistory(
            pool,

            {
              userId: Number(user.id),

              username: user.username,

              success: true,

              reason: 'TRUSTED_DEVICE',

              mfaRequired: false,

              trustedDevice: true,

              ipAddress,
              userAgent,
            },
          );

          return res.json({
            ok: true,

            mfaRequired: false,

            trustedDevice: true,

            token,

            company: {
              id: company.id,

              code: company.code,

              name: company.name,
            },

            branch: sessionBranch
              ? {
                  id: sessionBranch.id,

                  code: sessionBranch.code,

                  name: sessionBranch.name,
                }
              : null,

            user: {
              id: Number(user.id),

              username: user.username,

              displayName: user.display_name,

              codGrupo: user.cod_grupo,

              deposito: user.deposito,

              enabled: true,

              isSuperuser: Boolean(user.is_superuser),
            },
          });
        }
      }

      /**
       * =====================================================
       * 7. MFA REQUIERE EMAIL
       * =====================================================
       */
      const email = String(user.email || '').trim();

      if (!email) {
        await saveLoginHistory(
          pool,

          {
            userId: Number(user.id),

            username: user.username,

            success: false,

            reason: 'MFA_EMAIL_MISSING',

            mfaRequired: true,

            ipAddress,
            userAgent,
          },
        );

        return res.status(403).json({
          ok: false,

          code: 'MFA_EMAIL_MISSING',

          message:
            'El usuario no tiene correo electrónico configurado para MFA',
        });
      }

      /**
       * =====================================================
       * 8. GENERAR CÓDIGO MFA
       * =====================================================
       */
      const code = String(randomInt(100000, 1000000));

      const codeHash = await bcrypt.hash(code, 10);

      const challengeToken = randomBytes(32).toString('hex');

      /**
       * Invalidamos retos anteriores.
       */
      await pool.query(
        `
        UPDATE axiom_login_challenges
        SET used = 1
        WHERE user_id = ?
          AND used = 0
        `,

        [Number(user.id)],
      );

      /**
       * Crear nuevo reto.
       */
      await pool.query(
        `
        INSERT INTO axiom_login_challenges
        (
          user_id,
          challenge_token,
          code_hash,
          expires_at,
          attempts,
          used,
          ip_address,
          user_agent,
          created_at
        )
        VALUES
        (
          ?,
          ?,
          ?,
          DATE_ADD(
            NOW(),
            INTERVAL ${MFA_MINUTES} MINUTE
          ),
          0,
          0,
          ?,
          ?,
          NOW()
        )
        `,

        [
          Number(user.id),

          challengeToken,

          codeHash,

          ipAddress || null,

          userAgent || null,
        ],
      );

      /**
       * =====================================================
       * 9. ENVIAR MFA
       * =====================================================
       */
      try {
        await sendMfaCode(
          email,

          code,

          company.name,
        );
      } catch (emailError) {
        await pool.query(
          `
          DELETE FROM axiom_login_challenges
          WHERE challenge_token = ?
          `,

          [challengeToken],
        );

        console.error('Error enviando MFA:', emailError);

        return res.status(503).json({
          ok: false,

          message: 'No fue posible enviar el código de seguridad',
        });
      }

      await saveLoginHistory(
        pool,

        {
          userId: Number(user.id),

          username: user.username,

          success: false,

          reason: 'MFA_REQUIRED',

          mfaRequired: true,

          ipAddress,
          userAgent,
        },
      );

      /**
       * NO emitimos JWT todavía.
       */
      return res.status(202).json({
        ok: true,

        mfaRequired: true,

        challengeToken,

        email: maskEmail(email),

        expiresInMinutes: MFA_MINUTES,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },
      });
    } catch (error) {
      console.error('Error en login:', error);

      return res.status(500).json({
        ok: false,

        message: 'Error interno del servidor',
      });
    }
  },
);

/**
 * =========================================================
 * POST /api/auth/verify-mfa
 * =========================================================
 */
router.post(
  '/verify-mfa',

  async (req: AuthRequest, res) => {
    try {
      const {
        companyCode,
        challengeToken,
        code,
        trustDevice = true,
        deviceName,
      } = req.body;

      const cleanCompanyCode = String(companyCode || '')
        .trim()
        .toUpperCase();

      const cleanChallenge = String(challengeToken || '').trim();

      const cleanCode = String(code || '').trim();

      if (!cleanCompanyCode || !cleanChallenge || !cleanCode) {
        return res.status(400).json({
          ok: false,

          message: 'Empresa, reto y código son obligatorios',
        });
      }

      const { company, pool } = await resolveTenant(cleanCompanyCode);

      const ipAddress = getClientIp(req);

      const userAgent = getUserAgent(req);

      const [rows]: any = await pool.query(
        `
          SELECT
            c.id AS challenge_id,
            c.user_id,
            c.code_hash,
            c.expires_at,
            c.attempts,
            c.used,

            u.username,
            u.display_name,
            u.cod_grupo,
            u.deposito,
            u.enabled,
            u.is_superuser

          FROM axiom_login_challenges c

          INNER JOIN axiom_users u
            ON u.id =
               c.user_id

          WHERE
            c.challenge_token = ?

          LIMIT 1
          `,

        [cleanChallenge],
      );

      if (rows.length === 0) {
        return res.status(401).json({
          ok: false,

          message: 'Código de seguridad inválido o expirado',
        });
      }

      const challenge = rows[0];

      if (Boolean(challenge.used)) {
        return res.status(401).json({
          ok: false,

          message: 'Este código de seguridad ya fue utilizado',
        });
      }

      if (!Boolean(challenge.enabled)) {
        return res.status(403).json({
          ok: false,

          message: 'Usuario deshabilitado',
        });
      }

      /**
       * Verificar expiración.
       */
      const [expirationRows]: any = await pool.query(
        `
          SELECT
            CASE
              WHEN ? > NOW()
              THEN 1
              ELSE 0
            END AS valid
          `,

        [challenge.expires_at],
      );

      if (!Boolean(expirationRows[0].valid)) {
        await pool.query(
          `
          UPDATE axiom_login_challenges
          SET used = 1
          WHERE id = ?
          `,

          [challenge.challenge_id],
        );

        return res.status(401).json({
          ok: false,

          message: 'El código de seguridad ha expirado',
        });
      }

      if (Number(challenge.attempts) >= MFA_MAX_ATTEMPTS) {
        return res.status(429).json({
          ok: false,

          message: 'Demasiados intentos. Inicia sesión nuevamente.',
        });
      }

      /**
       * Comparar código MFA.
       */
      const validCode = await bcrypt.compare(
        cleanCode,

        challenge.code_hash,
      );

      if (!validCode) {
        const nextAttempts = Number(challenge.attempts) + 1;

        await pool.query(
          `
          UPDATE axiom_login_challenges
          SET
            attempts = ?,
            used = ?
          WHERE id = ?
          `,

          [
            nextAttempts,

            nextAttempts >= MFA_MAX_ATTEMPTS ? 1 : 0,

            challenge.challenge_id,
          ],
        );

        await saveLoginHistory(
          pool,

          {
            userId: Number(challenge.user_id),

            username: challenge.username,

            success: false,

            reason: 'INVALID_MFA_CODE',

            mfaRequired: true,

            mfaSuccess: false,

            ipAddress,
            userAgent,
          },
        );

        return res.status(401).json({
          ok: false,

          message: 'Código de seguridad incorrecto',

          attemptsRemaining: Math.max(
            0,

            MFA_MAX_ATTEMPTS - nextAttempts,
          ),
        });
      }

      /**
       * Código correcto.
       */
      await pool.query(
        `
        UPDATE axiom_login_challenges
        SET
          used = 1,
          used_at = NOW()
        WHERE id = ?
        `,

        [challenge.challenge_id],
      );

      /**
       * =====================================================
       * OBTENER SUCURSAL DE SESIÓN
       * =====================================================
       */
      const sessionBranch = await getDefaultSessionBranch(
        pool,

        company.id,

        Number(challenge.user_id),

        Boolean(challenge.is_superuser),
      );

      /**
       * =====================================================
       * DISPOSITIVO CONFIABLE
       * =====================================================
       */
      let newDeviceToken: string | null = null;

      if (Boolean(trustDevice)) {
        newDeviceToken = randomBytes(32).toString('hex');

        const deviceHash = hashDeviceToken(newDeviceToken);

        await pool.query(
          `
          INSERT INTO axiom_trusted_devices
          (
            user_id,
            device_token_hash,
            device_name,
            ip_address,
            user_agent,
            trusted_until,
            last_used_at,
            revoked,
            created_at
          )
          VALUES
          (
            ?,
            ?,
            ?,
            ?,
            ?,

            DATE_ADD(
              NOW(),
              INTERVAL ${TRUSTED_DEVICE_DAYS} DAY
            ),

            NOW(),
            0,
            NOW()
          )
          `,

          [
            Number(challenge.user_id),

            deviceHash,

            String(deviceName || 'Dispositivo AxiomOne').substring(0, 150),

            ipAddress || null,

            userAgent || null,
          ],
        );
      }

      /**
       * =====================================================
       * GENERAR JWT FINAL
       * =====================================================
       */
      const token = createJwt(
        {
          id: Number(challenge.user_id),

          username: challenge.username,

          cod_grupo: challenge.cod_grupo,

          deposito: challenge.deposito,

          is_superuser: Boolean(challenge.is_superuser),
        },

        company,

        sessionBranch,
      );

      await saveLoginHistory(
        pool,

        {
          userId: Number(challenge.user_id),

          username: challenge.username,

          success: true,

          reason: 'MFA_SUCCESS',

          mfaRequired: true,

          mfaSuccess: true,

          trustedDevice: Boolean(newDeviceToken),

          ipAddress,
          userAgent,
        },
      );

      return res.json({
        ok: true,

        token,

        deviceToken: newDeviceToken,

        trustedForDays: newDeviceToken ? TRUSTED_DEVICE_DAYS : 0,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        branch: sessionBranch
          ? {
              id: sessionBranch.id,

              code: sessionBranch.code,

              name: sessionBranch.name,
            }
          : null,

        user: {
          id: Number(challenge.user_id),

          username: challenge.username,

          displayName: challenge.display_name,

          codGrupo: challenge.cod_grupo,

          deposito: challenge.deposito,

          enabled: true,

          isSuperuser: Boolean(challenge.is_superuser),
        },
      });
    } catch (error) {
      console.error('Error verificando MFA:', error);

      return res.status(500).json({
        ok: false,

        message: 'Error verificando código de seguridad',
      });
    }
  },
);

/**
 * =========================================================
 * GET /api/auth/me
 * =========================================================
 */
router.get(
  '/me',

  requireAuth,

  async (req: AuthRequest, res) => {
    try {
      const current = req.user;

      if (!current) {
        return res.status(401).json({
          ok: false,

          message: 'Usuario no autenticado',
        });
      }

      const { company, pool } = await resolveTenant(current.companyCode);

      if (company.id !== current.companyId) {
        return res.status(401).json({
          ok: false,

          message: 'Sesión de empresa inválida',
        });
      }

      const [rows]: any = await pool.query(
        `
          SELECT
            id,
            username,
            display_name,
            email,
            cod_grupo,
            deposito,
            enabled,
            is_superuser,
            mfa_enabled
          FROM axiom_users
          WHERE id = ?
          LIMIT 1
          `,

        [current.id],
      );

      if (rows.length === 0) {
        return res.status(404).json({
          ok: false,

          message: 'Usuario no encontrado',
        });
      }

      const user = rows[0];

      if (!Boolean(user.enabled)) {
        return res.status(403).json({
          ok: false,

          message: 'Usuario deshabilitado',
        });
      }

      const availableBranches = await getUserAvailableBranches(
        pool,

        company.id,

        Number(user.id),

        Boolean(user.is_superuser),
      );

      const activeBranch =
        availableBranches.find((branch) => branch.id === current.branchId) ||
        null;

      return res.json({
        ok: true,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        branch: activeBranch
          ? {
              id: activeBranch.id,

              code: activeBranch.code,

              name: activeBranch.name,
            }
          : null,

        availableBranches: availableBranches.map((branch) => ({
          id: branch.id,

          code: branch.code,

          name: branch.name,

          isDefault: branch.isDefault,
        })),

        user: {
          id: Number(user.id),

          username: user.username,

          displayName: user.display_name,

          email: user.email,

          codGrupo: user.cod_grupo,

          deposito: user.deposito,

          enabled: Boolean(user.enabled),

          isSuperuser: Boolean(user.is_superuser),

          mfaEnabled: Boolean(user.mfa_enabled),
        },
      });
    } catch (error) {
      console.error('Error obteniendo sesión:', error);

      return res.status(500).json({
        ok: false,

        message: 'Error obteniendo sesión',
      });
    }
  },
);

/**
 * =========================================================
 * POST /api/auth/switch-branch
 * =========================================================
 *
 * Cambia la sucursal activa
 * sin cerrar la sesión.
 *
 * Body:
 *
 * {
 *   "branchId": 2
 * }
 *
 * Devuelve un JWT NUEVO.
 */
router.post(
  '/switch-branch',

  requireAuth,

  async (req: AuthRequest, res) => {
    try {
      const current = req.user;

      if (!current) {
        return res.status(401).json({
          ok: false,

          message: 'Usuario no autenticado',
        });
      }

      const branchId = Number(req.body.branchId);

      if (!Number.isInteger(branchId) || branchId <= 0) {
        return res.status(400).json({
          ok: false,

          message: 'Sucursal inválida',
        });
      }

      const { company, pool } = await resolveTenant(current.companyCode);

      if (company.id !== current.companyId) {
        return res.status(401).json({
          ok: false,

          message: 'Sesión de empresa inválida',
        });
      }

      const [userRows]: any = await pool.query(
        `
          SELECT
            id,
            username,
            display_name,
            cod_grupo,
            deposito,
            enabled,
            is_superuser
          FROM axiom_users
          WHERE id = ?
          LIMIT 1
          `,

        [current.id],
      );

      if (userRows.length === 0) {
        return res.status(404).json({
          ok: false,

          message: 'Usuario no encontrado',
        });
      }

      const user = userRows[0];

      if (!Boolean(user.enabled)) {
        return res.status(403).json({
          ok: false,

          message: 'Usuario deshabilitado',
        });
      }

      const branches = await getUserAvailableBranches(
        pool,

        company.id,

        Number(user.id),

        Boolean(user.is_superuser),
      );

      const selectedBranch = branches.find((branch) => branch.id === branchId);

      if (!selectedBranch) {
        return res.status(403).json({
          ok: false,

          message: 'El usuario no tiene acceso a esa sucursal',
        });
      }

      const token = createJwt(
        {
          id: Number(user.id),

          username: user.username,

          cod_grupo: user.cod_grupo,

          deposito: user.deposito,

          is_superuser: Boolean(user.is_superuser),
        },

        company,

        selectedBranch,
      );

      return res.json({
        ok: true,

        message: 'Sucursal activa actualizada',

        token,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        branch: {
          id: selectedBranch.id,

          code: selectedBranch.code,

          name: selectedBranch.name,
        },
      });
    } catch (error) {
      console.error('Error cambiando sucursal:', error);

      return res.status(500).json({
        ok: false,

        message: 'Error cambiando sucursal',
      });
    }
  },
);

export default router;
