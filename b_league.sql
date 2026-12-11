-- Adds B.League Premier (Japan's top professional basketball
-- division) as a top-tier basketball competition, with its 26 clubs
-- split into East/West conferences per
-- https://en.wikipedia.org/wiki/B.League's "Current clubs" section.
--
-- B.League also has two lower divisions covered on the same page -
-- B.League One (25 teams) and B.League Next (4 teams) - NOT added
-- here; only the top Premier division is in scope for now. Let me
-- know if you want those added too.
--
-- Colors: the Wikipedia team table has no colors column (just
-- location/arena/founded/joined), and no individual club pages were
-- checked - these are general-knowledge-based placeholders only,
-- genuinely unconfirmed for every team. Double-check/replace before
-- relying on them.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('b-league','basketball','B.League Premier','top','Japan')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- East
  ('akita-northern-happinets','b-league','Akita Northern Happinets','#C8102E','#FFFFFF','East'),
  ('altiri-chiba','b-league','Altiri Chiba','#002147','#FFC72C','East'),
  ('alvark-tokyo','b-league','Alvark Tokyo','#C8102E','#000000','East'),
  ('chiba-jets','b-league','Chiba Jets','#FFC72C','#000000','East'),
  ('gunma-crane-thunders','b-league','Gunma Crane Thunders','#00843D','#FFFFFF','East'),
  ('ibaraki-robots','b-league','Ibaraki Robots','#002868','#A7A9AC','East'),
  ('kawasaki-brave-thunders','b-league','Kawasaki Brave Thunders','#C8102E','#000000','East'),
  ('levanga-hokkaido','b-league','Levanga Hokkaido','#00843D','#FFFFFF','East'),
  ('sendai-89ers','b-league','Sendai 89ers','#F58025','#000000','East'),
  ('tokyo-sunrockers','b-league','Tokyo Sunrockers','#FFC72C','#002868','East'),
  ('toyama-grouses','b-league','Toyama Grouses','#00843D','#FFFFFF','East'),
  ('utsunomiya-brex','b-league','Utsunomiya Brex','#F58025','#002147','East'),
  ('yokohama-b-corsairs','b-league','Yokohama B-Corsairs','#002147','#C8102E','East'),
  -- West
  ('hiroshima-dragonflies','b-league','Hiroshima Dragonflies','#002868','#5B2A86','West'),
  ('kobe-storks','b-league','Kobe Storks','#C8102E','#000000','West'),
  ('kyoto-hannaryz','b-league','Kyoto Hannaryz','#5B2A86','#FFC72C','West'),
  ('nagasaki-velca','b-league','Nagasaki Velca','#002868','#00843D','West'),
  ('nagoya-diamond-dolphins','b-league','Nagoya Diamond Dolphins','#C8102E','#002147','West'),
  ('osaka-evessa','b-league','Osaka Evessa','#00843D','#FFC72C','West'),
  ('ryukyu-golden-kings','b-league','Ryukyu Golden Kings','#FFC72C','#002147','West'),
  ('saga-ballooners','b-league','Saga Ballooners','#002868','#FFC72C','West'),
  ('san-en-neophoenix','b-league','San-en NeoPhoenix','#C8102E','#F58025','West'),
  ('seahorses-mikawa','b-league','SeaHorses Mikawa','#008080','#002147','West'),
  ('shiga-lakes','b-league','Shiga Lakes','#002868','#FFFFFF','West'),
  ('shimane-susanoo-magic','b-league','Shimane Susanoo Magic','#5B2A86','#FFC72C','West'),
  ('shinshu-brave-warriors','b-league','Shinshu Brave Warriors','#C8102E','#000000','West')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
