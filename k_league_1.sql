-- Adds K League 1 (South Korea's top-flight football/soccer league)
-- with its 12 current clubs. Colors are hex codes pulled directly
-- from each club's own Wikipedia infobox kit fields (leftarm1/body1/
-- shorts1/socks1 etc.), not approximated - this is a more reliable
-- source than the usual named-colors-only infobox, since football
-- club pages on Wikipedia store exact kit hex codes.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier) values
  ('k-league-1','football','K League 1','top')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('fc-anyang','k-league-1','FC Anyang','#4B1D80','#171715'),
  ('bucheon-fc-1995','k-league-1','Bucheon FC 1995','#FF0000','#000000'),
  ('daejeon-hana-citizen','k-league-1','Daejeon Hana Citizen','#007854','#950948'),
  ('gangwon-fc','k-league-1','Gangwon FC','#F53A45','#000000'),
  ('gimcheon-sangmu','k-league-1','Gimcheon Sangmu','#FF0000','#000000'),
  ('gwangju-fc','k-league-1','Gwangju FC','#EDBA23','#641C20'),
  ('incheon-united','k-league-1','Incheon United','#0000FF','#000000'),
  ('jeju-sk','k-league-1','Jeju SK','#EC6B32','#FFFFFF'),
  ('jeonbuk-hyundai-motors','k-league-1','Jeonbuk Hyundai Motors','#7FC652','#0A0C0B'),
  ('pohang-steelers','k-league-1','Pohang Steelers','#000000','#FF0000'),
  ('fc-seoul','k-league-1','FC Seoul','#C70A1C','#1B1212'),
  ('ulsan-hd','k-league-1','Ulsan HD','#102FDD','#FFFFFF')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
