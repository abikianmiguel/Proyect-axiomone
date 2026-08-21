import mysql, { Pool } from 'mysql2/promise';

import { controlPool } from '../config/control-db';

interface CompanyRecord {
  id: number;
  code: string;
  name: string;
  databaseName: string;
  active: boolean;
  maxUsers: number | null;
  maxBranches: number | null;
}

const tenantPools = new Map<number, Pool>();

/**
 * Busca una empresa por código.
 *
 * Ejemplo:
 * DEV
 * ACME
 * EMPRESA01
 */
export async function getCompanyByCode(
  companyCode: string,
): Promise<CompanyRecord | null> {
  const cleanCode = companyCode.trim().toUpperCase();

  const [rows]: any = await controlPool.query(
    `
      SELECT
        id,
        code,
        name,
        database_name,
        active,
        max_users,
        max_branches
      FROM axiom_companies
      WHERE code = ?
      LIMIT 1
      `,
    [cleanCode],
  );

  if (rows.length === 0) {
    return null;
  }

  const item = rows[0];

  return {
    id: Number(item.id),
    code: item.code,
    name: item.name,

    databaseName: item.database_name,

    active: Boolean(item.active),

    maxUsers: item.max_users !== null ? Number(item.max_users) : null,

    maxBranches: item.max_branches !== null ? Number(item.max_branches) : null,
  };
}

/**
 * Obtiene un pool MySQL para una empresa.
 *
 * Cada empresa tiene su propia base.
 */
export async function getTenantPool(
  companyId: number,
  databaseName: string,
): Promise<Pool> {
  const existing = tenantPools.get(companyId);

  if (existing) {
    return existing;
  }

  const pool = mysql.createPool({
    host: process.env.DB_HOST,

    port: Number(process.env.DB_PORT || 3306),

    user: process.env.DB_USER,

    password: process.env.DB_PASSWORD,

    database: databaseName,

    waitForConnections: true,

    connectionLimit: 10,

    queueLimit: 0,
  });

  /**
   * Hacemos una prueba inmediata.
   */
  await pool.query('SELECT 1');

  tenantPools.set(companyId, pool);

  return pool;
}

/**
 * Busca la empresa y devuelve también
 * su conexión.
 */
export async function resolveTenant(companyCode: string) {
  const company = await getCompanyByCode(companyCode);

  if (!company) {
    throw new Error('COMPANY_NOT_FOUND');
  }

  if (!company.active) {
    throw new Error('COMPANY_DISABLED');
  }

  const pool = await getTenantPool(company.id, company.databaseName);

  return {
    company,
    pool,
  };
}
