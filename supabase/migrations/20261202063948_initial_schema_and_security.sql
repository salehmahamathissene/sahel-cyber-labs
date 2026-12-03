CREATE TYPE "public"."difficulty" AS ENUM('beginner', 'intermediate', 'advanced');--> statement-breakpoint
CREATE TYPE "public"."enrollment_status" AS ENUM('active', 'completed', 'paused', 'cancelled');--> statement-breakpoint
CREATE TYPE "public"."progress_status" AS ENUM('in_progress', 'completed');--> statement-breakpoint
CREATE TYPE "public"."publication_status" AS ENUM('draft', 'review', 'published', 'archived');--> statement-breakpoint
CREATE TABLE "profiles" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"auth_user_id" uuid,
	"username" varchar(30) NOT NULL,
	"display_name" varchar(80) NOT NULL,
	"bio" text,
	"country_code" varchar(2),
	"avatar_path" text,
	"deleted_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "profiles_auth_user_id_unique" UNIQUE("auth_user_id"),
	CONSTRAINT "profiles_username_format_check" CHECK ("profiles"."username" ~ '^[a-z0-9_]{3,30}$'),
	CONSTRAINT "profiles_country_code_check" CHECK ("profiles"."country_code" IS NULL OR "profiles"."country_code" ~ '^[A-Z]{2}$'),
	CONSTRAINT "profiles_display_name_check" CHECK (length(trim("profiles"."display_name")) > 0)
);
--> statement-breakpoint
CREATE TABLE "courses" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"learning_path_id" uuid NOT NULL,
	"slug" varchar(100) NOT NULL,
	"title" varchar(160) NOT NULL,
	"description" text,
	"display_order" integer NOT NULL,
	"publication_status" "publication_status" DEFAULT 'draft' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "courses_display_order_check" CHECK ("courses"."display_order" > 0),
	CONSTRAINT "courses_slug_check" CHECK ("courses"."slug" ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);
--> statement-breakpoint
CREATE TABLE "enrollments" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"profile_id" uuid NOT NULL,
	"learning_path_id" uuid NOT NULL,
	"status" "enrollment_status" DEFAULT 'active' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"completed_at" timestamp with time zone,
	CONSTRAINT "enrollments_completion_check" CHECK (("enrollments"."status" = 'completed' AND "enrollments"."completed_at" IS NOT NULL) OR ("enrollments"."status" <> 'completed' AND "enrollments"."completed_at" IS NULL))
);
--> statement-breakpoint
CREATE TABLE "learning_objectives" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"module_id" uuid NOT NULL,
	"description" text NOT NULL,
	"display_order" integer NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "learning_objectives_display_order_check" CHECK ("learning_objectives"."display_order" > 0),
	CONSTRAINT "learning_objectives_description_check" CHECK (length(trim("learning_objectives"."description")) > 0)
);
--> statement-breakpoint
CREATE TABLE "learning_paths" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"slug" varchar(100) NOT NULL,
	"title" varchar(160) NOT NULL,
	"description" text,
	"difficulty" "difficulty" NOT NULL,
	"publication_status" "publication_status" DEFAULT 'draft' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "learning_paths_slug_unique" UNIQUE("slug"),
	CONSTRAINT "learning_paths_slug_check" CHECK ("learning_paths"."slug" ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);
--> statement-breakpoint
CREATE TABLE "lesson_progress" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"profile_id" uuid NOT NULL,
	"lesson_id" uuid NOT NULL,
	"status" "progress_status" DEFAULT 'in_progress' NOT NULL,
	"started_at" timestamp with time zone DEFAULT now() NOT NULL,
	"completed_at" timestamp with time zone,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "lesson_progress_completion_check" CHECK (("lesson_progress"."status" = 'completed' AND "lesson_progress"."completed_at" IS NOT NULL) OR ("lesson_progress"."status" = 'in_progress' AND "lesson_progress"."completed_at" IS NULL))
);
--> statement-breakpoint
CREATE TABLE "lessons" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"module_id" uuid NOT NULL,
	"slug" varchar(100) NOT NULL,
	"title" varchar(160) NOT NULL,
	"description" text,
	"content" text NOT NULL,
	"estimated_minutes" integer,
	"display_order" integer NOT NULL,
	"publication_status" "publication_status" DEFAULT 'draft' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "lessons_display_order_check" CHECK ("lessons"."display_order" > 0),
	CONSTRAINT "lessons_estimated_minutes_check" CHECK ("lessons"."estimated_minutes" IS NULL OR "lessons"."estimated_minutes" > 0),
	CONSTRAINT "lessons_slug_check" CHECK ("lessons"."slug" ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);
