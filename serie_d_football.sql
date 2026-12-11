-- Adds Serie D (Italian football, fourth tier) as a 'more'-tier
-- competition - STRUCTURE ONLY for this pass, no teams yet.
--
-- Serie D splits into 9 regional groups (girone), per
-- https://en.wikipedia.org/wiki/Serie_D:
--   Girone A - Aosta Valley, Piedmont, Liguria, Lombardy
--   Girone B - Lombardy, Veneto
--   Girone C - Friuli-Venezia Giulia, Trentino-Alto Adige/Südtirol, Veneto, Lombardy
--   Girone D - Emilia-Romagna, Tuscany, Veneto
--   Girone E - Lazio, Tuscany, Umbria
--   Girone F - Abruzzo, Lazio, Marche, Molise
--   Girone G - Lazio, Sardinia
--   Girone H - Apulia, Basilicata, Campania
--   Girone I - Calabria, Campania, Sicily
-- (~170+ teams total, ~18-20 per girone)
--
-- The overview page doesn't list current team names itself (unlike
-- Serie C) - each girone's actual roster lives on its own per-season
-- Wikipedia page (e.g. a dedicated "Girone A (Serie D)" season
-- article), and repeated attempts to fetch those during this session
-- hit persistent Wikipedia API rate-limiting (several other
-- competitions were being researched in parallel at the same time,
-- all hitting the same shared quota) that didn't clear even after
-- multiple backoff retries. Rather than guess at 170+ obscure
-- regional clubs' current rosters from memory, this is left as a
-- follow-up - the competition and girone structure are correct and
-- ready for teams to be added once the team lists can actually be
-- fetched.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('serie-d-football','football','Serie D','more','Italy')
on conflict (slug) do nothing;
