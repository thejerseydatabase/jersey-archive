-- Adds the Women's One-Day Cup as a cricket competition - the men's
-- One-Day Cup already existed with all 18 counties, but there was no
-- women's equivalent at all. Same tier/region as the men's comp,
-- split into its two leagues via teams.conference
-- (https://en.wikipedia.org/wiki/2027_Women%27s_One-Day_Cup).
--
-- "The Blaze" (League One) has been renamed to plain "Nottinghamshire"
-- per https://www.skysports.com/cricket/news/13618359/ - Wikipedia's
-- team pages haven't caught up to this yet, so this uses the new name
-- directly rather than what the pages currently show.
--
-- Colors: reused directly from each county's existing men's One-Day
-- Cup team row (same county, same traditional colors) rather than
-- re-sourced from scratch - the Nottinghamshire row uses the men's
-- Nottinghamshire colors (green/gold), not the old Blaze branding,
-- since the whole point of the rename is dropping that marketing
-- identity for the county's own.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('womens-one-day-cup','cricket','Women''s One-Day Cup','more','England')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- League One
  ('durham','womens-one-day-cup','Durham','#002664','#FFD700','League One'),
  ('essex','womens-one-day-cup','Essex','#0033A0','#FFD700','League One'),
  ('hampshire','womens-one-day-cup','Hampshire','#041E42','#FFD700','League One'),
  ('lancashire','womens-one-day-cup','Lancashire','#CE1126','#FFFFFF','League One'),
  ('somerset','womens-one-day-cup','Somerset','#000000','#CE1126','League One'),
  ('surrey','womens-one-day-cup','Surrey','#4A2C2A','#FFFFFF','League One'),
  ('nottinghamshire','womens-one-day-cup','Nottinghamshire','#00693E','#FFD700','League One'),
  ('warwickshire','womens-one-day-cup','Warwickshire','#002B5C','#FFD700','League One'),
  ('yorkshire','womens-one-day-cup','Yorkshire','#002664','#FFFFFF','League One'),
  -- League Two
  ('derbyshire-falcons','womens-one-day-cup','Derbyshire Falcons','#6F4E37','#FFBF00','League Two'),
  ('glamorgan','womens-one-day-cup','Glamorgan','#002664','#CE1126','League Two'),
  ('gloucestershire','womens-one-day-cup','Gloucestershire','#6A0032','#FFD700','League Two'),
  ('kent','womens-one-day-cup','Kent','#6A0032','#FFFFFF','League Two'),
  ('leicestershire-foxes','womens-one-day-cup','Leicestershire Foxes','#002664','#6A0032','League Two'),
  ('middlesex','womens-one-day-cup','Middlesex','#002664','#FFD700','League Two'),
  ('northamptonshire-steelbacks','womens-one-day-cup','Northamptonshire Steelbacks','#6A0032','#FFD700','League Two'),
  ('sussex-sharks','womens-one-day-cup','Sussex Sharks','#002664','#FFD700','League Two'),
  ('worcestershire-rapids','womens-one-day-cup','Worcestershire Rapids','#00693E','#000000','League Two')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
