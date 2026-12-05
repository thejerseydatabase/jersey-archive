-- This jersey was typed "Home Light" rather than just "Light" - as a
-- compound string it doesn't match the 'light'/'dark' synonym rule
-- added to app.js's type sort order, so it fell through to the
-- unrecognised-type bucket and sorted after Alternate instead of
-- ahead of it. Relabeling it "Light" alone fixes the sort for free -
-- no code change needed, the existing rule already sorts it ahead of
-- Alternate once the type string is just "Light".
--
-- Safe to re-run.

update jerseys
set type = 'Light'
where id = '0bd9bf59-409d-48c8-bbb5-105c2f0f37b7' and type = 'Home Light';
