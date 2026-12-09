-- Adds the Women's T20 Blast as a top-tier cricket competition, with
-- its 18 teams split into League One/League Two per
-- https://en.wikipedia.org/wiki/2026_Women%27s_T20_Blast.
--
-- "The Blaze" (Nottinghamshire's women's side) is handled the same
-- way as it was for the Women's One-Day Cup: the CURRENT active row
-- is "Nottinghamshire Outlaws" (its 2027+ name, per the same rebrand
-- covered there), with "The Blaze" added as a separate historical/
-- inactive row - this 2026 season page still shows "The Blaze" since
-- the rename only took effect after that season ended.
--
-- Note: team branding here isn't identical to the men's T20
-- Blast/Women's One-Day Cup for a couple of counties - this page
-- uses bare "Kent" (not "Kent Spitfires") and "Lancashire Thunder"
-- (not bare "Lancashire") - used exactly as given, separate team
-- rows per the usual one-row-per-competition pattern.
--
-- Colors: reused from each county's existing team row where the
-- identity matches (same county, same traditional colors).
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('womens-t20-blast','cricket','Women''s T20 Blast','top','England')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference, is_active, history_note) values
  -- League One
  ('durham','womens-t20-blast','Durham','#002664','#FFD700','League One', true, null),
  ('essex','womens-t20-blast','Essex','#0033A0','#FFD700','League One', true, null),
  ('hampshire-hawks','womens-t20-blast','Hampshire Hawks','#041E42','#FFD700','League One', true, null),
  ('lancashire-thunder','womens-t20-blast','Lancashire Thunder','#CE1126','#FFFFFF','League One', true, null),
  ('somerset','womens-t20-blast','Somerset','#000000','#CE1126','League One', true, null),
  ('surrey','womens-t20-blast','Surrey','#4A2C2A','#FFFFFF','League One', true, null),
  ('nottinghamshire-outlaws','womens-t20-blast','Nottinghamshire Outlaws','#00693E','#FFD700','League One', true, null),
  ('warwickshire-bears','womens-t20-blast','Warwickshire Bears','#002B5C','#FFD700','League One', true, null),
  ('yorkshire','womens-t20-blast','Yorkshire','#002664','#FFFFFF','League One', true, null),
  ('the-blaze','womens-t20-blast','The Blaze','#C8102E','#FFD700','League One', false,
    'Nottinghamshire''s women''s side under an earlier identity - known as Lightning 2020-2022, renamed The Blaze 2023-2026, then rebranded again (now playing as Nottinghamshire Outlaws).'),
  -- League Two
  ('derbyshire-falcons','womens-t20-blast','Derbyshire Falcons','#6F4E37','#FFBF00','League Two', true, null),
  ('glamorgan','womens-t20-blast','Glamorgan','#002664','#CE1126','League Two', true, null),
  ('gloucestershire','womens-t20-blast','Gloucestershire','#6A0032','#FFD700','League Two', true, null),
  ('kent','womens-t20-blast','Kent','#6A0032','#FFFFFF','League Two', true, null),
  ('leicestershire-foxes','womens-t20-blast','Leicestershire Foxes','#002664','#6A0032','League Two', true, null),
  ('middlesex','womens-t20-blast','Middlesex','#002664','#FFD700','League Two', true, null),
  ('northamptonshire-steelbacks','womens-t20-blast','Northamptonshire Steelbacks','#6A0032','#FFD700','League Two', true, null),
  ('sussex-sharks','womens-t20-blast','Sussex Sharks','#002664','#FFD700','League Two', true, null),
  ('worcestershire-rapids','womens-t20-blast','Worcestershire Rapids','#00693E','#000000','League Two', true, null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color,
      conference = excluded.conference, is_active = excluded.is_active, history_note = excluded.history_note;
