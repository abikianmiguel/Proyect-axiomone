import dotenv from 'dotenv';
import { verifyEmailServer, sendMfaCode } from './services/email.service';

dotenv.config();

async function test() {
  try {
    await verifyEmailServer();

    await sendMfaCode(
      'miguel.abikian@gmail.com',
      '123456',
      'Empresa Desarrollo',
    );

    console.log('Correo de prueba enviado correctamente.');

    process.exit(0);
  } catch (error) {
    console.error('Error enviando correo:');

    console.error(error);

    process.exit(1);
  }
}

test();
