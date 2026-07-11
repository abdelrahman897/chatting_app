const BREVO_API_URL = "https://api.brevo.com/v3/smtp/email";

export async function sendOtpEmail({ toEmail, code }) {
  const response = await fetch(BREVO_API_URL, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "api-key": process.env.BREVO_API_KEY,
    },
    body: JSON.stringify({
      sender: {
        email: process.env.BREVO_SENDER_EMAIL,
        name: process.env.BREVO_SENDER_NAME || "App Support",
      },
      to: [{ email: toEmail }],
      subject: "Password reset code",
      htmlContent: `
        <div style="font-family: Arial, sans-serif; direction: rtl; text-align: right;">
          <p>We received a request to reset your account password.</p>
          <p>Your code is:</p>
          <p style="font-size: 28px; font-weight: bold; letter-spacing: 6px;">${code}</p>
          <p>The code is valid for 10 minutes only. If you did not request this, ignore this message.</p>
        </div>
      `,
    }),
  });

  if (!response.ok) {
    const errorBody = await response.text();
    throw new Error(`Brevo error (${response.status}): ${errorBody}`);
  }

  return response.json();
}
