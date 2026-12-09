-- Adds the T20 Blast as a top-tier cricket competition, with its 18
-- county teams for 2027 split into the three groups it runs as
-- (North, Central & West, South) - per the body text/standings
-- tables on https://en.wikipedia.org/wiki/2027_T20_Blast (the page's
-- own nav-sidebar "Teams" box has a conflicting, out-of-date
-- North/South-division version with different team names - the
-- body/standings are the current, reliable source and are used
-- here).
--
-- Team names are T20 Blast's OWN branding for 2027, which differs
-- from the One-Day Cup's for a few counties (Warwickshire Bears not
-- bare Warwickshire, Hampshire Hawks not bare Hampshire) - same
-- one-team-row-per-competition pattern as everywhere else on the
-- site, so this doesn't touch the One-Day Cup rows at all.
--
-- Colors: reused from each county's existing One-Day Cup team row
-- (same county, same traditional colors) rather than re-sourced.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('t20-blast','cricket','T20 Blast','top','England')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- North Group
  ('derbyshire-falcons','t20-blast','Derbyshire Falcons','#6F4E37','#FFBF00','North'),
  ('durham','t20-blast','Durham','#002664','#FFD700','North'),
  ('lancashire','t20-blast','Lancashire','#CE1126','#FFFFFF','North'),
  ('leicestershire-foxes','t20-blast','Leicestershire Foxes','#002664','#6A0032','North'),
  ('notts-outlaws','t20-blast','Notts Outlaws','#00693E','#FFD700','North'),
  ('yorkshire','t20-blast','Yorkshire','#002664','#FFFFFF','North'),
  -- Central & West Group
  ('glamorgan','t20-blast','Glamorgan','#002664','#CE1126','Central & West'),
  ('gloucestershire','t20-blast','Gloucestershire','#6A0032','#FFD700','Central & West'),
  ('northamptonshire-steelbacks','t20-blast','Northamptonshire Steelbacks','#6A0032','#FFD700','Central & West'),
  ('somerset','t20-blast','Somerset','#000000','#CE1126','Central & West'),
  ('warwickshire-bears','t20-blast','Warwickshire Bears','#002B5C','#FFD700','Central & West'),
  ('worcestershire-rapids','t20-blast','Worcestershire Rapids','#00693E','#000000','Central & West'),
  -- South Group
  ('essex','t20-blast','Essex','#0033A0','#FFD700','South'),
  ('hampshire-hawks','t20-blast','Hampshire Hawks','#041E42','#FFD700','South'),
  ('kent-spitfires','t20-blast','Kent Spitfires','#6A0032','#FFFFFF','South'),
  ('middlesex','t20-blast','Middlesex','#002664','#FFD700','South'),
  ('surrey','t20-blast','Surrey','#4A2C2A','#FFFFFF','South'),
  ('sussex-sharks','t20-blast','Sussex Sharks','#002664','#FFD700','South')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
