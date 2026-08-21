import { Request, Response, NextFunction } from 'express';

import jwt from 'jsonwebtoken';

export interface AuthUser {
  id: number;

  username: string;

  companyId: number;
  companyCode: string;

  branchId: number | null;
  branchCode: string | null;

  cod_grupo: string;

  deposito: string;

  is_superuser: boolean;
}

export interface AuthRequest extends Request {
  user?: AuthUser;
}

export function requireAuth(
  req: AuthRequest,
  res: Response,
  next: NextFunction,
) {
  try {
    const authHeader = req.headers.authorization;

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({
        ok: false,
        message: 'Token no proporcionado',
      });
    }

    const token = authHeader.substring(7);

    const secret = process.env.JWT_SECRET;

    if (!secret) {
      throw new Error('JWT_SECRET no está configurado');
    }

    const decoded = jwt.verify(token, secret) as AuthUser;

    req.user = {
      id: Number(decoded.id),

      username: decoded.username,

      companyId: Number(decoded.companyId),

      companyCode: decoded.companyCode,

      branchId:
        decoded.branchId !== null && decoded.branchId !== undefined
          ? Number(decoded.branchId)
          : null,

      branchCode: decoded.branchCode || null,

      cod_grupo: decoded.cod_grupo,

      deposito: decoded.deposito,

      is_superuser: Boolean(decoded.is_superuser),
    };

    next();
  } catch {
    return res.status(401).json({
      ok: false,
      message: 'Token inválido o expirado',
    });
  }
}