--> statement-breakpoint
CREATE TABLE "modules" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"course_id" uuid NOT NULL,
	"slug" varchar(100) NOT NULL,
	"title" varchar(160) NOT NULL,
	"description" text,
	"display_order" integer NOT NULL,
	"publication_status" "publication_status" DEFAULT 'draft' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "modules_display_order_check" CHECK ("modules"."display_order" > 0),
	CONSTRAINT "modules_slug_check" CHECK ("modules"."slug" ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);
--> statement-breakpoint
ALTER TABLE "profiles" ADD CONSTRAINT "profiles_auth_user_id_users_id_fk" FOREIGN KEY ("auth_user_id") REFERENCES "auth"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "courses" ADD CONSTRAINT "courses_learning_path_id_learning_paths_id_fk" FOREIGN KEY ("learning_path_id") REFERENCES "public"."learning_paths"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enrollments" ADD CONSTRAINT "enrollments_profile_id_profiles_id_fk" FOREIGN KEY ("profile_id") REFERENCES "public"."profiles"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enrollments" ADD CONSTRAINT "enrollments_learning_path_id_learning_paths_id_fk" FOREIGN KEY ("learning_path_id") REFERENCES "public"."learning_paths"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "learning_objectives" ADD CONSTRAINT "learning_objectives_module_id_modules_id_fk" FOREIGN KEY ("module_id") REFERENCES "public"."modules"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "lesson_progress" ADD CONSTRAINT "lesson_progress_profile_id_profiles_id_fk" FOREIGN KEY ("profile_id") REFERENCES "public"."profiles"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "lesson_progress" ADD CONSTRAINT "lesson_progress_lesson_id_lessons_id_fk" FOREIGN KEY ("lesson_id") REFERENCES "public"."lessons"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "lessons" ADD CONSTRAINT "lessons_module_id_modules_id_fk" FOREIGN KEY ("module_id") REFERENCES "public"."modules"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "modules" ADD CONSTRAINT "modules_course_id_courses_id_fk" FOREIGN KEY ("course_id") REFERENCES "public"."courses"("id") ON DELETE restrict ON UPDATE no action;--> statement-breakpoint
CREATE UNIQUE INDEX "profiles_username_uidx" ON "profiles" USING btree ("username");--> statement-breakpoint
CREATE UNIQUE INDEX "courses_path_order_uidx" ON "courses" USING btree ("learning_path_id","display_order");--> statement-breakpoint
CREATE UNIQUE INDEX "courses_path_slug_uidx" ON "courses" USING btree ("learning_path_id","slug");--> statement-breakpoint
CREATE UNIQUE INDEX "enrollments_profile_path_uidx" ON "enrollments" USING btree ("profile_id","learning_path_id");--> statement-breakpoint
CREATE INDEX "enrollments_learning_path_id_idx" ON "enrollments" USING btree ("learning_path_id");--> statement-breakpoint
CREATE UNIQUE INDEX "learning_objectives_module_order_uidx" ON "learning_objectives" USING btree ("module_id","display_order");--> statement-breakpoint
CREATE INDEX "learning_paths_publication_status_idx" ON "learning_paths" USING btree ("publication_status");--> statement-breakpoint
CREATE UNIQUE INDEX "lesson_progress_profile_lesson_uidx" ON "lesson_progress" USING btree ("profile_id","lesson_id");--> statement-breakpoint
CREATE INDEX "lesson_progress_lesson_id_idx" ON "lesson_progress" USING btree ("lesson_id");--> statement-breakpoint
CREATE UNIQUE INDEX "lessons_module_slug_uidx" ON "lessons" USING btree ("module_id","slug");--> statement-breakpoint
CREATE UNIQUE INDEX "lessons_module_order_uidx" ON "lessons" USING btree ("module_id","display_order");--> statement-breakpoint
CREATE UNIQUE INDEX "modules_course_slug_uidx" ON "modules" USING btree ("course_id","slug");--> statement-breakpoint
CREATE UNIQUE INDEX "modules_course_order_uidx" ON "modules" USING btree ("course_id","display_order");
-- SAHEL_CYBER_LABS_SECURITY_START

