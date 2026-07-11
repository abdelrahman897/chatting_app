import crypto from "crypto";

import { db } from "../lib/firebaseAdmin.js";

const RESET_TOKEN_TTL_MS = 20 * 60 * 1000; // 20 دقايق
const MAX_ATTEMPTS = 5;

function hashCode(code, email) {
  return crypto.createHash("sha256").update(`${code}:${email}`).digest("hex");
}

export default async function handler(req, res) {
  if (req.method !== "POST") {
    return res.status(405).json({ error: "Method not allowed" });
  }

  const { email, code } = req.body ?? {};
  if (!email || !code) {
    return res.status(400).json({ error: "Email and code are required." });
  }

  const normalizedEmail = email.trim().toLowerCase();

  try {
    const docRef = db.collection("passwordResets").doc(normalizedEmail);
    const snap = await docRef.get();

    if (!snap.exists) {
      return res.status(400).json({ error: "The code is invalid or expired."});
    }

    const data = snap.data();

    if (Date.now() > data.expiresAt) {
      await docRef.delete();
      return res.status(400).json({ error: "The code has expired, request a new code." });
    }

    if (data.attempts >= MAX_ATTEMPTS) {
      await docRef.delete();
      return res
        .status(429)
        .json({ error: "Too many incorrect attempts, request a new code." });
    }

    if (data.codeHash !== hashCode(code, normalizedEmail)) {
      await docRef.update({ attempts: data.attempts + 1 });
      return res.status(400).json({ error: "The code is incorrect." });
    }

    // الكود صح: نولّد resetToken قصير العمر يثبت إن اليوزر أكد ملكيته
    // للإيميل، ونمنع أي حد يقفز مباشرة لـ reset-password من غيره.
    const resetToken = crypto.randomBytes(32).toString("hex");
    await docRef.update({
      verified: true,
      attempts: 0,
      resetToken,
      resetTokenExpiresAt: Date.now() + RESET_TOKEN_TTL_MS,
    });

    return res.status(200).json({ resetToken });
  } catch (err) {
    console.error("confirm-reset-code error:", err);
    return res.status(500).json({ error: "An error occurred, try again." });
  }
}
