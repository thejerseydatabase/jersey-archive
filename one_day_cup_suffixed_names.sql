-- Renames to match the official team names on the One-Day Cup's
-- Wikipedia overview page (the 6 counties that actually use a
-- suffixed/nicknamed team name there - the other 12 are listed bare,
-- same as already stored). Slugs are untouched, so no jerseys need
-- repointing.
--
-- Safe to re-run.

update teams set name = 'Derbyshire Falcons' where competition_slug = 'one-day-cup' and slug = 'derbyshire';
update teams set name = 'Kent Spitfires' where competition_slug = 'one-day-cup' and slug = 'kent';
update teams set name = 'Leicestershire Foxes' where competition_slug = 'one-day-cup' and slug = 'leicestershire';
update teams set name = 'Northamptonshire Steelbacks' where competition_slug = 'one-day-cup' and slug = 'northamptonshire';
update teams set name = 'Notts Outlaws' where competition_slug = 'one-day-cup' and slug = 'nottinghamshire';
update teams set name = 'Worcestershire Rapids' where competition_slug = 'one-day-cup' and slug = 'worcestershire';
