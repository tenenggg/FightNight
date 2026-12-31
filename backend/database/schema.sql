USE fightnight;

CREATE TABLE users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(30) NOT NULL UNIQUE,
  email VARCHAR(255) NULL UNIQUE,             -- required at sign-up, NULL once deleted
  password_hash VARCHAR(255) NULL,            -- bcrypt hash, NULL if Google login only
  google_id VARCHAR(255) NULL UNIQUE,         -- NULL until they use Google login
  display_name VARCHAR(60) NOT NULL,          -- starts as the username
  phone VARCHAR(20) NULL UNIQUE,              -- saved as +60123456789
  role ENUM('user','admin') NOT NULL DEFAULT 'user',
  telegram_chat_id BIGINT NULL,               -- NULL until they connect the bot
  telegram_link_code VARCHAR(64) NULL UNIQUE, -- one-time code used to connect
  token_version INT UNSIGNED NOT NULL DEFAULT 0, -- add 1 to log out every device
  deleted_at DATETIME NULL,                   -- set when an admin deletes the user
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE password_resets (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NOT NULL,
  token_hash CHAR(64) NOT NULL UNIQUE,        -- SHA-256 of the code in the email link
  expires_at DATETIME NOT NULL,               -- 30 minutes after it was made
  used_at DATETIME NULL,                      -- each link works once
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE categories (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(40) NOT NULL UNIQUE            -- MMA, Muay Thai, Boxing
);

CREATE TABLE weight_classes (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id INT UNSIGNED NOT NULL,          -- each sport has its own classes
  name VARCHAR(40) NOT NULL,
  limit_kg DECIMAL(5,2) NULL,
  UNIQUE (category_id, name),
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE events (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id INT UNSIGNED NOT NULL,
  name VARCHAR(120) NOT NULL,
  description TEXT NULL,
  venue VARCHAR(120) NOT NULL,
  event_date DATETIME NOT NULL,
  poster_url VARCHAR(500) NULL,
  status ENUM('active','cancelled') NOT NULL DEFAULT 'active',
  popular_rank TINYINT UNSIGNED NULL,         -- NULL = not on dashboard, 1 = first
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX (status, event_date),                 -- event list sorted by date
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE fights (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id INT UNSIGNED NOT NULL,
  weight_class_id INT UNSIGNED NOT NULL,
  fighter_a VARCHAR(80) NOT NULL,
  fighter_b VARCHAR(80) NOT NULL,
  bout_order TINYINT UNSIGNED NOT NULL,       -- 1 = main event
  UNIQUE (event_id, bout_order),
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
  FOREIGN KEY (weight_class_id) REFERENCES weight_classes(id)
);













CREATE TABLE payments (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NOT NULL,
  event_id INT UNSIGNED NOT NULL,
  amount_sen INT UNSIGNED NOT NULL,           -- RM150.00 = 15000
  status ENUM('pending','paid','expired','cancelled','refunded') NOT NULL DEFAULT 'pending',
  stripe_session_id VARCHAR(255) NULL UNIQUE,
  paid_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (event_id) REFERENCES events(id)
);

CREATE TABLE sections (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id INT UNSIGNED NOT NULL,
  name VARCHAR(40) NOT NULL,                  -- VIP, Ringside, Standard
  price_sen INT UNSIGNED NOT NULL,
  row_count TINYINT UNSIGNED NOT NULL,
  seats_per_row TINYINT UNSIGNED NOT NULL,
  UNIQUE (event_id, name),
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);

CREATE TABLE seats (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  section_id INT UNSIGNED NOT NULL,
  row_label VARCHAR(3) NOT NULL,              -- A, B, C
  seat_number TINYINT UNSIGNED NOT NULL,
  status ENUM('available','held','booked') NOT NULL DEFAULT 'available',
  held_payment_id INT UNSIGNED NULL,          -- payment that holds or bought this seat
  held_until DATETIME NULL,
  UNIQUE (section_id, row_label, seat_number),
  INDEX (status, held_until),                 -- finds old holds quickly
  FOREIGN KEY (section_id) REFERENCES sections(id) ON DELETE CASCADE,
  FOREIGN KEY (held_payment_id) REFERENCES payments(id)
);

CREATE TABLE bookings (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  payment_id INT UNSIGNED NOT NULL UNIQUE,    -- one payment makes one booking
  reference VARCHAR(12) NOT NULL UNIQUE,      -- shown to the user, e.g. FN-7K3Q9X
  status ENUM('confirmed','cancelled') NOT NULL DEFAULT 'confirmed',
  cancelled_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (payment_id) REFERENCES payments(id)
);

CREATE TABLE booking_seats (
  booking_id INT UNSIGNED NOT NULL,
  seat_id INT UNSIGNED NOT NULL,
  price_sen INT UNSIGNED NOT NULL,            -- price on the day they paid
  is_active TINYINT UNSIGNED NULL DEFAULT 1,  -- 1 = in use, NULL = booking cancelled
  PRIMARY KEY (booking_id, seat_id),
  UNIQUE (seat_id, is_active),                -- a seat has only one active booking
  FOREIGN KEY (booking_id) REFERENCES bookings(id),
  FOREIGN KEY (seat_id) REFERENCES seats(id)
);
