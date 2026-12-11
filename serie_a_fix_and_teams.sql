-- Serie A existed already but was essentially empty (only "A. C.
-- Milan" had a row, with wrong placeholder colors - looks like an
-- auto-generated fallback color, not real ones) and was missing its
-- tier/region_group (tier was 'more', should be 'top' - it's Italy's
-- actual top flight, same convention as every other country's top
-- domestic league on this site; region_group was null).
--
-- Adds the other 19 clubs for the 2026-27 season
-- (https://en.wikipedia.org/wiki/Serie_A) and fixes Milan's colors.
--
-- Colors: many Serie A clubs wear halved/striped kits where the
-- Wikipedia infobox's kit-diagram fields only capture ONE base layer
-- color (e.g. Milan's infobox gives black+white for its current kit,
-- completely missing the signature red half) - these are well-known,
-- extremely well-established club identities, so colors below use
-- each club's actual famous two-color identity rather than the
-- incomplete infobox field.
--
-- Safe to re-run.

update competitions set tier = 'top', region_group = 'Italy' where slug = 'serie-a';

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('a-c-milan','serie-a','A. C. Milan','#FB090B','#000000'),
  ('atalanta','serie-a','Atalanta','#003F7F','#000000'),
  ('bologna','serie-a','Bologna','#C8102E','#00387B'),
  ('cagliari','serie-a','Cagliari','#C8102E','#002664'),
  ('como','serie-a','Como','#005BAA','#FFFFFF'),
  ('fiorentina','serie-a','Fiorentina','#592C82','#FFFFFF'),
  ('frosinone','serie-a','Frosinone','#FFD700','#002664'),
  ('genoa','serie-a','Genoa','#C8102E','#00205B'),
  ('inter-milan','serie-a','Inter Milan','#010E80','#000000'),
  ('juventus','serie-a','Juventus','#000000','#FFFFFF'),
  ('lazio','serie-a','Lazio','#87CEFA','#FFFFFF'),
  ('lecce','serie-a','Lecce','#FFFF00','#C8102E'),
  ('monza','serie-a','Monza','#C8102E','#FFFFFF'),
  ('napoli','serie-a','Napoli','#5F8FE6','#FFFFFF'),
  ('parma','serie-a','Parma','#FFFFFF','#002664'),
  ('roma','serie-a','Roma','#981E32','#F0A830'),
  ('sassuolo','serie-a','Sassuolo','#000000','#00A746'),
  ('torino','serie-a','Torino','#65001B','#FFFFFF'),
  ('udinese','serie-a','Udinese','#000000','#FFFFFF'),
  ('venezia','serie-a','Venezia','#000000','#00843D')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
