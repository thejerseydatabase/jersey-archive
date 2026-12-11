-- Three things for the football sport page's Competitions section:
--
-- 1. The featured/top row was showing every tier='top' competition
--    (23 of them) in one flat list. Cuts it down to the 5 actually
--    wanted there - Premier League, A-League, International, MLS,
--    Bundesliga - by demoting every other football competition that
--    was tier='top' to 'more' (so they show in the "All competitions"
--    list, grouped by country, instead). Button label change ("More
--    competitions" -> "All competitions") is a separate app.js edit,
--    already made.
--
-- 2. region_group fixes for four competitions that were missing one
--    entirely (fell into the "Other" bucket instead of their real
--    country) - League of Ireland Premier Division, New Zealand
--    National League, K League 1, Scottish Second Division. Also
--    gives FIFA World Cup and Olympics a real "International" group
--    instead of "Other", for national-team competitions with no
--    single country - same bucket any future one (a Nations League,
--    say) should get.
--
-- 3. sort_order fixes so each country's divisions actually show in
--    real pyramid order (1st tier, 2nd, 3rd...) instead of falling
--    back to alphabetical, which is what put Norway's Fourth Division
--    ahead of Second/Third and Germany's 3. Liga ahead of Bundesliga
--    2. Audited every football competition for this, not just those
--    two - see the ordering below.
--
-- Safe to re-run.

-- 1. Feature only these 5 (in this display order); everything else
-- currently 'top' moves to 'more'.
update competitions set tier = 'more'
where sport_slug = 'football'
  and tier = 'top'
  and slug not in ('premier-league','a-league','international-men','mls','bundesliga');

update competitions set sort_order = 1 where slug = 'premier-league';
update competitions set sort_order = 2 where slug = 'a-league';
update competitions set sort_order = 3 where slug = 'international-men';
update competitions set sort_order = 4 where slug = 'mls';
update competitions set sort_order = 5 where slug = 'bundesliga';

-- 2. region_group fixes
update competitions set region_group = 'Ireland' where slug = 'league-of-ireland-premier-division';
update competitions set region_group = 'New Zealand' where slug = 'nz-national-league';
update competitions set region_group = 'South Korea' where slug = 'k-league-1';
update competitions set region_group = 'Scotland' where slug = 'scottish-second-division';
update competitions set region_group = 'International' where slug in ('fifa-world-cup','olympics-football');

-- 3. sort_order within each country, by real division level
update competitions set sort_order = 1 where slug = 'a-league-women';

update competitions set sort_order = 1 where slug = 'austrian-bundesliga';
update competitions set sort_order = 2 where slug = 'austrian-2-liga';
update competitions set sort_order = 3 where slug = 'austrian-regionalliga';

update competitions set sort_order = 1 where slug = 'efl-championship';
update competitions set sort_order = 2 where slug = 'league-one';
update competitions set sort_order = 3 where slug = 'league-two';
update competitions set sort_order = 4 where slug = 'national-league';
update competitions set sort_order = 5 where slug = 'national-league-north';
update competitions set sort_order = 6 where slug = 'national-league-south';
update competitions set sort_order = 7 where slug = 'wsl';

update competitions set sort_order = 1 where slug = 'ligue-1';
update competitions set sort_order = 2 where slug = 'ligue-2';

update competitions set sort_order = 1 where slug = 'bundesliga-2';
update competitions set sort_order = 2 where slug = '3-liga';

update competitions set sort_order = 1 where slug = 'league-of-ireland-premier-division';
update competitions set sort_order = 2 where slug = 'league-of-ireland-first-division';

update competitions set sort_order = 1 where slug = 'serie-a';
update competitions set sort_order = 2 where slug = 'serie-b';
update competitions set sort_order = 3 where slug = 'serie-c-football';
update competitions set sort_order = 4 where slug = 'serie-d-football';

update competitions set sort_order = 1 where slug = 'j1-league';
update competitions set sort_order = 2 where slug = 'j2-league';
update competitions set sort_order = 3 where slug = 'j3-league';
update competitions set sort_order = 4 where slug = 'japan-football-league';

update competitions set sort_order = 1 where slug = 'eliteserien';
update competitions set sort_order = 2 where slug = 'norwegian-first-division';
update competitions set sort_order = 3 where slug = 'norwegian-second-division';
update competitions set sort_order = 4 where slug = 'norwegian-third-division';
update competitions set sort_order = 5 where slug = 'norwegian-fourth-division';

update competitions set sort_order = 1 where slug = 'scottish-premiership';
update competitions set sort_order = 2 where slug = 'scottish-championship';
update competitions set sort_order = 3 where slug = 'scottish-second-division';

update competitions set sort_order = 1 where slug = 'k-league-1';
update competitions set sort_order = 2 where slug = 'k-league-2';

update competitions set sort_order = 1 where slug = 'la-liga';
update competitions set sort_order = 2 where slug = 'la-liga-2';

update competitions set sort_order = 1 where slug = 'allsvenskan';
update competitions set sort_order = 2 where slug = 'superettan';
update competitions set sort_order = 3 where slug = 'ettan-fotboll';
update competitions set sort_order = 4 where slug = 'division-2-sweden';

update competitions set sort_order = 1 where slug = 'usl-super-league';
update competitions set sort_order = 2 where slug = 'nwsl';
update competitions set sort_order = 3 where slug = 'usl-championship';
update competitions set sort_order = 4 where slug = 'mls-next-pro';
update competitions set sort_order = 5 where slug = 'usl-league-one';
update competitions set sort_order = 6 where slug = 'usl-league-two';
update competitions set sort_order = 7 where slug = 'usl-w-league';

update competitions set sort_order = 1 where slug = 'fifa-world-cup';
update competitions set sort_order = 2 where slug = 'olympics-football';
