import { sql } from "drizzle-orm";
import {
  check,
  pgTable,
  text,
  timestamp,
  uniqueIndex,
  uuid,
  varchar,
} from "drizzle-orm/pg-core";

import { authUsers } from "./external";

export const profiles = pgTable(
  "profiles",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    authUserId: uuid("auth_user_id")
      .unique()
      .references(() => authUsers.id, { onDelete: "set null" }),

    username: varchar("username", { length: 30 }).notNull(),
    displayName: varchar("display_name", { length: 80 }).notNull(),
    bio: text("bio"),
    countryCode: varchar("country_code", { length: 2 }),
    avatarPath: text("avatar_path"),

    deletedAt: timestamp("deleted_at", {
      withTimezone: true,
    }),

    createdAt: timestamp("created_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),

    updatedAt: timestamp("updated_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),
  },
  (table) => [
    uniqueIndex("profiles_username_uidx").on(table.username),

    check(
      "profiles_username_format_check",
      sql`${table.username} ~ '^[a-z0-9_]{3,30}$'`,
    ),

    check(
      "profiles_country_code_check",
      sql`${table.countryCode} IS NULL OR ${table.countryCode} ~ '^[A-Z]{2}$'`,
    ),

    check(
      "profiles_display_name_check",
      sql`length(trim(${table.displayName})) > 0`,
    ),
  ],
);
