-- Adds "The Blaze" as a separate, historical (inactive) team row
-- under the Women's One-Day Cup - this is Nottinghamshire's own
-- women's side under an earlier identity, same one-team-row-per-era
-- pattern used elsewhere for a renamed/rebranded club (e.g. Arizona
-- Coyotes -> Utah Mammoth): jerseys worn as "Lightning"/"The Blaze"
-- are a different artifact from the current "Nottinghamshire
-- Outlaws" jerseys, so they get their own team to file under.
--
-- Per https://en.wikipedia.org/wiki/The_Blaze_(women%27s_cricket):
-- known as Lightning 2020-2022, renamed The Blaze 2023-2026,
-- rebranded again at the end of 2026 (to what's now Nottinghamshire
-- Outlaws on this site). Colours: red and yellow (named only, no hex
-- given).
--
-- Safe to re-run.

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference, is_active, history_note)
select 'the-blaze', 'womens-one-day-cup', 'The Blaze', '#C8102E', '#FFD700', 'League One', false,
  'Nottinghamshire''s women''s side under an earlier identity - known as Lightning 2020-2022, renamed The Blaze 2023-2026, then rebranded again (now playing as Nottinghamshire Outlaws).'
where not exists (select 1 from teams where slug = 'the-blaze' and competition_slug = 'womens-one-day-cup');
