-- =====================================================
-- TABLE: aadhar_demographic
-- =====================================================
-- Column Name      | Data Type     | Description
-- -----------------------------------------------------
-- date             | DATE          | Aadhaar record creation date
-- state            | VARCHAR(100)  | State name
-- district         | VARCHAR(100)  | District name
-- pincode          | INTEGER   | Area pincode (expected 6 digits)
-- bio_age_5_17     | INTEGER       | Biometric count for age 5–17
-- bio_age_17_      | INTEGER       | Biometric count for age 17+
-- =====================================================


-- =========================================
-- 1. CREATE TABLE
-- =========================================
CREATE TABLE aadhar_demographic (
    date DATE,
    state VARCHAR(100),
    district VARCHAR(100),
    pincode INT,
    bio_age_5_17 INT,
    bio_age_17_ INT
);


-- =========================================
-- 2. DATE FORMAT STANDARDIZATION
-- =========================================
ALTER TABLE aadhar_demographic
ALTER COLUMN date TYPE TEXT;

ALTER TABLE aadhar_demographic
ALTER COLUMN date TYPE DATE
USING to_date(date, 'DD-MM-YYYY');


-- =========================================
-- 3. TRIM & CAPITALIZE STATE AND DISTRICT
-- =========================================
UPDATE aadhar_demographic
SET
    state = INITCAP(TRIM(state)),
    district = INITCAP(TRIM(district));


-- =========================================
-- 4. CHECK ROWS AFFECTED BY STANDARDIZATION
-- =========================================
SELECT COUNT(*) AS affected_rows
FROM aadhar_demographic
WHERE state <> INITCAP(TRIM(state))
   OR district <> INITCAP(TRIM(district));


-- =========================================
-- 5. STATE DATA CLEANING
-- =========================================

