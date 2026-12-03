import { pgEnum } from "drizzle-orm/pg-core";

export const difficultyEnum = pgEnum("difficulty", [
  "beginner",
  "intermediate",
  "advanced",
]);

export const publicationStatusEnum = pgEnum("publication_status", [
  "draft",
  "review",
  "published",
  "archived",
]);

export const enrollmentStatusEnum = pgEnum("enrollment_status", [
  "active",
  "completed",
  "paused",
  "cancelled",
]);

export const progressStatusEnum = pgEnum("progress_status", [
  "in_progress",
  "completed",
]);
