-- ==========================================================
-- Smart Parking Reservation System Database Schema
-- Database: smart_parking
-- Compatibility: MySQL 5.7+ / MySQL 8.0+ / MariaDB 10.4+
-- ==========================================================

DROP DATABASE IF EXISTS smart_parking;
CREATE DATABASE smart_parking CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE smart_parking;

-- ----------------------------------------------------------
-- 1. Table: admins
-- ----------------------------------------------------------
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL DEFAULT 'Admin',
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------
-- 2. Table: users
-- ----------------------------------------------------------
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    vehicle_number VARCHAR(30) NOT NULL,
    vehicle_type VARCHAR(30) NOT NULL,
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------
-- 3. Table: parking_slots
-- ----------------------------------------------------------
CREATE TABLE parking_slots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slot_number VARCHAR(20) NOT NULL UNIQUE,
    parking_area VARCHAR(50) NOT NULL,
    floor VARCHAR(20) NOT NULL,
    vehicle_type VARCHAR(30) NOT NULL, -- Car, Bike, EV
    slot_type VARCHAR(30) NOT NULL,    -- Standard, Compact, EV Charging, Disabled, VIP
    status ENUM('Available', 'Reserved', 'Occupied', 'Maintenance') DEFAULT 'Available',
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------
-- 4. Table: reservations
-- ----------------------------------------------------------
CREATE TABLE reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_code VARCHAR(50) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    slot_id INT NOT NULL,
    vehicle_number VARCHAR(30) NOT NULL,
    vehicle_type VARCHAR(30) NOT NULL,
    reservation_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    status ENUM('Pending', 'Confirmed', 'Active', 'Completed', 'Cancelled', 'Rejected') DEFAULT 'Confirmed',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_res_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_res_slot FOREIGN KEY (slot_id) REFERENCES parking_slots(id) ON DELETE CASCADE,
    INDEX idx_res_conflict (slot_id, reservation_date, status),
    INDEX idx_res_user (user_id),
    INDEX idx_res_code (reservation_code)
) ENGINE=InnoDB;

-- ==========================================================
-- SEED DATA
-- Passwords below are SHA-256 hashes of:
-- asvathan27 -> f76f3c685c7af8dcf28ef56108de548a0ed8a136fd470d8510c62dad111df373
-- User@123   -> 3e7c19576488862816f13b512cacf3e4ba97dd97243ea0bd6a2ad1642d86ba72
-- ==========================================================

-- Seed Admins
INSERT INTO admins (name, username, email, password) VALUES
('Asvathan M', 'Asvathan', 'parkmate27@gmail.com', 'f76f3c685c7af8dcf28ef56108de548a0ed8a136fd470d8510c62dad111df373');

-- Seed Users
INSERT INTO users (name, email, phone, username, password, vehicle_number, vehicle_type, role) VALUES
('John Doe', 'john@example.com', '+1-555-0101', 'john_doe', '3e7c19576488862816f13b512cacf3e4ba97dd97243ea0bd6a2ad1642d86ba72', 'ABC-1234', 'Car', 'USER'),
('Sarah Smith', 'sarah@example.com', '+1-555-0102', 'sarah_smith', '3e7c19576488862816f13b512cacf3e4ba97dd97243ea0bd6a2ad1642d86ba72', 'EV-5678', 'EV', 'USER'),
('Alex Rider', 'alex@example.com', '+1-555-0103', 'alex_rider', '3e7c19576488862816f13b512cacf3e4ba97dd97243ea0bd6a2ad1642d86ba72', 'BK-9988', 'Bike', 'USER');

-- Seed Parking Slots
INSERT INTO parking_slots (slot_number, parking_area, floor, vehicle_type, slot_type, status, description) VALUES
-- Ground Floor
('G-01', 'North Wing', 'Ground Floor', 'Car', 'Standard', 'Available', 'Near main automated entrance barrier with rapid barrier pass'),
('G-02', 'North Wing', 'Ground Floor', 'Car', 'Standard', 'Available', 'Wide stall next to elevator lobby with smart overhead ultrasonic sensor'),
('G-03', 'North Wing', 'Ground Floor', 'EV', 'EV Charging', 'Available', 'High-speed Level 2 22kW fast charger with automated cable reel'),
('G-04', 'North Wing', 'Ground Floor', 'EV', 'EV Charging', 'Occupied', 'Tesla & CCS2 compatible fast charger with IoT status LED indicator'),
('G-05', 'South Wing', 'Ground Floor', 'Bike', 'Standard', 'Available', 'Dedicated motorcycle bay with anchor lock and weatherproof canopy'),
('G-06', 'South Wing', 'Ground Floor', 'Bike', 'Standard', 'Reserved', 'Motorcycle bay with automatic plate scanning camera overhead'),

