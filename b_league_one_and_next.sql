-- Adds B.League One (second tier, 25 teams, 5 regional conferences)
-- and B.League Next (third tier, 4 teams, no conference split) -
-- the two lower divisions flagged as not-yet-added in b_league.sql
-- (which covers the top Premier division). Per
-- https://en.wikipedia.org/wiki/B.League's "Current clubs" section
-- for 2026-27.
--
-- Colors: same as Premier - the Wikipedia team tables have no colors
-- column at all, and no individual club pages were checked. These
-- are rotating placeholders for visual variety only, not based on
-- any real source.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('b-league-one','basketball','B.League One','more','Japan'),
  ('b-league-next','basketball','B.League Next','more','Japan')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- B.League One - North
  ('aomori-wats','b-league-one','Aomori Wat''s','#C8102E','#FFFFFF','North'),
  ('fukushima-firebonds','b-league-one','Fukushima Firebonds','#F58025','#000000','North'),
  ('iwate-big-bulls','b-league-one','Iwate Big Bulls','#002868','#FFC72C','North'),
  ('koshigaya-alphas','b-league-one','Koshigaya Alphas','#5B2A86','#FFFFFF','North'),
  ('yamagata-wyverns','b-league-one','Yamagata Wyverns','#00843D','#FFFFFF','North'),
  -- B.League One - East
  ('earthfriends-tokyo-z','b-league-one','Earthfriends Tokyo Z','#002868','#FFFFFF','East'),
  ('saitama-broncos','b-league-one','Saitama Broncos','#C8102E','#000000','East'),
  ('tachikawa-dice','b-league-one','Tachikawa Dice','#FFC72C','#000000','East'),
  ('tokyo-hachioji-bee-trains','b-league-one','Tokyo Hachioji Bee Trains','#002147','#FFC72C','East'),
  ('tokyo-united-bc','b-league-one','Tokyo United BC','#5B2A86','#FFFFFF','East'),
  -- B.League One - Central
  ('fukui-blowinds','b-league-one','Fukui Blowinds','#00A79D','#000000','Central'),
  ('gifu-swoops','b-league-one','Gifu Swoops','#002868','#C8102E','Central'),
  ('kanazawa-samuraiz','b-league-one','Kanazawa Samuraiz','#C8102E','#000000','Central'),
  ('niigata-albirex-bb','b-league-one','Niigata Albirex BB','#F58025','#002147','Central'),
  ('yokohama-excellence','b-league-one','Yokohama Excellence','#000000','#FFC72C','Central'),
  -- B.League One - West
  ('bambitious-nara','b-league-one','Bambitious Nara','#002868','#FFFFFF','West'),
  ('fighting-eagles-nagoya','b-league-one','Fighting Eagles Nagoya','#C8102E','#FFFFFF','West'),
  ('tokushima-gambarous','b-league-one','Tokushima Gambarous','#00843D','#FFC72C','West'),
  ('tryhoop-okayama','b-league-one','Tryhoop Okayama','#5B2A86','#000000','West'),
  ('veltex-shizuoka','b-league-one','Veltex Shizuoka','#002868','#F58025','West'),
  -- B.League One - South
  ('ehime-orange-vikings','b-league-one','Ehime Orange Vikings','#F58025','#000000','South'),
  ('kagawa-five-arrows','b-league-one','Kagawa Five Arrows','#002868','#C8102E','South'),
  ('kagoshima-rebnise','b-league-one','Kagoshima Rebnise','#5B2A86','#FFFFFF','South'),
  ('kumamoto-volters','b-league-one','Kumamoto Volters','#00843D','#000000','South'),
  ('rizing-zephyr-fukuoka','b-league-one','Rizing Zephyr Fukuoka','#C8102E','#000000','South'),
  -- B.League Next
  ('shinagawa-city-bc','b-league-next','Shinagawa City BC','#002868','#FFFFFF',null),
  ('veertien-mie-basketball','b-league-next','Veertien Mie Basketball','#FFC72C','#002868',null),
  ('wolga-shonan','b-league-next','Wolga Shonan','#C8102E','#000000',null),
  ('yamaguchi-patsfive','b-league-next','Yamaguchi Patsfive','#5B2A86','#FFFFFF',null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
