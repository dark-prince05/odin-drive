import "dotenv/config";
import express from "express";
import expressSession from "express-session";
import { PrismaSessionStore } from "@quixo3/prisma-session-store";
import signupRouter from "./routes/signupRouter.js";
import { prisma } from "./lib/prisma.js";

const app = express();

app.use(
  expressSession({
    store: new PrismaSessionStore(prisma, {
      checkPeriod: 2 * 60 * 1000,
      dbRecordIdFunction: undefined,
      dbRecordIdIsSessionId: true
    }),
    secret: process.env.SECRET_KEY,
    resave: false,
    saveUninitialized: false,
    cookie: {
      maxAge: 1 * 24 * 60 *60 * 1000
    }
  }),
);

app.use(express.json());
app.use("/sign-up", signupRouter);

const PORT = 8000;
app.listen(PORT, () => {
  console.log(`App is listening on Port ${PORT}`);
});
