-- Adds J3 League (Japan's third-tier football competition) with its
-- 20 clubs for 2026-27 (https://en.wikipedia.org/wiki/J3_League).
--
-- Colors: none of these 20 clubs' Wikipedia infoboxes state any
-- colors at all (no named colors, no hex) - these are entirely
-- unconfirmed placeholders, rotated for visual variety, not based on
-- any real source. Double-check/replace with real kit colors if you
-- know them - more so than most additions this session, since
-- nothing at all was findable at the league-page level.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('j3-league','football','J3 League','more','Japan')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('ehime-fc','j3-league','Ehime FC','#F58025','#000000'),
  ('fukushima-united','j3-league','Fukushima United','#00843D','#FFFFFF'),
  ('gainare-tottori','j3-league','Gainare Tottori','#009640','#FFFFFF'),
  ('fc-gifu','j3-league','FC Gifu','#008542','#FFC72C'),
  ('giravanz-kitakyushu','j3-league','Giravanz Kitakyushu','#F8B500','#000000'),
  ('kagoshima-united','j3-league','Kagoshima United','#C8102E','#000000'),
  ('kamatamare-sanuki','j3-league','Kamatamare Sanuki','#002868','#FFC72C'),
  ('kochi-united','j3-league','Kochi United','#C8102E','#FFFFFF'),
  ('matsumoto-yamaga','j3-league','Matsumoto Yamaga','#5B2A86','#FFFFFF'),
  ('nagano-parceiro','j3-league','Nagano Parceiro','#C8102E','#002868'),
  ('nara-club','j3-league','Nara Club','#002868','#C8102E'),
  ('fc-osaka','j3-league','FC Osaka','#000000','#C8102E'),
  ('reilac-shiga','j3-league','Reilac Shiga','#00A0DC','#FFFFFF'),
  ('renofa-yamaguchi','j3-league','Renofa Yamaguchi','#5B2A86','#FFC72C'),
  ('roasso-kumamoto','j3-league','Roasso Kumamoto','#C8102E','#000000'),
  ('fc-ryukyu','j3-league','FC Ryukyu','#00843D','#FFC72C'),
  ('sc-sagamihara','j3-league','SC Sagamihara','#00A79D','#000000'),
  ('thespa-gunma','j3-league','Thespa Gunma','#002868','#FFFFFF'),
  ('tochigi-sc','j3-league','Tochigi SC','#FFC72C','#000000'),
  ('zweigen-kanazawa','j3-league','Zweigen Kanazawa','#002868','#C8102E')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
