
# Stays Data Mart 📊

SQL schema and seed data for a stays booking data mart (Portfolio Course – Phase 2).

---

## 1. System Requirements ⚙️

- Database Management System: **MySQL 8.0+** (tested on MySQL 8.0.x)
- Client: **MySQL Workbench 8.0+** or any MySQL CLI client
- Disk space: ~10 MB minimum
- Operating System: Windows, macOS, or Linux

---

## 2. Database Setup 🧱

**Step 1: Create the database**

```sql
CREATE DATABASE data_mart;
USE data_mart;
```

## Step 2: Run the full SQL script 

Open Stays_Data_Mart.sql in MySQL Workbench (or another MySQL client).

Make sure the active schema is data_mart.

Execute the script from top to bottom.

The script is organised into logical blocks:

Block 1: USERS & PROFILES
```CREATE TABLE ``` statements for:

users
role
guest_profile
host_profile
related lookup tables


``` INSERT```  statements to populate:

platform users (guests, hosts, partners)

guest and host profiles with preferences and metadata

## Block 2: PROPERTY & ROOMS

```CREATE TABLE ``` statements for:

property
room
amenities / tags
seasons and pricing rules
availability slots

```INSERT``` statements to populate:

properties and rooms
seasonal pricing
availability calendars

## Block 3: BOOKINGS & ECONOMY
```CREATE TABLE``` statements for:

booking
payment
transaction
income_record
review
dispute

```INSERT ``` statements to populate:

bookings and stay details
guest payments and host payouts
platform fees and income records
post‑stay reviews and dispute cases

## Block 4: EXPERIENCES & SCHEDULING (optional module)
```CREATE TABLE ``` statements for:

experience
experience_schedule
experience_booking

```INSERT ```statements to populate:

a smaller illustrative dataset of experiences
schedules and guest bookings for those experiences

## Block 5: COMMUNITY, SUPPORT & REWARDS
```CREATE TABLE ``` statements for:

message_thread, message
wishlist, wishlist_item
support_ticket
reward_program, level_tier
promotion, coupon
guest_reward_enrolment

```INSERT``` statements to populate:

guest–host messaging threads
wishlists and saved properties
support tickets linked to users and disputes
reward programs, tiers, promotions and enrolments

## 3. Data Verification ✅
After importing the script, verify that the main tables contain data:

sql
-- Identity / user-related tables
```
SELECT COUNT(*) AS users_count        FROM users;
SELECT COUNT(*) AS guest_profiles     FROM guest_profile;
SELECT COUNT(*) AS host_profiles      FROM host_profile;
```

-- Domain tables
```
SELECT COUNT(*) AS properties_count   FROM property;
SELECT COUNT(*) AS rooms_count        FROM room;
```

-- Economy-related tables
```
SELECT COUNT(*) AS bookings_count     FROM booking;
SELECT COUNT(*) AS payments_count     FROM payment;
SELECT COUNT(*) AS reviews_count      FROM review;
SELECT COUNT(*) AS disputes_count     FROM dispute;
```

Expected results:

All queries return positive row counts.

Core business tables (users, properties, rooms, bookings, payments, transactions, income, reviews) contain dozens of rows, enough to test joins, aggregations and performance.

4. Validation Queries (Referential Integrity) 🔗
Use these checks to confirm that foreign key relationships are consistent:
```
sql
-- Guest profiles must reference valid users
SELECT g.guest_id
FROM guest_profile g
LEFT JOIN users u ON g.user_id = u.user_id
WHERE u.user_id IS NULL;
-- Expected result: 0 rows
```
```
-- Bookings must reference valid guests and rooms
SELECT b.booking_id
FROM booking b
LEFT JOIN guest_profile g ON b.guest_id = g.guest_id
LEFT JOIN room r          ON b.room_id  = r.room_id
WHERE g.guest_id IS NULL
   OR r.room_id  IS NULL;
-- Expected result: 0 rows
```
```
-- Payments must reference existing bookings
SELECT p.payment_id
FROM payment p
LEFT JOIN booking b ON p.booking_id = b.booking_id
WHERE b.booking_id IS NULL;
-- Expected result: 0 rows
```
```
-- Transactions must reference existing bookings
SELECT t.transaction_id
FROM transaction t
LEFT JOIN booking b ON t.booking_id = b.booking_id
WHERE b.booking_id IS NULL;
-- Expected result: 0 rows
```
```
-- Income records must reference existing bookings
SELECT i.income_id
FROM income_record i
LEFT JOIN booking b ON i.booking_id = b.booking_id
WHERE b.booking_id IS NULL;
-- Expected result: 0 rows
If all checks return 0 rows, the sample data is consistent with the schema.
```

## 5. Sample Analytics Queries 📈
Use these queries to demonstrate that the schema supports business and analytics use cases.

Total income per host (host payouts only)
```
sql
SELECT
    hp.host_id,
    u.username,
    SUM(ir.amount) AS total_income
FROM income_record ir
JOIN host_profile hp ON ir.host_id = hp.host_id
JOIN users u         ON hp.user_id = u.user_id
GROUP BY hp.host_id, u.username
ORDER BY total_income DESC;
Booking summary per guest (number of bookings and total spent)
```
```
sql
SELECT
    g.guest_id,
    u.username,
    COUNT(b.booking_id)             AS total_bookings,
    COALESCE(SUM(b.total_price),0)  AS total_spent
FROM guest_profile g
JOIN users u        ON g.user_id   = u.user_id
LEFT JOIN booking b ON g.guest_id  = b.guest_id
GROUP BY g.guest_id, u.username
ORDER BY total_spent DESC;
Platform revenue per booking (platform_fee only)
```
```
sql
SELECT
    b.booking_id,
    SUM(t.amount) AS platform_revenue
FROM booking b
JOIN transaction t ON b.booking_id = t.booking_id
WHERE t.type = 'platform_fee'
GROUP BY b.booking_id
ORDER BY b.booking_id;
These examples show host earnings, guest behaviour and platform revenue, proving that the schema is analytics‑ready.
```

## 6. Reproducibility 🔁
The database is fully reproducible on any MySQL 8.0+ installation.

To reset and rebuild the database:
```
sql
DROP DATABASE IF EXISTS data_mart;
CREATE DATABASE data_mart;
USE data_mart;
-- Re-run the full SQL script: Stays_Data_Mart.sql
All foreign key constraints are enforced, and the validation queries in section 4 confirm that the seeded data is consistent with the schema design.
```

## 7. Main SQL File 📄
All tables and seed data are defined in the Stays_Data_Mart.sql file in this repository.
Run this file against an empty data_mart schema to recreate the full database.
