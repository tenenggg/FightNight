USE fightnight;

-- Sample data for development. Run schema.sql first, then run this file once.
-- The ids are written by hand so the foreign keys below are easy to follow.

INSERT INTO categories (id, name) VALUES
  (1, 'MMA'),
  (2, 'Muay Thai'),
  (3, 'Boxing');

INSERT INTO weight_classes (id, category_id, name, limit_kg) VALUES
  (1, 1, 'Bantamweight', 61.20),
  (2, 1, 'Lightweight',  70.30),
  (3, 1, 'Welterweight', 77.10),
  (4, 2, 'Lightweight',  61.23),
  (5, 2, 'Welterweight', 66.68),
  (6, 2, 'Middleweight', 72.57),
  (7, 3, 'Lightweight',  61.23),
  (8, 3, 'Welterweight', 66.68),
  (9, 3, 'Heavyweight',  NULL);               -- no upper limit

-- popular_rank: NULL = not on the dashboard, 1 = first
INSERT INTO events (id, category_id, name, description, venue, event_date, popular_rank) VALUES
  (1, 1, 'FightNight MMA 1: Kuala Lumpur', 'The first FightNight MMA card of the year.', 'Axiata Arena, Kuala Lumpur',     '2027-03-13 19:00:00', 1),
  (2, 2, 'Muay Thai Warriors',             'Five-round fights under full Muay Thai rules.', 'Stadium Titiwangsa, Kuala Lumpur', '2027-02-20 20:00:00', 2),
  (3, 3, 'Boxing Championship Night',      'A heavyweight main event and a welterweight co-main.', 'Axiata Arena, Kuala Lumpur', '2027-04-24 20:00:00', 3),
  (4, 1, 'FightNight MMA 2: Johor Bahru',  'FightNight MMA heads south.', 'Arena Larkin, Johor Bahru',                  '2027-06-05 19:00:00', NULL),
  (5, 2, 'Muay Thai Rising Stars',         'New talent looking to make a name.', 'SPICE Arena, Penang',                 '2027-05-15 19:30:00', NULL);

-- bout_order: 1 = main event. Fighter names are made up.
INSERT INTO fights (id, event_id, weight_class_id, fighter_a, fighter_b, bout_order) VALUES
  (1,  1, 2, 'Adam Rahman',    'Lucas Ferreira',  1),
  (2,  1, 1, 'Jason Lim',      'Marco Silvano',   2),
  (3,  2, 5, 'Petch Sornchai', 'Haziq Osman',     1),
  (4,  2, 4, 'Chai Wongsa',    'Daniel Tan',      2),
  (5,  3, 9, 'Victor Kane',    'Boris Malenko',   1),
  (6,  3, 8, 'Ryan Pillai',    'Mateo Cruzado',   2),
  (7,  4, 3, 'Farid Hakimi',   'Tom Becker',      1),
  (8,  4, 2, 'Kevin Wong',     'Arjun Nair',      2),
  (9,  5, 6, 'Somchai Dechit', 'Imran Yusof',     1),
  (10, 5, 5, 'Nat Kiatpon',    'Leon Hartley',    2);

-- price_sen is in sen: RM150.00 = 15000
INSERT INTO sections (id, event_id, name, price_sen, row_count, seats_per_row) VALUES
  (1,  1, 'VIP',      50000, 2, 8),
  (2,  1, 'Ringside', 30000, 3, 10),
  (3,  1, 'Standard', 15000, 5, 12),
  (4,  2, 'VIP',      35000, 2, 8),
  (5,  2, 'Standard', 10000, 5, 10),
  (6,  3, 'VIP',      60000, 2, 8),
  (7,  3, 'Ringside', 35000, 3, 10),
  (8,  3, 'Standard', 18000, 5, 12),
  (9,  4, 'VIP',      40000, 2, 8),
  (10, 4, 'Standard', 12000, 5, 10),
  (11, 5, 'VIP',      25000, 2, 6),
  (12, 5, 'Standard',  8000, 4, 10);
