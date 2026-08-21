import dotenv from 'dotenv';
import mysql from 'mysql2/promise';

dotenv.config();

async function columnExists(
  connection: any,
  tableName: string,
  columnName: string,
): Promise<boolean> {
  const [rows]: any = await connection.query(
    `
    SELECT COUNT(*) AS total
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = ?
      AND column_name = ?
    `,
    [tableName, columnName],
  );

  return Number(rows[0].total) > 0;
}

async function setupControlDatabase() {
  const host = process.env.DB_HOST || 'localhost';

  const port = Number(process.env.DB_PORT || 3306);

  const user = process.env.DB_USER;

  const password = process.env.DB_PASSWORD;

  const controlDatabase = process.env.CONTROL_DB_NAME || 'axiomone_control';

  if (!user) {
    throw new Error('DB_USER no está configurado');
  }

  const server = await mysql.createConnection({
    host,
    port,
    user,
    password,
  });

  try {
    console.log('');
    console.log('========================================');
    console.log(' AXIOMONE CONTROL - INSTALACION / UPDATE');
    console.log('========================================');
    console.log('');

    // ============================================================
    // 1. BASE CENTRAL
    // ============================================================

    await server.query(`
      CREATE DATABASE IF NOT EXISTS \`${controlDatabase}\`
      CHARACTER SET utf8
      COLLATE utf8_general_ci
    `);

    console.log(`Base central ${controlDatabase} verificada.`);

    await server.end();

    const db = await mysql.createConnection({
      host,
      port,
      user,
      password,
      database: controlDatabase,
    });

    try {
      // ==========================================================
      // 2. IDIOMAS
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_languages (
          code VARCHAR(10) NOT NULL,
          name VARCHAR(100) NOT NULL,
          native_name VARCHAR(100) NOT NULL,
          active TINYINT(1) NOT NULL DEFAULT 1,
          created_at DATETIME NOT NULL,

          PRIMARY KEY (code)
        ) ENGINE=InnoDB
      `);

      console.log('axiom_languages OK.');

      // ==========================================================
      // 3. MONEDAS
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_currencies (
          code VARCHAR(3) NOT NULL,
          name VARCHAR(100) NOT NULL,
          symbol VARCHAR(10) NULL,
          decimals INT NOT NULL DEFAULT 2,
          active TINYINT(1) NOT NULL DEFAULT 1,
          created_at DATETIME NOT NULL,

          PRIMARY KEY (code)
        ) ENGINE=InnoDB
      `);

      console.log('axiom_currencies OK.');

      // ==========================================================
      // 4. PAISES
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_countries (
          code VARCHAR(2) NOT NULL,
          name VARCHAR(100) NOT NULL,

          default_language_code VARCHAR(10) NULL,
          default_currency_code VARCHAR(3) NULL,

          tax_identifier_name VARCHAR(50) NULL,

          active TINYINT(1) NOT NULL DEFAULT 1,

          created_at DATETIME NOT NULL,

          PRIMARY KEY (code),

          KEY idx_axiom_country_language (
            default_language_code
          ),

          KEY idx_axiom_country_currency (
            default_currency_code
          )
        ) ENGINE=InnoDB
      `);

      console.log('axiom_countries OK.');

      // ==========================================================
      // 5. PLANES
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_plans (
          id INT NOT NULL AUTO_INCREMENT,

          code VARCHAR(30) NOT NULL,
          name VARCHAR(100) NOT NULL,

          description VARCHAR(255) NULL,

          base_price DECIMAL(12,2)
            NOT NULL DEFAULT 0,

          included_users INT
            NOT NULL DEFAULT 1,

          included_branches INT
            NOT NULL DEFAULT 1,

          extra_user_price DECIMAL(12,2)
            NOT NULL DEFAULT 0,

          extra_branch_price DECIMAL(12,2)
            NOT NULL DEFAULT 0,

          active TINYINT(1)
            NOT NULL DEFAULT 1,

          created_at DATETIME NOT NULL,
          updated_at DATETIME NULL,

          PRIMARY KEY (id),

          UNIQUE KEY uq_axiom_plans_code (
            code
          )
        ) ENGINE=InnoDB
      `);

      console.log('axiom_plans OK.');

      // ==========================================================
      // 6. EMPRESAS
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_companies (
          id INT NOT NULL AUTO_INCREMENT,

          code VARCHAR(30) NOT NULL,
          name VARCHAR(150) NOT NULL,

          legal_name VARCHAR(200) NULL,
          tax_id VARCHAR(50) NULL,

          database_name VARCHAR(100) NOT NULL,

          country_code VARCHAR(2) NULL,

          default_language_code
            VARCHAR(10) NULL,

          default_currency_code
            VARCHAR(3) NULL,

          reference_currency_code
            VARCHAR(3) NULL,

          timezone VARCHAR(100) NULL,

          active TINYINT(1)
            NOT NULL DEFAULT 1,

          max_users INT NULL,
          max_branches INT NULL,

          created_at DATETIME NOT NULL,
          updated_at DATETIME NULL,

          PRIMARY KEY (id),

          UNIQUE KEY uq_axiom_companies_code (
            code
          ),

          UNIQUE KEY uq_axiom_companies_database (
            database_name
          ),

          KEY idx_axiom_company_country (
            country_code
          )
        ) ENGINE=InnoDB
      `);

      if (!(await columnExists(db, 'axiom_companies', 'country_code'))) {
        await db.query(`
          ALTER TABLE axiom_companies
          ADD COLUMN country_code
          VARCHAR(2) NULL
          AFTER database_name
        `);
      }

      if (
        !(await columnExists(db, 'axiom_companies', 'default_language_code'))
      ) {
        await db.query(`
          ALTER TABLE axiom_companies
          ADD COLUMN default_language_code
          VARCHAR(10) NULL
          AFTER country_code
        `);
      }

      if (
        !(await columnExists(db, 'axiom_companies', 'default_currency_code'))
      ) {
        await db.query(`
          ALTER TABLE axiom_companies
          ADD COLUMN default_currency_code
          VARCHAR(3) NULL
          AFTER default_language_code
        `);
      }

      if (
        !(await columnExists(db, 'axiom_companies', 'reference_currency_code'))
      ) {
        await db.query(`
          ALTER TABLE axiom_companies
          ADD COLUMN reference_currency_code
          VARCHAR(3) NULL
          AFTER default_currency_code
        `);
      }

      if (!(await columnExists(db, 'axiom_companies', 'timezone'))) {
        await db.query(`
          ALTER TABLE axiom_companies
          ADD COLUMN timezone
          VARCHAR(100) NULL
          AFTER reference_currency_code
        `);
      }

      console.log('axiom_companies OK.');

      // ==========================================================
      // 7. SUCURSALES
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_branches (
          id INT NOT NULL AUTO_INCREMENT,

          company_id INT NOT NULL,

          code VARCHAR(30) NOT NULL,
          name VARCHAR(150) NOT NULL,

          address VARCHAR(255) NULL,
          phone VARCHAR(50) NULL,

          country_code VARCHAR(2) NULL,

          language_code VARCHAR(10) NULL,

          currency_code VARCHAR(3) NULL,

          reference_currency_code
            VARCHAR(3) NULL,

          timezone VARCHAR(100) NULL,

          active TINYINT(1)
            NOT NULL DEFAULT 1,

          created_at DATETIME NOT NULL,
          updated_at DATETIME NULL,

          PRIMARY KEY (id),

          UNIQUE KEY uq_axiom_branch (
            company_id,
            code
          ),

          KEY idx_axiom_branch_company (
            company_id
          ),

          KEY idx_axiom_branch_country (
            country_code
          )
        ) ENGINE=InnoDB
      `);

      if (!(await columnExists(db, 'axiom_branches', 'country_code'))) {
        await db.query(`
          ALTER TABLE axiom_branches
          ADD COLUMN country_code
          VARCHAR(2) NULL
          AFTER phone
        `);
      }

      if (!(await columnExists(db, 'axiom_branches', 'language_code'))) {
        await db.query(`
          ALTER TABLE axiom_branches
          ADD COLUMN language_code
          VARCHAR(10) NULL
          AFTER country_code
        `);
      }

      if (!(await columnExists(db, 'axiom_branches', 'currency_code'))) {
        await db.query(`
          ALTER TABLE axiom_branches
          ADD COLUMN currency_code
          VARCHAR(3) NULL
          AFTER language_code
        `);
      }

      if (
        !(await columnExists(db, 'axiom_branches', 'reference_currency_code'))
      ) {
        await db.query(`
          ALTER TABLE axiom_branches
          ADD COLUMN reference_currency_code
          VARCHAR(3) NULL
          AFTER currency_code
        `);
      }

      if (!(await columnExists(db, 'axiom_branches', 'timezone'))) {
        await db.query(`
          ALTER TABLE axiom_branches
          ADD COLUMN timezone
          VARCHAR(100) NULL
          AFTER reference_currency_code
        `);
      }

      console.log('axiom_branches OK.');

      // ==========================================================
      // 8. SUSCRIPCIONES
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_subscriptions (
          id INT NOT NULL AUTO_INCREMENT,

          company_id INT NOT NULL,
          plan_id INT NULL,

          status VARCHAR(20)
            NOT NULL DEFAULT 'ACTIVE',

          start_date DATE NOT NULL,
          next_billing_date DATE NULL,

          custom_price DECIMAL(12,2) NULL,

          max_users_override INT NULL,
          max_branches_override INT NULL,

          created_at DATETIME NOT NULL,
          updated_at DATETIME NULL,

          PRIMARY KEY (id),

          KEY idx_axiom_subscription_company (
            company_id
          ),

          KEY idx_axiom_subscription_plan (
            plan_id
          )
        ) ENGINE=InnoDB
      `);

      console.log('axiom_subscriptions OK.');

      // ==========================================================
      // 9. ADMINISTRADORES DEL SaaS
      // ==========================================================

      await db.query(`
        CREATE TABLE IF NOT EXISTS axiom_saas_users (
          id INT NOT NULL AUTO_INCREMENT,

          username VARCHAR(50) NOT NULL,

          password_hash VARCHAR(255) NOT NULL,

          display_name VARCHAR(100) NOT NULL,

          enabled TINYINT(1)
            NOT NULL DEFAULT 1,

          created_at DATETIME NOT NULL,
          updated_at DATETIME NULL,

          PRIMARY KEY (id),

          UNIQUE KEY uq_axiom_saas_username (
            username
          )
        ) ENGINE=InnoDB
      `);

      console.log('axiom_saas_users OK.');

      // ==========================================================
      // 10. IDIOMAS INICIALES
      // ==========================================================

      await db.query(`
        INSERT INTO axiom_languages
        (
          code,
          name,
          native_name,
          active,
          created_at
        )
        VALUES
        (
          'es',
          'Español',
          'Español',
          1,
          NOW()
        )
        ON DUPLICATE KEY UPDATE
          active = 1
      `);

      await db.query(`
        INSERT INTO axiom_languages
        (
          code,
          name,
          native_name,
          active,
          created_at
        )
        VALUES
        (
          'pt-BR',
          'Portugués (Brasil)',
          'Português (Brasil)',
          1,
          NOW()
        )
        ON DUPLICATE KEY UPDATE
          active = 1
      `);

      console.log('Idiomas ES / PT-BR verificados.');

      // ==========================================================
      // 11. MONEDAS BASE
      // ==========================================================

      const currencies = [
        ['USD', 'Dólar estadounidense', '$', 2],
        ['EUR', 'Euro', '€', 2],

        ['VES', 'Bolívar venezolano', 'Bs.', 2],
        ['COP', 'Peso colombiano', '$', 2],
        ['PEN', 'Sol peruano', 'S/', 2],
        ['CLP', 'Peso chileno', '$', 0],
        ['ARS', 'Peso argentino', '$', 2],
        ['BRL', 'Real brasileño', 'R$', 2],
        ['UYU', 'Peso uruguayo', '$', 2],
        ['PYG', 'Guaraní paraguayo', '₲', 0],
        ['BOB', 'Boliviano', 'Bs.', 2],

        ['CRC', 'Colón costarricense', '₡', 2],
        ['GTQ', 'Quetzal', 'Q', 2],
        ['HNL', 'Lempira', 'L', 2],
        ['NIO', 'Córdoba', 'C$', 2],
        ['PAB', 'Balboa', 'B/.', 2],
        ['DOP', 'Peso dominicano', 'RD$', 2],
      ];

      for (const currency of currencies) {
        await db.query(
          `
          INSERT INTO axiom_currencies
          (
            code,
            name,
            symbol,
            decimals,
            active,
            created_at
          )
          VALUES
          (
            ?, ?, ?, ?, 1, NOW()
          )
          ON DUPLICATE KEY UPDATE
            name = VALUES(name),
            symbol = VALUES(symbol),
            decimals = VALUES(decimals),
            active = 1
          `,
          currency,
        );
      }

      console.log('Monedas base verificadas.');

      // ==========================================================
      // 12. PAISES INICIALES
      // ==========================================================

      const countries = [
        ['VE', 'Venezuela', 'es', 'VES', 'RIF'],
        ['CO', 'Colombia', 'es', 'COP', 'NIT'],
        ['PE', 'Perú', 'es', 'PEN', 'RUC'],
        ['CL', 'Chile', 'es', 'CLP', 'RUT'],
        ['AR', 'Argentina', 'es', 'ARS', 'CUIT'],
        ['BR', 'Brasil', 'pt-BR', 'BRL', 'CNPJ/CPF'],
        ['UY', 'Uruguay', 'es', 'UYU', 'RUT'],
        ['PY', 'Paraguay', 'es', 'PYG', 'RUC'],
        ['BO', 'Bolivia', 'es', 'BOB', 'NIT'],

        ['CR', 'Costa Rica', 'es', 'CRC', 'Identificación'],
        ['GT', 'Guatemala', 'es', 'GTQ', 'NIT'],
        ['HN', 'Honduras', 'es', 'HNL', 'RTN'],
        ['NI', 'Nicaragua', 'es', 'NIO', 'RUC'],
        ['PA', 'Panamá', 'es', 'PAB', 'RUC'],
        ['SV', 'El Salvador', 'es', 'USD', 'NIT'],
        ['DO', 'República Dominicana', 'es', 'DOP', 'RNC'],
      ];

      for (const country of countries) {
        await db.query(
          `
          INSERT INTO axiom_countries
          (
            code,
            name,
            default_language_code,
            default_currency_code,
            tax_identifier_name,
            active,
            created_at
          )
          VALUES
          (
            ?, ?, ?, ?, ?, 1, NOW()
          )
          ON DUPLICATE KEY UPDATE
            name = VALUES(name),

            default_language_code =
              VALUES(default_language_code),

            default_currency_code =
              VALUES(default_currency_code),

            tax_identifier_name =
              VALUES(tax_identifier_name),

            active = 1
          `,
          country,
        );
      }

      console.log('Catálogo inicial de países verificado.');

      // ==========================================================
      // 13. EMPRESA DEV
      // ==========================================================

      const currentDatabase = process.env.DB_NAME || 'numerixfw_dev';

      const [companyRows]: any = await db.query(
        `
          SELECT id
          FROM axiom_companies
          WHERE code = ?
          LIMIT 1
          `,
        ['DEV'],
      );

      let companyId: number;

      if (companyRows.length === 0) {
        const [result]: any = await db.query(
          `
            INSERT INTO axiom_companies
            (
              code,
              name,
              database_name,

              country_code,
              default_language_code,
              default_currency_code,
              reference_currency_code,
              timezone,

              active,
              max_users,
              max_branches,
              created_at
            )
            VALUES
            (
              ?, ?, ?,
              ?, ?, ?, ?, ?,
              1, 20, 5, NOW()
            )
            `,
          [
            'DEV',
            'Empresa Desarrollo',
            currentDatabase,

            'VE',
            'es',
            'VES',
            'USD',
            'America/Caracas',
          ],
        );

        companyId = Number(result.insertId);

        console.log('Empresa DEV registrada.');
      } else {
        companyId = Number(companyRows[0].id);

        console.log('Empresa DEV ya estaba registrada.');
      }

      // ==========================================================
      // 14. COMPLETAR CONFIGURACION REGIONAL DE DEV
      // ==========================================================

      await db.query(
        `
        UPDATE axiom_companies
        SET
          country_code =
            COALESCE(
              country_code,
              'VE'
            ),

          default_language_code =
            COALESCE(
              default_language_code,
              'es'
            ),

          default_currency_code =
            COALESCE(
              default_currency_code,
              'VES'
            ),

          reference_currency_code =
            COALESCE(
              reference_currency_code,
              'USD'
            ),

          timezone =
            COALESCE(
              timezone,
              'America/Caracas'
            ),

          updated_at = NOW()

        WHERE id = ?
        `,
        [companyId],
      );

      console.log('Configuración regional DEV verificada.');

      // ==========================================================
      // 15. SUCURSAL PRINCIPAL DEV
      // ==========================================================

      await db.query(
        `
        INSERT INTO axiom_branches
        (
          company_id,
          code,
          name,

          country_code,
          language_code,
          currency_code,
          reference_currency_code,
          timezone,

          active,
          created_at
        )

        SELECT
          ?,
          'MAIN',
          'Sucursal Principal',

          'VE',
          'es',
          'VES',
          'USD',
          'America/Caracas',

          1,
          NOW()

        FROM DUAL

        WHERE NOT EXISTS
        (
          SELECT 1
          FROM axiom_branches
          WHERE company_id = ?
            AND code = 'MAIN'
        )
        `,
        [companyId, companyId],
      );

      console.log('Sucursal principal DEV verificada.');

      // ==========================================================
      // 16. COMPLETAR CONFIGURACION REGIONAL DE MAIN
      // ==========================================================

      await db.query(
        `
        UPDATE axiom_branches
        SET
          country_code =
            COALESCE(
              country_code,
              'VE'
            ),

          language_code =
            COALESCE(
              language_code,
              'es'
            ),

          currency_code =
            COALESCE(
              currency_code,
              'VES'
            ),

          reference_currency_code =
            COALESCE(
              reference_currency_code,
              'USD'
            ),

          timezone =
            COALESCE(
              timezone,
              'America/Caracas'
            ),

          updated_at = NOW()

        WHERE company_id = ?
          AND code = 'MAIN'
        `,
        [companyId],
      );

      console.log('Configuración regional MAIN verificada.');

      // ==========================================================
      // FINAL
      // ==========================================================

      console.log('');
      console.log('========================================');
      console.log('AXIOMONE CONTROL instalado correctamente.');
      console.log('========================================');
      console.log('');
    } finally {
      await db.end();
    }
  } catch (error) {
    try {
      await server.end();
    } catch {}

    console.error('Error instalando AxiomOne Control:');

    console.error(error);

    process.exitCode = 1;
  }
}

setupControlDatabase();
