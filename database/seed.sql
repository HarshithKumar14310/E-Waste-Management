-- EcoCycle - Demonstration Seed Data (Non-Admin)
-- Note: Admin accounts are NEVER seeded in seed.sql. Use `npm run db:seed-admin` in development.
-- Demo account password for all seeded USER and RECYCLER accounts: Demo@1234

USE ewaste_db;

-- 1. Default E-Waste Categories
INSERT INTO categories (id, name, slug, description, hazard_level, points_per_kg, is_active) VALUES
  (1, 'Mobile Phones', 'mobile-phones', 'Smartphones, feature phones, tablets, and handheld communication devices containing recoverable precious metals and lithium batteries.', 'HIGH', 25, TRUE),
  (2, 'Computers and Laptops', 'computers-and-laptops', 'Desktops, laptops, motherboards, RAM, CPUs, monitors, and workstation hardware.', 'MEDIUM', 20, TRUE),
  (3, 'Batteries', 'batteries', 'Lithium-ion, NiMH, lead-acid, UPS batteries, and laptop battery packs requiring specialized hazardous handling.', 'HIGH', 30, TRUE),
  (4, 'Chargers and Accessories', 'chargers-and-accessories', 'Power adapters, USB cables, keyboards, mice, routers, headphones, and docking stations.', 'LOW', 12, TRUE),
  (5, 'Televisions', 'televisions', 'LED, LCD, plasma, and CRT television sets and display panels.', 'HIGH', 15, TRUE),
  (6, 'Printers', 'printers', 'Inkjet, laser, multifunction printers, scanners, and toner hardware.', 'MEDIUM', 15, TRUE),
  (7, 'Other Electronics', 'other-electronics', 'Audio equipment, gaming consoles, small appliances, smart home hubs, and miscellaneous circuit boards.', 'MEDIUM', 10, TRUE);

-- 2. Demonstration User and Recycler Accounts (Password: Demo@1234)
INSERT INTO users (id, full_name, email, password_hash, phone, address, city, pincode, role, is_active, reward_points) VALUES
  (1, 'Aarav Sharma', 'aarav@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-9845011122', '42 MG Road, Indiranagar', 'Bengaluru', '560001', 'USER', TRUE, 290),
  (2, 'Priya Nair', 'priya@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-9845033344', '18 4th Block, Koramangala', 'Bengaluru', '560034', 'USER', TRUE, 220),
  (3, 'Rohan Deshmukh', 'rohan@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-9820055566', '701 Marine Lines', 'Mumbai', '400001', 'USER', TRUE, 180),
  (4, 'Vikram Menon', 'greenloop@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-8041234567', 'Plot 14, Peenya Industrial Area', 'Bengaluru', '560001', 'RECYCLER', TRUE, 0),
  (5, 'Meera Krishnan', 'ecoverde@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-8049876543', '88 Hosur Main Road, Adugodi', 'Bengaluru', '560034', 'RECYCLER', TRUE, 0),
  (6, 'Siddharth Kulkarni', 'mumbai.ewaste@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-2240112233', 'Unit 9, Ballard Estate', 'Mumbai', '400001', 'RECYCLER', TRUE, 0),
  (7, 'Ananya Joshi', 'pending.recycler@ecocycle.demo', '$2a$10$3crpbr4cpokU1B6CoTSq.ejRIscF/CV1k8.g.FWQR/4higDZxExVy', '+91-2026118899', '12 Shivajinagar Industrial Hub', 'Pune', '411001', 'RECYCLER', TRUE, 0);

