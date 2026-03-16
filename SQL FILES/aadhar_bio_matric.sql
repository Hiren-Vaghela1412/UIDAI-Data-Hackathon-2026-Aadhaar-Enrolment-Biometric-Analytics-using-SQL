CREATE TABLE bio_data (
    record_date DATE,
    state VARCHAR(50),
    district VARCHAR(50),
    pincode INTEGER,
    bio_age_5_17 INTEGER,
    bio_age_17 INTEGER
);

Select count(*) from bio_data;

UPDATE bio_data
SET
    state    = TRIM(state),
    district = TRIM(district);

Select state,Count(*) As Count_of_Data from bio_data 
Group by state ;

UPDATE bio_data
SET state = 'Andaman and Nicobar Islands'
WHERE state = 'Andaman & Nicobar Islands';

Select * from bio_data;

UPDATE bio_data
SET state = 'Andhra Pradesh'
WHERE state = 'andhra pradesh';

UPDATE bio_data
SET state = 'Chhattisgarh'
WHERE state = 'Chhatisgarh';



UPDATE bio_data
SET state = 'Dadra and Nagar Haveli and Daman and Diu'
WHERE state = 'Dadra and Nagar Haveli' or state = 'Daman and Diu' or state = 'Daman & Diu' or state = 'Dadra & Nagar Haveli' ;

Select state,Count(*) As Count_of_Data from bio_data 
Group by state ;

UPDATE bio_data
SET state = 'Jammu and Kashmir'
WHERE state = 'Jammu & Kashmir';


UPDATE bio_data
SET state = 'Odisha'
WHERE state = 'ODISHA' or state='odisha' or state = 'Orissa';

UPDATE bio_data
SET state = 'Puducherry'
WHERE state = 'Pondicherry';


UPDATE bio_data
SET state = 'Tamil Nadu'
WHERE state = 'Tamilnadu';


UPDATE bio_data
SET state = 'West Bengal'
WHERE state = 'West  Bengal' or state='West Bangal' or state = 'west Bengal' or state = 'West bengal'or state = 'WEST BENGAL'or state = 'Westbengal' or state = 'WESTBENGAL';

UPDATE bio_data
SET state = 'Uttarakhand'
WHERE state = 'Uttaranchal';

-- 
---


UPDATE bio_data
SET district = INITCAP(
    TRIM(
        REGEXP_REPLACE(district, '\s*\*+$', '', 'g')
    )
);

DELETE FROM bio_data
WHERE district = '?' OR district IS NULL;

Select district,Count(*) As Count_of_Data from bio_data 
Group by district
order by district;

UPDATE bio_data
SET district = 'Ahmedabad'
WHERE district = 'Ahmadabad';

UPDATE bio_data
SET district = 'Anugul'
WHERE district = 'Anugal';


UPDATE bio_data
SET district = 'Angul'
WHERE district IN ('Anugul', 'Angul');

UPDATE bio_data
SET district = 'Ananthapuramu'
WHERE district IN ('Anantapur', 'Ananthapur');


UPDATE bio_data
SET district = 'Aurangabad'
WHERE district = 'Aurangabad(Bh)';


UPDATE bio_data
SET district = 'Baghpat'
WHERE district = 'Bagpat';

UPDATE bio_data
SET district = 'Baleswar'
WHERE district IN ('Baleswar', 'Baleshwar');


Select district,Count(*) As Count_of_Data from bio_data 
Group by district ;

