-- Adds MLS Next Pro as a more-tier football competition - MLS's
-- reserve/developmental league below the senior competition, split
-- into Eastern/Western Conference per
-- https://en.wikipedia.org/wiki/MLS_Next_Pro (current teams only -
-- not-yet-joined "Future teams" and already-departed "Former teams"
-- are left out).
--
-- Colors: for the 27 reserve sides affiliated with an existing MLS
-- club, reused directly from that club's own team row under 'mls'
-- (same branding, same badge). For the 3 unaffiliated independent
-- clubs (CT United FC, Carolina Core FC, Chattanooga FC), no
-- Wikipedia infobox Colours field exists - CT United's and Carolina
-- Core's are inferred from their squad-list table's background/
-- border styling (a reasonable but not explicit source), and
-- Chattanooga FC's from an explicit "The team's colors are navy blue
-- and white" sentence in its article body.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('mls-next-pro','football','MLS Next Pro','more','USA')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- Eastern Conference
  ('ct-united-fc','mls-next-pro','CT United FC','#000000','#9881CD','Eastern'),
  ('columbus-crew-2','mls-next-pro','Columbus Crew 2','#FFF110','#000000','Eastern'),
  ('fc-cincinnati-2','mls-next-pro','FC Cincinnati 2','#F05023','#003087','Eastern'),
  ('new-england-revolution-ii','mls-next-pro','New England Revolution II','#002868','#CE1126','Eastern'),
  ('new-york-city-fc-ii','mls-next-pro','New York City FC II','#6CADDF','#041E42','Eastern'),
  ('new-york-red-bulls-ii','mls-next-pro','New York Red Bulls II','#ED1C24','#000000','Eastern'),
  ('philadelphia-union-ii','mls-next-pro','Philadelphia Union II','#002B5C','#FFD200','Eastern'),
  ('toronto-fc-ii','mls-next-pro','Toronto FC II','#B81137','#000000','Eastern'),
  ('atlanta-united-2','mls-next-pro','Atlanta United 2','#A6192E','#000000','Eastern'),
  ('carolina-core-fc','mls-next-pro','Carolina Core FC','#FD5000','#001918','Eastern'),
  ('chattanooga-fc','mls-next-pro','Chattanooga FC','#002868','#FFFFFF','Eastern'),
  ('chicago-fire-fc-ii','mls-next-pro','Chicago Fire FC II','#A6192E','#0033A0','Eastern'),
  ('crown-legacy-fc','mls-next-pro','Crown Legacy FC','#1A85C8','#000000','Eastern'),
  ('huntsville-city-fc','mls-next-pro','Huntsville City FC','#FFD200','#1B1F3B','Eastern'),
  ('inter-miami-cf-ii','mls-next-pro','Inter Miami CF II','#F7B5CD','#231F20','Eastern'),
  ('orlando-city-b','mls-next-pro','Orlando City B','#612A78','#FFD200','Eastern'),
  -- Western Conference
  ('austin-fc-ii','mls-next-pro','Austin FC II','#00B140','#000000','Western'),
  ('colorado-rapids-2','mls-next-pro','Colorado Rapids 2','#862633','#003087','Western'),
  ('houston-dynamo-2','mls-next-pro','Houston Dynamo 2','#F7941E','#000000','Western'),
  ('sporting-kansas-city-ii','mls-next-pro','Sporting Kansas City II','#93B1E2','#002145','Western'),
  ('minnesota-united-fc-2','mls-next-pro','Minnesota United FC 2','#8CD2F4','#000000','Western'),
  ('north-texas-sc','mls-next-pro','North Texas SC','#E01F3D','#00543D','Western'),
  ('st-louis-city-2','mls-next-pro','St. Louis City 2','#C4122E','#101F3C','Western'),
  ('los-angeles-fc-2','mls-next-pro','Los Angeles FC 2','#000000','#FFD200','Western'),
  ('portland-timbers-2','mls-next-pro','Portland Timbers 2','#00572D','#FFD200','Western'),
  ('real-monarchs','mls-next-pro','Real Monarchs','#B30838','#FFD200','Western'),
  ('san-jose-earthquakes-ii','mls-next-pro','San Jose Earthquakes II','#0A2240','#000000','Western'),
  ('tacoma-defiance','mls-next-pro','Tacoma Defiance','#5D9741','#00539A','Western'),
  ('ventura-county-fc','mls-next-pro','Ventura County FC','#00245D','#FFD200','Western'),
  ('whitecaps-fc-2','mls-next-pro','Whitecaps FC 2','#00245D','#FFFFFF','Western')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
