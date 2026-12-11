-- Adds the Norwegian First Division (tier 2) and its 16 clubs for 2026
-- (https://en.wikipedia.org/wiki/2026_Norwegian_First_Division - the
-- generic overview page was a season out of date, so the season-specific
-- page was used instead).
-- Colors are a varied placeholder palette, not individually researched -
-- most of these clubs don't have readily confirmable official colors at
-- this level. Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('norwegian-first-division','football','Norwegian First Division','more','Norway')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('bryne','norwegian-first-division','Bryne','#002868','#FFFFFF',null),
  ('egersund','norwegian-first-division','Egersund','#C8102E','#FFFFFF',null),
  ('haugesund','norwegian-first-division','Haugesund','#000000','#FFC72C',null),
  ('hodd','norwegian-first-division','Hødd','#00843D','#FFFFFF',null),
  ('kongsvinger','norwegian-first-division','Kongsvinger','#6A0032','#FFD700',null),
  ('lyn','norwegian-first-division','Lyn','#4169E1','#FFFFFF',null),
  ('moss','norwegian-first-division','Moss','#000000','#FFFFFF',null),
  ('odd','norwegian-first-division','Odd','#FFC72C','#000000',null),
  ('ranheim','norwegian-first-division','Ranheim','#002664','#C8102E',null),
  ('raufoss','norwegian-first-division','Raufoss','#708090','#FFFFFF',null),
  ('sandnes-ulf','norwegian-first-division','Sandnes Ulf','#8B4513','#FFC72C',null),
  ('sogndal','norwegian-first-division','Sogndal','#4A2C2A','#FFFFFF',null),
  ('stabaek','norwegian-first-division','Stabæk','#002868','#FFFFFF',null),
  ('strommen','norwegian-first-division','Strømmen','#C8102E','#FFFFFF',null),
  ('stromsgodset','norwegian-first-division','Strømsgodset','#000000','#FFC72C',null),
  ('asane','norwegian-first-division','Åsane','#00843D','#FFFFFF',null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
