import { Pool } from 'mysql2/promise';

export interface EffectivePermission {
  permissionCode: string;
  allowed: boolean;
  source: 'superuser' | 'user' | 'role' | 'default';
}

/**
 * Obtiene un permiso efectivo para un usuario.
 *
 * Prioridad:
 * 1. Superusuario
 * 2. Permiso particular del usuario
 * 3. Permiso del perfil
 * 4. Denegado por defecto
 *
 * IMPORTANTE:
 * Ahora recibe el pool de la empresa.
 */
export async function hasPermission(
  pool: Pool,
  userId: number,
  codGrupo: string | null,
  isSuperuser: boolean,
  permissionCode: string,
): Promise<EffectivePermission> {
  if (isSuperuser) {
    return {
      permissionCode,
      allowed: true,
      source: 'superuser',
    };
  }

  // Permiso particular del usuario
  const [userRows]: any = await pool.query(
    `
    SELECT allowed
    FROM axiom_user_permissions
    WHERE user_id = ?
      AND permission_code = ?
    LIMIT 1
    `,
    [userId, permissionCode],
  );

  if (userRows.length > 0) {
    return {
      permissionCode,
      allowed: Boolean(userRows[0].allowed),
      source: 'user',
    };
  }

  // Permiso heredado del perfil
  if (codGrupo) {
    const [roleRows]: any = await pool.query(
      `
      SELECT allowed
      FROM axiom_role_permissions
      WHERE cod_grupo = ?
        AND permission_code = ?
      LIMIT 1
      `,
      [codGrupo, permissionCode],
    );

    if (roleRows.length > 0) {
      return {
        permissionCode,
        allowed: Boolean(roleRows[0].allowed),
        source: 'role',
      };
    }
  }

  return {
    permissionCode,
    allowed: false,
    source: 'default',
  };
}

/**
 * Obtiene todos los permisos efectivos.
 *
 * Ahora también recibe el pool del tenant.
 */
export async function getEffectivePermissions(
  pool: Pool,
  userId: number,
  codGrupo: string | null,
  isSuperuser: boolean,
): Promise<EffectivePermission[]> {
  const [menuRows]: any = await pool.query(`
    SELECT codigo
    FROM def_menu
    ORDER BY codigo
  `);

  // Superusuario
  if (isSuperuser) {
    return menuRows.map((row: any) => ({
      permissionCode: row.codigo,
      allowed: true,
      source: 'superuser' as const,
    }));
  }

  const results: EffectivePermission[] = [];

  for (const row of menuRows) {
    const permission = await hasPermission(
      pool,
      userId,
      codGrupo,
      false,
      row.codigo,
    );

    results.push(permission);
  }

  return results;
}
