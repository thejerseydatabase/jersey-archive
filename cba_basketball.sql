-- Adds the Chinese Basketball Association (CBA) as a top-tier
-- basketball competition, with its 20 current clubs split into the
-- Northern/Southern divisions Wikipedia's "Current clubs" table
-- lists them under (https://en.wikipedia.org/wiki/Chinese_Basketball_Association).
-- Note: the CBA itself no longer uses these divisions for regular-
-- season scheduling purposes (only for the All-Star Game), per the
-- page's own text, but it's still a reasonable way to group the list.
--
-- Colors: the Wikipedia clubs table has no colors column at all (just
-- city/arena/coach), and none of the 20 individual club pages were
-- checked - these are general-knowledge-based placeholders only
-- (several, like Guangdong/Liaoning/Shanghai/Xinjiang, are reasonably
-- well-known; most are not confirmed against any source at all).
-- Double-check/replace these before relying on them.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('cba','basketball','Chinese Basketball Association','top','China')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- Northern Division
  ('beijing-ducks','cba','Beijing Ducks','#002F6C','#FFFFFF','Northern'),
  ('beijing-royal-fighters','cba','Beijing Royal Fighters','#5B2A86','#FFC72C','Northern'),
  ('jilin-northeast-tigers','cba','Jilin Northeast Tigers','#F58025','#000000','Northern'),
  ('liaoning-flying-leopards','cba','Liaoning Flying Leopards','#C8102E','#002868','Northern'),
  ('qingdao-eagles','cba','Qingdao Eagles','#002868','#FFFFFF','Northern'),
  ('shandong-hi-speed-kirin','cba','Shandong Hi-Speed Kirin','#C8102E','#FFC72C','Northern'),
  ('shanxi-loongs','cba','Shanxi Loongs','#002868','#FFC72C','Northern'),
  ('sichuan-blue-whales','cba','Sichuan Blue Whales','#002868','#FFFFFF','Northern'),
  ('tianjin-pioneers','cba','Tianjin Pioneers','#C8102E','#002147','Northern'),
  ('xinjiang-flying-tigers','cba','Xinjiang Flying Tigers','#C8102E','#000000','Northern'),
  -- Southern Division
  ('fujian-sturgeons','cba','Fujian Sturgeons','#002868','#00843D','Southern'),
  ('guangdong-southern-tigers','cba','Guangdong Southern Tigers','#C8102E','#000000','Southern'),
  ('guangzhou-loong-lions','cba','Guangzhou Loong Lions','#C8102E','#FFC72C','Southern'),
  ('jiangsu-dragons','cba','Jiangsu Dragons','#002868','#FFC72C','Southern'),
  ('nanjing-monkey-kings','cba','Nanjing Monkey Kings','#FFC72C','#C8102E','Southern'),
  ('ningbo-rockets','cba','Ningbo Rockets','#C8102E','#002868','Southern'),
  ('shanghai-sharks','cba','Shanghai Sharks','#002868','#C8102E','Southern'),
  ('shenzhen-leopards','cba','Shenzhen Leopards','#000000','#FFC72C','Southern'),
  ('zhejiang-golden-bulls','cba','Zhejiang Golden Bulls','#FFC72C','#002868','Southern'),
  ('zhejiang-guangsha-lions','cba','Zhejiang Guangsha Lions','#002868','#FFC72C','Southern')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
