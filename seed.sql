-- Or-care-stra Ensemble - Seed Data
-- Sample data for Chris Hani Baragwanath Hospital pilot

-- ============================================================================
-- LOCATIONS - Building
-- ============================================================================

INSERT INTO locations (id, name, location_type, parent_id, floor, building, capacity, created_at, updated_at)
VALUES (1, 'Main Hospital Building', 'building', NULL, 0, 'Main', 500, datetime('now'), datetime('now'));

-- ============================================================================
-- LOCATIONS - Wards (10 wards)
-- ============================================================================

INSERT INTO locations (id, name, location_type, parent_id, floor, building, capacity, color, icon, is_restricted, created_at, updated_at)
VALUES 
(2, 'ICU Ward A', 'ward', 1, 2, 'Main', 24, '#ef4444', 'fa-hospital', 1, datetime('now'), datetime('now')),
(3, 'ICU Ward B', 'ward', 1, 2, 'Main', 20, '#f97316', 'fa-hospital', 1, datetime('now'), datetime('now')),
(4, 'Operating Theatre 1', 'ward', 1, 3, 'Main', 8, '#a855f7', 'fa-hospital', 1, datetime('now'), datetime('now')),
(5, 'Operating Theatre 2', 'ward', 1, 3, 'Main', 8, '#a855f7', 'fa-hospital', 1, datetime('now'), datetime('now')),
(6, 'Emergency Department', 'ward', 1, 1, 'Main', 50, '#ef4444', 'fa-hospital', 0, datetime('now'), datetime('now')),
(7, 'Maternity Ward', 'ward', 1, 4, 'Main', 40, '#ec4899', 'fa-hospital', 0, datetime('now'), datetime('now')),
(8, 'Pediatric Ward', 'ward', 1, 4, 'Main', 30, '#3b82f6', 'fa-hospital', 0, datetime('now'), datetime('now')),
(9, 'General Ward A', 'ward', 1, 5, 'Main', 60, '#14b8a6', 'fa-hospital', 0, datetime('now'), datetime('now')),
(10, 'General Ward B', 'ward', 1, 5, 'Main', 60, '#10b981', 'fa-hospital', 0, datetime('now'), datetime('now')),
(11, 'Radiology', 'ward', 1, 1, 'Main', 15, '#6366f1', 'fa-hospital', 1, datetime('now'), datetime('now'));

-- ============================================================================
-- LOCATIONS - Zones (13 zones within wards)
-- ============================================================================

