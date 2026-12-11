-- Adds Eliteserien (Norway's top football division) and its 16 clubs for 2026.
-- Colors are informed general knowledge (well-known clubs), not individually
-- re-sourced per club. Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('eliteserien','football','Eliteserien','top','Norway')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('aalesund','eliteserien','Aalesund','#FFC72C','#000000',null),
  ('bodo-glimt','eliteserien','Bodø/Glimt','#FFC72C','#FFFFFF',null),
  ('brann','eliteserien','Brann','#C8102E','#FFFFFF',null),
  ('fredrikstad','eliteserien','Fredrikstad','#C8102E','#FFFFFF',null),
  ('hamkam','eliteserien','HamKam','#002868','#FFFFFF',null),
  ('kfum-oslo','eliteserien','KFUM Oslo','#C8102E','#002868',null),
  ('kristiansund','eliteserien','Kristiansund','#002868','#FFFFFF',null),
  ('lillestrom','eliteserien','Lillestrøm','#FFC72C','#000000',null),
  ('molde','eliteserien','Molde','#002868','#FFFFFF',null),
  ('rosenborg','eliteserien','Rosenborg','#FFFFFF','#000000',null),
  ('sandefjord','eliteserien','Sandefjord','#000000','#FFFFFF',null),
  ('sarpsborg','eliteserien','Sarpsborg','#000000','#FFC72C',null),
  ('start','eliteserien','Start','#C8102E','#FFFFFF',null),
  ('tromso','eliteserien','Tromsø','#C8102E','#FFFFFF',null),
  ('viking','eliteserien','Viking','#000000','#FFFFFF',null),
  ('valerenga','eliteserien','Vålerenga','#002868','#FFFFFF',null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
