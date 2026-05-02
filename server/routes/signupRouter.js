import express from "express";
import bcrypt from "bcryptjs";
import { prisma } from "../lib/prisma.js";

const router = express.Router();

router.post("/", async (req, res) => {
  try {
    const { userName, firstName, lastName, password } = req.body;
    if (!userName?.trim() || !password?.trim()) {
      return res
        .status(400)
        .json({ message: "Username and password fields required" });
    }

    const encryptPassword = await bcrypt.hash(password, 10);
    const fullName = `${firstName || ""} ${lastName || ""}`.trim();

    const user = await prisma.userDetails.create({
      data: {
        userName: userName,
        fullName: fullName,
        password: encryptPassword,
        nodes: {
          create: {
            name: "/",
            type: "FOLDER",
          },
        },
      },
      include: {
        nodes: true,
      },
    });
    return res.status(201).json({ message: "User created successfully" });
  } catch (e) {
    console.log("Error creating user", e);
    return res.status(500).json({ message: "Error creating user", error: e });
  }
});

export default router;