UPDATE aadhar_demographic
SET state = CASE

    -- -------------------------------------------------
    -- 1. UNION TERRITORIES & SPECIAL CASES
    -- -------------------------------------------------
    WHEN state ILIKE 'Andaman & Nicobar%' 
      OR state ILIKE 'Andaman And Nicobar%' 
    THEN 'Andaman and Nicobar Islands'

    WHEN state ILIKE 'Chandigarh%' 
    THEN 'Chandigarh'

    WHEN state ILIKE 'Dadra%' 
      OR state ILIKE 'Daman%' 
    THEN 'Dadra and Nagar Haveli and Daman and Diu'

    WHEN state ILIKE 'Delhi%' 
      OR state ILIKE 'NCT of Delhi%' 
    THEN 'Delhi'

    WHEN state ILIKE 'Ladakh%' 
    THEN 'Ladakh'

    WHEN state ILIKE 'Lakshadweep%' 
    THEN 'Lakshadweep'

    WHEN state ILIKE 'Pondicherry%' 
      OR state ILIKE 'Puducherry%' 
    THEN 'Puducherry'


    -- -------------------------------------------------
    -- 2. STATES (SPELLING NORMALIZATION)
    -- -------------------------------------------------
    WHEN state ILIKE 'Andhra%' OR state ILIKE 'AP' 
    THEN 'Andhra Pradesh'

    WHEN state ILIKE 'Arunachal%' 
    THEN 'Arunachal Pradesh'

    WHEN state ILIKE 'Assam%' 
    THEN 'Assam'

    WHEN state ILIKE 'Bihar%' 
    THEN 'Bihar'

    WHEN state ILIKE 'Chhatisgarh%' 
      OR state ILIKE 'Chattisgarh%' 
    THEN 'Chhattisgarh'

    WHEN state ILIKE 'Goa%' 
    THEN 'Goa'

    WHEN state ILIKE 'Gujarat%' 
    THEN 'Gujarat'

    WHEN state ILIKE 'Haryana%' 
    THEN 'Haryana'

    WHEN state ILIKE 'Himachal%' 
    THEN 'Himachal Pradesh'

    WHEN state ILIKE 'Jammu%' 
    THEN 'Jammu and Kashmir'

    WHEN state ILIKE 'Jharkhand%' 
    THEN 'Jharkhand'

    WHEN state ILIKE 'Karnataka%' 
    THEN 'Karnataka'

    WHEN state ILIKE 'Kerala%' 
    THEN 'Kerala'

    WHEN state ILIKE 'Madhya%' 
    THEN 'Madhya Pradesh'

    WHEN state ILIKE 'Maharashtra%' 
    THEN 'Maharashtra'

    WHEN state ILIKE 'Manipur%' 
    THEN 'Manipur'

    WHEN state ILIKE 'Meghalaya%' 
    THEN 'Meghalaya'

    WHEN state ILIKE 'Mizoram%' 
    THEN 'Mizoram'

    WHEN state ILIKE 'Nagaland%' 
    THEN 'Nagaland'

    WHEN state ILIKE 'Odisha%' 
      OR state ILIKE 'Orissa%' 
    THEN 'Odisha'

    WHEN state ILIKE 'Punjab%' 
    THEN 'Punjab'

    WHEN state ILIKE 'Rajasthan%' 
    THEN 'Rajasthan'

    WHEN state ILIKE 'Sikkim%' 
    THEN 'Sikkim'

    WHEN state ILIKE 'Tamil Nadu%' 
      OR state ILIKE 'Tamilnadu%' 
    THEN 'Tamil Nadu'

    WHEN state ILIKE 'Telangana%' 
    THEN 'Telangana'

    WHEN state ILIKE 'Tripura%' 
    THEN 'Tripura'

    WHEN state ILIKE 'Uttar Pradesh%' 
    THEN 'Uttar Pradesh'

    WHEN state ILIKE 'Uttarakhand%' 
      OR state ILIKE 'Uttaranchal%' 
    THEN 'Uttarakhand'

    WHEN state ILIKE 'West Bengal%' 
      OR state ILIKE 'West Bangal%' 
      OR state ILIKE 'West Bengli%' 
      OR state ILIKE 'Westbengal%' 
    THEN 'West Bengal'


    -- -------------------------------------------------
    -- 3. CITY / LOCALITY → STATE MAPPING
    -- -------------------------------------------------
    WHEN state ILIKE 'Balanagar%' 
    THEN 'Telangana'

    WHEN state ILIKE 'Jaipur%' 
    THEN 'Rajasthan'

    WHEN state ILIKE 'Madanapalle%' 
    THEN 'Andhra Pradesh'

    WHEN state ILIKE 'Nagpur%' 
    THEN 'Maharashtra'

    WHEN state ILIKE 'Raja Annamalai Puram%' 
    THEN 'Tamil Nadu'


    -- -------------------------------------------------
    -- 4. INVALID / GARBAGE VALUES
    -- -------------------------------------------------
    WHEN TRIM(state) IN ('India', 'All States', 'NA', '-', 'Unknown', '') 
    THEN NULL


    -- -------------------------------------------------
    -- 5. DEFAULT: CLEAN FORMATTING
    -- -------------------------------------------------
    ELSE INITCAP(TRIM(state))

END;


-- =========================================
-- 6. DISTRICT DATA CLEANING
-- =========================================

