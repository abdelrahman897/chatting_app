import crypto from "crypto";

import { auth, db } from "../lib/firebaseAdmin.js";
import { sendOtpEmail } from "../lib/brevo.js";

const CODE_TTL_MS = 10 * 60 * 1000; // 10 دقايق
const RESEND_COOLDOWN_MS =   60 * 1000; // دقيقة بين كل طلب كود وتاني

function generateCode() {
  return String(crypto.randomInt(100000, 999999)); // كود من 6 أرقام
}

function hashCode(code, email) {
  return crypto.createHash("sha256").update(`${code}:${email}`).digest("hex");
}

export default async function handler(req, res) {
  if (req.method !== "POST") {
    return res.status(405).json({ error: "Method not allowed" });
  }

  const { email } = req.body ?? {};
  if (!email || typeof email !== "string") {
    return res.status(400).json({ error: "email is required" });
  }

  const normalizedEmail = email.trim().toLowerCase();

  try {
    const docRef = db.collection("passwordResets").doc(normalizedEmail);
    const existing = await docRef.get();

    // حماية بسيطة من الإسبام: ميسمحش بطلب كود جديد قبل ما تعدي دقيقة
    if (existing.exists) {
      const data = existing.data();
      if (data.createdAt && Date.now() - data.createdAt < RESEND_COOLDOWN_MS) {
        return res
          .status(429)
          .json({ error: "Wait a bit before requesting a new code." });
      }
    }

    // نتأكد إن الإيميل ده فعلاً مسجل، لكن من غير ما نفضح المعلومة دي
    // في الرد (عشان محدش يقدر يجرب إيميلات عشوائية يعرف مين مسجل).
    let userExists = true;
    try {
      await auth.getUserByEmail(normalizedEmail);
    } catch {
      userExists = false;
    }

    if (userExists) {
      const code = generateCode();
      await docRef.set({
        codeHash: hashCode(code, normalizedEmail),
        expiresAt: Date.now() + CODE_TTL_MS,
        attempts: 0,
        verified: false,
        createdAt: Date.now(),
      });
      await sendOtpEmail({ toEmail: normalizedEmail, code });
    }

    return res
      .status(200)
      .json({ message: "If this email is registered, the verification code will be sent to it."});
  } catch (err) {
    console.error("send-reset-code error:", err);
    return res.status(500).json({ error: "An error occurred, try again." });
  }
}
