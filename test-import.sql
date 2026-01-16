-- Test script to verify import.sql data integrity
-- Run with: sqlite3 airbnb.sqlite3 ".read test-import.sql"

-- Test 1: Verify bathrooms column has numeric values (not NULL/empty)
SELECT 'Test 1: bathrooms has data' AS test,
       CASE WHEN COUNT(*) > 6000 THEN 'PASS' ELSE 'FAIL' END AS result
FROM listings WHERE bathrooms IS NOT NULL AND bathrooms > 0;

-- Test 2: Verify available column contains only 0 or 1
SELECT 'Test 2: available is 0 or 1' AS test,
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END AS result
FROM listings WHERE available NOT IN (0, 1);

-- Test 3: Verify total listing count matches expected
SELECT 'Test 3: listing count' AS test,
       CASE WHEN COUNT(*) = 6528 THEN 'PASS' ELSE 'FAIL' END AS result
FROM listings;

-- Test 4: Verify reviews table has data
SELECT 'Test 4: reviews has data' AS test,
       CASE WHEN COUNT(*) > 300000 THEN 'PASS' ELSE 'FAIL' END AS result
FROM reviews;

-- Test 5: Verify bathrooms values are reasonable (0-20 range)
SELECT 'Test 5: bathrooms in valid range' AS test,
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END AS result
FROM listings WHERE bathrooms < 0 OR bathrooms > 20;