UPDATE aadhar_demographic
SET district = CASE

    WHEN district ILIKE ANY (ARRAY['Ahmednagar','Ahmadnagar','Ahmed Nagar'])
        THEN 'Ahilyanagar'

    WHEN district ILIKE ANY (
        ARRAY['Aurangabad','Aurangabad(Bh)','Chatrapati Sambhaji Nagar','Chhatrapati Sambhaji Nagar']
    )
        THEN 'Chhatrapati Sambhajinagar'

    WHEN district ILIKE ANY (ARRAY['Allahabad','Prayagraj'])
        THEN 'Prayagraj'

    WHEN district ILIKE ANY (ARRAY['Faizabad','Ayodhya'])
        THEN 'Ayodhya'

    WHEN district ILIKE ANY (ARRAY['Osmanabad','Dharashiv'])
        THEN 'Dharashiv'

    WHEN district ILIKE ANY (ARRAY['Hoshangabad','Narmadapuram'])
        THEN 'Narmadapuram'


    /* =====================================================
        SOUTH INDIA STANDARDIZATION
       ===================================================== */

    WHEN district ILIKE ANY (ARRAY['Gulbarga','Kalaburagi'])
        THEN 'Kalaburagi'

    WHEN district ILIKE ANY (ARRAY['Mysore','Mysuru'])
        THEN 'Mysuru'

    WHEN district ILIKE ANY (ARRAY['Shimoga','Shivamogga'])
        THEN 'Shivamogga'

    WHEN district ILIKE ANY (ARRAY['Belgaum'])
        THEN 'Belagavi'

    WHEN district ILIKE ANY (ARRAY['Bellary'])
        THEN 'Ballari'

    WHEN district ILIKE ANY (ARRAY['Chikmagalur','Chickmagalur'])
        THEN 'Chikkamagaluru'

    WHEN district ILIKE ANY (ARRAY['Tuticorin'])
        THEN 'Thoothukkudi'

    WHEN district ILIKE ANY (ARRAY['Viluppuram'])
        THEN 'Villupuram'

    WHEN district ILIKE 'Pondicherry'
        THEN 'Puducherry'


    /* =====================================================
        TELANGANA / ANDHRA PRADESH
       ===================================================== */

    WHEN district ~* 'medchal.*malkajgiri'
        THEN 'Medchal-Malkajgiri'

    WHEN district ILIKE ANY (ARRAY['K.V. Rangareddy','Kv Rangareddy','Ranga Reddy','Rangareddi'])
        THEN 'Rangareddy'

    WHEN district ILIKE ANY (ARRAY['Warangal Urban','Hanumakonda'])
        THEN 'Hanumakonda'

    WHEN district ILIKE ANY (ARRAY['Warangal Rural','Warangal'])
        THEN 'Warangal'

    WHEN district ILIKE ANY (ARRAY['Anantapur','Ananthapur'])
        THEN 'Ananthapuramu'


    /* =====================================================
        WEST BENGAL SPECIAL CASES
       ===================================================== */

    WHEN district ~* '24.*parganas.*north|north.*24.*parganas'
        THEN 'North 24 Parganas'

    WHEN district ~* '24.*parganas.*south|south.*24.*parganas'
        THEN 'South 24 Parganas'

    WHEN district ~* '^(hooghly|hooghiy|hugli)$'
        THEN 'Hooghly'

    WHEN district ~* '^(howrah|hawrah|haora)$'
        THEN 'Howrah'

    WHEN district ILIKE 'Barddhaman'
        THEN 'Bardhaman'

    WHEN district ILIKE 'Darjiling'
        THEN 'Darjeeling'

    WHEN district ILIKE ANY (ARRAY['Maldah','Malda'])
        THEN 'Malda'


    /* =====================================================
        NORTH & CENTRAL INDIA CORRECTIONS
       ===================================================== */

    WHEN district ILIKE 'Gurgaon'
        THEN 'Gurugram'

    WHEN district ILIKE 'Bagpat'
        THEN 'Baghpat'

    WHEN district ILIKE 'Bara Banki'
        THEN 'Barabanki'

    WHEN district ILIKE 'Bulandshaher'
        THEN 'Bulandshahr'

    WHEN district ILIKE 'Raebareli'
        THEN 'Rae Bareli'

    WHEN district ILIKE 'Purnea'
        THEN 'Purnia'

    WHEN district ILIKE ANY (ARRAY['Bhabua','Kaimur (Bhabua)','Kaimur Bhabua'])
        THEN 'Kaimur'

    WHEN district ILIKE ANY (ARRAY['Sant Ravidas Nagar Bhadohi','Sant Ravidas Nagar','Bhadohi'])
        THEN 'Bhadohi'

    WHEN district ILIKE ANY (ARRAY['Dhaulpur','Dholpur'])
        THEN 'Dholpur'


    /* =====================================================
        METRO / ADMINISTRATIVE NORMALIZATION
       ===================================================== */

    WHEN district ILIKE ANY (
        ARRAY['Mumbai','Mumbai City','Mumbai Sub Urban','Mumbai Suburban']
    )
        THEN 'Mumbai'

    WHEN district ILIKE ANY (
        ARRAY['Bangalore','Bangalore Rural','Bengaluru','Bengaluru Rural','Bengaluru South']
    )
        THEN 'Bengaluru'

    WHEN district ILIKE ANY (
        ARRAY[
            'Central Delhi','East Delhi','North Delhi','South Delhi','West Delhi',
            'North East Delhi','South East Delhi','South West Delhi','North West Delhi'
        ]
    )
        THEN INITCAP(TRIM(REGEXP_REPLACE(district, '\s+', ' ', 'g')))

    WHEN district ILIKE ANY (
        ARRAY['Dadra  Nagar Haveli','Dadra And Nagar Haveli','Daman','Diu']
    )
        THEN 'Dadra and Nagar Haveli and Daman and Diu'


    /* =====================================================
       REGIONAL SPELLING / REGEX FIXES
       ===================================================== */

    WHEN district ~* '^(angul|anugal|anugul)$'
        THEN 'Angul'

    WHEN district ~* '^(jajpur|jajapur)$'
        THEN 'Jajpur'

    WHEN district ~* '^(gondia|gondiya)$'
        THEN 'Gondia'

    WHEN district ILIKE ANY (ARRAY['Monghyr'])
        THEN 'Munger'

    WHEN district ILIKE ANY (ARRAY['Samstipur'])
        THEN 'Samastipur'


    /* =====================================================
       SYMBOL / BRACKET / JUNK CLEANING
       ===================================================== */

    WHEN district ~ '\(.*\)'
        THEN INITCAP(TRIM(REGEXP_REPLACE(district, '\s*\(.*\)', '', 'g')))

    WHEN district LIKE '%.'
        THEN INITCAP(TRIM(TRAILING '.' FROM district))

    WHEN district LIKE '%*%'
        THEN INITCAP(TRIM(REPLACE(district, '*', '')))


    /* =====================================================
        INVALID / PLACEHOLDER VALUES
       ===================================================== */

    WHEN TRIM(district) ILIKE ANY (
        ARRAY['100000','unknown','na','n/a','-','north','south','east','west']
    )
        THEN NULL


    /* =====================================================
        FINAL SAFE STANDARDIZATION
       ===================================================== */

    ELSE INITCAP(
        TRIM(
            REGEXP_REPLACE(district, '[^A-Za-z &-]', '', 'g')
        )
    )

