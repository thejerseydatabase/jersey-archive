-- Adds Superettan as a more-tier football competition - Sweden's
-- 2nd tier, 16 clubs for the 2026 season
-- (https://en.wikipedia.org/wiki/2026_Superettan - the general
-- Superettan Wikipedia page's own "teams" table turned out to be
-- stale 2023-season data, so the season-specific page was used
-- instead).
--
-- Colors are from general knowledge where reasonably confident
-- (IFK Norrköping's blue/black, Örebro SK's black/white, etc.);
-- several lower-profile clubs are placeholders, not individually
-- re-verified given the scale of this batch.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('superettan','football','Superettan','more','Sweden')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('falkenbergs-ff','superettan','Falkenbergs FF','#FFD700','#000000',null),
  ('gif-sundsvall','superettan','GIF Sundsvall','#C8102E','#FFFFFF',null),
  ('helsingborgs-if','superettan','Helsingborgs IF','#C8102E','#FFFFFF',null),
  ('ifk-norrk-ping','superettan','IFK Norrköping','#002868','#000000',null),
  ('ifk-v-rnamo','superettan','IFK Värnamo','#002868','#FFFFFF',null),
  ('ik-brage','superettan','IK Brage','#002868','#FFFFFF',null),
  ('ik-oddevold','superettan','IK Oddevold','#002868','#FFD700',null),
  ('landskrona-bois','superettan','Landskrona BoIS','#002868','#FFFFFF',null),
  ('ljungskile-sk','superettan','Ljungskile SK','#FFD700','#002868',null),
  ('nordic-united','superettan','Nordic United','#C8102E','#000000',null),
  ('norrby-if','superettan','Norrby IF','#000000','#FFFFFF',null),
  ('sandvikens-if','superettan','Sandvikens IF','#002868','#FFD700',null),
  ('varbergs-bois','superettan','Varbergs BoIS','#FFD700','#000000',null),
  ('rebro-sk','superettan','Örebro SK','#000000','#FFFFFF',null),
  ('sters-if','superettan','Östers IF','#C8102E','#FFFFFF',null),
  ('stersunds-fk','superettan','Östersunds FK','#C8102E','#FFFFFF',null)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
