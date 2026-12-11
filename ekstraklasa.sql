-- Adds Ekstraklasa (Poland's top-tier football league) and its 18
-- clubs for the 2026-27 season
-- (https://en.wikipedia.org/wiki/Ekstraklasa).
--
-- Colors: none of these 18 clubs have a Colours/Colors infobox field
-- on Wikipedia (same as several other leagues this session) - these
-- are each club's well-known traditional colors from general
-- football knowledge, not a cited infobox source. Confidence is
-- lower for Wieczysta Krakow, Zaglebie Lubin, Motor Lublin, Radomiak
-- Radom and Korona Kielce specifically (less internationally known
-- clubs) - double-check these against actual kit photos.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('ekstraklasa','football','Ekstraklasa','top','Poland')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('cracovia','ekstraklasa','Cracovia','#C8102E','#FFFFFF'),
  ('gks-katowice','ekstraklasa','GKS Katowice','#002868','#FFFFFF'),
  ('gornik-zabrze','ekstraklasa','Górnik Zabrze','#000000','#002868'),
  ('jagiellonia-bialystok','ekstraklasa','Jagiellonia Białystok','#FFC72C','#C8102E'),
  ('korona-kielce','ekstraklasa','Korona Kielce','#00843D','#FFC72C'),
  ('lech-poznan','ekstraklasa','Lech Poznań','#002868','#FFFFFF'),
  ('legia-warsaw','ekstraklasa','Legia Warsaw','#00843D','#FFFFFF'),
  ('motor-lublin','ekstraklasa','Motor Lublin','#002868','#FFFFFF'),
  ('piast-gliwice','ekstraklasa','Piast Gliwice','#002147','#FFFFFF'),
  ('pogon-szczecin','ekstraklasa','Pogoń Szczecin','#002868','#FFC72C'),
  ('radomiak-radom','ekstraklasa','Radomiak Radom','#00843D','#FFFFFF'),
  ('rakow-czestochowa','ekstraklasa','Raków Częstochowa','#C8102E','#002868'),
  ('slask-wroclaw','ekstraklasa','Śląsk Wrocław','#00843D','#FFFFFF'),
  ('widzew-lodz','ekstraklasa','Widzew Łódź','#C8102E','#FFFFFF'),
  ('wieczysta-krakow','ekstraklasa','Wieczysta Kraków','#6A0032','#FFC72C'),
  ('wisla-krakow','ekstraklasa','Wisła Kraków','#6A0032','#FFFFFF'),
  ('wisla-plock','ekstraklasa','Wisła Płock','#FFC72C','#002868'),
  ('zaglebie-lubin','ekstraklasa','Zagłębie Lubin','#00843D','#000000')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
