-- Adds the Norwegian Second Division (tier 3) and its 28 clubs for 2026,
-- split into its two groups via teams.conference
-- (https://en.wikipedia.org/wiki/2026_Norwegian_Second_Division).
-- Colors are a varied placeholder palette, not individually researched.
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('norwegian-second-division','football','Norwegian Second Division','more','Norway')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('arendal','norwegian-second-division','Arendal','#002868','#FFFFFF','Group 1'),
  ('brattvag','norwegian-second-division','Brattvåg','#C8102E','#FFFFFF','Group 1'),
  ('eik-tonsberg','norwegian-second-division','Eik Tønsberg','#000000','#FFC72C','Group 1'),
  ('jerv','norwegian-second-division','Jerv','#00843D','#FFFFFF','Group 1'),
  ('kvik-halden','norwegian-second-division','Kvik Halden','#6A0032','#FFD700','Group 1'),
  ('lysekloster','norwegian-second-division','Lysekloster','#4169E1','#FFFFFF','Group 1'),
  ('mjondalen','norwegian-second-division','Mjøndalen','#000000','#FFFFFF','Group 1'),
  ('notodden','norwegian-second-division','Notodden','#FFC72C','#000000','Group 1'),
  ('pors','norwegian-second-division','Pors','#002664','#C8102E','Group 1'),
  ('sotra','norwegian-second-division','Sotra','#708090','#FFFFFF','Group 1'),
  ('traeff','norwegian-second-division','Træff','#8B4513','#FFC72C','Group 1'),
  ('vidar','norwegian-second-division','Vidar','#4A2C2A','#FFFFFF','Group 1'),
  ('bjarg','norwegian-second-division','Bjarg','#002868','#FFFFFF','Group 1'),
  ('sandviken','norwegian-second-division','Sandviken','#C8102E','#FFFFFF','Group 1'),
  ('eidsvold-turn','norwegian-second-division','Eidsvold Turn','#000000','#FFC72C','Group 2'),
  ('honefoss','norwegian-second-division','Hønefoss','#00843D','#FFFFFF','Group 2'),
  ('junkeren','norwegian-second-division','Junkeren','#6A0032','#FFD700','Group 2'),
  ('levanger','norwegian-second-division','Levanger','#4169E1','#FFFFFF','Group 2'),
  ('rana','norwegian-second-division','Rana','#000000','#FFFFFF','Group 2'),
  ('stjordals-blink','norwegian-second-division','Stjørdals-Blink','#FFC72C','#000000','Group 2'),
  ('tromsdalen','norwegian-second-division','Tromsdalen','#002664','#C8102E','Group 2'),
  ('trygg-lade','norwegian-second-division','Trygg/Lade','#708090','#FFFFFF','Group 2'),
  ('ullensaker-kisa','norwegian-second-division','Ullensaker/Kisa','#8B4513','#FFC72C','Group 2'),
  ('follo','norwegian-second-division','Follo','#4A2C2A','#FFFFFF','Group 2'),
  ('grorud','norwegian-second-division','Grorud','#002868','#FFFFFF','Group 2'),
  ('kjelsas','norwegian-second-division','Kjelsås','#C8102E','#FFFFFF','Group 2'),
  ('lorenskog','norwegian-second-division','Lørenskog','#000000','#FFC72C','Group 2'),
  ('skeid','norwegian-second-division','Skeid','#00843D','#FFFFFF','Group 2')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
