-- EcoCycle - E-Waste Collection and Recycling Coordination Platform
-- MySQL Database Schema

CREATE DATABASE IF NOT EXISTS ewaste_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE ewaste_db;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS request_history;
DROP TABLE IF EXISTS recycling_records;
DROP TABLE IF EXISTS pickup_schedules;
DROP TABLE IF EXISTS request_items;
DROP TABLE IF EXISTS ewaste_requests;
DROP TABLE IF EXISTS recycler_categories;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS recycler_profiles;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;

-- 1. Users table
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(180) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  phone VARCHAR(30) NULL,
  address VARCHAR(255) NULL,
  city VARCHAR(100) NULL,
  pincode VARCHAR(20) NULL,
  role ENUM('USER', 'RECYCLER', 'ADMIN') NOT NULL DEFAULT 'USER',
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  reward_points INT NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_email (email),
  INDEX idx_users_role_active (role, is_active),
  INDEX idx_users_city_pincode (city, pincode)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Recycler profiles table
CREATE TABLE recycler_profiles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  organization_name VARCHAR(180) NOT NULL,
  license_number VARCHAR(100) NULL,
  contact_person VARCHAR(120) NULL,
  contact_phone VARCHAR(30) NULL,
  contact_email VARCHAR(180) NULL,
  service_address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  pincode VARCHAR(20) NOT NULL,
  service_area VARCHAR(255) NULL,
  service_radius_km INT NOT NULL DEFAULT 25,
  latitude DECIMAL(10, 7) NULL,
  longitude DECIMAL(10, 7) NULL,
  description TEXT NULL,
  approval_status ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
  approval_remarks VARCHAR(255) NULL,
  approved_by INT NULL,
  approved_at TIMESTAMP NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_recycler_user (user_id),
  INDEX idx_recycler_approval_city (approval_status, city, pincode),
  CONSTRAINT fk_recycler_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_recycler_approved_by FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. E-waste categories table
CREATE TABLE categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  slug VARCHAR(120) NOT NULL,
  description TEXT NULL,
  hazard_level ENUM('LOW', 'MEDIUM', 'HIGH') NOT NULL DEFAULT 'MEDIUM',
  points_per_kg INT NOT NULL DEFAULT 10,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_categories_name (name),
  UNIQUE KEY uq_categories_slug (slug),
  INDEX idx_categories_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Recycler accepted categories mapping table
CREATE TABLE recycler_categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  recycler_id INT NOT NULL,
  category_id INT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_recycler_category (recycler_id, category_id),
  INDEX idx_rc_category (category_id),
  CONSTRAINT fk_rc_recycler FOREIGN KEY (recycler_id) REFERENCES recycler_profiles(id) ON DELETE CASCADE,
  CONSTRAINT fk_rc_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. E-waste collection requests table
CREATE TABLE ewaste_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_code VARCHAR(30) NOT NULL,
  user_id INT NOT NULL,
  assigned_recycler_id INT NULL,
  pickup_address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  pincode VARCHAR(20) NOT NULL,
  preferred_pickup_date DATE NOT NULL,
  additional_notes TEXT NULL,
  total_estimated_weight_kg DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  status ENUM(
    'SUBMITTED',
    'ASSIGNED',
    'ACCEPTED',
    'SCHEDULED',
    'COLLECTED',
    'PROCESSING',
    'COMPLETED',
    'REJECTED',
    'CANCELLED'
  ) NOT NULL DEFAULT 'SUBMITTED',
  points_awarded INT NOT NULL DEFAULT 0,
  points_awarded_at TIMESTAMP NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_request_code (request_code),
  INDEX idx_requests_user_status (user_id, status),
  INDEX idx_requests_recycler_status (assigned_recycler_id, status),
  INDEX idx_requests_status_created (status, created_at),
  INDEX idx_requests_city_pincode (city, pincode),
  CONSTRAINT fk_requests_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
  CONSTRAINT fk_requests_recycler FOREIGN KEY (assigned_recycler_id) REFERENCES recycler_profiles(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Request items table (multiple items per collection request)
CREATE TABLE request_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_id INT NOT NULL,
  category_id INT NOT NULL,
  item_name VARCHAR(150) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  item_condition ENUM('WORKING', 'DAMAGED', 'NON_WORKING', 'BROKEN_PARTS') NOT NULL DEFAULT 'NON_WORKING',
  estimated_weight_kg DECIMAL(10, 2) NOT NULL,
  image_url VARCHAR(500) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_items_request (request_id),
  INDEX idx_items_category (category_id),
  CONSTRAINT fk_items_request FOREIGN KEY (request_id) REFERENCES ewaste_requests(id) ON DELETE CASCADE,
  CONSTRAINT fk_items_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Pickup schedules table
CREATE TABLE pickup_schedules (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_id INT NOT NULL,
  recycler_id INT NOT NULL,
  proposed_date DATE NOT NULL,
  proposed_time_slot VARCHAR(60) NOT NULL,
  collector_name VARCHAR(120) NULL,
  collector_phone VARCHAR(30) NULL,
  vehicle_number VARCHAR(40) NULL,
  schedule_status ENUM('PROPOSED', 'CONFIRMED', 'RESCHEDULED', 'IN_TRANSIT', 'COLLECTED', 'CANCELLED') NOT NULL DEFAULT 'PROPOSED',
  notes TEXT NULL,
  confirmed_at TIMESTAMP NULL,
  collected_at TIMESTAMP NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_pickup_request (request_id),
  INDEX idx_pickup_recycler_date (recycler_id, proposed_date),
  CONSTRAINT fk_pickup_request FOREIGN KEY (request_id) REFERENCES ewaste_requests(id) ON DELETE CASCADE,
  CONSTRAINT fk_pickup_recycler FOREIGN KEY (recycler_id) REFERENCES recycler_profiles(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8. Recycling records table
CREATE TABLE recycling_records (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_id INT NOT NULL,
  recycler_id INT NOT NULL,
  received_weight_kg DECIMAL(10, 2) NOT NULL,
  reusable_weight_kg DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  recycled_weight_kg DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  safe_disposal_weight_kg DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  processing_notes TEXT NULL,
  processed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_recycling_request (request_id),
  INDEX idx_recycling_recycler_date (recycler_id, processed_at),
  CONSTRAINT fk_recycling_request FOREIGN KEY (request_id) REFERENCES ewaste_requests(id) ON DELETE CASCADE,
  CONSTRAINT fk_recycling_recycler FOREIGN KEY (recycler_id) REFERENCES recycler_profiles(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 9. Request status audit history table
CREATE TABLE request_history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_id INT NOT NULL,
  previous_status VARCHAR(30) NULL,
  new_status VARCHAR(30) NOT NULL,
  updated_by INT NOT NULL,
  remarks TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_history_request_created (request_id, created_at),
  CONSTRAINT fk_history_request FOREIGN KEY (request_id) REFERENCES ewaste_requests(id) ON DELETE CASCADE,
  CONSTRAINT fk_history_user FOREIGN KEY (updated_by) REFERENCES users(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 10. In-app notifications table
CREATE TABLE notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  title VARCHAR(160) NOT NULL,
  message TEXT NOT NULL,
  type ENUM('INFO', 'SUCCESS', 'WARNING', 'ALERT') NOT NULL DEFAULT 'INFO',
  related_request_id INT NULL,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_notifications_user_read (user_id, is_read, created_at),
  CONSTRAINT fk_notifications_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_notifications_request FOREIGN KEY (related_request_id) REFERENCES ewaste_requests(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