-- 1st Floor
('F1-01', 'East Wing', '1st Floor', 'Car', 'Standard', 'Available', 'Central aisle parking stall close to stairwell A'),
('F1-02', 'East Wing', '1st Floor', 'Car', 'Standard', 'Available', 'Spacious stall with rubber bumper stops and magnetic ground loop sensor'),
('F1-03', 'East Wing', '1st Floor', 'Car', 'Compact', 'Available', 'Compact vehicle slot optimal for hatchbacks and mini sedans'),
('F1-04', 'East Wing', '1st Floor', 'EV', 'EV Charging', 'Available', 'Equipped with smart payment card tap and 11kW Type 2 AC charger'),
('F1-05', 'West Wing', '1st Floor', 'Car', 'Standard', 'Occupied', 'Covered parking with direct access to retail bridge'),
('F1-06', 'West Wing', '1st Floor', 'Car', 'Disabled', 'Available', 'Extra-wide accessible bay with ramp access and emergency assistance button'),

-- 2nd Floor
('F2-01', 'Central Deck', '2nd Floor', 'Car', 'Standard', 'Available', 'Scenic open-deck stall with solar canopy overhead'),
('F2-02', 'Central Deck', '2nd Floor', 'Car', 'Standard', 'Available', 'Standard sedan bay with license plate recognition integration'),
('F2-03', 'Central Deck', '2nd Floor', 'Car', 'Compact', 'Available', 'Compact stall near security patrol booth'),
('F2-04', 'Central Deck', '2nd Floor', 'Bike', 'Standard', 'Available', 'Two-wheeler bay with solar night-lighting'),
('F2-05', 'Central Deck', '2nd Floor', 'Car', 'Standard', 'Maintenance', 'Temporarily offline for sensor calibration and line repainting'),
('F2-06', 'Central Deck', '2nd Floor', 'Car', 'Standard', 'Available', 'Quiet upper deck slot with wide turning radius'),

-- Basement / VIP
('B1-01', 'Executive Bay', 'Basement 1', 'Car', 'VIP', 'Reserved', 'Reserved executive VIP suite with personal valet intercom'),
('B1-02', 'Executive Bay', 'Basement 1', 'EV', 'EV Charging', 'Available', 'Ultra-fast 50kW DC fast charging bay for premium electric vehicles'),
('B1-03', 'Service Wing', 'Basement 1', 'Car', 'Standard', 'Available', 'Underground climate-controlled bay with 24/7 CCTV surveillance'),
('B1-04', 'Service Wing', 'Basement 1', 'Car', 'Standard', 'Available', 'Wide parking slot near basement express exit ramp');

-- Seed Sample Reservations
INSERT INTO reservations (reservation_code, user_id, slot_id, vehicle_number, vehicle_type, reservation_date, start_time, end_time, status, notes) VALUES
('RES-2026-98101', 1, 6, 'ABC-1234', 'Bike', CURRENT_DATE(), '09:00:00', '12:00:00', 'Confirmed', 'Morning business meeting reservation at City Tower'),
('RES-2026-98102', 2, 4, 'EV-5678', 'EV', CURRENT_DATE(), '10:00:00', '14:00:00', 'Active', 'Fast charging requested while attending conference'),
('RES-2026-98103', 1, 19, 'ABC-1234', 'Car', CURRENT_DATE(), '16:00:00', '19:00:00', 'Confirmed', 'Executive VIP parking reservation for evening banquet'),
('RES-2026-98088', 3, 5, 'BK-9988', 'Bike', DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY), '11:00:00', '13:30:00', 'Completed', 'Past booking checked out smoothly'),
('RES-2026-98075', 2, 1, 'EV-5678', 'Car', DATE_SUB(CURRENT_DATE(), INTERVAL 2 DAY), '14:00:00', '17:00:00', 'Cancelled', 'Cancelled due to trip rescheduling');
