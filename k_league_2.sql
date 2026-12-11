-- Adds K League 2 (South Korea's second-tier football/soccer league)
-- with its 17 current clubs. Colors are hex codes pulled directly
-- from each club's own Wikipedia infobox kit fields, same as
-- k_league_1.sql - except Gimpo FC and Paju Frontier FC, whose
-- infoboxes have no kit fields filled in at all (very new/stub
-- articles) - those two are unconfirmed placeholders, flagged below.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('k-league-2','football','K League 2','more','South Korea')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('ansan-greeners','k-league-2','Ansan Greeners','#1F8D96','#FFFFFF'),
  ('busan-ipark','k-league-2','Busan IPark','#FF0000','#FFFFFF'),
  ('cheonan-city','k-league-2','Cheonan City','#80BFFF','#000000'),
  ('chungbuk-cheongju','k-league-2','Chungbuk Cheongju','#0E1451','#FFFFFF'),
  ('chungnam-asan','k-league-2','Chungnam Asan','#FFE000','#FFFFFF'),
  ('daegu-fc','k-league-2','Daegu FC','#49ADD1','#FFFFFF'),
  ('gimhae-fc-2008','k-league-2','Gimhae FC 2008','#C40316','#1D1D1B'),
  ('gimpo-fc','k-league-2','Gimpo FC','#000000','#FFFFFF'), -- placeholder, unconfirmed (no kit data on Wikipedia)
  ('gyeongnam-fc','k-league-2','Gyeongnam FC','#FF0000','#000000'),
  ('hwaseong-fc','k-league-2','Hwaseong FC','#FF5F1F','#000000'),
  ('jeonnam-dragons','k-league-2','Jeonnam Dragons','#FFD401','#000000'),
  ('paju-frontier','k-league-2','Paju Frontier','#002868','#FFFFFF'), -- placeholder, unconfirmed (no kit data on Wikipedia)
  ('seongnam-fc','k-league-2','Seongnam FC','#050D10','#FFFFFF'),
  ('seoul-e-land','k-league-2','Seoul E-Land','#152355','#B0E2FF'),
  ('suwon-fc','k-league-2','Suwon FC','#94151C','#101C3A'),
  ('suwon-samsung-bluewings','k-league-2','Suwon Samsung Bluewings','#0042FF','#FFFFFF'),
  ('yongin-fc','k-league-2','Yongin FC','#BF1E2E','#00A6C8')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
