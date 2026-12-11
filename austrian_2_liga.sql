-- Adds the Austrian 2. Liga (second tier) as a more-tier football
-- competition, with its 16 current clubs
-- (https://en.wikipedia.org/wiki/2._Liga_(Austria)).
--
-- SK Rapid Wien II, FK Austria Wien II and SK Sturm Graz II are
-- reserve sides of Bundesliga clubs already in the archive - their
-- Wikipedia articles redirect to (Rapid Wien II) or don't carry
-- separate kit infoboxes, so they reuse their parent club's colors.
--
-- Colors otherwise sourced directly from each club's own Wikipedia
-- infobox kit colors - high confidence. Schwarz-Weiß Bregenz's
-- current away-looking infobox kit (white/blue) didn't match its own
-- name ("Black-White" Bregenz), so black/white was used instead to
-- match the club's actual identity.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('austrian-2-liga','football','2. Liga','more','Austria')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('sc-austria-lustenau','austrian-2-liga','SC Austria Lustenau','#008000','#FFFFFF'),
  ('floridsdorfer-ac','austrian-2-liga','Floridsdorfer AC','#0044FF','#FFFFFF'),
  ('first-vienna-fc','austrian-2-liga','First Vienna FC','#FFFF00','#0000FF'),
  ('admira-wacker','austrian-2-liga','Admira Wacker','#000000','#FFFFFF'),
  ('fc-hertha-wels','austrian-2-liga','FC Hertha Wels','#318CE7','#FFEF00'),
  ('kapfenberger-sv','austrian-2-liga','Kapfenberger SV','#FF0000','#000000'),
  ('fc-liefering','austrian-2-liga','FC Liefering','#FFFFFF','#F30000'),
  ('skn-st-poelten','austrian-2-liga','SKN St. Pölten','#FFFFFF','#0000FF'),
  ('sk-rapid-wien-ii','austrian-2-liga','SK Rapid Wien II','#009150','#FFFFFF'),
  ('sku-amstetten','austrian-2-liga','SKU Amstetten','#000000','#FFFFFF'),
  ('sv-austria-salzburg','austrian-2-liga','SV Austria Salzburg','#762E97','#FFFFFF'),
  ('sk-austria-klagenfurt','austrian-2-liga','SK Austria Klagenfurt','#FFFFFF','#5B009E'),
  ('sv-stripfing','austrian-2-liga','SV Stripfing','#318CE7','#FFFFFF'),
  ('sw-bregenz','austrian-2-liga','Schwarz-Weiß Bregenz','#000000','#FFFFFF'),
  ('fk-austria-wien-ii','austrian-2-liga','FK Austria Wien II','#5F04B4','#FFFFFF'),
  ('sk-sturm-graz-ii','austrian-2-liga','SK Sturm Graz II','#000000','#FFFFFF')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
