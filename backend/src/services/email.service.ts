import nodemailer from 'nodemailer';
import dotenv from 'dotenv';

dotenv.config();

const smtpPort = Number(process.env.SMTP_PORT || 25);

const transporter = nodemailer.createTransport({
  host: process.env.SMTP_HOST,

  port: smtpPort,

  secure: smtpPort === 465,

  auth: {
    user: process.env.SMTP_USER,
    pass: process.env.SMTP_PASSWORD,
  },
});

export async function verifyEmailServer() {
  await transporter.verify();

  console.log('Servidor de correo AxiomOne conectado correctamente.');
}

export async function sendMfaCode(
  email: string,
  code: string,
  companyName: string,
) {
  const from = process.env.SMTP_FROM || process.env.SMTP_USER;

  await transporter.sendMail({
    from: `"AxiomOne Seguridad" <${from}>`,

    to: email,

    subject: 'Código de seguridad de AxiomOne',

    text:
      `Tu código de seguridad de AxiomOne es: ${code}\n\n` +
      `Empresa: ${companyName}\n\n` +
      `Este código tiene una duración limitada.\n` +
      `Si no intentaste iniciar sesión, ignora este mensaje.`,

    html: `
      <div
        style="
          font-family: Arial, sans-serif;
          max-width: 520px;
          margin: auto;
          padding: 30px;
        "
      >
        <h2 style="margin-bottom: 5px;">
          AxiomOne
        </h2>

        <p style="color:#666;">
          Verificación de seguridad
        </p>

        <p>
          Se está intentando iniciar sesión en:
        </p>

        <p>
          <strong>${companyName}</strong>
        </p>

        <p>
          Tu código de verificación es:
        </p>

        <div
          style="
            font-size: 32px;
            font-weight: bold;
            letter-spacing: 8px;
            padding: 20px;
            background: #f3f4f6;
            border-radius: 10px;
            text-align: center;
          "
        >
          ${code}
        </div>

        <p style="margin-top:25px;color:#666;">
          Este código tiene una duración limitada.
        </p>

        <p style="color:#666;">
          Si no intentaste iniciar sesión,
          no compartas este código con nadie.
        </p>
      </div>
    `,
  });
}
