/*
# Create cemetery map skeleton data

1. New Tables
- `cemetery_map_configs`
  - `slug`: stable map identifier.
  - `name`: cemetery name shown in the interface.
  - `district_label`: location label shown to staff.
  - `image_url`: background image or later uploaded satellite image path.
  - `maps_query`: search text used for the external maps button.
  - `center_latitude`, `center_longitude`: optional future map center coordinates.
  - `created_at`, `updated_at`: record timestamps.
- `cemetery_map_graves`
  - `map_slug`: related cemetery map.
  - `ada`, `pafta`, `grave_no`: location identifiers shown after a click.
  - `occupant_name`: optional person name for searching a grave.
  - `status`: available, occupied, reserved, or unknown.
  - `position_x`, `position_y`: normalized coordinates on the temporary image skeleton.
  - `latitude`, `longitude`: optional real-world coordinates for later satellite navigation.
  - `notes`: optional administrative note.
  - `created_at`, `updated_at`: record timestamps.

2. Seed Data
- Adds one temporary map for Batman İli Merkez Çamlıca Mahallesi Asri Mezarlık.
- Adds representative cadastral areas and grave points based on the supplied parcel image. These are placeholders until the official cemetery data is provided.

3. Security
- Enables row level security on both tables.
- Grants CRUD access to `anon` and `authenticated` because the current application has no sign-in screen and uses one shared municipal workspace.
- Adds four separate CRUD policies per table.

4. Important Notes
- The temporary image positions are normalized values and can later be replaced by official coordinates or GeoJSON/KML data.
- No existing tables or user records are modified.
*/

CREATE TABLE IF NOT EXISTS public.cemetery_map_configs (
  slug text PRIMARY KEY,
  name text NOT NULL,
  district_label text NOT NULL DEFAULT '',
  image_url text NOT NULL DEFAULT '',
  maps_query text NOT NULL DEFAULT '',
  center_latitude double precision,
  center_longitude double precision,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.cemetery_map_graves (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  map_slug text NOT NULL REFERENCES public.cemetery_map_configs(slug) ON UPDATE CASCADE ON DELETE CASCADE,
  ada text NOT NULL DEFAULT '',
  pafta text NOT NULL DEFAULT '',
  grave_no text NOT NULL DEFAULT '',
  occupant_name text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'unknown' CHECK (status IN ('available', 'occupied', 'reserved', 'unknown')),
  position_x numeric(6,3) NOT NULL CHECK (position_x >= 0 AND position_x <= 100),
  position_y numeric(6,3) NOT NULL CHECK (position_y >= 0 AND position_y <= 100),
  latitude double precision,
  longitude double precision,
  notes text NOT NULL DEFAULT '',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS cemetery_map_graves_map_slug_idx ON public.cemetery_map_graves (map_slug);
CREATE INDEX IF NOT EXISTS cemetery_map_graves_ada_idx ON public.cemetery_map_graves (map_slug, ada);

ALTER TABLE public.cemetery_map_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cemetery_map_graves ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON public.cemetery_map_configs TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.cemetery_map_graves TO anon, authenticated;

DROP POLICY IF EXISTS "Shared map configs can be read" ON public.cemetery_map_configs;
CREATE POLICY "Shared map configs can be read" ON public.cemetery_map_configs FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Shared map configs can be created" ON public.cemetery_map_configs;
CREATE POLICY "Shared map configs can be created" ON public.cemetery_map_configs FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Shared map configs can be updated" ON public.cemetery_map_configs;
CREATE POLICY "Shared map configs can be updated" ON public.cemetery_map_configs FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Shared map configs can be deleted" ON public.cemetery_map_configs;
CREATE POLICY "Shared map configs can be deleted" ON public.cemetery_map_configs FOR DELETE TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Shared map graves can be read" ON public.cemetery_map_graves;
CREATE POLICY "Shared map graves can be read" ON public.cemetery_map_graves FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Shared map graves can be created" ON public.cemetery_map_graves;
CREATE POLICY "Shared map graves can be created" ON public.cemetery_map_graves FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Shared map graves can be updated" ON public.cemetery_map_graves;
CREATE POLICY "Shared map graves can be updated" ON public.cemetery_map_graves FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Shared map graves can be deleted" ON public.cemetery_map_graves;
CREATE POLICY "Shared map graves can be deleted" ON public.cemetery_map_graves FOR DELETE TO anon, authenticated USING (true);

INSERT INTO public.cemetery_map_configs (slug, name, district_label, image_url, maps_query)
VALUES (
  'camlica-asri',
  'Asri Mezarlık',
  'Batman İli Merkez · Çamlıca Mahallesi',
  '/assets/aistudio/2.png',
  'Batman İli Merkez Çamlıca Mahallesi Asri Mezarlık'
)
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  district_label = EXCLUDED.district_label,
  image_url = EXCLUDED.image_url,
  maps_query = EXCLUDED.maps_query,
  updated_at = now();

INSERT INTO public.cemetery_map_graves (map_slug, ada, pafta, grave_no, occupant_name, status, position_x, position_y, notes)
SELECT * FROM (VALUES
  ('camlica-asri', '6655/18', 'ÇAM-01', 'G-01', 'Hüseyin Demir', 'occupied', 55.0, 23.0, 'Örnek kayıt'),
  ('camlica-asri', '6655/18', 'ÇAM-01', 'G-02', 'Ayşe Yıldız', 'occupied', 62.0, 24.5, 'Örnek kayıt'),
  ('camlica-asri', '6655/17', 'ÇAM-02', 'G-01', 'Mehmet Kaya', 'occupied', 76.0, 26.0, 'Örnek kayıt'),
  ('camlica-asri', '6655/19', 'ÇAM-03', 'G-01', '', 'available', 65.0, 34.0, 'Örnek boş yer'),
  ('camlica-asri', '6655/21', 'ÇAM-04', 'G-01', 'Fatma Çelik', 'occupied', 34.0, 29.0, 'Örnek kayıt'),
  ('camlica-asri', '6655/22', 'ÇAM-05', 'G-01', '', 'reserved', 47.0, 42.0, 'Örnek rezerve yer'),
  ('camlica-asri', '6656/2', 'ÇAM-06', 'G-01', 'Mustafa Arslan', 'occupied', 22.0, 55.0, 'Örnek kayıt'),
  ('camlica-asri', '6656/3', 'ÇAM-07', 'G-01', '', 'available', 30.0, 68.0, 'Örnek boş yer'),
  ('camlica-asri', '6101/1', 'ÇAM-08', 'G-01', 'Zeynep Özdemir', 'occupied', 55.0, 62.0, 'Örnek kayıt'),
  ('camlica-asri', '6101/1', 'ÇAM-08', 'G-02', '', 'available', 64.0, 70.0, 'Örnek boş yer')
) AS seed(map_slug, ada, pafta, grave_no, occupant_name, status, position_x, position_y, notes)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cemetery_map_graves existing
  WHERE existing.map_slug = seed.map_slug
    AND existing.ada = seed.ada
    AND existing.pafta = seed.pafta
    AND existing.grave_no = seed.grave_no
);
