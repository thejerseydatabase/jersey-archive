-- Adds the EuroLeague as a top-tier basketball competition - a
-- multi-country European club competition (like Super Rugby Pacific
-- or the AFC Champions League Elite here), so no region_group - with
-- its 20 current clubs (https://en.wikipedia.org/wiki/EuroLeague).
-- Names are each club's own core name, with the current title
-- sponsor dropped (e.g. "Crvena zvezda Meridianbet" -> "Crvena
-- zvezda", "Panathinaikos AKTOR" -> "Panathinaikos"), matching how
-- sponsor names are handled elsewhere on the site.
--
-- Colors: based on each club's well-known traditional colors (most of
-- these are major, long-established clubs sharing colors with their
-- football sides, e.g. Barcelona, Bayern Munich, Real Madrid).
-- Dubai Basketball and Paris Basketball are both recent
-- franchises/rebrands with less certain colors - flagged as
-- lower-confidence below.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier) values
  ('euroleague','basketball','EuroLeague','top')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color) values
  ('anadolu-efes','euroleague','Anadolu Efes','#002868','#F58025'),
  ('olimpia-milano','euroleague','Olimpia Milano','#C8102E','#000000'),
  ('barcelona','euroleague','Barcelona','#004D98','#A50044'),
  ('bayern-munich','euroleague','Bayern Munich','#DC052D','#0066B2'),
  ('besiktas','euroleague','Beşiktaş','#000000','#FFFFFF'),
  ('crvena-zvezda','euroleague','Crvena zvezda','#C8102E','#FFFFFF'),
  ('dubai-basketball','euroleague','Dubai Basketball','#000000','#C9A961'), -- placeholder, unconfirmed (new 2024 franchise)
  ('fenerbahce','euroleague','Fenerbahçe','#002868','#FFC72C'),
  ('hapoel-tel-aviv','euroleague','Hapoel Tel Aviv','#C8102E','#FFFFFF'),
  ('baskonia','euroleague','Baskonia','#00843D','#FFFFFF'),
  ('asvel','euroleague','ASVEL','#C8102E','#000000'),
  ('maccabi-tel-aviv','euroleague','Maccabi Tel Aviv','#FFC72C','#002868'),
  ('olympiacos','euroleague','Olympiacos','#C8102E','#FFFFFF'),
  ('panathinaikos','euroleague','Panathinaikos','#00843D','#FFFFFF'),
  ('paris-basketball','euroleague','Paris Basketball','#002868','#C8102E'), -- placeholder, unconfirmed (recent franchise)
  ('partizan','euroleague','Partizan','#000000','#FFFFFF'),
  ('real-madrid','euroleague','Real Madrid','#FFFFFF','#C9A961'),
  ('valencia-basket','euroleague','Valencia Basket','#F58025','#000000'),
  ('virtus-bologna','euroleague','Virtus Bologna','#000000','#FFFFFF'),
  ('zalgiris','euroleague','Žalgiris','#00843D','#FFFFFF')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color;