-- 1. Remove broad default privileges for future objects created by postgres.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
REVOKE ALL ON TABLES FROM anon, authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
REVOKE ALL ON SEQUENCES FROM anon, authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC, anon, authenticated;

-- 2. Remove implicit access to application tables.
REVOKE ALL ON TABLE
public.profiles,
public.learning_paths,
public.courses,
public.modules,
public.lessons,
public.enrollments,
public.lesson_progress,
public.learning_objectives
FROM PUBLIC, anon, authenticated, service_role;

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;

GRANT USAGE ON TYPE
public.difficulty,
public.publication_status,
public.enrollment_status,
public.progress_status
TO anon, authenticated, service_role;

-- Published learning content is readable through the API.
GRANT SELECT ON
public.learning_paths,
public.courses,
public.modules,
public.lessons,
public.learning_objectives
TO anon, authenticated;

-- Student-owned data: narrowly scoped table access.
GRANT SELECT ON public.profiles TO authenticated;

GRANT INSERT (
  auth_user_id,
  username,
  display_name,
  bio,
  country_code,
  avatar_path
) ON public.profiles TO authenticated;

GRANT UPDATE (
  username,
  display_name,
  bio,
  country_code,
  avatar_path
) ON public.profiles TO authenticated;
GRANT SELECT ON public.enrollments TO authenticated;

GRANT INSERT (
  profile_id,
  learning_path_id
) ON public.enrollments TO authenticated;
GRANT SELECT ON public.lesson_progress TO authenticated;

GRANT INSERT (
  profile_id,
  lesson_id
) ON public.lesson_progress TO authenticated;
GRANT UPDATE (status, completed_at) ON public.lesson_progress TO authenticated;

-- Trusted server operations only. Never expose the service-role key to a browser.
GRANT ALL ON
public.profiles,
public.learning_paths,
public.courses,
public.modules,
public.lessons,
public.enrollments,
public.lesson_progress,
public.learning_objectives
TO service_role;

-- 3. Enable row-level security on every application table.
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_paths ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.modules ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.enrollments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_objectives ENABLE ROW LEVEL SECURITY;

-- 4. Publicly readable content must be published at every level.
CREATE POLICY learning_paths_read_published
ON public.learning_paths
FOR SELECT TO anon, authenticated
USING (publication_status = 'published');

CREATE POLICY courses_read_published
ON public.courses
FOR SELECT TO anon, authenticated
USING (
publication_status = 'published'
AND EXISTS (
SELECT 1
FROM public.learning_paths AS lp
WHERE lp.id = courses.learning_path_id
AND lp.publication_status = 'published'
)
);

CREATE POLICY modules_read_published
ON public.modules
FOR SELECT TO anon, authenticated
USING (
publication_status = 'published'
AND EXISTS (
SELECT 1
FROM public.courses AS c
JOIN public.learning_paths AS lp
ON lp.id = c.learning_path_id
WHERE c.id = modules.course_id
AND c.publication_status = 'published'
AND lp.publication_status = 'published'
)
);

CREATE POLICY lessons_read_published
ON public.lessons
FOR SELECT TO anon, authenticated
USING (
publication_status = 'published'
AND EXISTS (
SELECT 1
FROM public.modules AS m
JOIN public.courses AS c
ON c.id = m.course_id
JOIN public.learning_paths AS lp
ON lp.id = c.learning_path_id
WHERE m.id = lessons.module_id
AND m.publication_status = 'published'
AND c.publication_status = 'published'
AND lp.publication_status = 'published'
)
);

CREATE POLICY learning_objectives_read_published
ON public.learning_objectives
FOR SELECT TO anon, authenticated
USING (
EXISTS (
SELECT 1
FROM public.modules AS m
JOIN public.courses AS c
ON c.id = m.course_id
JOIN public.learning_paths AS lp
ON lp.id = c.learning_path_id
WHERE m.id = learning_objectives.module_id
AND m.publication_status = 'published'
AND c.publication_status = 'published'
AND lp.publication_status = 'published'
)
);

-- 5. A student can access only their own active profile.
CREATE POLICY profiles_read_own
ON public.profiles
FOR SELECT TO authenticated
USING (
auth_user_id = (SELECT auth.uid())
AND deleted_at IS NULL
);

CREATE POLICY profiles_insert_own
ON public.profiles
FOR INSERT TO authenticated
WITH CHECK (
auth_user_id = (SELECT auth.uid())
AND deleted_at IS NULL
);

