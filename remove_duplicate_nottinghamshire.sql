-- Removes the duplicate "Nottinghamshire" row under Women's One-Day
-- Cup - the team's proper name is "Nottinghamshire Outlaws"
-- (https://shop.trentbridge.co.uk/CGC067), which already exists as
-- its own row. This bare-name row had zero jerseys attached, so
-- nothing else needs repointing.

delete from teams
where id = '7b032d1f-8a09-49ae-a17e-7a1aa5b376ec'
  and competition_slug = 'womens-one-day-cup'
  and slug = 'nottinghamshire';
