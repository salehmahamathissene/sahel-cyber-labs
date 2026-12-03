import { sql } from "drizzle-orm";
import {
  check,
  index,
  integer,
  pgTable,
  text,
  timestamp,
  uniqueIndex,
  uuid,
  varchar,
} from "drizzle-orm/pg-core";

import {
  difficultyEnum,
  enrollmentStatusEnum,
  progressStatusEnum,
  publicationStatusEnum,
} from "./enums";

import { profiles } from "./profiles";

export const learningPaths = pgTable(
  "learning_paths",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    slug: varchar("slug", { length: 100 }).notNull().unique(),
    title: varchar("title", { length: 160 }).notNull(),
    description: text("description"),

    difficulty: difficultyEnum("difficulty").notNull(),

    publicationStatus: publicationStatusEnum("publication_status")
      .notNull()
      .default("draft"),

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
    index("learning_paths_publication_status_idx").on(
      table.publicationStatus,
    ),
    check(
      "learning_paths_slug_check",
      sql`${table.slug} ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`,
    ),
  ],
);

export const courses = pgTable(
  "courses",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    learningPathId: uuid("learning_path_id")
      .notNull()
      .references(() => learningPaths.id, { onDelete: "restrict" }),

    slug: varchar("slug", { length: 100 }).notNull(),
    title: varchar("title", { length: 160 }).notNull(),
    description: text("description"),

    displayOrder: integer("display_order").notNull(),

    publicationStatus: publicationStatusEnum("publication_status")
      .notNull()
      .default("draft"),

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
    uniqueIndex("courses_path_order_uidx").on(
      table.learningPathId,
      table.displayOrder,
    ),
    uniqueIndex("courses_path_slug_uidx").on(
      table.learningPathId,
      table.slug,
    ),
    check("courses_display_order_check", sql`${table.displayOrder} > 0`),
    check(
      "courses_slug_check",
      sql`${table.slug} ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`,
    ),
  ],
);

export const modules = pgTable(
  "modules",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    courseId: uuid("course_id")
      .notNull()
      .references(() => courses.id, { onDelete: "restrict" }),

    slug: varchar("slug", { length: 100 }).notNull(),
    title: varchar("title", { length: 160 }).notNull(),
    description: text("description"),

    displayOrder: integer("display_order").notNull(),

    publicationStatus: publicationStatusEnum("publication_status")
      .notNull()
      .default("draft"),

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
    uniqueIndex("modules_course_slug_uidx").on(
      table.courseId,
      table.slug,
    ),
    uniqueIndex("modules_course_order_uidx").on(
      table.courseId,
      table.displayOrder,
    ),
    check("modules_display_order_check", sql`${table.displayOrder} > 0`),
    check(
      "modules_slug_check",
      sql`${table.slug} ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`,
    ),
  ],
);

export const lessons = pgTable(
  "lessons",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    moduleId: uuid("module_id")
      .notNull()
      .references(() => modules.id, { onDelete: "restrict" }),

    slug: varchar("slug", { length: 100 }).notNull(),
    title: varchar("title", { length: 160 }).notNull(),
    description: text("description"),

    // MDX content is stored as source text.
    content: text("content").notNull(),

    estimatedMinutes: integer("estimated_minutes"),
    displayOrder: integer("display_order").notNull(),

    publicationStatus: publicationStatusEnum("publication_status")
      .notNull()
      .default("draft"),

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
    uniqueIndex("lessons_module_slug_uidx").on(
      table.moduleId,
      table.slug,
    ),
    uniqueIndex("lessons_module_order_uidx").on(
      table.moduleId,
      table.displayOrder,
    ),
    check("lessons_display_order_check", sql`${table.displayOrder} > 0`),
    check(
      "lessons_estimated_minutes_check",
      sql`${table.estimatedMinutes} IS NULL OR ${table.estimatedMinutes} > 0`,
    ),
    check(
      "lessons_slug_check",
      sql`${table.slug} ~ '^[a-z0-9]+(-[a-z0-9]+)*$'`,
    ),
  ],
);

export const enrollments = pgTable(
  "enrollments",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    profileId: uuid("profile_id")
      .notNull()
      .references(() => profiles.id, { onDelete: "restrict" }),

    learningPathId: uuid("learning_path_id")
      .notNull()
      .references(() => learningPaths.id, { onDelete: "restrict" }),

    status: enrollmentStatusEnum("status")
      .notNull()
      .default("active"),

    createdAt: timestamp("created_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),

    completedAt: timestamp("completed_at", {
      withTimezone: true,
    }),
  },
  (table) => [
    uniqueIndex("enrollments_profile_path_uidx").on(
      table.profileId,
      table.learningPathId,
    ),
    index("enrollments_learning_path_id_idx").on(table.learningPathId),
    check(
      "enrollments_completion_check",
      sql`(${table.status} = 'completed' AND ${table.completedAt} IS NOT NULL) OR (${table.status} <> 'completed' AND ${table.completedAt} IS NULL)`,
    ),
  ],
);

export const lessonProgress = pgTable(
  "lesson_progress",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    profileId: uuid("profile_id")
      .notNull()
      .references(() => profiles.id, { onDelete: "restrict" }),

    lessonId: uuid("lesson_id")
      .notNull()
      .references(() => lessons.id, { onDelete: "restrict" }),

    status: progressStatusEnum("status")
      .notNull()
      .default("in_progress"),

    startedAt: timestamp("started_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),

    completedAt: timestamp("completed_at", {
      withTimezone: true,
    }),

    updatedAt: timestamp("updated_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),
  },
  (table) => [
    uniqueIndex("lesson_progress_profile_lesson_uidx").on(
      table.profileId,
      table.lessonId,
    ),
    index("lesson_progress_lesson_id_idx").on(table.lessonId),
    check(
      "lesson_progress_completion_check",
      sql`(${table.status} = 'completed' AND ${table.completedAt} IS NOT NULL) OR (${table.status} = 'in_progress' AND ${table.completedAt} IS NULL)`,
    ),
  ],
);

export const learningObjectives = pgTable(
  "learning_objectives",
  {
    id: uuid("id").primaryKey().defaultRandom(),

    moduleId: uuid("module_id")
      .notNull()
      .references(() => modules.id, { onDelete: "restrict" }),

    description: text("description").notNull(),

    displayOrder: integer("display_order").notNull(),

    createdAt: timestamp("created_at", {
      withTimezone: true,
    })
      .notNull()
      .defaultNow(),
  },
  (table) => [
    uniqueIndex("learning_objectives_module_order_uidx").on(
      table.moduleId,
      table.displayOrder,
    ),
    check(
      "learning_objectives_display_order_check",
      sql`${table.displayOrder} > 0`,
    ),
    check(
      "learning_objectives_description_check",
      sql`length(trim(${table.description})) > 0`,
    ),
  ],
);
