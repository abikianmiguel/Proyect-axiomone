import { AuthUser } from '../middleware/auth.middleware';
import { resolveTenant } from './tenant.service';

export async function getCurrentTenant(user: AuthUser) {
  const { company, pool } = await resolveTenant(user.companyCode);

  if (company.id !== user.companyId) {
    throw new Error('INVALID_COMPANY_SESSION');
  }

  return {
    company,
    pool,
  };
}
