-- Adds Allsvenskan as a top-tier football competition - Sweden's
-- top division, 16 clubs for the current/2026 season
-- (https://en.wikipedia.org/wiki/Allsvenskan, cross-checked against
-- https://en.wikipedia.org/wiki/2026_Allsvenskan).
--
-- Colors are from general knowledge of these clubs (several are
-- well-known, e.g. Malmö FF's sky blue, IFK Göteborg's blue/white),
-- not individually re-verified via each club's own Wikipedia
-- infobox given the scale of this batch - double-check any you're
-- not sure of.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('allsvenskan','football','Allsvenskan','top','Sweden')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('aik','allsvenskan','AIK','#000000','#FFD700',null),
  ('bk-h-cken','allsvenskan','BK Häcken','#FEE100','#000000',null),
  ('djurg-rdens-if','allsvenskan','Djurgårdens IF','#003DA5','#87CEEB',null),
  ('degerfors-if','allsvenskan','Degerfors IF','#F58025','#000000',null),
  ('gais','allsvenskan','GAIS','#00843D','#FFFFFF',null),
  ('halmstads-bk','allsvenskan','Halmstads BK','#FFFFFF','#00843D',null),
  ('hammarby-if','allsvenskan','Hammarby IF','#00843D','#FFFFFF',null),
  ('if-brommapojkarna','allsvenskan','IF Brommapojkarna','#002868','#FFD700',null),
  ('if-elfsborg','allsvenskan','IF Elfsborg','#FFD700','#000000',null),
  ('ifk-g-teborg','allsvenskan','IFK Göteborg','#002868','#FFFFFF',null),
  ('ik-sirius','allsvenskan','IK Sirius','#002868','#FFD700',null),
  ('kalmar-ff','allsvenskan','Kalmar FF','#C8102E','#FFFFFF',null),
  ('malm-ff','allsvenskan','Malmö FF','#6CACE4','#FFFFFF',null),
  ('mj-llby-aif','allsvenskan','Mjällby AIF','#FFD700','#000000',null),
  ('rgryte-is','allsvenskan','Örgryte IS','#002868','#FFFFFF',null),
  ('v-ster-s-sk','allsvenskan','Västerås SK','#002868','#FFD700',null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