-- 3. Recycler Profiles (3 Approved, 1 Pending Approval)
INSERT INTO recycler_profiles (
  id, user_id, organization_name, license_number, contact_person, contact_phone, contact_email,
  service_address, city, pincode, service_area, service_radius_km, latitude, longitude,
  description, approval_status, approval_remarks, approved_at
) VALUES
  (
    1, 4, 'GreenLoop E-Waste Recyclers Pvt. Ltd.', 'KSPCB-EW-2024-018', 'Vikram Menon', '+91-8041234567', 'greenloop@ecocycle.demo',
    'Plot 14, Peenya Industrial Area', 'Bengaluru', '560001', 'Indiranagar, MG Road, Peenya, Malleswaram, Koramangala', 30, 12.9716000, 77.5946000,
    'CPCB-authorized urban mining and certified IT asset disposition facility specializing in laptops, mobile devices, and battery neutralization.',
    'APPROVED', 'Verified KSPCB authorization and facility audit completed.', '2026-08-10 10:00:00'
  ),
  (
    2, 5, 'EcoVerde Circular Tech', 'KSPCB-EW-2025-042', 'Meera Krishnan', '+91-8049876543', 'ecoverde@ecocycle.demo',
    '88 Hosur Main Road, Adugodi', 'Bengaluru', '560034', 'Koramangala, HSR Layout, Electronic City, Jayanagar, Indiranagar', 25, 12.9352000, 77.6245000,
    'Full-spectrum electronics dismantling, component refurbishment, and zero-landfill CRT/LCD processing partner.',
    'APPROVED', 'Approved after compliance inspection.', '2026-08-15 14:30:00'
  ),
  (
    3, 6, 'Sahyadri Responsible Recycling', 'MPCB-EW-2024-109', 'Siddharth Kulkarni', '+91-2240112233', 'mumbai.ewaste@ecocycle.demo',
    'Unit 9, Ballard Estate', 'Mumbai', '400001', 'South Mumbai, Dadar, Bandra, Andheri, Lower Parel', 35, 19.0760000, 72.8777000,
    'ISO 14001 certified collection and PCB recovery center serving Mumbai metropolitan households and offices.',
    'APPROVED', 'Verified MPCB consent to operate.', '2026-09-01 09:15:00'
  ),
  (
    4, 7, 'VoltCycle Recovery Hub', 'MPCB-EW-2026-214', 'Ananya Joshi', '+91-2026118899', 'pending.recycler@ecocycle.demo',
    '12 Shivajinagar Industrial Hub', 'Pune', '411001', 'Shivajinagar, Kothrud, Hinjewadi, Baner', 20, 18.5204000, 73.8567000,
    'New regional collection hub focusing on lithium battery recovery, small consumer electronics, and office IT scrap.',
    'PENDING', 'Awaiting administrative verification of hazardous waste transport permit.', NULL
  );

-- 4. Recycler Accepted Categories
INSERT INTO recycler_categories (recycler_id, category_id) VALUES
  -- GreenLoop (1)
  (1, 1), (1, 2), (1, 3), (1, 4), (1, 6),
  -- EcoVerde (2) - all 7 categories
  (2, 1), (2, 2), (2, 3), (2, 4), (2, 5), (2, 6), (2, 7),
  -- Sahyadri (3)
  (3, 2), (3, 4), (3, 5), (3, 6), (3, 7),
  -- VoltCycle (4 - pending)
  (4, 1), (4, 2), (4, 3), (4, 4);

-- 5. Sample Collection Requests
INSERT INTO ewaste_requests (
  id, request_code, user_id, assigned_recycler_id, pickup_address, city, pincode,
  preferred_pickup_date, additional_notes, total_estimated_weight_kg, status, points_awarded, points_awarded_at, created_at
) VALUES
  (1, 'ECO-2026-0001', 1, 1, '42 MG Road, Indiranagar', 'Bengaluru', '560001', '2026-09-18', 'Old office laptops and dead smartphone batteries.', 14.50, 'COMPLETED', 290, '2026-09-20 17:00:00', '2026-09-15 09:30:00'),
  (2, 'ECO-2026-0002', 2, 2, '18 4th Block, Koramangala', 'Bengaluru', '560034', '2026-10-14', 'Broken 42-inch LED TV and old router.', 16.00, 'COMPLETED', 220, '2026-10-16 15:45:00', '2026-10-11 11:20:00'),
  (3, 'ECO-2026-0003', 3, 3, '701 Marine Lines', 'Mumbai', '400001', '2026-11-10', 'Laser printer and desktop tower from home studio.', 12.00, 'COMPLETED', 180, '2026-11-12 16:30:00', '2026-11-06 10:05:00'),
  (4, 'ECO-2026-0004', 1, 2, '42 MG Road, Indiranagar', 'Bengaluru', '560001', '2026-12-05', 'Assorted chargers, power bank, and tablet.', 4.80, 'COMPLETED', 0, NULL, '2026-12-02 14:10:00'),
  (5, 'ECO-2026-0005', 2, 2, '18 4th Block, Koramangala', 'Bengaluru', '560034', '2026-12-22', 'Two non-working laptops and spare UPS battery.', 11.50, 'SCHEDULED', 0, NULL, '2026-12-15 08:45:00'),
  (6, 'ECO-2026-0006', 1, 1, '42 MG Road, Indiranagar', 'Bengaluru', '560001', '2026-12-24', 'Retired smartphones and USB-C hubs.', 3.20, 'ASSIGNED', 0, NULL, '2026-12-16 16:00:00'),
  (7, 'ECO-2026-0007', 3, NULL, '701 Marine Lines', 'Mumbai', '400001', '2026-12-26', 'Old inkjet printer and gaming console.', 7.40, 'SUBMITTED', 0, NULL, '2026-12-17 12:15:00');

