-- Adds the Austrian Regionalliga (third tier) as a more-tier football
-- competition. Since the 2026-27 reform it runs as four parallel
-- regional groups (East, North, South, West) - see
-- https://en.wikipedia.org/wiki/Austrian_Regionalliga and the four
-- groups' own pages. Only East, North and South (48 teams total)
-- are added here - West's own Wikipedia page has no current team
-- list (its season-specific article is a dead link), so its ~16
-- teams are left out rather than guessed. Add West separately once a
-- source for its current roster is found.
--
-- East's "2025-26 season" table is used as its current roster, since
-- the page states East was left unchanged by the 2026-27 reform.
-- North and South both give explicit 2026-27 rosters.
--
-- Colors: these are small amateur/semi-pro clubs with little
-- Wikipedia coverage of their own - almost none had any sourced
-- color information findable in the time available, so EVERY team
-- below is an unconfirmed placeholder (just for visual variety),
-- except the handful that are reserve/partnership sides of a club
-- already in the archive (reusing that parent's real colors).
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('austrian-regionalliga','football','Regionalliga','more','Austria')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- East (17) - 2025-26 season, unchanged by the 2026-27 reform
  ('sv-gloggnitz','austrian-regionalliga','SV Gloggnitz','#002664','#FFFFFF','East'),
  ('sc-esv-parndorf','austrian-regionalliga','SC/ESV Parndorf','#C8102E','#FFFFFF','East'),
  ('kremser-sc','austrian-regionalliga','Kremser SC','#00843D','#FFFFFF','East'),
  ('sv-leobendorf','austrian-regionalliga','SV Leobendorf','#002664','#FFC72C','East'),
  ('sv-oberwart','austrian-regionalliga','SV Oberwart','#C8102E','#000000','East'),
  ('sv-horn','austrian-regionalliga','SV Horn','#6F1D32','#FFFFFF','East'),
  ('fcm-traiskirchen','austrian-regionalliga','FCM Traiskirchen','#002664','#C8102E','East'),
  ('fc-marchfeld-donauauen','austrian-regionalliga','FC Marchfeld Donauauen','#00843D','#000000','East'),
  ('sr-donaufeld','austrian-regionalliga','SR Donaufeld','#002664','#FFFFFF','East'),
  ('wiener-sport-club','austrian-regionalliga','Wiener Sport-Club','#000000','#FFFFFF','East'),
  ('sc-wiener-viktoria','austrian-regionalliga','SC Wiener Viktoria','#C8102E','#FFFFFF','East'),
  ('sv-donau-wien','austrian-regionalliga','SV Donau Wien','#002664','#FFC72C','East'),
  ('favoritner-ac','austrian-regionalliga','Favoritner AC','#000000','#C8102E','East'),
  ('sportunion-mauer','austrian-regionalliga','Sportunion Mauer','#002664','#FFFFFF','East'),
  ('sc-neusiedl-see-1919','austrian-regionalliga','SC Neusiedl/See 1919','#00843D','#FFC72C','East'),
  ('sc-retz','austrian-regionalliga','SC Retz','#C8102E','#000000','East'),
  ('twl-elektra','austrian-regionalliga','TWL Elektra','#002664','#00843D','East'),
  -- North (15) - 2026-27 inaugural season: 8 Upper Austria + 7 Salzburg
  ('bad-leonfelden','austrian-regionalliga','Bad Leonfelden','#002664','#FFFFFF','North'),
  ('bad-schallerbach','austrian-regionalliga','Bad Schallerbach','#C8102E','#FFFFFF','North'),
  ('dietach','austrian-regionalliga','Dietach','#00843D','#000000','North'),
  ('gurten','austrian-regionalliga','Gurten','#002664','#FFC72C','North'),
  ('lask-amateure-oo','austrian-regionalliga','LASK Amateure OÖ','#FFFFFF','#FFDD00','North'),
  ('junge-wikinger-ried','austrian-regionalliga','Junge Wikinger Ried','#175C49','#000000','North'),
  ('vorwarts-steyr','austrian-regionalliga','Vorwärts Steyr','#C8102E','#FFFFFF','North'),
  ('wallern-st-marienkirchen','austrian-regionalliga','Wallern/St. Marienkirchen','#002664','#000000','North'),
  ('sv-grodig','austrian-regionalliga','Grödig','#00843D','#FFFFFF','North'),
  ('hallein','austrian-regionalliga','Hallein','#C8102E','#000000','North'),
  ('kuchl','austrian-regionalliga','Kuchl','#002664','#FFFFFF','North'),
  ('fc-pinzgau-saalfelden','austrian-regionalliga','Pinzgau Saalfelden','#00843D','#C8102E','North'),
  ('sv-seekirchen','austrian-regionalliga','Seekirchen','#002664','#FFC72C','North'),
  ('tsv-st-johann-im-pongau','austrian-regionalliga','St. Johann im Pongau','#C8102E','#FFFFFF','North'),
  ('wals-grunau','austrian-regionalliga','Wals-Grünau','#000000','#FFFFFF','North'),
  -- South (16) - 2026-27 inaugural season: 8 Carinthia + 8 Styria
  ('austria-klagenfurt-regionalliga','austrian-regionalliga','Austria Klagenfurt','#FFFFFF','#5B009E','South'),
  ('bleiburg','austrian-regionalliga','Bleiburg','#002664','#FFFFFF','South'),
  ('donau-klagenfurt','austrian-regionalliga','Donau Klagenfurt','#C8102E','#000000','South'),
  ('treibach','austrian-regionalliga','Treibach','#00843D','#FFFFFF','South'),
  ('velden','austrian-regionalliga','Velden','#002664','#C8102E','South'),
  ('volkermarkt','austrian-regionalliga','Völkermarkt','#000000','#FFC72C','South'),
  ('wolfsberg-regionalliga','austrian-regionalliga','Wolfsberg','#C8102E','#FFFFFF','South'),
  ('wolfsberger-ac-amateure','austrian-regionalliga','Wolfsberger AC Amateure','#FFFFFF','#0000DD','South'),
  ('usv-allerheiligen','austrian-regionalliga','Allerheiligen','#00843D','#000000','South'),
  ('deutschlandsberger-sc','austrian-regionalliga','Deutschlandsberger SC','#002664','#FFFFFF','South'),
  ('eggendorf-hartberg-amateure','austrian-regionalliga','Eggendorf/Hartberg Amateure','#0000FF','#FFFFFF','South'),
  ('gleisdorf','austrian-regionalliga','Gleisdorf','#C8102E','#FFFFFF','South'),
  ('kalsdorf','austrian-regionalliga','Kalsdorf','#000000','#C8102E','South'),
  ('sv-lafnitz','austrian-regionalliga','Lafnitz','#002664','#00843D','South'),
  ('tillmitsch','austrian-regionalliga','Tillmitsch','#C8102E','#FFC72C','South'),
  ('sc-weiz','austrian-regionalliga','Weiz','#000000','#FFFFFF','South')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