UPDATE bio_data
SET district = CASE district
    WHEN 'Allahabad' THEN 'Prayagraj'
    WHEN 'Bara Banki' THEN 'Barabanki'
    WHEN 'Barddhaman' THEN 'Bardhaman'
    WHEN 'Bardhaman' THEN 'Bardhaman'
    WHEN 'Burdwan' THEN 'Bardhaman'
    WHEN 'Belgaum' THEN 'Belagavi'
    WHEN 'Bellary' THEN 'Ballari'
    WHEN 'Bijapur(Kar)' THEN 'Vijayapura'
    WHEN 'Bid' THEN 'Beed'
    WHEN 'Buldana' THEN 'Buldhana'
    WHEN 'Chamrajanagar' THEN 'Chamarajanagar'
    WHEN 'Chamrajnagar' THEN 'Chamarajanagar'
    WHEN 'Chikmagalur' THEN 'Chikkamagaluru'
    WHEN 'Chickmagalur' THEN 'Chikkamagaluru'
    WHEN 'Cuddapah' THEN 'Y. S. R'
    WHEN 'Darjiling' THEN 'Darjeeling'
    WHEN 'Dohad' THEN 'Dahod'
    WHEN 'Faizabad' THEN 'Ayodhya'
    WHEN 'Gulbarga' THEN 'Kalaburagi'
    WHEN 'Gurgaon' THEN 'Gurugram'
    WHEN 'Hasan' THEN 'Hassan'
    WHEN 'Hardwar' THEN 'Haridwar'
    WHEN 'Haora' THEN 'Howrah'
    WHEN 'Hawrah' THEN 'Howrah'
    WHEN 'Hugli' THEN 'Hooghly'
    WHEN 'Hooghiy' THEN 'Hooghly'
    WHEN 'Jangoan' THEN 'Jangaon'
    WHEN 'Jalore' THEN 'Jalor'
    WHEN 'K.V. Rangareddy' THEN 'Rangareddy'
    WHEN 'K.V.Rangareddy' THEN 'Rangareddy'
    WHEN 'Kancheepuram' THEN 'Kanchipuram'
    WHEN 'Kasargod' THEN 'Kasaragod'
    WHEN 'Koch Bihar' THEN 'Cooch Behar'
    WHEN 'Lahul & Spiti' THEN 'Lahaul And Spiti'
    WHEN 'Mahabub Nagar' THEN 'Mahabubnagar'
    WHEN 'Mahbubnagar' THEN 'Mahabubnagar'
    WHEN 'Maldah' THEN 'Malda'
    WHEN 'Medinipur' THEN 'Paschim Medinipur'
    WHEN 'Monghyr' THEN 'Munger'
    WHEN 'Mumbai( Sub Urban )' THEN 'Mumbai Suburban'
    WHEN 'Mysore' THEN 'Mysuru'
    WHEN 'Narsimhapur' THEN 'Narsinghpur'
    WHEN 'North Twenty Four Parganas' THEN 'North 24 Parganas'
    WHEN 'Puruliya' THEN 'Purulia'
    WHEN 'Raebareli' THEN 'Rae Bareli'
    WHEN 'Raigarh(Mh)' THEN 'Raigarh'
    WHEN 'Rangareddi' THEN 'Rangareddy'
    WHEN 'Samstipur' THEN 'Samastipur'
    WHEN 'Surendra Nagar' THEN 'Surendranagar'
    WHEN 'Tuticorin' THEN 'Thoothukkudi'
    WHEN 'Viluppuram' THEN 'Villupuram'
    WHEN 'Warangal (Urban)' THEN 'Warangal Urban'
    WHEN 'Yamuna Nagar' THEN 'Yamunanagar'
    WHEN 'Dadra And Nagar Haveli' THEN 'Dadra & Nagar Haveli'
    WHEN 'Andamans' THEN 'Andaman & Nicobar Islands'
    WHEN 'Nicobars' THEN 'Andaman & Nicobar Islands'
    ELSE district
END;

Select district,Count(*) As Count_of_Data from bio_data 
Group by district
order by district;

BEGIN;

-- 1. Bangalore → Bengaluru
UPDATE bio_data
SET district = 'Bengaluru'
WHERE district = 'Bangalore';

UPDATE bio_data
SET district = 'Bengaluru Rural'
WHERE district = 'Bangalore Rural';

-- 2. Aurangabad name change (Maharashtra)
UPDATE bio_data
SET district = 'Chhatrapati Sambhajinagar'
WHERE district IN ('Aurangabad', 'Chatrapati Sambhaji Nagar');

-- 3. Medinipur standardization (West Bengal)
UPDATE bio_data
SET district = 'Purba Medinipur'
WHERE district IN ('East Midnapore', 'East Midnapur');

UPDATE bio_data
SET district = 'Paschim Medinipur'
WHERE district IN ('West Midnapore', 'West Medinipur');

-- 4. Jhunjhunu spelling fix
UPDATE bio_data
SET district = 'Jhunjhunu'
WHERE district = 'Jhunjhunun';

-- 5. Lahaul & Spiti spelling fix
UPDATE bio_data
SET district = 'Lahaul And Spiti'
WHERE district = 'Lahul And Spiti';

-- 6. Telangana district typo fix
UPDATE bio_data
SET district = 'Yadadri Bhuvanagiri'
WHERE district = 'Yadadri.';

COMMIT;