-- 6. Request Items
INSERT INTO request_items (request_id, category_id, item_name, quantity, item_condition, estimated_weight_kg) VALUES
  (1, 2, 'Dell Latitude E7470 Laptops', 3, 'NON_WORKING', 9.00),
  (1, 1, 'Pixel & Galaxy Smartphones', 4, 'DAMAGED', 1.50),
  (1, 3, 'Laptop & UPS Battery Packs', 3, 'NON_WORKING', 4.00),
  (2, 5, 'Samsung 42-inch LED Television', 1, 'BROKEN_PARTS', 14.50),
  (2, 4, 'Dual-band Wi-Fi Router & Cables', 2, 'WORKING', 1.50),
  (3, 6, 'HP LaserJet Pro Multifunction Printer', 1, 'NON_WORKING', 8.50),
  (3, 2, 'Custom Desktop Workstation Tower', 1, 'DAMAGED', 3.50),
  (4, 4, 'USB-C Chargers & Mechanical Keyboard', 5, 'WORKING', 2.30),
  (4, 3, 'Swollen 20000mAh Power Banks', 2, 'DAMAGED', 1.20),
  (4, 1, 'Old Android Tablet', 1, 'NON_WORKING', 1.30),
  (5, 2, 'ThinkPad & Pavilion Laptops', 2, 'NON_WORKING', 5.50),
  (5, 3, 'APC Home UPS Lead-Acid Battery', 1, 'NON_WORKING', 6.00),
  (6, 1, 'Retired Smartphones (iPhone 8, OnePlus 6)', 3, 'WORKING', 1.20),
  (6, 4, 'Laptop Chargers & HDMI Docks', 4, 'DAMAGED', 2.00),
  (7, 6, 'Canon Pixma Inkjet Printer', 1, 'NON_WORKING', 4.90),
  (7, 7, 'PlayStation 3 Console', 1, 'DAMAGED', 2.50);

-- 7. Pickup Schedules
INSERT INTO pickup_schedules (
  request_id, recycler_id, proposed_date, proposed_time_slot, collector_name, collector_phone, vehicle_number, schedule_status, notes, confirmed_at, collected_at
) VALUES
  (1, 1, '2026-09-18', '10:00 AM - 12:00 PM', 'Ramesh Gowda', '+91-9900112233', 'KA-01-EC-4410', 'COLLECTED', 'Collected with anti-static bins.', '2026-09-16 14:00:00', '2026-09-18 11:15:00'),
  (2, 2, '2026-10-14', '02:00 PM - 04:00 PM', 'Suresh Babu', '+91-9900445566', 'KA-05-EV-2281', 'COLLECTED', 'Padded van dispatched for TV panel.', '2026-10-12 11:00:00', '2026-10-14 15:10:00'),
  (3, 3, '2026-11-10', '11:00 AM - 01:00 PM', 'Prakash Patil', '+91-9819223344', 'MH-01-SR-8902', 'COLLECTED', 'Verified receipt issued at doorstep.', '2026-11-08 09:30:00', '2026-11-10 12:20:00'),
  (4, 2, '2026-12-05', '04:00 PM - 06:00 PM', 'Suresh Babu', '+91-9900445566', 'KA-05-EV-2281', 'COLLECTED', 'Battery isolation pouches used for power banks.', '2026-12-03 16:00:00', '2026-12-05 17:05:00'),
  (5, 2, '2026-12-22', '10:00 AM - 12:00 PM', 'Karthik Rao', '+91-9900778899', 'KA-05-EV-3109', 'CONFIRMED', 'Confirmed morning pickup slot.', '2026-12-16 10:15:00', NULL);

