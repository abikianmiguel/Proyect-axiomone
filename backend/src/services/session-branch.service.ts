import { Pool } from 'mysql2/promise';

import { controlPool } from '../config/control-db';

export interface SessionBranch {
  id: number;
  code: string;
  name: string;
  isDefault: boolean;
}

/**
 * Obtiene las sucursales disponibles para un usuario.
 *
 * SUPERUSUARIO:
 *   Puede acceder a todas las sucursales activas
 *   de su empresa.
 *
 * USUARIO NORMAL:
 *   Solo puede acceder a las sucursales que
 *   tenga asignadas en axiom_user_branches.
 */
export async function getUserAvailableBranches(
  tenantPool: Pool,
  companyId: number,
  userId: number,
  isSuperuser: boolean,
): Promise<SessionBranch[]> {
  // =========================================================
  // SUPERUSUARIO
  // =========================================================

  if (isSuperuser) {
    const [rows]: any = await controlPool.query(
      `
        SELECT
          id,
          code,
          name
        FROM axiom_branches
        WHERE company_id = ?
          AND active = 1
        ORDER BY
          CASE
            WHEN code = 'MAIN' THEN 0
            ELSE 1
          END,
          name,
          code
        `,
      [companyId],
    );

    return rows.map((item: any, index: number) => ({
      id: Number(item.id),

      code: item.code,

      name: item.name,

      // Para admin preferimos MAIN.
      isDefault:
        item.code === 'MAIN' ||
        (index === 0 && !rows.some((x: any) => x.code === 'MAIN')),
    }));
  }

  // =========================================================
  // USUARIO NORMAL
  // =========================================================

  const [assignmentRows]: any = await tenantPool.query(
    `
      SELECT
        branch_id,
        is_default
      FROM axiom_user_branches
      WHERE user_id = ?
        AND active = 1
      ORDER BY
        is_default DESC,
        branch_id
      `,
    [userId],
  );

  if (assignmentRows.length === 0) {
    return [];
  }

  const branchIds = assignmentRows.map((item: any) => Number(item.branch_id));

  const placeholders = branchIds.map(() => '?').join(',');

  const [branchRows]: any = await controlPool.query(
    `
      SELECT
        id,
        code,
        name
      FROM axiom_branches
      WHERE company_id = ?
        AND active = 1
        AND id IN (${placeholders})
      ORDER BY
        name,
        code
      `,
    [companyId, ...branchIds],
  );

  const assignmentMap = new Map<number, boolean>();

  for (const item of assignmentRows) {
    assignmentMap.set(Number(item.branch_id), Boolean(item.is_default));
  }

  return branchRows.map((item: any) => ({
    id: Number(item.id),

    code: item.code,

    name: item.name,

    isDefault: Boolean(assignmentMap.get(Number(item.id))),
  }));
}

/**
 * Determina qué sucursal debe usarse
 * al comenzar la sesión.
 */
export async function getDefaultSessionBranch(
  tenantPool: Pool,
  companyId: number,
  userId: number,
  isSuperuser: boolean,
): Promise<SessionBranch | null> {
  const branches = await getUserAvailableBranches(
    tenantPool,
    companyId,
    userId,
    isSuperuser,
  );

  if (branches.length === 0) {
    return null;
  }

  const defaultBranch = branches.find((branch) => branch.isDefault);

  return defaultBranch || branches[0];
}
