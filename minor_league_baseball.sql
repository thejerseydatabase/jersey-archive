-- Adds Minor League Baseball as a more-tier baseball competition -
-- the 120 full-season affiliated teams for 2026 (Triple-A/Double-A/
-- High-A/Single-A, 4 per MLB franchise), one competition with
-- teams.conference set to the actual named league each team plays
-- in (International League, Pacific Coast League, etc. - 11 leagues
-- total), per https://en.wikipedia.org/wiki/Minor_League_Baseball's
-- own affiliation table.
--
-- Deliberately excludes the Rookie-level complex leagues (Arizona
-- Complex League, Florida Complex League, Dominican Summer League)
-- and the independent MLB Partner Leagues (American Association,
-- Atlantic League, Frontier League, Pioneer League) - the complex
-- leagues don't have real standalone team identities/jerseys, and
-- the partner leagues aren't actually part of MiLB's own affiliated
-- structure. Add those separately later if wanted.
--
-- Colors: not individually sourced per affiliate - each of the 4
-- affiliates of an MLB team uses that same MLB club's own colors
-- (reasonable and standard for MiLB branding, though some affiliates
-- do have their own distinct identity in reality - double-check any
-- you particularly care about).
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('minor-league-baseball','baseball','Minor League Baseball','more','USA')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- Triple-A
  ('buffalo-bisons','minor-league-baseball','Buffalo Bisons','#134A8E','#1D2D5C','International League'),
  ('charlotte-knights','minor-league-baseball','Charlotte Knights','#000000','#C4CED4','International League'),
  ('columbus-clippers','minor-league-baseball','Columbus Clippers','#00385D','#E50022','International League'),
  ('durham-bulls','minor-league-baseball','Durham Bulls','#092C5C','#8FBCE6','International League'),
  ('gwinnett-stripers','minor-league-baseball','Gwinnett Stripers','#CE1141','#13274F','International League'),
  ('indianapolis-indians','minor-league-baseball','Indianapolis Indians','#FDB827','#27251F','International League'),
  ('iowa-cubs','minor-league-baseball','Iowa Cubs','#0E3386','#CC3433','International League'),
  ('jacksonville-jumbo-shrimp','minor-league-baseball','Jacksonville Jumbo Shrimp','#00A3E0','#EF3340','International League'),
  ('lehigh-valley-ironpigs','minor-league-baseball','Lehigh Valley IronPigs','#E81828','#002D72','International League'),
  ('louisville-bats','minor-league-baseball','Louisville Bats','#C6011F','#000000','International League'),
  ('memphis-redbirds','minor-league-baseball','Memphis Redbirds','#C41E3A','#0C2340','International League'),
  ('nashville-sounds','minor-league-baseball','Nashville Sounds','#12284B','#FFC52F','International League'),
  ('norfolk-tides','minor-league-baseball','Norfolk Tides','#DF4601','#000000','International League'),
  ('omaha-storm-chasers','minor-league-baseball','Omaha Storm Chasers','#004687','#BD9B60','International League'),
  ('rochester-red-wings','minor-league-baseball','Rochester Red Wings','#AB0003','#14225A','International League'),
  ('scranton-wilkes-barre-highlanders','minor-league-baseball','Scranton/Wilkes-Barre Highlanders','#003087','#FFFFFF','International League'),
  ('st-paul-saints','minor-league-baseball','St. Paul Saints','#002B5C','#D31145','International League'),
  ('syracuse-mets','minor-league-baseball','Syracuse Mets','#002D72','#FF5910','International League'),
  ('toledo-mud-hens','minor-league-baseball','Toledo Mud Hens','#0C2340','#FA4616','International League'),
  ('worcester-red-sox','minor-league-baseball','Worcester Red Sox','#BD3039','#0C2340','International League'),
  ('albuquerque-isotopes','minor-league-baseball','Albuquerque Isotopes','#333366','#C4CED4','Pacific Coast League'),
  ('el-paso-chihuahuas','minor-league-baseball','El Paso Chihuahuas','#2F241D','#FFC425','Pacific Coast League'),
  ('las-vegas-aviators','minor-league-baseball','Las Vegas Aviators','#003831','#EFB21E','Pacific Coast League'),
  ('oklahoma-city-comets','minor-league-baseball','Oklahoma City Comets','#005A9C','#FFFFFF','Pacific Coast League'),
  ('reno-aces','minor-league-baseball','Reno Aces','#A71930','#000000','Pacific Coast League'),
  ('round-rock-express','minor-league-baseball','Round Rock Express','#003278','#C0111F','Pacific Coast League'),
  ('sacramento-river-cats','minor-league-baseball','Sacramento River Cats','#FD5A1E','#27251F','Pacific Coast League'),
  ('salt-lake-bees','minor-league-baseball','Salt Lake Bees','#BA0021','#003263','Pacific Coast League'),
  ('sugar-land-space-cowboys','minor-league-baseball','Sugar Land Space Cowboys','#002D62','#EB6E1F','Pacific Coast League'),
  ('tacoma-rainiers','minor-league-baseball','Tacoma Rainiers','#0C2C56','#005C5C','Pacific Coast League'),
  -- Double-A
  ('akron-rubberducks','minor-league-baseball','Akron RubberDucks','#00385D','#E50022','Eastern League'),
  ('altoona-curve','minor-league-baseball','Altoona Curve','#FDB827','#27251F','Eastern League'),
  ('binghamton-rumble-ponies','minor-league-baseball','Binghamton Rumble Ponies','#002D72','#FF5910','Eastern League'),
  ('chesapeake-baysox','minor-league-baseball','Chesapeake Baysox','#DF4601','#000000','Eastern League'),
  ('erie-seawolves','minor-league-baseball','Erie SeaWolves','#0C2340','#FA4616','Eastern League'),
  ('harrisburg-senators','minor-league-baseball','Harrisburg Senators','#AB0003','#14225A','Eastern League'),
  ('hartford-yard-goats','minor-league-baseball','Hartford Yard Goats','#333366','#C4CED4','Eastern League'),
  ('new-hampshire-fisher-cats','minor-league-baseball','New Hampshire Fisher Cats','#134A8E','#1D2D5C','Eastern League'),
  ('portland-sea-dogs','minor-league-baseball','Portland Sea Dogs','#BD3039','#0C2340','Eastern League'),
  ('reading-fightin-phils','minor-league-baseball','Reading Fightin Phils','#E81828','#002D72','Eastern League'),
  ('richmond-flying-squirrels','minor-league-baseball','Richmond Flying Squirrels','#FD5A1E','#27251F','Eastern League'),
  ('somerset-patriots','minor-league-baseball','Somerset Patriots','#003087','#FFFFFF','Eastern League'),
  ('biloxi-shuckers','minor-league-baseball','Biloxi Shuckers','#12284B','#FFC52F','Southern League'),
  ('birmingham-barons','minor-league-baseball','Birmingham Barons','#000000','#C4CED4','Southern League'),
  ('chattanooga-lookouts','minor-league-baseball','Chattanooga Lookouts','#C6011F','#000000','Southern League'),
  ('columbus-clingstones','minor-league-baseball','Columbus Clingstones','#CE1141','#13274F','Southern League'),
  ('knoxville-smokies','minor-league-baseball','Knoxville Smokies','#0E3386','#CC3433','Southern League'),
  ('montgomery-biscuits','minor-league-baseball','Montgomery Biscuits','#092C5C','#8FBCE6','Southern League'),
  ('pensacola-blue-wahoos','minor-league-baseball','Pensacola Blue Wahoos','#00A3E0','#EF3340','Southern League'),
  ('rocket-city-trash-pandas','minor-league-baseball','Rocket City Trash Pandas','#BA0021','#003263','Southern League'),
  ('amarillo-sod-poodles','minor-league-baseball','Amarillo Sod Poodles','#A71930','#000000','Texas League'),
  ('arkansas-travelers','minor-league-baseball','Arkansas Travelers','#0C2C56','#005C5C','Texas League'),
  ('corpus-christi-hooks','minor-league-baseball','Corpus Christi Hooks','#002D62','#EB6E1F','Texas League'),
  ('frisco-roughriders','minor-league-baseball','Frisco RoughRiders','#003278','#C0111F','Texas League'),
  ('midland-rockhounds','minor-league-baseball','Midland RockHounds','#003831','#EFB21E','Texas League'),
  ('northwest-arkansas-naturals','minor-league-baseball','Northwest Arkansas Naturals','#004687','#BD9B60','Texas League'),
  ('ozarks-springbirds','minor-league-baseball','Ozarks Springbirds','#C41E3A','#0C2340','Texas League'),
  ('san-antonio-missions','minor-league-baseball','San Antonio Missions','#2F241D','#FFC425','Texas League'),
  ('tulsa-drillers','minor-league-baseball','Tulsa Drillers','#005A9C','#FFFFFF','Texas League'),
  ('wichita-turbo-tubs','minor-league-baseball','Wichita Turbo Tubs','#002B5C','#D31145','Texas League'),
  -- High-A
  ('beloit-sky-carp','minor-league-baseball','Beloit Sky Carp','#00A3E0','#EF3340','Midwest League'),
  ('cedar-rapids-kernels','minor-league-baseball','Cedar Rapids Kernels','#002B5C','#D31145','Midwest League'),
  ('dayton-dragons','minor-league-baseball','Dayton Dragons','#C6011F','#000000','Midwest League'),
  ('fort-wayne-tincaps','minor-league-baseball','Fort Wayne TinCaps','#2F241D','#FFC425','Midwest League'),
  ('great-lakes-loons','minor-league-baseball','Great Lakes Loons','#005A9C','#FFFFFF','Midwest League'),
  ('lake-county-captains','minor-league-baseball','Lake County Captains','#00385D','#E50022','Midwest League'),
  ('lansing-lugnuts','minor-league-baseball','Lansing Lugnuts','#003831','#EFB21E','Midwest League'),
  ('peoria-chiefs','minor-league-baseball','Peoria Chiefs','#C41E3A','#0C2340','Midwest League'),
  ('quad-cities-river-bandits','minor-league-baseball','Quad Cities River Bandits','#004687','#BD9B60','Midwest League'),
  ('south-bend-cubs','minor-league-baseball','South Bend Cubs','#0E3386','#CC3433','Midwest League'),
  ('west-michigan-whitecaps','minor-league-baseball','West Michigan Whitecaps','#0C2340','#FA4616','Midwest League'),
  ('wisconsin-timber-rattlers','minor-league-baseball','Wisconsin Timber Rattlers','#12284B','#FFC52F','Midwest League'),
  ('eugene-emeralds','minor-league-baseball','Eugene Emeralds','#FD5A1E','#27251F','Northwest League'),
  ('everett-aquasox','minor-league-baseball','Everett AquaSox','#0C2C56','#005C5C','Northwest League'),
  ('hillsboro-hops','minor-league-baseball','Hillsboro Hops','#A71930','#000000','Northwest League'),
  ('spokane-indians','minor-league-baseball','Spokane Indians','#333366','#C4CED4','Northwest League'),
  ('tri-city-dust-devils','minor-league-baseball','Tri-City Dust Devils','#BA0021','#003263','Northwest League'),
  ('vancouver-canadians','minor-league-baseball','Vancouver Canadians','#134A8E','#1D2D5C','Northwest League'),
  ('asheville-tourists','minor-league-baseball','Asheville Tourists','#002D62','#EB6E1F','South Atlantic League'),
  ('bowling-green-hot-rods','minor-league-baseball','Bowling Green Hot Rods','#092C5C','#8FBCE6','South Atlantic League'),
  ('brooklyn-cyclones','minor-league-baseball','Brooklyn Cyclones','#002D72','#FF5910','South Atlantic League'),
  ('frederick-keys','minor-league-baseball','Frederick Keys','#DF4601','#000000','South Atlantic League'),
  ('greensboro-grasshoppers','minor-league-baseball','Greensboro Grasshoppers','#FDB827','#27251F','South Atlantic League'),
  ('greenville-drive','minor-league-baseball','Greenville Drive','#BD3039','#0C2340','South Atlantic League'),
  ('hub-city-spartanburgers','minor-league-baseball','Hub City Spartanburgers','#003278','#C0111F','South Atlantic League'),
  ('hudson-valley-renegades','minor-league-baseball','Hudson Valley Renegades','#003087','#FFFFFF','South Atlantic League'),
  ('jersey-shore-blueclaws','minor-league-baseball','Jersey Shore BlueClaws','#E81828','#002D72','South Atlantic League'),
  ('rome-emperors','minor-league-baseball','Rome Emperors','#CE1141','#13274F','South Atlantic League'),
  ('wilmington-blue-rocks','minor-league-baseball','Wilmington Blue Rocks','#AB0003','#14225A','South Atlantic League'),
  ('winston-salem-dash','minor-league-baseball','Winston-Salem Dash','#000000','#C4CED4','South Atlantic League'),
  -- Single-A
  ('fresno-grizzlies','minor-league-baseball','Fresno Grizzlies','#333366','#C4CED4','California League'),
  ('inland-empire-66ers','minor-league-baseball','Inland Empire 66ers','#0C2C56','#005C5C','California League'),
  ('lake-elsinore-storm','minor-league-baseball','Lake Elsinore Storm','#2F241D','#FFC425','California League'),
  ('ontario-tower-buzzers','minor-league-baseball','Ontario Tower Buzzers','#005A9C','#FFFFFF','California League'),
  ('rancho-cucamonga-quakes','minor-league-baseball','Rancho Cucamonga Quakes','#BA0021','#003263','California League'),
  ('san-jose-giants','minor-league-baseball','San Jose Giants','#FD5A1E','#27251F','California League'),
  ('stockton-ports','minor-league-baseball','Stockton Ports','#003831','#EFB21E','California League'),
  ('visalia-rawhide','minor-league-baseball','Visalia Rawhide','#A71930','#000000','California League'),
  ('augusta-greenjackets','minor-league-baseball','Augusta GreenJackets','#CE1141','#13274F','Carolina League'),
  ('charleston-riverdogs','minor-league-baseball','Charleston RiverDogs','#092C5C','#8FBCE6','Carolina League'),
  ('columbia-fireflies','minor-league-baseball','Columbia Fireflies','#004687','#BD9B60','Carolina League'),
  ('delmarva-shorebirds','minor-league-baseball','Delmarva Shorebirds','#DF4601','#000000','Carolina League'),
  ('fayetteville-woodpeckers','minor-league-baseball','Fayetteville Woodpeckers','#002D62','#EB6E1F','Carolina League'),
  ('fredericksburg-nationals','minor-league-baseball','Fredericksburg Nationals','#AB0003','#14225A','Carolina League'),
  ('hickory-crawdads','minor-league-baseball','Hickory Crawdads','#003278','#C0111F','Carolina League'),
  ('hill-city-howlers','minor-league-baseball','Hill City Howlers','#00385D','#E50022','Carolina League'),
  ('kannapolis-cannon-ballers','minor-league-baseball','Kannapolis Cannon Ballers','#000000','#C4CED4','Carolina League'),
  ('myrtle-beach-pelicans','minor-league-baseball','Myrtle Beach Pelicans','#0E3386','#CC3433','Carolina League'),
  ('salem-ridgeyaks','minor-league-baseball','Salem RidgeYaks','#BD3039','#0C2340','Carolina League'),
  ('wilson-warbirds','minor-league-baseball','Wilson Warbirds','#12284B','#FFC52F','Carolina League'),
  ('bradenton-marauders','minor-league-baseball','Bradenton Marauders','#FDB827','#27251F','Florida State League'),
  ('clearwater-threshers','minor-league-baseball','Clearwater Threshers','#E81828','#002D72','Florida State League'),
  ('daytona-tortugas','minor-league-baseball','Daytona Tortugas','#C6011F','#000000','Florida State League'),
  ('dunedin-blue-jays','minor-league-baseball','Dunedin Blue Jays','#134A8E','#1D2D5C','Florida State League'),
  ('fort-myers-mighty-mussels','minor-league-baseball','Fort Myers Mighty Mussels','#002B5C','#D31145','Florida State League'),
  ('jupiter-hammerheads','minor-league-baseball','Jupiter Hammerheads','#00A3E0','#EF3340','Florida State League'),
  ('lakeland-flying-tigers','minor-league-baseball','Lakeland Flying Tigers','#0C2340','#FA4616','Florida State League'),
  ('palm-beach-cardinals','minor-league-baseball','Palm Beach Cardinals','#C41E3A','#0C2340','Florida State League'),
  ('st-lucie-mets','minor-league-baseball','St. Lucie Mets','#002D72','#FF5910','Florida State League'),
  ('tampa-tarpons','minor-league-baseball','Tampa Tarpons','#003087','#FFFFFF','Florida State League')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
