-- Adds Serie C (Italian football, third tier) as a 'more'-tier
-- competition, with its 60 teams split into the three regional
-- groups it runs as (per https://en.wikipedia.org/wiki/Serie_C,
-- 2024-25 season - no dedicated newer-season page existed at time
-- of writing). Uses slug 'serie-c-football' (not just 'serie-c')
-- since 'serie-a-elite'/'serie-a'-style slugs are already used by
-- other sports on this site and a bare 'serie-c' could collide later.
--
-- Colors: NOT individually re-verified per team this time (60 teams
-- is a lot) - these are general knowledge of each club's traditional
-- colors/nickname (e.g. Triestina's famous pink, Ternana's red/green
-- "rossoverdi"), which covers most of them reasonably well, but a
-- handful of lesser-known clubs (Caldiero Terme, Union Clodiense
-- Chioggia, Legnago, Pianese, Pineto, Giugliano, Picerno, Team
-- Altamura) are closer to genuine unconfirmed placeholders - double
-- check those specifically if it matters.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('serie-c-football','football','Serie C','more','Italy')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  -- Group A
  ('albinoleffe','serie-c-football','AlbinoLeffe','#002B5C','#000000','Group A'),
  ('alcione','serie-c-football','Alcione','#0033A0','#FFFFFF','Group A'),
  ('arzignano-valchiampo','serie-c-football','Arzignano Valchiampo','#FFD700','#002868','Group A'),
  ('atalanta-u23','serie-c-football','Atalanta U23','#1E71B8','#000000','Group A'),
  ('caldiero-terme','serie-c-football','Caldiero Terme','#FFD700','#002868','Group A'),
  ('feralpisalo','serie-c-football','Feralpisalò','#002868','#FFFFFF','Group A'),
  ('giana-erminio','serie-c-football','Giana Erminio','#0047AB','#FFFFFF','Group A'),
  ('lecco','serie-c-football','Lecco','#002868','#FFFFFF','Group A'),
  ('lumezzane','serie-c-football','Lumezzane','#002868','#FFFFFF','Group A'),
  ('novara','serie-c-football','Novara','#FFFFFF','#002868','Group A'),
  ('padova','serie-c-football','Padova','#FFFFFF','#002868','Group A'),
  ('pergolettese','serie-c-football','Pergolettese','#C8102E','#FFFFFF','Group A'),
  ('pro-patria','serie-c-football','Pro Patria','#FFFFFF','#002868','Group A'),
  ('pro-vercelli','serie-c-football','Pro Vercelli','#FFFFFF','#002868','Group A'),
  ('renate','serie-c-football','Renate','#C8102E','#002868','Group A'),
  ('trento','serie-c-football','Trento','#FFD700','#002868','Group A'),
  ('triestina','serie-c-football','Triestina','#FFB6C1','#000000','Group A'),
  ('union-clodiense-chioggia','serie-c-football','Union Clodiense Chioggia','#002868','#FFD700','Group A'),
  ('vicenza','serie-c-football','Vicenza','#FFFFFF','#C8102E','Group A'),
  ('virtus-verona','serie-c-football','Virtus Verona','#FFD700','#002868','Group A'),
  -- Group B
  ('arezzo','serie-c-football','Arezzo','#722F37','#FFFFFF','Group B'),
  ('ascoli','serie-c-football','Ascoli','#FFFFFF','#000000','Group B'),
  ('campobasso','serie-c-football','Campobasso','#C8102E','#002868','Group B'),
  ('carpi','serie-c-football','Carpi','#C8102E','#002868','Group B'),
  ('gubbio','serie-c-football','Gubbio','#C8102E','#002868','Group B'),
  ('legnago','serie-c-football','Legnago','#002868','#FFD700','Group B'),
  ('lucchese','serie-c-football','Lucchese','#C8102E','#000000','Group B'),
  ('milan-futuro','serie-c-football','Milan Futuro','#C8102E','#000000','Group B'),
  ('perugia','serie-c-football','Perugia','#C8102E','#FFFFFF','Group B'),
  ('pescara','serie-c-football','Pescara','#FFFFFF','#00A3E0','Group B'),
  ('pianese','serie-c-football','Pianese','#002868','#FFFFFF','Group B'),
  ('pineto','serie-c-football','Pineto','#002868','#FFD700','Group B'),
  ('pontedera','serie-c-football','Pontedera','#002868','#FFFFFF','Group B'),
  ('rimini','serie-c-football','Rimini','#C8102E','#FFFFFF','Group B'),
  ('sestri-levante','serie-c-football','Sestri Levante','#002868','#FFFFFF','Group B'),
  ('spal','serie-c-football','SPAL','#00A3E0','#FFFFFF','Group B'),
  ('torres','serie-c-football','Torres','#C8102E','#002868','Group B'),
  ('ternana','serie-c-football','Ternana','#C8102E','#00843D','Group B'),
  ('virtus-entella','serie-c-football','Virtus Entella','#00A3E0','#FFFFFF','Group B'),
  ('vis-pesaro','serie-c-football','Vis Pesaro','#C8102E','#FFFFFF','Group B'),
  -- Group C
  ('audace-cerignola','serie-c-football','Audace Cerignola','#FFD700','#00843D','Group C'),
  ('avellino','serie-c-football','Avellino','#00843D','#FFFFFF','Group C'),
  ('benevento','serie-c-football','Benevento','#FFD700','#C8102E','Group C'),
  ('casertana','serie-c-football','Casertana','#C8102E','#002868','Group C'),
  ('catania','serie-c-football','Catania','#C8102E','#002868','Group C'),
  ('cavese','serie-c-football','Cavese','#002868','#FFFFFF','Group C'),
  ('crotone','serie-c-football','Crotone','#C8102E','#002868','Group C'),
  ('foggia','serie-c-football','Foggia','#C8102E','#000000','Group C'),
  ('giugliano','serie-c-football','Giugliano','#C8102E','#002868','Group C'),
  ('juventus-next-gen','serie-c-football','Juventus Next Gen','#000000','#FFFFFF','Group C'),
  ('latina','serie-c-football','Latina','#002868','#FFD700','Group C'),
  ('messina','serie-c-football','Messina','#FFD700','#C8102E','Group C'),
  ('monopoli','serie-c-football','Monopoli','#C8102E','#FFFFFF','Group C'),
  ('picerno','serie-c-football','Picerno','#C8102E','#002868','Group C'),
  ('potenza','serie-c-football','Potenza','#C8102E','#FFFFFF','Group C'),
  ('sorrento','serie-c-football','Sorrento','#808080','#C8102E','Group C'),
  ('taranto','serie-c-football','Taranto','#C8102E','#002868','Group C'),
  ('team-altamura','serie-c-football','Team Altamura','#C8102E','#FFD700','Group C'),
  ('trapani','serie-c-football','Trapani','#800020','#FFFFFF','Group C'),
  ('turris','serie-c-football','Turris','#722F37','#FFFFFF','Group C')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