END;


-- =========================================
-- 7. REMOVE INVALID DISTRICTS
-- =========================================
DELETE FROM aadhar_demographic
WHERE district IS NULL
   OR district IN ('?', '', 'Unknown', 'Near University Thana', 'Th Cross');


-- =========================================
-- 8. SIKKIM DISTRICT STANDARDIZATION
-- =========================================
-- Convert sub-districts to official Sikkim districts

UPDATE aadhar_demographic
SET district = CASE
    WHEN district = 'Mangan'  THEN 'North Sikkim'
    WHEN district = 'Namchi'  THEN 'South Sikkim'
    WHEN district = 'Pakyong' THEN 'East Sikkim'
    WHEN district = 'Soreng'  THEN 'West Sikkim'
    ELSE district
END
WHERE state = 'Sikkim';


-- =========================================
-- 9. FINAL CLEANUP – REMOVE NULL DISTRICTS
-- =========================================
DELETE FROM aadhar_demographic
WHERE district IS NULL;


-- =========================================
-- 10. FINAL VALIDATION CHECKS
-- =========================================
SELECT state, COUNT(*) FROM aadhar_demographic GROUP BY state ORDER BY state;
SELECT district, COUNT(*) FROM aadhar_demographic GROUP BY district ORDER BY district;


-- =========================================
-- 11. PINCODE QUALITY CHECKS
-- =========================================
SELECT COUNT(*) FROM aadhar_demographic WHERE pincode IS NOT NULL;

SELECT state, district FROM aadhar_demographic WHERE pincode IS NULL;

SELECT state, district, pincode
FROM aadhar_demographic
WHERE LENGTH(pincode::text) != 6;

SELECT pincode, COUNT(*)
FROM aadhar_demographic
WHERE pincode IS NOT NULL
  AND pincode !~ '^[0-9]{6}$'
GROUP BY pincode;


-- =========================================
-- 12. BIOMETRIC VALUE VALIDATION
-- =========================================
SELECT bio_age_5_17 FROM aadhar_demographic WHERE bio_age_5_17 IS NULL;
SELECT bio_age_5_17 FROM aadhar_demographic WHERE bio_age_5_17 < 0;


-- =========================================
-- 13. MONTHLY ENROLLMENT SUMMARY
-- =========================================
SELECT
    TO_CHAR(date, 'YYYY-MM') AS month,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY month
ORDER BY month;


-- =====================================================
-- DATA ANALYSIS : AADHAAR BIOMETRIC DATASET
-- =====================================================


-- =====================================================
-- 1. BASIC DATA HEALTH CHECK 
-- =====================================================

