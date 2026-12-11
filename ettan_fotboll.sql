-- Adds Ettan Fotboll as a more-tier football competition -
-- Sweden's 3rd tier, split into Norra/Södra groups, 16 clubs each
-- for 2026 (https://en.wikipedia.org/wiki/Ettan_Fotboll).
--
-- Caveat: this page has no separate per-season article the way
-- Allsvenskan/Superettan do, and its own team-location map caption
-- says "2024 Ettan clubs" - the team lists used here are what's
-- currently in that page's Norra/Södra sections, but may be a
-- season or so out of date (a couple of these clubs also appear
-- in Division 2's current lists below, suggesting some movement
-- since 2024 that this page hasn't caught up to). Worth
-- double-checking against a more current source if you have one.
--
-- Colors are rotating placeholders, not individually researched at
-- this depth - double-check/replace if you know the real ones.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('ettan-fotboll','football','Ettan Fotboll','more','Sweden')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('assyriska-ff','ettan-fotboll','Assyriska FF','#C8102E','#FFFFFF','Norra'),
  ('afc-eskilstuna','ettan-fotboll','AFC Eskilstuna','#002868','#FFD700','Norra'),
  ('fbk-karlstad','ettan-fotboll','FBK Karlstad','#00843D','#FFFFFF','Norra'),
  ('fc-stockholm-internazionale','ettan-fotboll','FC Stockholm Internazionale','#000000','#FFD700','Norra'),
  ('friska-viljor-fc','ettan-fotboll','Friska Viljor FC','#FFD700','#000000','Norra'),
  ('hammarby-talang-ff','ettan-fotboll','Hammarby Talang FF','#6A0032','#FFFFFF','Norra'),
  ('if-karlstad','ettan-fotboll','IF Karlstad','#002868','#FFFFFF','Norra'),
  ('ifk-stocksund','ettan-fotboll','IFK Stocksund','#C8102E','#000000','Norra'),
  ('karlbergs-bk','ettan-fotboll','Karlbergs BK','#00843D','#000000','Norra'),
  ('nordic-united-fc','ettan-fotboll','Nordic United FC','#4A2C2A','#FFFFFF','Norra'),
  ('pite-if','ettan-fotboll','Piteå IF','#FFBF00','#000000','Norra'),
  ('sollentuna-fk','ettan-fotboll','Sollentuna FK','#002B5C','#FFD700','Norra'),
  ('t-by-fk','ettan-fotboll','Täby FK','#6F1D32','#C9A961','Norra'),
  ('ume-fc','ettan-fotboll','Umeå FC','#008080','#FFFFFF','Norra'),
  ('vasalund-if','ettan-fotboll','Vasalund IF','#5B2A86','#FFFFFF','Norra'),
  ('rebro-syrianska-if','ettan-fotboll','Örebro Syrianska IF','#002147','#C4D8E2','Norra'),
  ('ariana-fc','ettan-fotboll','Ariana FC','#C8102E','#FFFFFF','Södra'),
  ('bk-olympic','ettan-fotboll','BK Olympic','#002868','#FFD700','Södra'),
  ('eskilsminne-if','ettan-fotboll','Eskilsminne IF','#00843D','#FFFFFF','Södra'),
  ('falkenbergs-ff','ettan-fotboll','Falkenbergs FF','#000000','#FFD700','Södra'),
  ('fc-roseng-rd-1917','ettan-fotboll','FC Rosengård 1917','#FFD700','#000000','Södra'),
  ('fc-trollh-ttan','ettan-fotboll','FC Trollhättan','#6A0032','#FFFFFF','Södra'),
  ('j-nk-pings-s-dra-if','ettan-fotboll','Jönköpings Södra IF','#002868','#FFFFFF','Södra'),
  ('ljungskile-sk','ettan-fotboll','Ljungskile SK','#C8102E','#000000','Södra'),
  ('lunds-bk','ettan-fotboll','Lunds BK','#00843D','#000000','Södra'),
  ('norrby-if','ettan-fotboll','Norrby IF','#4A2C2A','#FFFFFF','Södra'),
  ('onsala-bk','ettan-fotboll','Onsala BK','#FFBF00','#000000','Södra'),
  ('oskarshamns-aik','ettan-fotboll','Oskarshamns AIK','#002B5C','#FFD700','Södra'),
  ('torns-if','ettan-fotboll','Torns IF','#6F1D32','#C9A961','Södra'),
  ('torslanda-ik','ettan-fotboll','Torslanda IK','#008080','#FFFFFF','Södra'),
  ('tv-kers-if','ettan-fotboll','Tvååkers IF','#5B2A86','#FFFFFF','Södra'),
  ('ngelholms-ff','ettan-fotboll','Ängelholms FF','#002147','#C4D8E2','Södra')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
