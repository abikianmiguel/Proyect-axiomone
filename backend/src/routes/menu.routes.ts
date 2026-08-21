import { Router } from 'express';

import { requireAuth, AuthRequest } from '../middleware/auth.middleware';

import { getEffectivePermissions } from '../services/permission.service';

import { getCurrentTenant } from '../services/current-tenant.service';

const router = Router();

interface MenuItem {
  id: number;
  codigo: string;
  nombre: string;
  menuForm: string | null;
  padre: string | null;
  orden: number;
  menuPrincipal: boolean;
  subMenu: boolean;
  tipo: boolean;
  complemento: string | null;
}

interface MenuTreeItem extends MenuItem {
  children: MenuTreeItem[];
}

function bitToBoolean(value: any): boolean {
  if (Buffer.isBuffer(value)) {
    return value.length > 0 && value[0] === 1;
  }

  return Boolean(value);
}

function isActionItem(item: MenuItem): boolean {
  return item.tipo === true;
}

function normalizeMenuRows(rows: any[]): MenuItem[] {
  return rows.map((item: any) => ({
    id: Number(item.id),

    codigo: String(item.codigo || '').trim(),

    nombre: String(item.Nombre || '').trim(),

    menuForm:
      item.menu_form && String(item.menu_form).trim() !== ''
        ? String(item.menu_form).trim()
        : null,

    padre:
      item.Padre && String(item.Padre).trim() !== ''
        ? String(item.Padre).trim()
        : null,

    orden: Number(item.Orden || 0),

    menuPrincipal: bitToBoolean(item.m_principal),

    subMenu: bitToBoolean(item.subMenu),

    tipo: bitToBoolean(item.tipo),

    complemento:
      item.complemento && String(item.complemento).trim() !== ''
        ? String(item.complemento).trim()
        : null,
  }));
}

function buildMenuTree(items: MenuItem[]): MenuTreeItem[] {
  const map = new Map<string, MenuTreeItem>();

  const roots: MenuTreeItem[] = [];

  for (const item of items) {
    map.set(item.codigo, {
      ...item,
      children: [],
    });
  }

  for (const item of items) {
    const node = map.get(item.codigo);

    if (!node) {
      continue;
    }

    if (!item.padre) {
      roots.push(node);
      continue;
    }

    const parent = map.get(item.padre);

    if (parent) {
      parent.children.push(node);
    } else {
      roots.push(node);
    }
  }

  function sortNodes(nodes: MenuTreeItem[]) {
    nodes.sort((a, b) => {
      if (a.orden !== b.orden) {
        return a.orden - b.orden;
      }

      return a.id - b.id;
    });

    for (const node of nodes) {
      sortNodes(node.children);
    }
  }

  sortNodes(roots);

  return roots;
}

async function getAllMenuItems(pool: any): Promise<MenuItem[]> {
  const [rows]: any = await pool.query(`
      SELECT
        id,
        codigo,
        Nombre,
        menu_form,
        Padre,
        Orden,
        m_principal,
        subMenu,
        tipo,
        complemento
      FROM def_menu
      ORDER BY
        Padre,
        Orden,
        id
    `);

  return normalizeMenuRows(rows);
}

async function getAllowedCodes(
  pool: any,
  user: NonNullable<AuthRequest['user']>,
): Promise<Set<string>> {
  const permissions = await getEffectivePermissions(
    pool,
    user.id,
    user.cod_grupo,
    user.is_superuser,
  );

  const allowed = new Set<string>();

  for (const permission of permissions) {
    if (permission.allowed) {
      allowed.add(permission.permissionCode);
    }
  }

  return allowed;
}

function includeRequiredParents(
  items: MenuItem[],
  allowedCodes: Set<string>,
): Set<string> {
  const result = new Set(allowedCodes);

  const byCode = new Map<string, MenuItem>();

  for (const item of items) {
    byCode.set(item.codigo, item);
  }

  for (const code of allowedCodes) {
    let current = byCode.get(code);

    while (current?.padre) {
      result.add(current.padre);

      current = byCode.get(current.padre);
    }
  }

  return result;
}

/**
 * GET /api/menu/tree
 */
router.get('/tree', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const allItems = await getAllMenuItems(pool);

    const navigationItems = allItems.filter((item) => !isActionItem(item));

    if (user.is_superuser) {
      const tree = buildMenuTree(navigationItems);

      return res.json({
        ok: true,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        superuser: true,

        total: navigationItems.length,

        totalOriginal: allItems.length,

        actionsExcluded: allItems.length - navigationItems.length,

        roots: tree.length,

        menu: tree,
      });
    }

    const allowedCodes = await getAllowedCodes(pool, user);

    const codesWithParents = includeRequiredParents(
      navigationItems,
      allowedCodes,
    );

    const filteredItems = navigationItems.filter((item) =>
      codesWithParents.has(item.codigo),
    );

    const tree = buildMenuTree(filteredItems);

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      superuser: false,

      total: filteredItems.length,

      roots: tree.length,

      menu: tree,
    });
  } catch (error: any) {
    console.error('Error construyendo menú:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error construyendo el menú',
    });
  }
});

/**
 * GET /api/menu/actions
 */
router.get('/actions', requireAuth, async (req: AuthRequest, res) => {
  try {
    const user = req.user;

    if (!user) {
      return res.status(401).json({
        ok: false,
        message: 'Usuario no autenticado',
      });
    }

    const { company, pool } = await getCurrentTenant(user);

    const allItems = await getAllMenuItems(pool);

    const actions = allItems.filter((item) => isActionItem(item));

    if (user.is_superuser) {
      return res.json({
        ok: true,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        superuser: true,

        total: actions.length,

        actions,
      });
    }

    const allowedCodes = await getAllowedCodes(pool, user);

    const filteredActions = actions.filter((item) =>
      allowedCodes.has(item.codigo),
    );

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      superuser: false,

      total: filteredActions.length,

      actions: filteredActions,
    });
  } catch (error: any) {
    console.error('Error obteniendo acciones:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo acciones',
    });
  }
});

/**
 * GET /api/menu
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

    const allItems = await getAllMenuItems(pool);

    if (user.is_superuser) {
      return res.json({
        ok: true,

        company: {
          id: company.id,

          code: company.code,

          name: company.name,
        },

        superuser: true,

        total: allItems.length,

        menu: allItems,
      });
    }

    const allowedCodes = await getAllowedCodes(pool, user);

    const allowedItems = allItems.filter((item) =>
      allowedCodes.has(item.codigo),
    );

    return res.json({
      ok: true,

      company: {
        id: company.id,

        code: company.code,

        name: company.name,
      },

      superuser: false,

      total: allowedItems.length,

      menu: allowedItems,
    });
  } catch (error: any) {
    console.error('Error obteniendo menú:', error);

    if (error?.message === 'INVALID_COMPANY_SESSION') {
      return res.status(401).json({
        ok: false,
        message: 'Sesión de empresa inválida',
      });
    }

    return res.status(500).json({
      ok: false,
      message: 'Error obteniendo menú',
    });
  }
});

export default router;
