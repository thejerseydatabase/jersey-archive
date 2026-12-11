-- Adds USL Super League as a top-tier football competition - a new
-- (launched 2024) US Soccer Division I-sanctioned women's league,
-- per https://en.wikipedia.org/wiki/USL_Super_League. Only the 8
-- teams actually playing currently are included - "Future" teams not
-- yet joined (New York Cosmos, Ozark United, Athletic Club Boise,
-- Buffalo Pro Soccer, Chattanooga Red Wolves SC, Indy Eleven, Rally
-- Madison FC) and the one departed "Former" team (Spokane Zephyr FC)
-- are left out.
--
-- Colors: none of these 8 teams' Wikipedia pages have an infobox
-- Colours field - these are taken from each page's own squad-list/
-- kit-history table styling (bg/color/border values used
-- consistently throughout each article), a reasonable but indirect
-- source - double-check against real kit photos if exact hex matters.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('usl-super-league','football','USL Super League','top','USA')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('brooklyn-fc','usl-super-league','Brooklyn FC','#C8C2B3','#131314'),
  ('carolina-ascent-fc','usl-super-league','Carolina Ascent FC','#002157','#F6961D'),
  ('dallas-trinity-fc','usl-super-league','Dallas Trinity FC','#54052B','#B39262'),
  ('dc-power-fc','usl-super-league','DC Power FC','#000000','#187CDC'),
  ('fort-lauderdale-united-fc','usl-super-league','Fort Lauderdale United FC','#A7E6D7','#003087'),
  ('lexington-sc','usl-super-league','Lexington SC','#003A0E','#00FE1E'),
  ('sporting-club-jacksonville','usl-super-league','Sporting Club Jacksonville','#00AEF3','#FFED1D'),
  ('tampa-bay-sun-fc','usl-super-league','Tampa Bay Sun FC','#141B4D','#FBD13B')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
