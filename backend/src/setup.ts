import dotenv from 'dotenv';
import bcrypt from 'bcrypt';
import { pool } from './config/db';

dotenv.config();

/**
 * Comprueba si una columna existe.
 */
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

/**
 * Instalación / actualización de AxiomOne
 * dentro de la base de una empresa.
 */
async function setupAxiomOne() {
  const connection = await pool.getConnection();

  try {
    console.log('');
    console.log('========================================');
    console.log('   AXIOMONE - INSTALACION / UPDATE');
    console.log('========================================');
    console.log('');

    // ============================================================
    // 1. USUARIOS AXIOMONE
    // ============================================================

    console.log('Verificando tabla axiom_users...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_users (
        id INT NOT NULL AUTO_INCREMENT,

        legacy_user_id INT NULL,

        username VARCHAR(50) NOT NULL,

        password_hash VARCHAR(255) NOT NULL,

        display_name VARCHAR(100) NOT NULL,

        email VARCHAR(150) NULL,

        cod_grupo VARCHAR(10) NULL,

        deposito VARCHAR(20) NULL,

        enabled TINYINT(1) NOT NULL DEFAULT 1,

        is_superuser TINYINT(1) NOT NULL DEFAULT 0,

        mfa_enabled TINYINT(1) NOT NULL DEFAULT 1,

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_users_username (
          username
        ),

        KEY idx_axiom_users_legacy (
          legacy_user_id
        ),

        KEY idx_axiom_users_grupo (
          cod_grupo
        )

      ) ENGINE=InnoDB
    `);

    // ============================================================
    // 2. ACTUALIZAR INSTALACIONES ANTERIORES
    // ============================================================

    const hasSuperuser = await columnExists(
      connection,
      'axiom_users',
      'is_superuser',
    );

    if (!hasSuperuser) {
      console.log('Agregando columna is_superuser...');

      await connection.query(`
        ALTER TABLE axiom_users
        ADD COLUMN is_superuser
        TINYINT(1) NOT NULL DEFAULT 0
        AFTER enabled
      `);

      console.log('Columna is_superuser agregada.');
    }

    const hasEmail = await columnExists(connection, 'axiom_users', 'email');

    if (!hasEmail) {
      await connection.query(`
        ALTER TABLE axiom_users
        ADD COLUMN email VARCHAR(150) NULL
        AFTER display_name
      `);

      console.log('Columna email agregada.');
    }

    const hasMfaEnabled = await columnExists(
      connection,
      'axiom_users',
      'mfa_enabled',
    );

    if (!hasMfaEnabled) {
      await connection.query(`
        ALTER TABLE axiom_users
        ADD COLUMN mfa_enabled
        TINYINT(1) NOT NULL DEFAULT 1
        AFTER is_superuser
      `);

      console.log('Columna mfa_enabled agregada.');
    }

    console.log('axiom_users OK.');

    // ============================================================
    // 3. PERMISOS POR PERFIL
    // ============================================================

    console.log('Verificando axiom_role_permissions...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_role_permissions (
        id INT NOT NULL AUTO_INCREMENT,

        cod_grupo VARCHAR(10) NOT NULL,

        permission_code VARCHAR(50) NOT NULL,

        allowed TINYINT(1) NOT NULL DEFAULT 0,

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_role_permission (
          cod_grupo,
          permission_code
        ),

        KEY idx_axiom_role_group (
          cod_grupo
        ),

        KEY idx_axiom_role_permission_code (
          permission_code
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_role_permissions OK.');

    // ============================================================
    // 4. PERMISOS PARTICULARES DEL USUARIO
    // ============================================================

    console.log('Verificando axiom_user_permissions...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_user_permissions (
        id INT NOT NULL AUTO_INCREMENT,

        user_id INT NOT NULL,

        permission_code VARCHAR(50) NOT NULL,

        allowed TINYINT(1) NOT NULL DEFAULT 0,

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_user_permission (
          user_id,
          permission_code
        ),

        KEY idx_axiom_user_permission_user (
          user_id
        ),

        KEY idx_axiom_user_permission_code (
          permission_code
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_user_permissions OK.');

    // ============================================================
    // 5. SUCURSALES ASIGNADAS A USUARIOS
    // ============================================================

    console.log('Verificando axiom_user_branches...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_user_branches (
        id INT NOT NULL AUTO_INCREMENT,

        user_id INT NOT NULL,

        branch_id INT NOT NULL,

        is_default TINYINT(1) NOT NULL DEFAULT 0,

        active TINYINT(1) NOT NULL DEFAULT 1,

        created_at DATETIME NOT NULL,

        updated_at DATETIME NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_user_branch (
          user_id,
          branch_id
        ),

        KEY idx_axiom_user_branch_user (
          user_id
        ),

        KEY idx_axiom_user_branch_branch (
          branch_id
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_user_branches OK.');

    // ============================================================
    // 6. SEGURIDAD - RETOS MFA
    // ============================================================

    console.log('Verificando axiom_login_challenges...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_login_challenges (
        id BIGINT NOT NULL AUTO_INCREMENT,

        user_id INT NOT NULL,

        challenge_token VARCHAR(100) NOT NULL,

        code_hash VARCHAR(255) NOT NULL,

        expires_at DATETIME NOT NULL,

        attempts INT NOT NULL DEFAULT 0,

        used TINYINT(1) NOT NULL DEFAULT 0,

        ip_address VARCHAR(45) NULL,

        user_agent VARCHAR(500) NULL,

        created_at DATETIME NOT NULL,

        used_at DATETIME NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_challenge_token (
          challenge_token
        ),

        KEY idx_axiom_challenge_user (
          user_id
        ),

        KEY idx_axiom_challenge_expiration (
          expires_at
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_login_challenges OK.');

    // ============================================================
    // 7. SEGURIDAD - DISPOSITIVOS CONFIABLES
    // ============================================================

    console.log('Verificando axiom_trusted_devices...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_trusted_devices (
        id BIGINT NOT NULL AUTO_INCREMENT,

        user_id INT NOT NULL,

        device_token_hash VARCHAR(255) NOT NULL,

        device_name VARCHAR(150) NULL,

        ip_address VARCHAR(45) NULL,

        user_agent VARCHAR(500) NULL,

        trusted_until DATETIME NOT NULL,

        last_used_at DATETIME NULL,

        revoked TINYINT(1) NOT NULL DEFAULT 0,

        created_at DATETIME NOT NULL,

        PRIMARY KEY (id),

        UNIQUE KEY uq_axiom_device_token (
          device_token_hash
        ),

        KEY idx_axiom_device_user (
          user_id
        ),

        KEY idx_axiom_device_expiration (
          trusted_until
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_trusted_devices OK.');

    // ============================================================
    // 8. SEGURIDAD - HISTORIAL DE LOGIN
    // ============================================================

    console.log('Verificando axiom_login_history...');

    await connection.query(`
      CREATE TABLE IF NOT EXISTS axiom_login_history (
        id BIGINT NOT NULL AUTO_INCREMENT,

        user_id INT NULL,

        username VARCHAR(50) NULL,

        success TINYINT(1) NOT NULL DEFAULT 0,

        reason VARCHAR(100) NULL,

        mfa_required TINYINT(1) NOT NULL DEFAULT 0,

        mfa_success TINYINT(1) NULL,

        trusted_device TINYINT(1) NOT NULL DEFAULT 0,

        ip_address VARCHAR(45) NULL,

        user_agent VARCHAR(500) NULL,

        created_at DATETIME NOT NULL,

        PRIMARY KEY (id),

        KEY idx_axiom_login_user (
          user_id
        ),

        KEY idx_axiom_login_username (
          username
        ),

        KEY idx_axiom_login_date (
          created_at
        )

      ) ENGINE=InnoDB
    `);

    console.log('axiom_login_history OK.');

    // ============================================================
    // 9. SUPERUSUARIO ADMIN
    // ============================================================

    console.log('Verificando superusuario admin...');

    const [adminRows]: any = await connection.query(
      `
        SELECT
          id,
          is_superuser
        FROM axiom_users
        WHERE username = ?
        LIMIT 1
        `,
      ['admin'],
    );

    if (adminRows.length === 0) {
      const passwordHash = await bcrypt.hash('Admin123!', 12);

      await connection.query(
        `
        INSERT INTO axiom_users
        (
          username,
          password_hash,
          display_name,
          cod_grupo,
          deposito,
          enabled,
          is_superuser,
          mfa_enabled,
          created_at
        )
        VALUES
        (
          ?, ?, ?, ?, ?, ?, ?, ?, NOW()
        )
        `,
        ['admin', passwordHash, 'Administrador', '999', 'TODOS', 1, 1, 1],
      );

      console.log('');
      console.log('Superusuario administrador creado.');

      console.log('Usuario: admin');

      console.log('Clave temporal: Admin123!');

      console.log('Debe cambiarse en el primer acceso.');
    } else {
      await connection.query(
        `
        UPDATE axiom_users
        SET
          is_superuser = 1,
          enabled = 1,
          cod_grupo = '999',
          deposito = 'TODOS',
          mfa_enabled = 1,
          updated_at = NOW()
        WHERE username = ?
        `,
        ['admin'],
      );

      console.log('Superusuario admin verificado.');
    }

    // ============================================================
    // 10. INFORMACION DEL MENU LEGACY
    // ============================================================

    const [menuRows]: any = await connection.query(`
        SELECT COUNT(*) AS total
        FROM def_menu
      `);

    const totalMenu = Number(menuRows[0].total);

    console.log('');
    console.log(`Opciones legacy encontradas: ${totalMenu}`);

    const [actionRows]: any = await connection.query(`
        SELECT COUNT(*) AS total
        FROM def_menu
        WHERE tipo = b'1'
      `);

    const totalActions = Number(actionRows[0].total);

    console.log(`Acciones internas: ${totalActions}`);

    console.log(`Opciones de navegación: ${totalMenu - totalActions}`);

    // ============================================================
    // FINAL
    // ============================================================

    console.log('');
    console.log('========================================');
    console.log('AxiomOne instalado/actualizado correctamente.');
    console.log('========================================');
    console.log('');
  } catch (error) {
    console.error('');
    console.error('ERROR DURANTE INSTALACION DE AXIOMONE:');

    console.error(error);
  } finally {
    connection.release();

    await pool.end();
  }
}

setupAxiomOne();
