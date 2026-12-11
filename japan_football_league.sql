-- Adds the Japan Football League (JFL, Japan's fourth-tier/top
-- semi-pro football competition) with its 16 clubs for 2026-27
-- (https://en.wikipedia.org/wiki/Japan_Football_League).
--
-- Colors: none of these 16 clubs' Wikipedia pages state any colors
-- at all (no named colors, no hex, no infobox colour field) - these
-- are entirely unconfirmed placeholders, rotated for visual variety,
-- not based on any real source. Double-check/replace with real kit
-- colors if you know them.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('japan-football-league','football','Japan Football League','more','Japan')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('azul-claro-numazu','japan-football-league','Azul Claro Numazu','#002868','#FFFFFF'),
  ('briobecca-urayasu-ichikawa','japan-football-league','Briobecca Urayasu Ichikawa','#C8102E','#000000'),
  ('criacao-shinjuku','japan-football-league','Criacao Shinjuku','#FFC72C','#000000'),
  ('honda-fc','japan-football-league','Honda FC','#002868','#FFFFFF'),
  ('iwate-grulla-morioka','japan-football-league','Iwate Grulla Morioka','#00A0DC','#FFFFFF'),
  ('j-lease-fc','japan-football-league','J-Lease FC','#00843D','#FFC72C'),
  ('maruyasu-okazaki','japan-football-league','Maruyasu Okazaki','#C8102E','#002868'),
  ('minebea-mitsumi-fc','japan-football-league','Minebea Mitsumi FC','#5B2A86','#FFFFFF'),
  ('okinawa-sv','japan-football-league','Okinawa SV','#00A79D','#000000'),
  ('reinmeer-aomori','japan-football-league','ReinMeer Aomori','#002868','#C8102E'),
  ('tiamo-hirakata','japan-football-league','Tiamo Hirakata','#F58025','#000000'),
  ('veertien-mie','japan-football-league','Veertien Mie','#FFC72C','#002868'),
  ('verspah-oita','japan-football-league','Verspah Oita','#000000','#FFC72C'),
  ('vonds-ichihara','japan-football-league','Vonds Ichihara','#5B2A86','#FFC72C'),
  ('yokogawa-musashino-fc','japan-football-league','Yokogawa Musashino FC','#002868','#FFFFFF'),
  ('yscc-yokohama','japan-football-league','YSCC Yokohama','#00A0DC','#002868')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
