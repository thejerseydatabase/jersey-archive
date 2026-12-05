-- Adds the NPC (National Provincial Championship) as a top-tier
-- rugby-union competition - New Zealand's domestic provincial
-- competition. Named just "NPC" per request, not the current sponsor
-- name ("Hilux NPC") since that changes periodically.
--
-- Single division, 14 teams, no promotion/relegation for 2026 (the
-- old Premiership/Championship split ran 2011-2021 and was dropped) -
-- https://en.wikipedia.org/wiki/2026_Hilux_NPC
--
-- Colors: none of these teams have hex codes or an infobox Colours
-- field on Wikipedia - each one's "home playing colours" sentence in
-- its article's lead paragraph was used instead. Northland's is a
-- single color (Pantone 284, a sky blue) with no second color stated,
-- so white is used as a neutral second.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier) values
  ('npc','rugby-union','NPC','top')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('auckland','npc','Auckland','#002868','#FFFFFF'),
  ('bay-of-plenty','npc','Bay of Plenty','#002868','#FFC72C'),
  ('canterbury','npc','Canterbury','#000000','#C8102E'),
  ('counties-manukau','npc','Counties Manukau','#000000','#C8102E'),
  ('hawkes-bay','npc','Hawke''s Bay','#000000','#FFFFFF'),
  ('manawatu','npc','Manawatu','#00843D','#FFFFFF'),
  ('north-harbour','npc','North Harbour','#FFFFFF','#8C1515'),
  ('northland','npc','Northland','#78B9E7','#FFFFFF'),
  ('otago','npc','Otago','#002868','#FFC72C'),
  ('southland','npc','Southland','#6F1D32','#FFC72C'),
  ('taranaki','npc','Taranaki','#FFBF00','#000000'),
  ('tasman','npc','Tasman','#C8102E','#002868'),
  ('waikato','npc','Waikato','#C8102E','#FFC72C'),
  ('wellington','npc','Wellington','#000000','#FFC72C')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