Select district,Count(*) As Count_of_Data from bio_data 
Group by district ;


BEGIN;

UPDATE bio_data
SET district = CASE

-- -------------------------
-- Karnataka fixes
-- -------------------------
WHEN district = 'Bangalore' THEN 'Bengaluru'
WHEN district = 'Bangalore Rural' THEN 'Bengaluru Rural'
WHEN district = 'Shimoga' THEN 'Shivamogga'
WHEN district = 'Tumkur' THEN 'Tumakuru'
WHEN district IN ('Davangere','Davanagere') THEN 'Davanagere'

-- -------------------------
-- Maharashtra fixes
-- -------------------------
WHEN district IN ('Aurangabad','Chatrapati Sambhaji Nagar') 
     THEN 'Chhatrapati Sambhajinagar'
WHEN district = 'Osmanabad' THEN 'Dharashiv'
WHEN district IN ('Gondia','Gondiya') THEN 'Gondia'

-- -------------------------
-- West Bengal fixes
-- -------------------------
WHEN district IN ('East Midnapore','East Midnapur') THEN 'Purba Medinipur'
WHEN district IN ('West Midnapore','West Medinipur') THEN 'Paschim Medinipur'
WHEN district = 'South Twenty Four Parganas' THEN 'South 24 Parganas'
WHEN district = 'South 24 Pargana' THEN 'South 24 Parganas'

-- -------------------------
-- Gujarat fixes
-- -------------------------
WHEN district IN ('Banas Kantha','Banaskantha') THEN 'Banaskantha'
WHEN district IN ('Sabar Kantha','Sabarkantha') THEN 'Sabarkantha'
WHEN district IN ('Panch Mahals','Panchmahals') THEN 'Panchmahal'

-- -------------------------
-- MP / Chhattisgarh
-- -------------------------
WHEN district = 'Hoshangabad' THEN 'Narmadapuram'
WHEN district IN ('Mohla-Manpur-Ambagarh Chouki','Mohalla-Manpur-Ambagarh Chowki')
     THEN 'Mohla-Manpur-Ambagarh Chowki'

-- -------------------------
-- UP / Bihar
-- -------------------------
WHEN district IN ('Bulandshahar','Bulandshahr') THEN 'Bulandshahr'
WHEN district IN ('Mahrajganj','Maharajganj') THEN 'Maharajganj'
WHEN district IN ('Purnea','Purnia') THEN 'Purnia'
WHEN district IN ('Sheikpura','Sheikhpura') THEN 'Sheikhpura'
WHEN district IN ('Sahebganj','Sahibganj') THEN 'Sahibganj'
WHEN district IN ('Hazaribag','Hazaribagh') THEN 'Hazaribagh'

-- -------------------------
-- Odisha
-- -------------------------
WHEN district IN ('Khorda','Khordha') THEN 'Khordha'
WHEN district IN ('Sundergarh','Sundargarh') THEN 'Sundargarh'
WHEN district IN ('Jagatsinghapur','Jagatsinghpur') THEN 'Jagatsinghpur'
WHEN district IN ('Jajapur','Jajpur') THEN 'Jajpur'

-- -------------------------
-- Telangana / AP
-- -------------------------
WHEN district IN ('Medchal-Malkajgiri','Medchal−Malkajgiri','Medchal?Malkajgiri')
     THEN 'Medchal-Malkajgiri'
WHEN district = 'Yadadri.' THEN 'Yadadri Bhuvanagiri'
WHEN district = 'Nellore' THEN 'Sri Potti Sriramulu Nellore'

-- -------------------------
-- Tamil Nadu
-- -------------------------
WHEN district IN ('Kanniyakumari','Kanyakumari') THEN 'Kanniyakumari'
WHEN district IN ('Tiruvarur','Thiruvarur') THEN 'Thiruvarur'
WHEN district IN ('Tirupathur','Tirupattur') THEN 'Tirupattur'

-- -------------------------
-- Jharkhand
-- -------------------------
WHEN district IN ('Kodarma','Koderma') THEN 'Koderma'
WHEN district IN ('Pashchimi Singhbhum','Purbi Singhbhum')
     THEN 'West Singhbhum'

-- -------------------------
-- Andaman
-- -------------------------
WHEN district IN ('Nicobar','Andamans')
     THEN 'Andaman & Nicobar Islands'

-- -------------------------
-- Trim / cleanup
-- -------------------------
WHEN district LIKE '%  ' OR district LIKE '% ' THEN TRIM(district)

