create database Cine_Magic;
use Cine_Magic;
CREATE TABLE movies (
    id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT,
    age_restriction INT DEFAULT 0, 
    CHECK (age_restriction IN (0, 13, 16, 18))
);
CREATE TABLE rooms (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    max_seats INT,
    status VARCHAR(50) DEFAULT 'active', 
    CHECK (status IN ('active', 'maintenance'))
);
CREATE TABLE showtimes (
    id INT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME,
    ticket_price DECIMAL(10, 2) CHECK (ticket_price >= 0),
    
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);
CREATE TABLE bookings (
    id INT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    booking_date DATETIME,
    
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);
INSERT INTO movies (id, title, duration_minutes, age_restriction) VALUES
(1, 'Dune: Part Two', 166, 13),
(2, 'Kung Fu Panda 4', 94, 0),
(3, 'Exhuma: Quật Mộ Trùng Tang', 134, 16),
(4, 'John Wick: Chapter 4', 169, 18);
INSERT INTO rooms (id, name, max_seats, status) VALUES
(1, 'Cinema 01 - IMAX', 300, 'active'),
(2, 'Cinema 02 - Standard', 150, 'active'),
(3, 'Cinema 03 - VIP', 50, 'maintenance');
INSERT INTO showtimes (id, movie_id, room_id, show_time, ticket_price) VALUES
(101, 1, 1, '2026-05-01 19:00:00', 150000.00), 
(102, 2, 2, '2026-05-01 10:00:00', 85000.00),  
(103, 3, 1, '2026-05-01 22:30:00', 120000.00), 
(104, 4, 2, '2026-05-02 20:00:00', 95000.00),  
(105, 1, 2, '2026-05-02 14:00:00', 95000.00); 
INSERT INTO bookings (id, showtime_id, customer_name, phone, booking_date) VALUES
(1, 101, 'Nguyen Van A', '0901234567', '2026-04-30 08:00:00'),
(2, 101, 'Tran Thi B', '0912345678', '2026-04-30 09:30:00'),
(3, 102, 'Le Van C', '0923456789', '2026-04-30 10:15:00'),
(4, 102, 'Pham Minh D', '0934567890', '2026-05-01 07:00:00'),
(5, 103, 'Hoang An', '0945678901', '2026-05-01 15:20:00'),
(6, 103, 'Do Chi', '0956789012', '2026-05-01 18:45:00'),
(7, 104, 'Ngo Bao', '0967890123', '2026-05-01 20:00:00'),
(8, 104, 'Vu Tu', '0978901234', '2026-05-01 21:10:00'),
(9, 105, 'Ly Na', '0989012345', '2026-05-02 09:00:00'),
(10, 105, 'Bui Duc', '0990123456', '2026-05-02 11:30:00');
UPDATE rooms 
SET status = 'maintenance' 
WHERE id = 1;
UPDATE showtimes 
SET room_id = 2 
WHERE room_id = 1;
DELETE FROM bookings 
WHERE phone = '0987654321';
DELETE FROM bookings 
WHERE showtime_id IN (
    SELECT id FROM showtimes WHERE movie_id = 3
);
DELETE FROM showtimes 
WHERE movie_id = 3;

DELETE FROM movies 
WHERE id = 3;