-- Adds AFC Champions League Two as a tag-only football competition -
-- same pattern as AFC Champions League Elite (afc_champions_league_elite.sql):
-- the second-tier AFC continental competition (below Elite, replacing
-- the old AFC Cup from 2023-24), which a club qualifies into on top
-- of its normal domestic league, so it exists purely to be tagged
-- onto a jersey whose real home is that domestic league.

insert into competitions (slug, sport_slug, name, tier, tag_only)
select 'afc-champions-league-two', 'football', 'AFC Champions League Two', 'top', true
where not exists (select 1 from competitions where slug = 'afc-champions-league-two');
