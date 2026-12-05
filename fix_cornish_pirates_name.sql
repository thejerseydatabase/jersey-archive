-- Team name had "(formerly Penzance and Newlyn)" baked directly into
-- it - that kind of context belongs in history_note (same as every
-- other renamed/relocated club on the site), not the display name.
-- Slug is already just 'cornish-pirates', so this is a pure rename -
-- no jerseys need touching, they're linked by team_id not slug/name.
--
-- Safe to re-run.

update teams
set name = 'Cornish Pirates',
    history_note = 'Formerly known as Penzance and Newlyn RFC before rebranding to Cornish Pirates in 1999.'
where id = 'a50ad85e-5b61-4cd2-81c3-1241a1bbd679';
