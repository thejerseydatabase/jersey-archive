-- Adds Greenland to International football.
--
-- Colors: Wikipedia's infobox has no named colours or hex, only
-- unlabelled kit images - red/white here is based on the flag (and
-- matches the kit in photos), not a confirmed infobox value.

insert into teams (slug, competition_slug, name, primary_color, secondary_color)
select 'greenland', 'international-men', 'Greenland', '#C8102E', '#FFFFFF'
where not exists (select 1 from teams where slug = 'greenland' and competition_slug = 'international-men');
