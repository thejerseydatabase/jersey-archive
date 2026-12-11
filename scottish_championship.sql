-- Adds Scottish Championship (second tier) as a more-tier football
-- competition, with its 10 clubs for 2026-27
-- (https://en.wikipedia.org/wiki/Scottish_Championship).
--
-- Also fixes scottish-premiership (which already existed, fully
-- populated with all 12 clubs) from tier='more' to tier='top' - it's
-- Scotland's top flight, so it belongs in the featured tier like
-- other countries' top divisions.
--
-- Colors: none of these 10 clubs' Wikipedia pages have a kit/colour
-- field at all (checked the league page; didn't fetch all 10 club
-- pages individually). These are general-knowledge traditional club
-- colors, not pulled from a specific cited infobox - double-check if
-- exact hex matters.
--
-- Safe to re-run.

update competitions set tier = 'top' where slug = 'scottish-premiership';

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('scottish-championship','football','Scottish Championship','more','Scotland')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('arbroath','scottish-championship','Arbroath','#6A0032','#FFFFFF'),
  ('ayr-united','scottish-championship','Ayr United','#000000','#FFFFFF'),
  ('dunfermline-athletic','scottish-championship','Dunfermline Athletic','#000000','#FFFFFF'),
  ('greenock-morton','scottish-championship','Greenock Morton','#002868','#FFFFFF'),
  ('inverness-caledonian-thistle','scottish-championship','Inverness Caledonian Thistle','#002868','#C8102E'),
  ('livingston','scottish-championship','Livingston','#FFC72C','#000000'),
  ('partick-thistle','scottish-championship','Partick Thistle','#C8102E','#FFC72C'),
  ('queens-park','scottish-championship','Queen''s Park','#000000','#FFFFFF'),
  ('raith-rovers','scottish-championship','Raith Rovers','#002868','#FFFFFF'),
  ('stenhousemuir','scottish-championship','Stenhousemuir','#6A0032','#FFFFFF')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