-- 1.1 Count of NOT NULL values
SELECT
    COUNT(*) FILTER (WHERE state IS NOT NULL)    AS not_null_state,
    COUNT(*) FILTER (WHERE district IS NOT NULL) AS not_null_district,
    COUNT(*) FILTER (WHERE pincode IS NOT NULL)  AS not_null_pincode,
    COUNT(*) FILTER (WHERE date IS NOT NULL)     AS not_null_record_date
FROM aadhar_demographic;

-- 1.2 Count of NULL values
SELECT
    COUNT(*) FILTER (WHERE state IS NULL)    AS null_state,
    COUNT(*) FILTER (WHERE district IS NULL) AS null_district,
    COUNT(*) FILTER (WHERE pincode IS NULL)  AS null_pincode,
    COUNT(*) FILTER (WHERE date IS NULL)     AS null_record_date
FROM aadhar_demographic;

-- 1.3 Total number of records
SELECT
    COUNT(*) AS total_records
FROM aadhar_demographic;


-- =====================================================
-- 2. DISTRICT-WISE AADHAAR ANALYSIS
-- =====================================================

-- 2.1 Aadhaar count by State and District
SELECT
    state,
    district,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY state, district
ORDER BY aadhaar_count DESC;

-- 2.2 Top 10 districts by Aadhaar count
SELECT
    district,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY district
ORDER BY aadhaar_count DESC
LIMIT 10;


-- =====================================================
-- 3. STATE-WISE AADHAAR ANALYSIS
-- =====================================================

-- 3.1 Aadhaar count by State
SELECT
    state,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY state
ORDER BY aadhaar_count DESC;


-- =====================================================
-- 4. TIME-BASED ANALYSIS
-- =====================================================

-- 4.1 Year-wise Aadhaar trend
SELECT
    EXTRACT(YEAR FROM date) AS year,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY year
ORDER BY year;

-- 4.2 Month-wise Aadhaar trend (calendar order)
SELECT
    EXTRACT(MONTH FROM date) AS month,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY month
ORDER BY month;

-- 4.3 Month-wise Aadhaar trend (highest to lowest)
SELECT
    EXTRACT(MONTH FROM date) AS month,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY month
ORDER BY aadhaar_count DESC;


-- =====================================================
-- 5. AGE-GROUP ANALYSIS
-- =====================================================

-- 5.1 Total biometric count by age groups
SELECT
    SUM(bio_age_5_17) AS age_5_17_total,
    SUM(bio_age_17_)  AS age_17_plus_total
FROM aadhar_demographic;

-- 5.2 State-wise age group distribution
SELECT
    state,
    SUM(bio_age_5_17) AS age_5_17_total,
    SUM(bio_age_17_)  AS age_17_plus_total
FROM aadhar_demographic
GROUP BY state
ORDER BY age_17_plus_total DESC;


-- =====================================================
-- 6. PINCODE-LEVEL VALIDATION ANALYSIS
-- =====================================================

-- 6.1 Invalid pincodes (not equal to 6 digits)
SELECT
    pincode,
    COUNT(*) AS record_count
FROM aadhar_demographic
WHERE LENGTH(pincode) <> 6
GROUP BY pincode;


-- =====================================================
-- 7. SEASONAL / PEAK AADHAAR ANALYSIS
-- =====================================================

-- 7.1 Peak Aadhaar generation month (overall)
SELECT
    EXTRACT(MONTH FROM date) AS month,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY month
ORDER BY aadhaar_count DESC
LIMIT 1;

-- 7.2 Peak Aadhaar month per state
SELECT DISTINCT ON (state)
    state,
    EXTRACT(MONTH FROM date) AS month,
    COUNT(*) AS aadhaar_count
FROM aadhar_demographic
GROUP BY state, month
ORDER BY state, aadhaar_count DESC;


-- =====================================================
-- 8. RANKING & ADVANCED ANALYTICS
-- =====================================================

-- 8.1 District ranking within each state
SELECT
    state,
    district,
    COUNT(*) AS aadhaar_count,
    RANK() OVER (
        PARTITION BY state
        ORDER BY COUNT(*) DESC
    ) AS district_rank
FROM aadhar_demographic
GROUP BY state, district;


-- =====================================================
-- 9. DATA CONSISTENCY CHECKS
-- =====================================================

-- 9.1 Districts mapped to more than one state
SELECT
    district,
    COUNT(DISTINCT state) AS state_count
FROM aadhar_demographic
GROUP BY district
HAVING COUNT(DISTINCT state) > 1;


