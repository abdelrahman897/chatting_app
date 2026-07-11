import { auth, db } from "../lib/firebaseAdmin.js";

export default async function handler(req, res) {
  if (req.method !== "POST") {
    return res.status(405).json({ error: "Method not allowed" });
  }

  const { email, resetToken, newPassword } = req.body ?? {};
  if (!email || !resetToken || !newPassword) {
    return res
      .status(400)
      .json({ error: "email, resetToken, and newPassword are required." });
  }
  if (newPassword.length < 8) {
    return res
      .status(400)
      .json({ error: "The password must be at least 8 characters/numbers long." });
  }

  const normalizedEmail = email.trim().toLowerCase();

  try {
    const docRef = db.collection("passwordResets").doc(normalizedEmail);
    const snap = await docRef.get();

    if (!snap.exists) {
      return res.status(400).json({ error: "The session is invalid, start over." });
    }

    const data = snap.data();

    if (!data.verified || data.resetToken !== resetToken) {
      return res.status(400).json({ error: "The session is invalid, start over." });
    }

    if (Date.now() > data.resetTokenExpiresAt) {
      await docRef.delete();
      return res
        .status(400)
        .json({ error: "The session has expired, please confirm the code again." });
    }

    const user = await auth.getUserByEmail(normalizedEmail);
    await auth.updateUser(user.uid, { password: newPassword });

    // بعد نجاح التحديث، نمسح الـ doc كامل عشان الـ resetToken
    // ميتستخدمش تاني (one-time use).
    await docRef.delete();

    return res.status(200).json({ message: "The password has been updated successfully." });
  } catch (err) {
    console.error("reset-password error:", err);
    return res.status(500).json({ error: "An issue occurred, try again." });
  }
}
