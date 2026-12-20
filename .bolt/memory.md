# Project memory

## Product intent & audience

- **Batman Belediyesi – Mezarlıklar Müdürlüğü Defin Kayıt & Taşıt Görev Emir Sistemi**: burial registration plus vehicle/transport task order system.
- Audience: municipality cemetery administration staff; burial records and printing task orders (görev emri) & permission documents (izin belgesi).
- Source of truth: user's own design draft (originally at steady-record-keeper.vercel.app); code now lives in this Bolt project.

## Brand personality & voice

- Turkish-language interface; official municipal/administrative tone.
- Modern, polished corporate aesthetic expected on public-facing hero visuals.

## Visual design & UX direction

- Layout: fixed left column ("Evrak & İşlemler") plus horizontally scrollable record tables.
- Sidebar: single fixed "Ayarlar" button at bottom; "Müdür Ayarları" reachable only via Ayarlar tab; no redundant müdür shortcuts (sidebar, top tabs, or mobile top bar).
- User favors a single consolidated settings path; avoid scattering settings shortcuts.
- Print is core: dedicated print windows/styles for görev emri and izin belgesi.
- Hero image treatment (latest preference): image must stay clearly visible — only minimal softening, no heavy blur. Cover area height kept short/wide (horizontal emphasis) on both mobile and desktop; user rejected a too-tall earlier version. Gradient overlay and slow "breathing" animation retained but very subtle; disabled via prefers-reduced-motion. General rule: user prefers the hero image prominent over stylistic effects.
- Original draft: single HTML file with Tailwind CSS and Lucide icons; now a Vite project in this workspace.

## Decisions, constraints & rationale

- Draft ported into this project as a Vite app; build confirmed working.
- Records live client-side (per-browser memory); not shared between machines.
- Excel export added: driver list (ad soyad) and vehicle list (plaka, araç tipi/modeli) from sidebar sections; encoded for correct Turkish characters in Excel.
- Müdür Ayarları consolidation completed; app runs fine.
- **Planned major feature (user request, not yet built):** separate "Mezarlık Haritası" tab with satellite-based interactive map (zoom/pan). User will upload cemetery area imagery later; format TBD. Requirements: adas drawn on the map, each showing grave count and numbers; clicking a grave shows ada, pafta, numara in a side panel; one-click jump to external maps (e.g. Google Maps satellite) at the grave's coordinates. Data may come as GeoJSON/KML/coordinates or manual marking; ideally stored in a database for cross-device access.
- Interim approach agreed: build a representative/example cemetery layout skeleton now; real imagery and ada data applied later when provided. User has not yet confirmed skeleton-first vs. waiting for data.

## Open questions & assumptions

- Unresolved: persistent shared database (burial records, drivers, vehicles, cemetery info, and future map data) — user has not decided; confirm approach.
- Map feature: exact upload format for satellite imagery and ada/grave data unknown; whether to start with example skeleton immediately or wait — awaiting user choice.
- Confirm full scope of other planned improvements (new screens, visual refinements).