ELSE district
END;

COMMIT;

UPDATE bio_data
SET district = CASE 
    -- Consolidate Janjgir variations
    WHEN district ~* 'Janjgir.*Champa' THEN 'Janjgir-Champa'
    -- Consolidate Mohali/SAS Nagar variations
    WHEN district IN ('S.A.S Nagar(Mohali)', 'Sas Nagar (Mohali)', 'Mohali') THEN 'SAS Nagar'
    -- Fix specific spelling/alias overlaps
    WHEN district IN ('Dhaulpur', 'Dholpur') THEN 'Dholpur'
    WHEN district IN ('Mamit', 'Mammit') THEN 'Mamit'
    WHEN district IN ('Bhabua', 'Kaimur (Bhabua)') THEN 'Kaimur'
    WHEN district IN ('Sant Ravidas Nagar Bhadohi', 'Sant Ravidas Nagar', 'Bhadohi') THEN 'Bhadohi'
    -- Handle common administrative name updates
    WHEN district = 'Ahilyanagar' OR district = 'Ahmednagar' THEN 'Ahilyanagar'
    WHEN district = 'Chhatrapati Sambhajinagar' OR district = 'Aurangabad' THEN 'Chhatrapati Sambhajinagar'
    -- Consolidate Warangal variations
    WHEN district IN ('Warangal Urban', 'Hanumakonda') THEN 'Hanumakonda'
    WHEN district IN ('Warangal Rural', 'Warangal') THEN 'Warangal'
    -- Standard cleanup for everything else
    ELSE TRIM(REGEXP_REPLACE(district, '\s+', ' ', 'g'))
END;

SELECT district, COUNT(*)
FROM bio_data
GROUP BY district
ORDER BY district;


Select state,district from bio_data
where pincode IS NULL;

SELECT state, district, pincode
FROM bio_data
WHERE LENGTH(pincode::text) != 6;


/*
	bio_age_5_17 INTEGER,
    bio_age_17 INTEGER
*/

Select bio_age_5_17 from
bio_data 
where bio_age_5_17 IS NULL;

Select bio_age_5_17 from
bio_data
where bio_age_5_17 < 0;

Select * from bio_data order by state;

Select * from bio_data
where record_date IS NULL;

Select district,pincode,count(*) from bio_data
GROUP BY district,pincode;


SELECT district, COUNT(*)
FROM bio_data
GROUP BY district ;


Select distinct(district) from bio_data;


-- Now Started DATA ANALYSIS

Select * from bio_data;

-- 
SELECT state, COUNT(*) as Count_of_action
FROM bio_data
GROUP BY state
ORDER BY Count_of_action DESC limit 10;

SELECT state, COUNT(*) as Count_of_action
FROM bio_data
GROUP BY state
ORDER BY Count_of_action limit 10;

--

SELECT district, COUNT(*) as Count_of_action
FROM bio_data
GROUP BY district
ORDER BY Count_of_action limit 10;

SELECT district, COUNT(*) as Count_of_action
FROM bio_data
GROUP BY district
ORDER BY Count_of_action DESC limit 10;

Select EXTRACT(MONTH from record_date) as months ,count(*) AS Count_of_adhar
from bio_data
group by months
order by Count_of_adhar DESC;


Select EXTRACT(MONTH from record_date) as months, district ,count(*) AS Count_of_adhar
from bio_data
group by months,district
order by Count_of_adhar DESC limit 10;


Select EXTRACT(MONTH from record_date) as months, district ,count(*) AS Count_of_adhar
from bio_data
group by months,district
order by Count_of_adhar limit 10;


-- Total enrollment by age group

SELECT
    SUM(bio_age_5_17) AS total_age_5_17,
    SUM(bio_age_17) AS total_age_17
FROM bio_data;

-- Total unique pincodes
SELECT COUNT(DISTINCT pincode) AS unique_pincodes FROM bio_data;



-- B. TIME SERIES INSIGHTS

-- Enrollments over time (daily)


SELECT
   record_date,
   SUM(bio_age_5_17 + bio_age_17) AS total
FROM bio_data
GROUP BY record_date
ORDER BY total DESC;

-- 
SELECT
   EXTRACT(YEAR FROM record_date) AS year,
   EXTRACT(MONTH FROM record_date) AS month,
   SUM(bio_age_5_17 + bio_age_17) AS total
FROM bio_data
GROUP BY year, month
ORDER BY total DESC;
