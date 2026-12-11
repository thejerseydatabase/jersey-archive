-- Adds Division 2 (Sweden) as a more-tier football competition -
-- Sweden's 4th tier, split into its 6 current regional groups
-- (Norrland, Norra Svealand, Södra Svealand, Norra Götaland,
-- Västra Götaland, Södra Götaland), 14 clubs each
-- (https://en.wikipedia.org/wiki/Division_2_(Swedish_football)).
--
-- This is the largest/lowest tier in this batch (84 clubs) - team
-- names are as currently listed on the page, but colors are
-- rotating placeholders only, not individually researched given the
-- scale - double-check/replace if you know the real ones.
--
-- Safe to re-run.

insert into competitions (slug, sport_slug, name, tier, region_group) values
  ('division-2-sweden','football','Division 2','more','Sweden')
on conflict (slug) do nothing;

insert into teams (slug, competition_slug, name, primary_color, secondary_color, conference) values
  ('bodens-bk','division-2-sweden','Bodens BK','#C8102E','#FFFFFF','Norrland'),
  ('fr-nsta-ik','division-2-sweden','Fränsta IK','#002868','#FFD700','Norrland'),
  ('friska-viljor-fc','division-2-sweden','Friska Viljor FC','#00843D','#FFFFFF','Norrland'),
  ('gottne-if','division-2-sweden','Gottne IF','#000000','#FFD700','Norrland'),
  ('kubikenborgs-if','division-2-sweden','Kubikenborgs IF','#FFD700','#000000','Norrland'),
  ('lucksta-if','division-2-sweden','Lucksta IF','#6A0032','#FFFFFF','Norrland'),
  ('ifk-lule','division-2-sweden','IFK Luleå','#002868','#FFFFFF','Norrland'),
  ('ifk-stersund','division-2-sweden','IFK Östersund','#C8102E','#000000','Norrland'),
  ('skellefte-ff','division-2-sweden','Skellefteå FF','#00843D','#000000','Norrland'),
  ('storfors-aik','division-2-sweden','Storfors AIK','#4A2C2A','#FFFFFF','Norrland'),
  ('t-fte-ik','division-2-sweden','Täfteå IK','#FFBF00','#000000','Norrland'),
  ('team-tg-ff','division-2-sweden','Team TG FF','#002B5C','#FFD700','Norrland'),
  ('ume-fc-akademi','division-2-sweden','Umeå FC Akademi','#6F1D32','#C9A961','Norrland'),
  ('ifk-ume','division-2-sweden','IFK Umeå','#008080','#FFFFFF','Norrland'),
  ('ngby-if','division-2-sweden','Ängby IF','#5B2A86','#FFFFFF','Norra Svealand'),
  ('bollstan-s-sk','division-2-sweden','Bollstanäs SK','#002147','#C4D8E2','Norra Svealand'),
  ('enskede-ik','division-2-sweden','Enskede IK','#C8102E','#FFFFFF','Norra Svealand'),
  ('falu-bs','division-2-sweden','Falu BS','#002868','#FFD700','Norra Svealand'),
  ('ik-franke','division-2-sweden','IK Franke','#00843D','#FFFFFF','Norra Svealand'),
  ('fc-gute','division-2-sweden','FC Gute','#000000','#FFD700','Norra Svealand'),
  ('helges-if','division-2-sweden','Helges IF','#FFD700','#000000','Norra Svealand'),
  ('korsn-s-if','division-2-sweden','Korsnäs IF','#6A0032','#FFFFFF','Norra Svealand'),
  ('kungs-ngens-if','division-2-sweden','Kungsängens IF','#002868','#FFFFFF','Norra Svealand'),
  ('ifk-liding','division-2-sweden','IFK Lidingö','#C8102E','#000000','Norra Svealand'),
  ('skiljebo-sk','division-2-sweden','Skiljebo SK','#00843D','#000000','Norra Svealand'),
  ('sunnersta-aif','division-2-sweden','Sunnersta AIF','#4A2C2A','#FFFFFF','Norra Svealand'),
  ('t-by-fk','division-2-sweden','Täby FK','#FFBF00','#000000','Norra Svealand'),
  ('viggbyholms-ik','division-2-sweden','Viggbyholms IK','#002B5C','#FFD700','Norra Svealand'),
  ('if-eker-rebro','division-2-sweden','IF Eker Örebro','#6F1D32','#C9A961','Södra Svealand'),
  ('foc-farsta','division-2-sweden','FoC Farsta','#008080','#FFFFFF','Södra Svealand'),
  ('fittja-if','division-2-sweden','Fittja IF','#5B2A86','#FFFFFF','Södra Svealand'),
  ('bk-forward','division-2-sweden','BK Forward','#002147','#C4D8E2','Södra Svealand'),
  ('ifk-haninge','division-2-sweden','IFK Haninge','#C8102E','#FFFFFF','Södra Svealand'),
  ('karlslunds-if','division-2-sweden','Karlslunds IF','#002868','#FFD700','Södra Svealand'),
  ('nacka-fc','division-2-sweden','Nacka FC','#00843D','#FFFFFF','Södra Svealand'),
  ('nyk-pings-bis','division-2-sweden','Nyköpings BIS','#000000','#FFD700','Södra Svealand'),
  ('rebro-syrianska-if','division-2-sweden','Örebro Syrianska IF','#FFD700','#000000','Södra Svealand'),
  ('r-gsveds-if','division-2-sweden','Rågsveds IF','#6A0032','#FFFFFF','Södra Svealand'),
  ('ik-sleipner','division-2-sweden','IK Sleipner','#002868','#FFFFFF','Södra Svealand'),
  ('smedby-ais','division-2-sweden','Smedby AIS','#C8102E','#000000','Södra Svealand'),
  ('if-sylvia','division-2-sweden','IF Sylvia','#00843D','#000000','Södra Svealand'),
  ('syrianska-fc','division-2-sweden','Syrianska FC','#4A2C2A','#FFFFFF','Södra Svealand'),
  ('ahlafors-if','division-2-sweden','Ahlafors IF','#FFBF00','#000000','Norra Götaland'),
  ('grebbestads-if','division-2-sweden','Grebbestads IF','#002B5C','#FFD700','Norra Götaland'),
  ('herrestads-aif','division-2-sweden','Herrestads AIF','#6F1D32','#C9A961','Norra Götaland'),
  ('husqvarna-ff','division-2-sweden','Husqvarna FF','#008080','#FFFFFF','Norra Götaland'),
  ('if-karlstad-fotbollsutveckling','division-2-sweden','IF Karlstad Fotbollsutveckling','#5B2A86','#FFFFFF','Norra Götaland'),
  ('ifk-kumla','division-2-sweden','IFK Kumla','#002147','#C4D8E2','Norra Götaland'),
  ('lidk-pings-fk','division-2-sweden','Lidköpings FK','#C8102E','#FFFFFF','Norra Götaland'),
  ('motala-aif','division-2-sweden','Motala AIF','#002868','#FFD700','Norra Götaland'),
  ('skara-fc','division-2-sweden','Skara FC','#00843D','#FFFFFF','Norra Götaland'),
  ('ifk-sk-vde','division-2-sweden','IFK Skövde','#000000','#FFD700','Norra Götaland'),
  ('stenungsunds-if','division-2-sweden','Stenungsunds IF','#FFD700','#000000','Norra Götaland'),
  ('ik-tord','division-2-sweden','IK Tord','#6A0032','#FFFFFF','Norra Götaland'),
  ('v-nersborgs-fk','division-2-sweden','Vänersborgs FK','#002868','#FFFFFF','Norra Götaland'),
  ('v-nersborgs-if','division-2-sweden','Vänersborgs IF','#C8102E','#000000','Norra Götaland'),
  ('storps-ff','division-2-sweden','Åstorps FF','#00843D','#000000','Västra Götaland'),
  ('bk-astrio','division-2-sweden','BK Astrio','#4A2C2A','#FFFFFF','Västra Götaland'),
  ('if-b-ljan-falkenberg','division-2-sweden','IF Böljan Falkenberg','#FFBF00','#000000','Västra Götaland'),
  ('dalstorp-if','division-2-sweden','Dalstorp IF','#002B5C','#FFD700','Västra Götaland'),
  ('galtab-cks-bk','division-2-sweden','Galtabäcks BK','#6F1D32','#C9A961','Västra Götaland'),
  ('hestrafors-if','division-2-sweden','Hestrafors IF','#008080','#FFFFFF','Västra Götaland'),
  ('jonsereds-if','division-2-sweden','Jonsereds IF','#5B2A86','#FFFFFF','Västra Götaland'),
  ('ik-kongah-lla','division-2-sweden','IK Kongahälla','#002147','#C4D8E2','Västra Götaland'),
  ('landvetter-is','division-2-sweden','Landvetter IS','#C8102E','#FFFFFF','Västra Götaland'),
  ('lindome-gif','division-2-sweden','Lindome GIF','#002868','#FFD700','Västra Götaland'),
  ('onsala-bk','division-2-sweden','Onsala BK','#00843D','#FFFFFF','Västra Götaland'),
  ('qviding-fif','division-2-sweden','Qviding FIF','#000000','#FFD700','Västra Götaland'),
  ('torslanda-ik','division-2-sweden','Torslanda IK','#FFD700','#000000','Västra Götaland'),
  ('v-stra-fr-lunda-if','division-2-sweden','Västra Frölunda IF','#6A0032','#FFFFFF','Västra Götaland'),
  ('ifk-berga','division-2-sweden','IFK Berga','#002868','#FFFFFF','Södra Götaland'),
  ('ifk-karlshamn','division-2-sweden','IFK Karlshamn','#C8102E','#000000','Södra Götaland'),
  ('fk-karlskrona','division-2-sweden','FK Karlskrona','#00843D','#000000','Södra Götaland'),
  ('lilla-torg-ff','division-2-sweden','Lilla Torg FF','#4A2C2A','#FFFFFF','Södra Götaland'),
  ('linero-if','division-2-sweden','Linero IF','#FFBF00','#000000','Södra Götaland'),
  ('nosaby-if','division-2-sweden','Nosaby IF','#002B5C','#FFD700','Södra Götaland'),
  ('oskarshamns-aik','division-2-sweden','Oskarshamns AIK','#6F1D32','#C9A961','Södra Götaland'),
  ('sterlen-ff','division-2-sweden','Österlen FF','#008080','#FFFFFF','Södra Götaland'),
  ('r-ppe-goif','division-2-sweden','Räppe GoIF','#5B2A86','#FFFFFF','Södra Götaland'),
  ('s-lvesborgs-gif','division-2-sweden','Sölvesborgs GIF','#002147','#C4D8E2','Södra Götaland'),
  ('staffanstorp-united-fc','division-2-sweden','Staffanstorp United FC','#C8102E','#FFFFFF','Södra Götaland'),
  ('torns-if','division-2-sweden','Torns IF','#002868','#FFD700','Södra Götaland'),
  ('ifk-trelleborg','division-2-sweden','IFK Trelleborg','#00843D','#FFFFFF','Södra Götaland'),
  ('v-xj-norra-if','division-2-sweden','Växjö Norra IF','#000000','#FFD700','Södra Götaland')
on conflict (competition_slug, slug) do update
  set primary_color = excluded.primary_color, secondary_color = excluded.secondary_color, conference = excluded.conference;
