-- Keep published lesson metadata publicly readable.
-- Restrict full lesson content to authenticated users.

BEGIN;

-- Remove the broad table-level SELECT grants.
REVOKE SELECT ON TABLE public.lessons FROM anon, authenticated;

-- Visitors may browse published lesson metadata, but not lesson content.
GRANT SELECT (
  id,
  module_id,
  slug,
  title,
  description,
  estimated_minutes,
  display_order,
  publication_status,
  created_at,
  updated_at
)
ON TABLE public.lessons
TO anon;

-- Authenticated students may also read the full lesson content.
GRANT SELECT (
  id,
  module_id,
  slug,
  title,
  description,
  content,
  estimated_minutes,
  display_order,
  publication_status,
  created_at,
  updated_at
)
ON TABLE public.lessons
TO authenticated;

COMMIT;
