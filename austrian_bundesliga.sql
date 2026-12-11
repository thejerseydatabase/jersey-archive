-- Adds the Austrian Football Bundesliga as a top-tier football
-- competition, with its 12 current clubs
-- (https://en.wikipedia.org/wiki/Austrian_Football_Bundesliga).
--
-- Colors: sourced directly from each club's own Wikipedia infobox
-- kit colors (current-season home/away kit fields), not guessed -
-- high confidence.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('austrian-bundesliga','football','Austrian Bundesliga','top','Austria')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('fk-austria-wien','austrian-bundesliga','FK Austria Wien','#5F04B4','#FFFFFF'),
  ('sk-rapid-wien','austrian-bundesliga','SK Rapid Wien','#009150','#FFFFFF'),
  ('sk-sturm-graz','austrian-bundesliga','SK Sturm Graz','#000000','#FFFFFF'),
  ('fc-red-bull-salzburg','austrian-bundesliga','FC Red Bull Salzburg','#FFFFFF','#900018'),
  ('lask','austrian-bundesliga','LASK','#FFFFFF','#FFDD00'),
  ('grazer-ak','austrian-bundesliga','Grazer AK','#FF0000','#FFFFFF'),
  ('sv-ried','austrian-bundesliga','SV Ried','#175C49','#000000'),
  ('sc-rheindorf-altach','austrian-bundesliga','SC Rheindorf Altach','#FFFF00','#000000'),
  ('wolfsberger-ac','austrian-bundesliga','Wolfsberger AC','#FFFFFF','#0000DD'),
  ('tsv-hartberg','austrian-bundesliga','TSV Hartberg','#0000FF','#FFFFFF'),
  ('wsg-tirol','austrian-bundesliga','WSG Tirol','#00924F','#FFFFFF'),
  ('fc-blau-weiss-linz','austrian-bundesliga','FC Blau-Weiß Linz','#0000FF','#FFFFFF')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
