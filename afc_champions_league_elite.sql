-- Adds AFC Champions League Elite as a tag-only football competition -
-- same pattern as Rugby World Cup/Six Nations/World Club Challenge: a
-- continental tournament a club qualifies into on top of its normal
-- domestic league, not a competition it's actually "in" week to week,
-- so it exists purely to be tagged onto a jersey whose real home is
-- the club's own domestic league (e.g. Adelaide United's A-League
-- entry).
--
-- Current official name (rebranded from plain "AFC Champions League"
-- for the 2023-24 season).

insert into competitions (slug, sport_slug, name, tier, tag_only)
select 'afc-champions-league-elite', 'football', 'AFC Champions League Elite', 'top', true
where not exists (select 1 from competitions where slug = 'afc-champions-league-elite');
