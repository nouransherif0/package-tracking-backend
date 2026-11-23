-- database initialization script
-- creates tables and seeds default users


CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  phone VARCHAR(20),
  password VARCHAR(255),
  role VARCHAR(20) DEFAULT 'user'
);


CREATE TABLE IF NOT EXISTS orders (
  id SERIAL PRIMARY KEY,
  userid INT,
  courierid INT,
  pickup VARCHAR(255),
  dropoff VARCHAR(255),
  details TEXT,
  deliverytime VARCHAR(50),
  status VARCHAR(20) DEFAULT 'Pending'
);


CREATE TABLE IF NOT EXISTS order_status_history (
  id SERIAL PRIMARY KEY,
  orderid INT,
  status VARCHAR(20),
  changedby INT,
  changedat TIMESTAMP DEFAULT NOW()
);



-- seed default accounts
-- passwords:
-- admin123 -> $2b$10$wC9X/5bi7EgAp0aKm2bc7e3COLU6IkU0HkVdd43rW45uiqNAfY4CW
-- courier123 -> $2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm
-- user123 -> $2b$10$7mTMS3M4Zmh4fyKZEjJ3quapG1uy.RWUDckU5y.q4tJEuBqAGstLe

INSERT INTO users (name, email, phone, password, role) 
VALUES 
  ('admin', 'admin@gmail.com', '01000000001', '$2b$10$wC9X/5bi7EgAp0aKm2bc7e3COLU6IkU0HkVdd43rW45uiqNAfY4CW', 'admin'),
  ('courier one', 'courier1@gmail.com', '01000000002', '$2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm', 'courier'),
  ('courier two', 'courier2@gmail.com', '01000000003', '$2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm', 'courier'),
  ('user one', 'user1@gmail.com', '01000000004', '$2b$10$7mTMS3M4Zmh4fyKZEjJ3quapG1uy.RWUDckU5y.q4tJEuBqAGstLe', 'user')
ON CONFLICT (email) DO NOTHING;



-- initial sample orders for testing
INSERT INTO orders (userid, courierid, pickup, dropoff, details, deliverytime, status)
VALUES
  (4, NULL, 'Maadi, Cairo', 'New Cairo', 'Documents parcel', '2026-12-01T12:00', 'Pending'),
  (4, 2, 'Zayed', 'Mohandeseen', 'Electronics package', '2026-11-20T14:00', 'In Transit'),
  (4, 2, 'Nasr City', 'Maadi', 'Clothes delivery', '2026-11-15T10:00', 'Delivered');


INSERT INTO order_status_history (orderid, status, changedby)
VALUES
  (1, 'Pending', 4),
  (2, 'Pending', 4),
  (2, 'Assigned', 1),
  (2, 'In Transit', 2),
  (3, 'Pending', 4),
  (3, 'Delivered', 2);
