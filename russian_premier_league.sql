-- Adds the Russian Premier League as a top-tier football competition,
-- with its 16 current clubs (https://en.wikipedia.org/wiki/2026%E2%80%9327_Russian_Premier_League).
--
-- Colors: none of these clubs' Wikipedia pages have an infobox
-- Colours/Colors field at all (common for the football-club infobox
-- template - just unlabelled kit images). These are drawn from
-- general knowledge of each club's well-known traditional colors
-- where confident (CSKA, Dynamo Moscow, Lokomotiv, Spartak, Zenit -
-- all famous, long-established clubs); the rest are reasonable but
-- lower-confidence guesses, and Akron, Dynamo Makhachkala, Orenburg
-- and Rodina (smaller/newly-promoted clubs) are unconfirmed
-- placeholders - double-check these against actual kit photos.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('russian-premier-league','football','Russian Premier League','top','Russia')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('akhmat','russian-premier-league','Akhmat','#00843D','#FFFFFF'),
  ('akron','russian-premier-league','Akron','#C8102E','#000000'),
  ('baltika','russian-premier-league','Baltika','#002868','#FFFFFF'),
  ('cska-moscow','russian-premier-league','CSKA Moscow','#C8102E','#002868'),
  ('dynamo-makhachkala','russian-premier-league','Dynamo Makhachkala','#002868','#FFFFFF'),
  ('dynamo-moscow','russian-premier-league','Dynamo Moscow','#002868','#FFFFFF'),
  ('fakel','russian-premier-league','Fakel','#002868','#FFFFFF'),
  ('krasnodar','russian-premier-league','Krasnodar','#00843D','#FFFFFF'),
  ('krylia-sovetov','russian-premier-league','Krylia Sovetov','#002868','#FFFFFF'),
  ('lokomotiv-moscow','russian-premier-league','Lokomotiv Moscow','#C8102E','#00843D'),
  ('orenburg','russian-premier-league','Orenburg','#002868','#FFFFFF'),
  ('rodina-moscow','russian-premier-league','Rodina','#002868','#FFFFFF'),
  ('rostov','russian-premier-league','Rostov','#FFC72C','#002868'),
  ('rubin-kazan','russian-premier-league','Rubin Kazan','#00843D','#FFFFFF'),
  ('spartak-moscow','russian-premier-league','Spartak Moscow','#C8102E','#FFFFFF'),
  ('zenit','russian-premier-league','Zenit','#0033A0','#4FC3F7')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