CREATE POLICY profiles_update_own
ON public.profiles
FOR UPDATE TO authenticated
USING (
auth_user_id = (SELECT auth.uid())
AND deleted_at IS NULL
)
WITH CHECK (
auth_user_id = (SELECT auth.uid())
AND deleted_at IS NULL
);

-- Students can read and create their own enrollments.
CREATE POLICY enrollments_read_own
ON public.enrollments
FOR SELECT TO authenticated
USING (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = enrollments.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
);

CREATE POLICY enrollments_insert_own
ON public.enrollments
FOR INSERT TO authenticated
WITH CHECK (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = enrollments.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
AND EXISTS (
SELECT 1
FROM public.learning_paths AS lp
WHERE lp.id = enrollments.learning_path_id
AND lp.publication_status = 'published'
)
);

-- Students can read their own progress and update progress for published lessons.
CREATE POLICY lesson_progress_read_own
ON public.lesson_progress
FOR SELECT TO authenticated
USING (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = lesson_progress.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
);

CREATE POLICY lesson_progress_insert_own
ON public.lesson_progress
FOR INSERT TO authenticated
WITH CHECK (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = lesson_progress.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
AND EXISTS (
SELECT 1
FROM public.lessons AS l
JOIN public.modules AS m ON m.id = l.module_id
JOIN public.courses AS c ON c.id = m.course_id
JOIN public.learning_paths AS lp ON lp.id = c.learning_path_id
WHERE l.id = lesson_progress.lesson_id
AND l.publication_status = 'published'
AND m.publication_status = 'published'
AND c.publication_status = 'published'
AND lp.publication_status = 'published'
)
);

CREATE POLICY lesson_progress_update_own
ON public.lesson_progress
FOR UPDATE TO authenticated
USING (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = lesson_progress.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
)
WITH CHECK (
EXISTS (
SELECT 1
FROM public.profiles AS p
WHERE p.id = lesson_progress.profile_id
AND p.auth_user_id = (SELECT auth.uid())
AND p.deleted_at IS NULL
)
AND EXISTS (
SELECT 1
FROM public.lessons AS l
JOIN public.modules AS m ON m.id = l.module_id
JOIN public.courses AS c ON c.id = m.course_id
JOIN public.learning_paths AS lp ON lp.id = c.learning_path_id
WHERE l.id = lesson_progress.lesson_id
AND l.publication_status = 'published'
AND m.publication_status = 'published'
AND c.publication_status = 'published'
AND lp.publication_status = 'published'
)
);

-- 6. Maintain updated_at on tables that have that column.
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
NEW.updated_at := now();
RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION public.set_updated_at() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.set_updated_at() TO service_role;

CREATE TRIGGER profiles_set_updated_at
BEFORE UPDATE ON public.profiles
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER learning_paths_set_updated_at
BEFORE UPDATE ON public.learning_paths
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER courses_set_updated_at
BEFORE UPDATE ON public.courses
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER modules_set_updated_at
BEFORE UPDATE ON public.modules
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER lessons_set_updated_at
BEFORE UPDATE ON public.lessons
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER lesson_progress_set_updated_at
BEFORE UPDATE ON public.lesson_progress
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- 7. Mark a profile for deletion and return its Auth user ID.
-- The caller must then delete that user through Supabase Auth Admin.
-- Keeping auth_user_id until Auth deletion succeeds makes retries possible.
CREATE OR REPLACE FUNCTION public.mark_profile_for_deletion(p_profile_id uuid)
RETURNS uuid
LANGUAGE plpgsql
AS $$
DECLARE
v_auth_user_id uuid;
BEGIN
SELECT p.auth_user_id
INTO v_auth_user_id
FROM public.profiles AS p
WHERE p.id = p_profile_id
FOR UPDATE;

IF NOT FOUND THEN
RAISE EXCEPTION 'Profile not found';
END IF;

UPDATE public.profiles
SET
username = 'deleted_' || left(replace(id::text, '-', ''), 22),
display_name = 'Deleted user',
bio = NULL,
country_code = NULL,
avatar_path = NULL,
deleted_at = COALESCE(deleted_at, now())
WHERE id = p_profile_id
AND deleted_at IS NULL;

RETURN v_auth_user_id;
END;
$$;

REVOKE ALL ON FUNCTION public.mark_profile_for_deletion(uuid)
FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.mark_profile_for_deletion(uuid)
TO service_role;

-- SAHEL_CYBER_LABS_SECURITY_END
