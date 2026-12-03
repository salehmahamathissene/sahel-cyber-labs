import "server-only";

import { drizzle } from "drizzle-orm/postgres-js";
import postgres from "postgres";
import * as schema from "./schema";

const connectionString = process.env.DATABASE_URL;

if (!connectionString) {
  throw new Error("DATABASE_URL is required to connect to the database.");
}

const globalForDatabase = globalThis as typeof globalThis & {
  sahelCyberLabsSql?: ReturnType<typeof postgres>;
};

const client =
  globalForDatabase.sahelCyberLabsSql ??
  postgres(connectionString, {
    max: process.env.NODE_ENV === "production" ? 5 : 1,
    prepare: false,
  });

if (process.env.NODE_ENV !== "production") {
  globalForDatabase.sahelCyberLabsSql = client;
}

export const db = drizzle({ client, schema });
