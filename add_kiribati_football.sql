-- Adds Kiribati to International football.
--
-- Colors: Wikipedia's infobox has no named colours or hex, only
-- unlabelled kit images - red/gold here is based on the flag (red
-- field, gold frigatebird and sun), not a confirmed infobox value.

insert into teams (slug, competition_slug, name, primary_color, secondary_color)
select 'kiribati', 'international-men', 'Kiribati', '#C8102E', '#FFC72C'
where not exists (select 1 from teams where slug = 'kiribati' and competition_slug = 'international-men');