INSERT INTO locations (id, name, location_type, parent_id, floor, building, capacity, color, icon, is_restricted, created_at, updated_at)
VALUES 
(12, 'ICU A - Bed Bay 1', 'zone', 2, 2, 'Main', 6, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(13, 'ICU A - Bed Bay 2', 'zone', 2, 2, 'Main', 6, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(14, 'ICU A - Nurses Station', 'zone', 2, 2, 'Main', 4, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(15, 'ICU A - Equipment Storage', 'zone', 2, 2, 'Main', 20, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(16, 'ICU B - Bed Bay 1', 'zone', 3, 2, 'Main', 5, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(17, 'ICU B - Bed Bay 2', 'zone', 3, 2, 'Main', 5, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(18, 'OT1 - Main Theatre', 'zone', 4, 3, 'Main', 4, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(19, 'OT1 - Prep Room', 'zone', 4, 3, 'Main', 2, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(20, 'OT1 - Recovery', 'zone', 4, 3, 'Main', 4, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(21, 'ED - Triage', 'zone', 6, 1, 'Main', 10, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(22, 'ED - Resuscitation', 'zone', 6, 1, 'Main', 6, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(23, 'ED - Treatment Bay', 'zone', 6, 1, 'Main', 20, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now')),
(24, 'Equipment Store - Central', 'zone', 9, 5, 'Main', 50, '#14b8a6', 'fa-square', 0, datetime('now'), datetime('now'));

-- ============================================================================
-- GATEWAYS (10 gateways)
-- ============================================================================

INSERT INTO gateways (id, gateway_id, name, zone_id, x_position, y_position, floor, mac_address, ip_address, firmware_version, status, last_heartbeat, coverage_radius, installed_date, created_at, updated_at)
VALUES 
(1, 'GW-ICU-A-001', 'ICU A Gateway 1', 12, 45.23, 67.89, 2, '00:1A:2B:3C:4D:0A', '192.168.1.100', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(2, 'GW-ICU-A-002', 'ICU A Gateway 2', 13, 52.11, 71.45, 2, '00:1A:2B:3C:4D:0B', '192.168.1.101', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(3, 'GW-ICU-B-001', 'ICU B Gateway 1', 16, 48.67, 63.21, 2, '00:1A:2B:3C:4D:0C', '192.168.1.102', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(4, 'GW-OT1-001', 'OT1 Main Gateway', 18, 55.34, 72.18, 3, '00:1A:2B:3C:4D:0D', '192.168.1.103', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(5, 'GW-OT1-002', 'OT1 Prep Gateway', 19, 58.90, 69.44, 3, '00:1A:2B:3C:4D:0E', '192.168.1.104', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(6, 'GW-ED-001', 'ED Triage Gateway', 21, 42.56, 58.73, 1, '00:1A:2B:3C:4D:0F', '192.168.1.105', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(7, 'GW-ED-002', 'ED Resus Gateway', 22, 39.21, 55.88, 1, '00:1A:2B:3C:4D:10', '192.168.1.106', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(8, 'GW-ED-003', 'ED Treatment Gateway', 23, 50.45, 62.12, 1, '00:1A:2B:3C:4D:11', '192.168.1.107', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(9, 'GW-STORE-001', 'Central Store Gateway', 24, 65.78, 75.32, 5, '00:1A:2B:3C:4D:12', '192.168.1.108', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now')),
(10, 'GW-ICU-A-003', 'ICU A Storage Gateway', 15, 60.12, 68.45, 2, '00:1A:2B:3C:4D:13', '192.168.1.109', '2.1.0', 'online', datetime('now'), 15.0, '2026-04-14', datetime('now'), datetime('now'));

-- ============================================================================
-- USERS (10 staff members)
-- ============================================================================

INSERT INTO users (id, employee_id, first_name, last_name, email, phone, role, department, ward_id, can_view_assets, can_edit_assets, can_manage_alerts, can_configure_geofences, can_view_audit_log, is_admin, created_at, updated_at)
VALUES 
(1, 'EMP001', 'Thabo', 'Molefe', 'thabo.molefe@bara.org.za', '+27712345678', 'admin', 'IT', NULL, 1, 1, 1, 1, 1, 1, datetime('now'), datetime('now')),
(2, 'EMP002', 'Nomvula', 'Dlamini', 'nomvula.dlamini@bara.org.za', '+27712345679', 'nurse_manager', 'ICU', 2, 1, 1, 1, 0, 1, 0, datetime('now'), datetime('now')),
(3, 'EMP003', 'Sipho', 'Nkosi', 'sipho.nkosi@bara.org.za', '+27712345680', 'nurse', 'ICU', 2, 1, 0, 1, 0, 0, 0, datetime('now'), datetime('now')),
(4, 'EMP004', 'Lindiwe', 'Zulu', 'lindiwe.zulu@bara.org.za', '+27712345681', 'nurse', 'ICU', 3, 1, 0, 1, 0, 0, 0, datetime('now'), datetime('now')),
(5, 'EMP005', 'Mpho', 'Khumalo', 'mpho.khumalo@bara.org.za', '+27712345682', 'nurse_manager', 'Emergency', 6, 1, 1, 1, 0, 1, 0, datetime('now'), datetime('now')),
(6, 'EMP006', 'Zanele', 'Mthembu', 'zanele.mthembu@bara.org.za', '+27712345683', 'security', 'Security', NULL, 1, 0, 1, 0, 1, 0, datetime('now'), datetime('now')),
(7, 'EMP007', 'Bongani', 'Sithole', 'bongani.sithole@bara.org.za', '+27712345684', 'technician', 'Biomedical', NULL, 1, 1, 0, 0, 1, 0, datetime('now'), datetime('now')),
(8, 'EMP008', 'Precious', 'Mokoena', 'precious.mokoena@bara.org.za', '+27712345685', 'nurse', 'Maternity', 7, 1, 0, 1, 0, 0, 0, datetime('now'), datetime('now')),
(9, 'EMP009', 'Andile', 'Ndaba', 'andile.ndaba@bara.org.za', '+27712345686', 'nurse', 'OR', 4, 1, 0, 1, 0, 0, 0, datetime('now'), datetime('now')),
(10, 'EMP010', 'Themba', 'Mahlangu', 'themba.mahlangu@bara.org.za', '+27712345687', 'store_manager', 'Equipment', NULL, 1, 1, 1, 1, 1, 0, datetime('now'), datetime('now'));

-- ============================================================================
-- ASSETS (50 high-value equipment items)
-- ============================================================================

INSERT INTO assets (id, asset_tag, ble_tag_id, asset_type, name, description, manufacturer, model, serial_number, purchase_date, purchase_value, current_value, warranty_expiry, current_zone_id, current_x, current_y, current_floor, last_seen, status, battery_level, signal_strength, last_maintenance, next_maintenance, created_at, updated_at)
VALUES 
(1, 'AST-00001', 'BLE-00000001', 'patient_monitor', 'Patient Monitor #1', 'Philips IntelliVue MX800', 'Philips', 'IntelliVue MX800', 'SN-1726710000-0', '2023-06-15', 30000.00, 25500.00, '2026-06-15', 12, 45.23, 67.89, 2, datetime('now', '-30 minutes'), 'online', 85, -65, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(2, 'AST-00002', 'BLE-00000002', 'patient_monitor', 'Patient Monitor #2', 'GE Healthcare CARESCAPE B650', 'GE Healthcare', 'CARESCAPE B650', 'SN-1726710000-1', '2023-06-15', 35000.00, 29750.00, '2026-06-15', 13, 52.11, 71.45, 2, datetime('now', '-45 minutes'), 'online', 92, -58, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(3, 'AST-00003', 'BLE-00000003', 'infusion_pump', 'Infusion Pump #1', 'B. Braun Infusomat Space', 'B. Braun', 'Infusomat Space', 'SN-1726710000-2', '2023-06-15', 8500.00, 7225.00, '2026-06-15', 14, 48.67, 63.21, 2, datetime('now', '-8 minutes'), 'alert', 8, -72, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(4, 'AST-00004', 'BLE-00000004', 'infusion_pump', 'Syringe Pump #1', 'B. Braun Perfusor Space', 'B. Braun', 'Perfusor Space', 'SN-1726710000-3', '2023-06-15', 6500.00, 5525.00, '2026-06-15', 12, 44.45, 65.12, 2, datetime('now', '-15 minutes'), 'online', 76, -68, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(5, 'AST-00005', 'BLE-00000005', 'defibrillator', 'Defibrillator #1', 'Philips HeartStart MRx', 'Philips', 'HeartStart MRx', 'SN-1726710000-4', '2023-06-15', 45000.00, 38250.00, '2026-06-15', 22, 39.21, 55.88, 1, datetime('now', '-120 minutes'), 'online', 88, -55, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(6, 'AST-00006', 'BLE-00000006', 'defibrillator', 'AED #1', 'Zoll AED Plus', 'Zoll', 'AED Plus', 'SN-1726710000-5', '2023-06-15', 18000.00, 15300.00, '2026-06-15', 21, 42.56, 58.73, 1, datetime('now', '-90 minutes'), 'online', 95, -52, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(7, 'AST-00007', 'BLE-00000007', 'ventilator', 'ICU Ventilator #1', 'Dräger Evita V500', 'Dräger', 'Evita V500', 'SN-1726710000-6', '2023-06-15', 85000.00, 72250.00, '2026-06-15', 12, 47.89, 69.34, 2, datetime('now', '-5 minutes'), 'online', 78, -62, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(8, 'AST-00008', 'BLE-00000008', 'ventilator', 'Transport Ventilator #1', 'Hamilton T1', 'Hamilton', 'T1', 'SN-1726710000-7', '2023-06-15', 55000.00, 46750.00, '2026-06-15', 23, 50.45, 62.12, 1, datetime('now', '-300 minutes'), 'offline', 15, -95, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(9, 'AST-00009', 'BLE-00000009', 'ultrasound', 'Portable Ultrasound #1', 'GE Healthcare Venue Go', 'GE Healthcare', 'Venue Go', 'SN-1726710000-8', '2023-06-15', 75000.00, 63750.00, '2026-06-15', 24, 65.78, 75.32, 5, datetime('now', '-20 minutes'), 'online', 82, -60, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(10, 'AST-00010', 'BLE-00000010', 'ecg_machine', 'ECG Machine #1', 'GE Healthcare MAC 2000', 'GE Healthcare', 'MAC 2000', 'SN-1726710000-9', '2023-06-15', 12000.00, 10200.00, '2026-06-15', 18, 55.34, 72.18, 3, datetime('now', '-25 minutes'), 'online', 89, -59, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(11, 'AST-00011', 'BLE-00000011', 'wheelchair', 'Wheelchair #1', 'Invacare Tracer SX5', 'Invacare', 'Tracer SX5', 'SN-1726710000-10', '2023-06-15', 4500.00, 3825.00, '2026-06-15', 16, 46.23, 60.45, 2, datetime('now', '-35 minutes'), 'online', 72, -71, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(12, 'AST-00012', 'BLE-00000012', 'hospital_bed', 'ICU Bed #1', 'Stryker InTouch', 'Stryker', 'InTouch', 'SN-1726710000-11', '2023-06-15', 65000.00, 55250.00, '2026-06-15', 17, 53.12, 68.90, 2, datetime('now', '-1560 minutes'), 'offline', 5, -98, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(13, 'AST-00013', 'BLE-00000013', 'patient_monitor', 'Patient Monitor #3', 'Philips IntelliVue MX800', 'Philips', 'IntelliVue MX800', 'SN-1726710000-12', '2023-06-15', 30000.00, 25500.00, '2026-06-15', 13, 51.45, 70.23, 2, datetime('now', '-12 minutes'), 'online', 91, -56, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(14, 'AST-00014', 'BLE-00000014', 'infusion_pump', 'Infusion Pump #2', 'B. Braun Infusomat Space', 'B. Braun', 'Infusomat Space', 'SN-1726710000-13', '2023-06-15', 8500.00, 7225.00, '2026-06-15', 16, 47.67, 62.34, 2, datetime('now', '-22 minutes'), 'online', 68, -74, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(15, 'AST-00015', 'BLE-00000015', 'defibrillator', 'Defibrillator #2', 'Philips HeartStart MRx', 'Philips', 'HeartStart MRx', 'SN-1726710000-14', '2023-06-15', 45000.00, 38250.00, '2026-06-15', 21, 41.23, 57.89, 1, datetime('now', '-33 minutes'), 'online', 84, -64, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(16, 'AST-00016', 'BLE-00000016', 'ventilator', 'ICU Ventilator #2', 'Dräger Evita V500', 'Dräger', 'Evita V500', 'SN-1726710000-15', '2023-06-15', 85000.00, 72250.00, '2026-06-15', 12, 46.78, 68.12, 2, datetime('now', '-7 minutes'), 'online', 79, -61, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(17, 'AST-00017', 'BLE-00000017', 'ecg_machine', 'ECG Machine #2', 'GE Healthcare MAC 2000', 'GE Healthcare', 'MAC 2000', 'SN-1726710000-16', '2023-06-15', 12000.00, 10200.00, '2026-06-15', 22, 40.12, 56.78, 1, datetime('now', '-42 minutes'), 'online', 86, -63, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(18, 'AST-00018', 'BLE-00000018', 'patient_monitor', 'Patient Monitor #4', 'GE Healthcare CARESCAPE B650', 'GE Healthcare', 'CARESCAPE B650', 'SN-1726710000-17', '2023-06-15', 35000.00, 29750.00, '2026-06-15', 14, 49.56, 64.23, 2, datetime('now', '-18 minutes'), 'online', 93, -57, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(19, 'AST-00019', 'BLE-00000019', 'infusion_pump', 'Syringe Pump #2', 'B. Braun Perfusor Space', 'B. Braun', 'Perfusor Space', 'SN-1726710000-18', '2023-06-15', 6500.00, 5525.00, '2026-06-15', 13, 50.23, 69.45, 2, datetime('now', '-11 minutes'), 'online', 75, -69, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(20, 'AST-00020', 'BLE-00000020', 'wheelchair', 'Wheelchair #2', 'Invacare Tracer SX5', 'Invacare', 'Tracer SX5', 'SN-1726710000-19', '2023-06-15', 4500.00, 3825.00, '2026-06-15', 23, 51.34, 61.23, 1, datetime('now', '-28 minutes'), 'online', 71, -72, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(21, 'AST-00021', 'BLE-00000021', 'defibrillator', 'AED #2', 'Zoll AED Plus', 'Zoll', 'AED Plus', 'SN-1726710000-20', '2023-06-15', 18000.00, 15300.00, '2026-06-15', 22, 43.12, 59.56, 1, datetime('now', '-38 minutes'), 'online', 94, -54, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(22, 'AST-00022', 'BLE-00000022', 'ultrasound', 'Portable Ultrasound #2', 'GE Healthcare Venue Go', 'GE Healthcare', 'Venue Go', 'SN-1726710000-21', '2023-06-15', 75000.00, 63750.00, '2026-06-15', 15, 60.45, 73.12, 2, datetime('now', '-3 minutes'), 'online', 83, -59, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(23, 'AST-00023', 'BLE-00000023', 'ventilator', 'Transport Ventilator #2', 'Hamilton T1', 'Hamilton', 'T1', 'SN-1726710000-22', '2023-06-15', 55000.00, 46750.00, '2026-06-15', 24, 64.23, 74.89, 5, datetime('now', '-48 minutes'), 'online', 77, -66, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(24, 'AST-00024', 'BLE-00000024', 'patient_monitor', 'Patient Monitor #5', 'Philips IntelliVue MX800', 'Philips', 'IntelliVue MX800', 'SN-1726710000-23', '2023-06-15', 30000.00, 25500.00, '2026-06-15', 12, 45.89, 68.56, 2, datetime('now', '-14 minutes'), 'online', 90, -58, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(25, 'AST-00025', 'BLE-00000025', 'infusion_pump', 'Infusion Pump #3', 'B. Braun Infusomat Space', 'B. Braun', 'Infusomat Space', 'SN-1726710000-24', '2023-06-15', 8500.00, 7225.00, '2026-06-15', 14, 48.12, 66.78, 2, datetime('now', '-19 minutes'), 'online', 69, -73, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(26, 'AST-00026', 'BLE-00000026', 'hospital_bed', 'ICU Bed #2', 'Stryker InTouch', 'Stryker', 'InTouch', 'SN-1726710000-25', '2023-06-15', 65000.00, 55250.00, '2026-06-15', 13, 52.34, 70.12, 2, datetime('now', '-26 minutes'), 'online', 74, -70, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(27, 'AST-00027', 'BLE-00000027', 'defibrillator', 'Defibrillator #3', 'Philips HeartStart MRx', 'Philips', 'HeartStart MRx', 'SN-1726710000-26', '2023-06-15', 45000.00, 38250.00, '2026-06-15', 21, 40.67, 58.34, 1, datetime('now', '-31 minutes'), 'online', 87, -62, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(28, 'AST-00028', 'BLE-00000028', 'ecg_machine', 'ECG Machine #3', 'GE Healthcare MAC 2000', 'GE Healthcare', 'MAC 2000', 'SN-1726710000-27', '2023-06-15', 12000.00, 10200.00, '2026-06-15', 18, 56.23, 73.45, 3, datetime('now', '-29 minutes'), 'online', 88, -60, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(29, 'AST-00029', 'BLE-00000029', 'ventilator', 'ICU Ventilator #3', 'Dräger Evita V500', 'Dräger', 'Evita V500', 'SN-1726710000-28', '2023-06-15', 85000.00, 72250.00, '2026-06-15', 16, 47.45, 64.12, 2, datetime('now', '-9 minutes'), 'online', 80, -63, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(30, 'AST-00030', 'BLE-00000030', 'wheelchair', 'Wheelchair #3', 'Invacare Tracer SX5', 'Invacare', 'Tracer SX5', 'SN-1726710000-29', '2023-06-15', 4500.00, 3825.00, '2026-06-15', 12, 46.56, 67.23, 2, datetime('now', '-44 minutes'), 'online', 73, -71, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(31, 'AST-00031', 'BLE-00000031', 'patient_monitor', 'Patient Monitor #6', 'GE Healthcare CARESCAPE B650', 'GE Healthcare', 'CARESCAPE B650', 'SN-1726710000-30', '2023-06-15', 35000.00, 29750.00, '2026-06-15', 17, 53.67, 71.34, 2, datetime('now', '-16 minutes'), 'online', 92, -57, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(32, 'AST-00032', 'BLE-00000032', 'infusion_pump', 'Syringe Pump #3', 'B. Braun Perfusor Space', 'B. Braun', 'Perfusor Space', 'SN-1726710000-31', '2023-06-15', 6500.00, 5525.00, '2026-06-15', 21, 41.89, 57.12, 1, datetime('now', '-23 minutes'), 'online', 76, -68, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(33, 'AST-00033', 'BLE-00000033', 'defibrillator', 'AED #3', 'Zoll AED Plus', 'Zoll', 'AED Plus', 'SN-1726710000-32', '2023-06-15', 18000.00, 15300.00, '2026-06-15', 22, 44.23, 60.78, 1, datetime('now', '-40 minutes'), 'online', 95, -53, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(34, 'AST-00034', 'BLE-00000034', 'ultrasound', 'Portable Ultrasound #3', 'GE Healthcare Venue Go', 'GE Healthcare', 'Venue Go', 'SN-1726710000-33', '2023-06-15', 75000.00, 63750.00, '2026-06-15', 24, 66.12, 76.45, 5, datetime('now', '-1 minute'), 'online', 84, -58, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(35, 'AST-00035', 'BLE-00000035', 'ventilator', 'Transport Ventilator #3', 'Hamilton T1', 'Hamilton', 'T1', 'SN-1726710000-34', '2023-06-15', 55000.00, 46750.00, '2026-06-15', 14, 49.78, 65.89, 2, datetime('now', '-50 minutes'), 'online', 78, -65, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(36, 'AST-00036', 'BLE-00000036', 'patient_monitor', 'Patient Monitor #7', 'Philips IntelliVue MX800', 'Philips', 'IntelliVue MX800', 'SN-1726710000-35', '2023-06-15', 30000.00, 25500.00, '2026-06-15', 13, 50.67, 72.34, 2, datetime('now', '-13 minutes'), 'online', 91, -56, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(37, 'AST-00037', 'BLE-00000037', 'infusion_pump', 'Infusion Pump #4', 'B. Braun Infusomat Space', 'B. Braun', 'Infusomat Space', 'SN-1726710000-36', '2023-06-15', 8500.00, 7225.00, '2026-06-15', 16, 46.34, 61.56, 2, datetime('now', '-21 minutes'), 'online', 70, -72, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(38, 'AST-00038', 'BLE-00000038', 'hospital_bed', 'ICU Bed #3', 'Stryker InTouch', 'Stryker', 'InTouch', 'SN-1726710000-37', '2023-06-15', 65000.00, 55250.00, '2026-06-15', 23, 49.12, 63.45, 1, datetime('now', '-27 minutes'), 'online', 75, -69, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(39, 'AST-00039', 'BLE-00000039', 'ecg_machine', 'ECG Machine #4', 'GE Healthcare MAC 2000', 'GE Healthcare', 'MAC 2000', 'SN-1726710000-38', '2023-06-15', 12000.00, 10200.00, '2026-06-15', 20, 57.89, 74.12, 3, datetime('now', '-30 minutes'), 'online', 89, -61, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(40, 'AST-00040', 'BLE-00000040', 'defibrillator', 'Defibrillator #4', 'Philips HeartStart MRx', 'Philips', 'HeartStart MRx', 'SN-1726710000-39', '2023-06-15', 45000.00, 38250.00, '2026-06-15', 21, 39.45, 56.89, 1, datetime('now', '-32 minutes'), 'online', 86, -63, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(41, 'AST-00041', 'BLE-00000041', 'ventilator', 'ICU Ventilator #4', 'Dräger Evita V500', 'Dräger', 'Evita V500', 'SN-1726710000-40', '2023-06-15', 85000.00, 72250.00, '2026-06-15', 12, 45.12, 66.23, 2, datetime('now', '-6 minutes'), 'online', 81, -62, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(42, 'AST-00042', 'BLE-00000042', 'wheelchair', 'Wheelchair #4', 'Invacare Tracer SX5', 'Invacare', 'Tracer SX5', 'SN-1726710000-41', '2023-06-15', 4500.00, 3825.00, '2026-06-15', 13, 51.23, 68.67, 2, datetime('now', '-46 minutes'), 'online', 72, -70, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(43, 'AST-00043', 'BLE-00000043', 'patient_monitor', 'Patient Monitor #8', 'GE Healthcare CARESCAPE B650', 'GE Healthcare', 'CARESCAPE B650', 'SN-1726710000-42', '2023-06-15', 35000.00, 29750.00, '2026-06-15', 14, 48.34, 63.12, 2, datetime('now', '-17 minutes'), 'online', 93, -56, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(44, 'AST-00044', 'BLE-00000044', 'infusion_pump', 'Syringe Pump #4', 'B. Braun Perfusor Space', 'B. Braun', 'Perfusor Space', 'SN-1726710000-43', '2023-06-15', 6500.00, 5525.00, '2026-06-15', 22, 42.56, 58.67, 1, datetime('now', '-24 minutes'), 'online', 77, -67, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(45, 'AST-00045', 'BLE-00000045', 'defibrillator', 'AED #4', 'Zoll AED Plus', 'Zoll', 'AED Plus', 'SN-1726710000-44', '2023-06-15', 18000.00, 15300.00, '2026-06-15', 23, 45.67, 61.34, 1, datetime('now', '-41 minutes'), 'online', 96, -52, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(46, 'AST-00046', 'BLE-00000046', 'ultrasound', 'Portable Ultrasound #4', 'GE Healthcare Venue Go', 'GE Healthcare', 'Venue Go', 'SN-1726710000-45', '2023-06-15', 75000.00, 63750.00, '2026-06-15', 15, 61.34, 74.56, 2, datetime('now', '-2 minutes'), 'online', 85, -57, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(47, 'AST-00047', 'BLE-00000047', 'ventilator', 'Transport Ventilator #4', 'Hamilton T1', 'Hamilton', 'T1', 'SN-1726710000-46', '2023-06-15', 55000.00, 46750.00, '2026-06-15', 24, 63.45, 73.23, 5, datetime('now', '-52 minutes'), 'online', 79, -64, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(48, 'AST-00048', 'BLE-00000048', 'patient_monitor', 'Patient Monitor #9', 'Philips IntelliVue MX800', 'Philips', 'IntelliVue MX800', 'SN-1726710000-47', '2023-06-15', 30000.00, 25500.00, '2026-06-15', 16, 47.78, 70.45, 2, datetime('now', '-10 minutes'), 'online', 90, -59, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(49, 'AST-00049', 'BLE-00000049', 'infusion_pump', 'Infusion Pump #5', 'B. Braun Infusomat Space', 'B. Braun', 'Infusomat Space', 'SN-1726710000-48', '2023-06-15', 8500.00, 7225.00, '2026-06-15', 17, 45.67, 62.34, 2, datetime('now', '-20 minutes'), 'online', 71, -71, '2025-06-15', '2026-06-15', datetime('now'), datetime('now')),
(50, 'AST-00050', 'BLE-00000050', 'hospital_bed', 'ICU Bed #4', 'Stryker InTouch', 'Stryker', 'InTouch', 'SN-1726710000-49', '2023-06-15', 65000.00, 55250.00, '2026-06-15', 12, 50.34, 69.56, 2, datetime('now', '-25 minutes'), 'online', 76, -68, '2025-06-15', '2026-06-15', datetime('now'), datetime('now'));

-- ============================================================================
-- GEOFENCES (5 zone rules)
-- ============================================================================

INSERT INTO geofences (id, name, description, zone_id, rule_type, asset_types, alert_on_enter, alert_on_exit, alert_severity, is_active, created_by, created_at, updated_at)
VALUES 
(1, 'ICU A Perimeter', 'Monitoring ICU A - Bed Bay 1', 12, 'containment', 'patient_monitor,ventilator,defibrillator', 0, 1, 'critical', 1, 1, datetime('now'), datetime('now')),
(2, 'ICU B Perimeter', 'Monitoring ICU B - Bed Bay 1', 16, 'containment', 'patient_monitor,ventilator,defibrillator', 0, 1, 'critical', 1, 1, datetime('now'), datetime('now')),
(3, 'OT1 Sterile Zone', 'Monitoring OT1 - Main Theatre', 18, 'containment', 'all', 1, 1, 'critical', 1, 1, datetime('now'), datetime('now')),
(4, 'ED Resus Zone', 'Monitoring ED - Resuscitation', 22, 'containment', 'defibrillator,patient_monitor', 0, 1, 'high', 1, 1, datetime('now'), datetime('now')),
(5, 'Equipment Store Exit', 'Monitoring Equipment Store - Central', 24, 'exit_control', 'all', 0, 1, 'warning', 1, 1, datetime('now'), datetime('now'));

-- ============================================================================
-- ALERTS (5 sample alerts)
-- ============================================================================

INSERT INTO alerts (id, alert_type, severity, title, description, asset_id, zone_id, status, created_at, updated_at)
VALUES 
(1, 'geofence_exit', 'critical', 'Patient Monitor left ICU A', 'AST-00001 detected outside ICU A perimeter', 1, 12, 'open', datetime('now', '-5 minutes'), datetime('now', '-5 minutes')),
(2, 'low_battery', 'warning', 'Low battery on Infusion Pump', 'AST-00003 battery at 8%', 3, NULL, 'open', datetime('now', '-15 minutes'), datetime('now', '-15 minutes')),
(3, 'geofence_exit', 'high', 'Defibrillator moved from ED', 'AST-00005 no longer in ED Resuscitation zone', 5, 22, 'acknowledged', datetime('now', '-120 minutes'), datetime('now', '-120 minutes')),
(4, 'offline', 'warning', 'Equipment offline for 24+ hours', 'AST-00012 last seen 26 hours ago', 12, NULL, 'open', datetime('now', '-60 minutes'), datetime('now', '-60 minutes')),
(5, 'anomaly', 'warning', 'Unusual movement pattern detected', 'AST-00008 moved between 5 zones in 10 minutes', 8, NULL, 'open', datetime('now', '-30 minutes'), datetime('now', '-30 minutes'));

-- ============================================================================
-- ASSET_EVENTS (movement history for assets 1-10)
-- ============================================================================

INSERT INTO asset_events (id, asset_id, event_type, from_zone_id, to_zone_id, old_status, new_status, triggered_by, notes, timestamp)
VALUES 
(1, 1, 'movement', 12, 13, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-70 minutes')),
(2, 1, 'status_change', 13, 13, 'online', 'online', 'system', 'Status check', datetime('now', '-50 minutes')),
(3, 1, 'movement', 13, 12, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-30 minutes')),
(4, 2, 'movement', 13, 14, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-65 minutes')),
(5, 2, 'status_change', 14, 14, 'online', 'online', 'system', 'Status check', datetime('now', '-45 minutes')),
(6, 3, 'movement', 14, 15, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-75 minutes')),
(7, 3, 'movement', 15, 14, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-35 minutes')),
(8, 3, 'status_change', 14, 14, 'online', 'alert', 'system', 'Status check', datetime('now', '-8 minutes')),
(9, 4, 'movement', 12, 13, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-60 minutes')),
(10, 4, 'status_change', 13, 13, 'online', 'online', 'system', 'Status check', datetime('now', '-40 minutes')),
(11, 5, 'movement', 22, 21, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-120 minutes')),
(12, 5, 'status_change', 21, 21, 'online', 'online', 'system', 'Status check', datetime('now', '-100 minutes')),
(13, 6, 'movement', 21, 22, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-95 minutes')),
(14, 6, 'status_change', 22, 22, 'online', 'online', 'system', 'Status check', datetime('now', '-75 minutes')),
(15, 7, 'movement', 12, 13, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-55 minutes')),
(16, 8, 'movement', 23, 24, 'online', 'offline', 'system', 'Automatic position update from gateway', datetime('now', '-300 minutes')),
(17, 9, 'movement', 24, 15, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-40 minutes')),
(18, 9, 'status_change', 15, 15, 'online', 'online', 'system', 'Status check', datetime('now', '-20 minutes')),
(19, 10, 'movement', 18, 19, 'online', 'online', 'system', 'Automatic position update from gateway', datetime('now', '-50 minutes')),
(20, 10, 'status_change', 19, 19, 'online', 'online', 'system', 'Status check', datetime('now', '-25 minutes'));

-- ============================================================================
-- SAVINGS_METRICS (30 days from 2026-03-15 to 2026-04-14)
-- ============================================================================

INSERT INTO savings_metrics (id, metric_date, assets_recovered, recovery_value, theft_prevented, theft_value_prevented, search_time_saved_minutes, nurse_hours_saved, daily_savings, cumulative_savings, created_at)
VALUES 
(1, '2026-03-15', 2, 30000.00, 0, 0.00, 245, 4.08, 31020.00, 31020.00, datetime('now')),
(2, '2026-03-16', 1, 15000.00, 1, 30000.00, 178, 2.97, 45742.50, 76762.50, datetime('now')),
(3, '2026-03-17', 0, 0.00, 0, 0.00, 287, 4.78, 11950.00, 88712.50, datetime('now')),
(4, '2026-03-18', 2, 30000.00, 1, 30000.00, 195, 3.25, 61812.50, 150525.00, datetime('now')),
(5, '2026-03-19', 1, 15000.00, 0, 0.00, 234, 3.90, 11950.00, 162475.00, datetime('now')),
(6, '2026-03-20', 0, 0.00, 0, 0.00, 156, 2.60, 6500.00, 168975.00, datetime('now')),
(7, '2026-03-21', 2, 30000.00, 1, 30000.00, 267, 4.45, 61112.50, 230087.50, datetime('now')),
(8, '2026-03-22', 1, 15000.00, 0, 0.00, 201, 3.35, 10837.50, 240925.00, datetime('now')),
(9, '2026-03-23', 0, 0.00, 0, 0.00, 289, 4.82, 12050.00, 252975.00, datetime('now')),
(10, '2026-03-24', 1, 15000.00, 1, 30000.00, 212, 3.53, 46325.00, 299300.00, datetime('now')),
(11, '2026-03-25', 2, 30000.00, 0, 0.00, 198, 3.30, 10825.00, 310125.00, datetime('now')),
(12, '2026-03-26', 0, 0.00, 0, 0.00, 276, 4.60, 11500.00, 321625.00, datetime('now')),
(13, '2026-03-27', 2, 30000.00, 1, 30000.00, 223, 3.72, 60930.00, 382555.00, datetime('now')),
(14, '2026-03-28', 1, 15000.00, 0, 0.00, 167, 2.78, 9450.00, 392005.00, datetime('now')),
(15, '2026-03-29', 0, 0.00, 0, 0.00, 234, 3.90, 9750.00, 401755.00, datetime('now')),
(16, '2026-03-30', 2, 30000.00, 1, 30000.00, 291, 4.85, 61212.50, 463007.50, datetime('now')),
(17, '2026-03-31', 1, 15000.00, 0, 0.00, 145, 2.42, 7850.00, 470857.50, datetime('now')),
(18, '2026-04-01', 0, 0.00, 0, 0.00, 256, 4.27, 10675.00, 481532.50, datetime('now')),
(19, '2026-04-02', 2, 30000.00, 1, 30000.00, 189, 3.15, 60787.50, 542320.00, datetime('now')),
(20, '2026-04-03', 1, 15000.00, 0, 0.00, 220, 3.67, 11675.00, 553995.00, datetime('now')),
(21, '2026-04-04', 0, 0.00, 0, 0.00, 298, 4.97, 12425.00, 566420.00, datetime('now')),
(22, '2026-04-05', 2, 30000.00, 1, 30000.00, 211, 3.52, 60800.00, 627220.00, datetime('now')),
(23, '2026-04-06', 1, 15000.00, 0, 0.00, 173, 2.88, 9200.00, 636420.00, datetime('now')),
(24, '2026-04-07', 0, 0.00, 0, 0.00, 267, 4.45, 11125.00, 647545.00, datetime('now')),
(25, '2026-04-08', 2, 30000.00, 1, 30000.00, 234, 3.90, 61450.00, 708995.00, datetime('now')),
(26, '2026-04-09', 1, 15000.00, 0, 0.00, 189, 3.15, 10075.00, 719070.00, datetime('now')),
(27, '2026-04-10', 0, 0.00, 0, 0.00, 245, 4.08, 10200.00, 729270.00, datetime('now')),
(28, '2026-04-11', 2, 30000.00, 1, 30000.00, 278, 4.63, 61575.00, 790845.00, datetime('now')),
(29, '2026-04-12', 1, 15000.00, 0, 0.00, 156, 2.60, 8350.00, 799195.00, datetime('now')),
(30, '2026-04-13', 0, 0.00, 0, 0.00, 212, 3.53, 8825.00, 808020.00, datetime('now')),
(31, '2026-04-14', 2, 30000.00, 1, 30000.00, 267, 4.45, 61112.50, 869132.50, datetime('now'));
