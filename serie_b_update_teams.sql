-- Serie B already existed with 19 teams, but that list matches a
-- stale (2025-26 season) snapshot - Wikipedia's own "Current members"
-- table turns out to still say 2025-26 too, despite the page's
-- infobox saying "current = 2026-27 Serie B"; the page's separate
-- "Seasons in Serie B" section correctly bold-marks the real 2026-27
-- clubs, which is what this is sourced from
-- (https://en.wikipedia.org/wiki/Serie_B).
--
-- This only ADDS the 8 current clubs missing from the existing list
-- (Hellas Verona, Pisa, Vicenza, Cremonese, Ascoli, Arezzo, Virtus
-- Entella, Benevento) - it doesn't touch/remove the existing rows
-- that are no longer actually in Serie B this season (Frosinone/
-- Monza/Venezia moved up to Serie A - already added there in
-- serie_a_fix_and_teams.sql; Bari/Pescara/Reggiana/Spezia likely
-- moved down to Serie C, which is a separate competition/fork's
-- scope, not touched here). Those stale rows are harmless either
-- way - still valid historical team rows, just not currently correct
-- for "who's in Serie B right now."
--
-- Colors: mostly confirmed via each club's own Wikipedia kit-infobox
-- fields; a few use the club's well-known traditional identity where
-- the infobox only gave a single/solid color.
--
-- Safe to re-run.

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('hellas-verona','serie-b','Hellas Verona','#FFD700','#002664'),
  ('pisa','serie-b','Pisa','#000000','#002664'),
  ('vicenza','serie-b','Vicenza','#FFFFFF','#C8102E'),
  ('cremonese','serie-b','Cremonese','#808080','#C8102E'),
  ('ascoli','serie-b','Ascoli','#000000','#FFFFFF'),
  ('arezzo','serie-b','Arezzo','#8E3145','#000000'),
  ('virtus-entella','serie-b','Virtus Entella','#002664','#FFFFFF'),
  ('benevento','serie-b','Benevento','#FFD700','#C8102E')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