-- =====================================================
-- 10. DAILY TIME-SERIES ENROLLMENT
-- =====================================================

SELECT
    date,
    SUM(bio_age_5_17 + bio_age_17_) AS total_enrollment
FROM aadhar_demographic
GROUP BY date
ORDER BY total_enrollment DESC;


-- =====================================================
-- 11. MONTHLY TOTAL ENROLLMENT (YEAR + MONTH)
-- =====================================================

SELECT
    EXTRACT(YEAR FROM date)  AS year,
    EXTRACT(MONTH FROM date) AS month,
    SUM(bio_age_5_17 + bio_age_17_) AS total_enrollment
FROM aadhar_demographic
GROUP BY year, month
ORDER BY total_enrollment DESC;


-- =====================================================
-- 12. QUARTERLY ENROLLMENT TREND
-- =====================================================

SELECT
    EXTRACT(YEAR FROM date)    AS year,
    EXTRACT(QUARTER FROM date) AS quarter,
    SUM(bio_age_5_17 + bio_age_17_) AS total_enrollment
FROM aadhar_demographic
GROUP BY year, quarter
ORDER BY total_enrollment DESC;


-- =====================================================
-- 13. MONTH-ON-MONTH GROWTH PERCENTAGE
-- =====================================================

WITH monthly AS (
    SELECT
        TO_CHAR(date, 'YYYY-MM') AS month,
        SUM(bio_age_5_17 + bio_age_17_) AS total
    FROM aadhar_demographic
    GROUP BY month
)
SELECT
    month,
    total,
    ROUND(
        (total - LAG(total) OVER (ORDER BY month)) * 100.0 /
        NULLIF(LAG(total) OVER (ORDER BY month), 0),
        2
    ) AS mom_growth_pct
FROM monthly
ORDER BY month;


-- =====================================================
-- 14. UNIQUE PINCODE COUNT
-- =====================================================

SELECT
    COUNT(DISTINCT pincode) AS unique_pincodes
FROM aadhar_demographic;


-- =====================================================
-- 15. TOP STATES BY AGE GROUP
-- =====================================================

-- 15.1 Top states (Age 5–17)
SELECT
    state,
    SUM(bio_age_5_17) AS total_age_5_17
FROM aadhar_demographic
GROUP BY state
ORDER BY total_age_5_17 DESC
LIMIT 10;

-- 15.2 Top states (Age 17+)
SELECT
    state,
    SUM(bio_age_17_) AS total_age_17_plus
FROM aadhar_demographic
GROUP BY state
ORDER BY total_age_17_plus DESC
LIMIT 10;


-- =====================================================
-- 16. PERCENTAGE SHARE BY STATE
-- =====================================================

WITH total AS (
    SELECT SUM(bio_age_5_17 + bio_age_17_) AS overall
    FROM aadhar_demographic
)
SELECT
    state,
    ROUND(
        SUM(bio_age_5_17 + bio_age_17_) * 100.0 /
        (SELECT overall FROM total),
        2
    ) AS percentage_share
FROM aadhar_demographic
GROUP BY state
ORDER BY percentage_share DESC;


-- =====================================================
-- 17. TOP DISTRICTS BY AGE GROUP
-- =====================================================

-- 17.1 Top districts (Age 5–17)
SELECT
    district,
    SUM(bio_age_5_17) AS total_age_5_17
FROM aadhar_demographic
GROUP BY district
ORDER BY total_age_5_17 DESC
LIMIT 10;

-- 17.2 Top districts (Age 17+)
SELECT
    district,
    SUM(bio_age_17_) AS total_age_17_plus
FROM aadhar_demographic
GROUP BY district
ORDER BY total_age_17_plus DESC
LIMIT 10;


-- =====================================================
-- 18. TOP PINCODES BY ENROLLMENT
-- =====================================================

SELECT
    pincode,
    SUM(bio_age_5_17 + bio_age_17_) AS total_enrollment
FROM aadhar_demographic
GROUP BY pincode
ORDER BY total_enrollment DESC
LIMIT 10;


-- =====================================================
-- 19. TOP PINCODES WITHIN A STATE
-- =====================================================

SELECT
    pincode,
    SUM(bio_age_5_17 + bio_age_17_) AS total_enrollment
FROM aadhar_demographic
WHERE state = 'Gujarat'
GROUP BY pincode
ORDER BY total_enrollment DESC
LIMIT 10;
