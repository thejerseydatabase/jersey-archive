-- Adds the New Zealand National League as a top-tier football
-- competition - NZ's own domestic top flight (separate from Auckland
-- FC/Wellington Phoenix, who play in Australia's A-League instead),
-- with its 32 clubs for 2026 split into the three regional groups
-- (Northern/Central/Southern) the league actually runs as
-- (https://en.wikipedia.org/wiki/2026_New_Zealand_National_League).
--
-- Colors: this was a much weaker source than usual - none of the 32
-- clubs' Wikipedia infoboxes have a Colours field or hex codes at
-- all, just unlabelled kit-diagram images. About half had SOME colour
-- mentioned in body text/kit captions/nicknames (marked "informed"
-- below); the other half had nothing findable at all, so those are
-- pure placeholders with no real-world basis - genuinely double-check
-- these against actual kit photos before trusting them, more so than
-- any other sport added this session.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier) values
  ('nz-national-league','football','New Zealand National League','top')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- Northern League
  ('auckland-city','nz-national-league','Auckland City','#002F6C','#FFFFFF','Northern'), -- informed (conflicting prose: navy vs royal blue)
  ('auckland-fc-reserves','nz-national-league','Auckland FC Reserves','#4FC3F7','#FFFFFF','Northern'), -- informed (parent club Auckland FC's sky blue, not confirmed for reserves specifically)
  ('auckland-united','nz-national-league','Auckland United','#002868','#FFFFFF','Northern'), -- placeholder, unconfirmed
  ('bay-olympic','nz-national-league','Bay Olympic','#00843D','#C9A961','Northern'), -- placeholder, unconfirmed
  ('birkenhead-united','nz-national-league','Birkenhead United','#C8102E','#000000','Northern'), -- placeholder, unconfirmed
  ('east-coast-bays','nz-national-league','East Coast Bays','#4169E1','#FFFFFF','Northern'), -- informed (prose: "original colours", may be outdated)
  ('eastern-suburbs','nz-national-league','Eastern Suburbs','#6F1D32','#FFFFFF','Northern'), -- placeholder, unconfirmed
  ('fencibles-united','nz-national-league','Fencibles United','#C8102E','#002868','Northern'), -- informed (prose: red and blue with white trim)
  ('manukau-united','nz-national-league','Manukau United','#5B2A86','#FFFFFF','Northern'), -- placeholder, unconfirmed
  ('melville-united','nz-national-league','Melville United','#008080','#FFFFFF','Northern'), -- placeholder, unconfirmed
  ('tauranga-city','nz-national-league','Tauranga City','#4FC3F7','#000000','Northern'), -- informed (nickname "The Blues", 2017 switch to sky blue)
  ('western-springs','nz-national-league','Western Springs','#00843D','#FFFFFF','Northern'), -- informed (kit image: green/white hoops)
  -- Central League
  ('fc-western','nz-national-league','FC Western','#002868','#FFFFFF','Central'), -- informed (kit image: blue pinstripes)
  ('island-bay-united','nz-national-league','Island Bay United','#002147','#FFC72C','Central'), -- placeholder, unconfirmed
  ('miramar-rangers','nz-national-league','Miramar Rangers','#002868','#C8102E','Central'), -- placeholder, unconfirmed
  ('napier-city-rovers','nz-national-league','Napier City Rovers','#002868','#FFFFFF','Central'), -- informed (nickname "The Blues" only)
  ('petone','nz-national-league','Petone','#000000','#FFFFFF','Central'), -- placeholder, unconfirmed
  ('upper-hutt-city','nz-national-league','Upper Hutt City','#C8102E','#002868','Central'), -- placeholder, unconfirmed
  ('waterside-karori','nz-national-league','Waterside Karori','#000000','#FFFFFF','Central'), -- informed (prose: black and white)
  ('wellington-olympic','nz-national-league','Wellington Olympic','#002868','#FFFFFF','Central'), -- placeholder, unconfirmed
  ('wellington-phoenix-reserves','nz-national-league','Wellington Phoenix Reserves','#FFD100','#000000','Central'), -- informed (parent club Wellington Phoenix's yellow/black, not confirmed for reserves specifically)
  ('western-suburbs-porirua','nz-national-league','Western Suburbs','#6F1D32','#C9A961','Central'), -- placeholder, unconfirmed
  -- Southern League
  ('cashmere-technical','nz-national-league','Cashmere Technical','#00843D','#FFFFFF','Southern'), -- placeholder, unconfirmed
  ('christchurch-united','nz-national-league','Christchurch United','#C8102E','#000000','Southern'), -- placeholder, unconfirmed
  ('coastal-spirit','nz-national-league','Coastal Spirit','#008080','#002868','Southern'), -- placeholder, unconfirmed
  ('dunedin-city-royals','nz-national-league','Dunedin City Royals','#4FC3F7','#FFFFFF','Southern'), -- informed (prose: light blue and white)
  ('ferrymead-bays','nz-national-league','Ferrymead Bays','#002868','#FFFFFF','Southern'), -- informed (prose: navy blue and white)
  ('nelson-suburbs','nz-national-league','Nelson Suburbs','#4FC3F7','#7A1F3D','Southern'), -- informed (kit captions: sky blue home, claret away)
  ('nomads-united','nz-national-league','Nomads United','#002868','#C8102E','Southern'), -- informed (prose: red, white and blue)
  ('northern','nz-national-league','Northern','#000000','#FFFFFF','Southern'), -- informed (prose: black/white stripes, orange/black away)
  ('selwyn-united','nz-national-league','Selwyn United','#00843D','#000000','Southern'), -- placeholder, unconfirmed
  ('wanaka','nz-national-league','Wānaka','#000000','#FFD100','Southern') -- informed (kit image: black with yellow shoulders)
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
