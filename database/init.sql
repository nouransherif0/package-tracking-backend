-- db initialization script
-- creating tables & seeds default usrs


create table if not exists users (
  id serial primary key ,
   name varchar(100),
  email varchar(100) unique ,
    phone varchar(20),
  password varchar(255),
   role varchar(20) default 'user'
) ;



create table if not exists orders (
  id serial primary key,
   userid int ,
  courierid int,
   pickup varchar(255) ,
  dropoff varchar(255),
   details text,
    deliverytime varchar(50) ,
  status varchar(20) default 'Pending'
) ;




create table if not exists order_status_history (
   id serial primary key ,
  orderid int,
   status varchar(20) ,
  changedby int ,
    changedat timestamp default now()
) ;





-- seed default accounts
-- passwords:
-- admin123 -> $2b$10$wC9X/5bi7EgAp0aKm2bc7e3COLU6IkU0HkVdd43rW45uiqNAfY4CW
-- courier123 -> $2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm
-- user123 -> $2b$10$7mTMS3M4Zmh4fyKZEjJ3quapG1uy.RWUDckU5y.q4tJEuBqAGstLe

insert into users (name, email, phone, password, role) 
values 
  ('admin', 'admin@gmail.com', '01000000001', '$2b$10$wC9X/5bi7EgAp0aKm2bc7e3COLU6IkU0HkVdd43rW45uiqNAfY4CW', 'admin') ,
   ('courier one', 'courier1@gmail.com', '01000000002', '$2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm', 'courier') ,
  ('courier two', 'courier2@gmail.com', '01000000003', '$2b$10$6K5wP0JMizlR.wZYfQATgOg/CwgIv5ioDNClbc2nKSu/oadL.BPZm', 'courier') ,
    ('user one', 'user1@gmail.com', '01000000004', '$2b$10$7mTMS3M4Zmh4fyKZEjJ3quapG1uy.RWUDckU5y.q4tJEuBqAGstLe', 'user')
on conflict (email) do nothing ;





-- initial sample orders for testing
insert into orders (userid, courierid, pickup, dropoff, details, deliverytime, status)
values
   (4, null, 'Maadi, Cairo', 'New Cairo', 'Documents parcel', '2026-12-01T12:00', 'Pending') ,
  (4, 2, 'Zayed', 'Mohandeseen', 'Electronics package', '2026-11-20T14:00', 'In Transit') ,
    (4, 2, 'Nasr City', 'Maadi', 'Clothes delivery', '2026-11-15T10:00', 'Delivered') ;



insert into order_status_history (orderid, status, changedby)
values
  (1, 'Pending', 4) ,
   (2, 'Pending', 4),
  (2, 'Assigned', 1) ,
   (2, 'In Transit', 2),
    (3, 'Pending', 4),
  (3, 'Delivered', 2) ;
