import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { pool } from './config/db';
import authRoutes from './routes/auth.routes';
import menuRoutes from './routes/menu.routes';
import permissionsRoutes from './routes/permissions.routes';
import rolesRoutes from './routes/roles.routes';
import usersRoutes from './routes/users.routes';
import companiesRoutes from './routes/companies.routes';
import branchesRoutes from './routes/branches.routes';

dotenv.config();

const app = express();

app.use(cors());
app.use(express.json());
app.use('/api/auth', authRoutes);
app.use('/api/menu', menuRoutes);
app.use('/api/permissions', permissionsRoutes);
app.use('/api/roles', rolesRoutes);
app.use('/api/users', usersRoutes);
app.use('/api/companies', companiesRoutes);
app.use('/api/branches', branchesRoutes);

app.get('/', (_req, res) => {
  res.json({
    app: 'AxiomOne',
    status: 'Backend funcionando',
  });
});

app.get('/api/db-test', async (_req, res) => {
  try {
    const [rows] = await pool.query(`
      SELECT
        (SELECT COUNT(*)
         FROM information_schema.tables
         WHERE table_schema = DATABASE()) AS tablas,

        (SELECT COUNT(*)
         FROM information_schema.triggers
         WHERE trigger_schema = DATABASE()) AS triggers
    `);

    res.json({
      ok: true,
      database: process.env.DB_NAME,
      result: rows,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      ok: false,
      message: 'Error conectando con MySQL',
    });
  }
});

const PORT = Number(process.env.PORT || 4000);

app.listen(PORT, () => {
  console.log(`AxiomOne Backend ejecutándose en http://localhost:${PORT}`);
});