-- 8. Recycling Records (actual recorded weights)
INSERT INTO recycling_records (
  request_id, recycler_id, received_weight_kg, reusable_weight_kg, recycled_weight_kg, safe_disposal_weight_kg, processing_notes, processed_at
) VALUES
  (1, 1, 14.80, 4.20, 9.10, 1.50, 'Salvaged SSDs and RAM sticks for refurbishment; lithium cells sent to hydrometallurgical recovery; non-recoverable plastics safely neutralized.', '2026-09-20 17:00:00'),
  (2, 2, 16.20, 2.00, 11.40, 2.80, 'Router refurbished for community school; aluminum frame, copper coils, and glass separated; backlight mercury film encapsulated for safe disposal.', '2026-10-16 15:45:00'),
  (3, 3, 12.10, 3.10, 7.90, 1.10, 'Workstation PSU and RAM reused; steel chassis and PCB copper smelted; waste toner cartridges safely incinerated.', '2026-11-12 16:30:00'),
  (4, 2, 4.90, 1.40, 2.70, 0.80, 'Working cables and mechanical keyboard donated; lithium cells stabilized and disposed safely.', '2026-12-07 13:20:00');

-- 9. Request Status History
INSERT INTO request_history (request_id, previous_status, new_status, updated_by, remarks, created_at) VALUES
  (1, NULL, 'SUBMITTED', 1, 'Collection request submitted by Aarav Sharma.', '2026-09-15 09:30:00'),
  (1, 'SUBMITTED', 'ASSIGNED', 1, 'Matched with GreenLoop E-Waste Recyclers Pvt. Ltd.', '2026-09-15 10:15:00'),
  (1, 'ASSIGNED', 'ACCEPTED', 4, 'Accepted by GreenLoop E-Waste Recyclers.', '2026-09-15 14:00:00'),
  (1, 'ACCEPTED', 'SCHEDULED', 4, 'Pickup scheduled for 2026-09-18 (10:00 AM - 12:00 PM).', '2026-09-16 09:00:00'),
  (1, 'SCHEDULED', 'COLLECTED', 4, 'Collected 14.80 kg from Indiranagar.', '2026-09-18 11:15:00'),
  (1, 'COLLECTED', 'PROCESSING', 4, 'Sorting laptops and isolating batteries at Peenya facility.', '2026-09-19 10:00:00'),
  (1, 'PROCESSING', 'COMPLETED', 4, 'Recycling audit recorded and verified.', '2026-09-20 17:00:00'),

  (2, NULL, 'SUBMITTED', 2, 'Collection request submitted by Priya Nair.', '2026-10-11 11:20:00'),
  (2, 'SUBMITTED', 'ASSIGNED', 2, 'Matched with EcoVerde Circular Tech.', '2026-10-11 12:00:00'),
  (2, 'ASSIGNED', 'ACCEPTED', 5, 'Accepted by EcoVerde Circular Tech.', '2026-10-11 15:30:00'),
  (2, 'ACCEPTED', 'SCHEDULED', 5, 'Pickup scheduled for 2026-10-14 (02:00 PM - 04:00 PM).', '2026-10-12 09:45:00'),
  (2, 'SCHEDULED', 'COLLECTED', 5, 'Items collected by EcoVerde van.', '2026-10-14 15:10:00'),
  (2, 'COLLECTED', 'COMPLETED', 5, 'Material breakdown logged.', '2026-10-16 15:45:00'),

  (3, NULL, 'SUBMITTED', 3, 'Collection request submitted by Rohan Deshmukh.', '2026-11-06 10:05:00'),
  (3, 'SUBMITTED', 'ASSIGNED', 3, 'Assigned to Sahyadri Responsible Recycling.', '2026-11-06 11:00:00'),
  (3, 'ASSIGNED', 'ACCEPTED', 6, 'Accepted by Sahyadri Responsible Recycling.', '2026-11-06 16:00:00'),
  (3, 'ACCEPTED', 'SCHEDULED', 6, 'Pickup scheduled for 2026-11-10.', '2026-11-07 10:00:00'),
  (3, 'SCHEDULED', 'COLLECTED', 6, 'Collected at Marine Lines.', '2026-11-10 12:20:00'),
  (3, 'COLLECTED', 'COMPLETED', 6, 'Completed processing and material recovery.', '2026-11-12 16:30:00'),

  (4, NULL, 'SUBMITTED', 1, 'Collection request submitted by Aarav Sharma.', '2026-12-02 14:10:00'),
  (4, 'SUBMITTED', 'ASSIGNED', 1, 'Assigned to EcoVerde Circular Tech.', '2026-12-02 14:30:00'),
  (4, 'ASSIGNED', 'ACCEPTED', 5, 'Accepted for battery-safe pickup.', '2026-12-02 17:00:00'),
  (4, 'ACCEPTED', 'SCHEDULED', 5, 'Pickup confirmed for 2026-12-05.', '2026-12-03 16:00:00'),
  (4, 'SCHEDULED', 'COLLECTED', 5, 'Collected in isolated thermal pouches.', '2026-12-05 17:05:00'),
  (4, 'COLLECTED', 'COMPLETED', 5, 'Processing completed.', '2026-12-07 13:20:00'),

  (5, NULL, 'SUBMITTED', 2, 'Collection request submitted by Priya Nair.', '2026-12-15 08:45:00'),
  (5, 'SUBMITTED', 'ASSIGNED', 2, 'Assigned to EcoVerde Circular Tech.', '2026-12-15 09:00:00'),
  (5, 'ASSIGNED', 'ACCEPTED', 5, 'Accepted by EcoVerde Circular Tech.', '2026-12-15 11:30:00'),
  (5, 'ACCEPTED', 'SCHEDULED', 5, 'Scheduled for 2026-12-22 (10:00 AM - 12:00 PM).', '2026-12-16 10:15:00'),

  (6, NULL, 'SUBMITTED', 1, 'Collection request submitted by Aarav Sharma.', '2026-12-16 16:00:00'),
  (6, 'SUBMITTED', 'ASSIGNED', 1, 'Assigned to GreenLoop E-Waste Recyclers Pvt. Ltd.', '2026-12-16 16:05:00'),

  (7, NULL, 'SUBMITTED', 3, 'Collection request submitted by Rohan Deshmukh.', '2026-12-17 12:15:00');

-- 10. Notifications
INSERT INTO notifications (user_id, title, message, type, related_request_id, is_read) VALUES
  (1, 'Collection Completed', 'Your request ECO-2026-0001 has been processed and completed by GreenLoop E-Waste Recyclers.', 'SUCCESS', 1, TRUE),
  (1, 'Request Assigned', 'Your request ECO-2026-0006 has been assigned to GreenLoop E-Waste Recyclers Pvt. Ltd.', 'INFO', 6, FALSE),
  (2, 'Pickup Confirmed', 'EcoVerde Circular Tech confirmed your pickup for ECO-2026-0005 on 2026-12-22 (10:00 AM - 12:00 PM).', 'SUCCESS', 5, FALSE),
  (4, 'New E-Waste Assignment', 'You have a new incoming request ECO-2026-0006 from Aarav Sharma (3.20 kg).', 'INFO', 6, FALSE),
  (5, 'Upcoming Pickup Scheduled', 'Reminder: Pickup ECO-2026-0005 in Koramangala is scheduled for 2026-12-22.', 'INFO', 5, FALSE);
