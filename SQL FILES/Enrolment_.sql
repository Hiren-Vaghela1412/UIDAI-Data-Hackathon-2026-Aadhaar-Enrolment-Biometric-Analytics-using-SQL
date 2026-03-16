-- Database: UIDAI

-- DROP DATABASE IF EXISTS "UIDAI";

CREATE DATABASE "UIDAI"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'English_India.1252'
    LC_CTYPE = 'English_India.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;


CREATE TABLE Enrolment (
    Enroll_Date DATE,
    state VARCHAR(50),
    district VARCHAR(50),
    pincode INTEGER,
    age_0_5 INTEGER,
    age_5_17 INTEGER,
	age_18_greater INTEGER
);

select distinct(state) from Enrolment ;

-- 1. CLEANING STATE NAMES
UPDATE Enrolment
SET state = CASE 
    -- Common Spellings & Abbreviations
    WHEN state IN ('Andra Pradesh', 'Andhra prades', 'AP') THEN 'Andhra Pradesh'
    WHEN state IN ('Telengana', 'Telangana State', 'TS') THEN 'Telangana'
    WHEN state IN ('Chattisgarh', 'Chattishgarh') THEN 'Chhattisgarh'
    WHEN state IN ('Uttrakhand', 'Uttaranchal (old)', 'Uttaranchal') THEN 'Uttarakhand'
    WHEN state IN ('Arunachal', 'AR') THEN 'Arunachal Pradesh'
    WHEN state IN ('TN', 'Tamilnadu') THEN 'Tamil Nadu'
    WHEN state = 'UP' THEN 'Uttar Pradesh'
    WHEN state = 'MP' THEN 'Madhya Pradesh'
    WHEN state = 'HP' THEN 'Himachal Pradesh'
    WHEN state = 'Orissa' THEN 'Odisha'
    WHEN state = 'Pondicherry' THEN 'Puducherry'
    
    -- Union Territories & Complex Variations
    WHEN state IN ('NCT of Delhi', 'Delhi NCT') THEN 'Delhi'
    WHEN state ~* 'West.*B[ae]ngal' OR state = 'Westbengal' THEN 'West Bengal'
    WHEN state ~* 'Dadra.*Nagar.*Haveli' OR state ~* 'Daman.*Diu' 
         THEN 'Dadra and Nagar Haveli and Daman and Diu'
    WHEN state ~* 'Andaman.*Nicobar' THEN 'Andaman and Nicobar Islands'
    WHEN state ~* 'Jammu.*Kashmir' THEN 'Jammu and Kashmir'
    
    -- Invalid Placeholders
    WHEN state IN ('India', 'All States', 'NA', '-', 'Unknown', '100000') THEN NULL
    ELSE state 
END;

-- 2. CLEANING DISTRICT NAMES (Consolidated Logic)
UPDATE Enrolment
SET district = CASE 
    -- Official Renaming (Recent)
    WHEN district IN ('Ahmednagar', 'Ahmadnagar', 'Ahmed Nagar') THEN 'Ahilyanagar'
    WHEN district IN ('Aurangabad', 'Aurangabad(bh)', 'Chatrapati Sambhaji Nagar') THEN 'Chhatrapati Sambhajinagar'
    WHEN district IN ('Allahabad', 'Prayagraj') THEN 'Prayagraj'
    WHEN district IN ('Faizabad', 'Ayodhya') THEN 'Ayodhya'
    WHEN district IN ('Gulbarga', 'Kalaburagi') THEN 'Kalaburagi'
    WHEN district IN ('Mysore', 'Mysuru') THEN 'Mysuru'
    WHEN district IN ('Shimoga', 'Shivamogga') THEN 'Shivamogga'
    WHEN district IN ('Gurgaon', 'Gurugram') THEN 'Gurugram'
    WHEN district IN ('Hoshangabad', 'Narmadapuram') THEN 'Narmadapuram'
    WHEN district IN ('Osmanabad', 'Dharashiv') THEN 'Dharashiv'

    -- West Bengal 24 Parganas Standardizing
    WHEN district ~* '24.*parganas.*north' OR district ~* 'north.*24.*parganas' THEN 'North 24 Parganas'
    WHEN district ~* '24.*parganas.*south' OR district ~* 'south.*24.*parganas' THEN 'South 24 Parganas'

    -- Regional Standards & Spelling (Regex)
    WHEN district ~* '^(angul|anugal|anugul)$' THEN 'Angul'
    WHEN district ~* '^(hooghly|hooghiy|hugli)$' THEN 'Hooghly'
    WHEN district ~* '^(howrah|hawrah|haora)$' THEN 'Howrah'
    WHEN district ~* '^(jajpur|jajapur)$' THEN 'Jajpur'
    WHEN district ~* '^(gondiya|gondia)$' THEN 'Gondia'
    WHEN district ~* 'medchal.*malkajgiri' THEN 'Medchal-Malkajgiri'
    WHEN district IN ('K.v. Rangareddy', 'Ranga Reddy', 'Rangareddi') THEN 'Rangareddy'
    WHEN district IN ('S.A.S Nagar', 'S.A.S. Nagar', 'SAS Nagar') THEN 'S.A.S. Nagar'
    
    -- Cleaning Symbols & Brackets
    WHEN district LIKE '%(%)%' THEN REGEXP_REPLACE(district, '\s*\(.*\)', '', 'g')
    WHEN district LIKE '%.' THEN TRIM(TRAILING '.' FROM district)
    WHEN district LIKE '% *' THEN TRIM(REPLACE(district, '*', ''))

    -- Invalid Placeholders
    WHEN district IN ('100000', 'Unknown', 'NA', '-', 'North', 'South', 'East', 'West') THEN NULL
    ELSE district 
END;

-- 3. FORMATTING DATE COLUMN
-- Ensure column is transformed to proper Date type
ALTER TABLE Enrolment 
ALTER COLUMN enroll_date TYPE DATE 
USING enroll_date::date;

-- 4. FINAL POLISH (Casing and Whitespace)
-- Trim all extra spaces first
UPDATE Enrolment SET 
    state = TRIM(REGEXP_REPLACE(state, '\s+', ' ', 'g')),
    district = TRIM(REGEXP_REPLACE(district, '\s+', ' ', 'g'));

-- Capitalize first letters
UPDATE Enrolment 
SET state = INITCAP(state), 
    district = INITCAP(district)
WHERE state IS NOT NULL AND district IS NOT NULL;



-- select * from enrolment;
-- select * from enrolment where state = 'Sikkim' and pincode=737101 ; //East Sikkim
-- select * from enrolment where state = 'Sikkim'  and pincode=737102;
-- select * from enrolment where state = 'Sikkim'  and pincode=737103;
-- select * from enrolment where state = 'Sikkim'  and pincode=737106;
-- select * from enrolment where state = 'Sikkim'  and pincode=737107;

-- select * from enrolment where state = 'Sikkim'  and pincode=737111; // west sikkim 

-- select * from enrolment where state = 'Sikkim'  and pincode=737116;//north sikkim

-- select * from enrolment where state = 'Sikkim'  and  pincode=737121; //west sikkim

-- select * from enrolment where state = 'Sikkim'  and pincode=737126; // south sikkim
-- select * from enrolment where state = 'Sikkim'  and pincode=737131; //east sikkim
-- select * from enrolment where state is null or district is null;
-- select * from enrolment where state = 'Sikkim'  and pincode=737132; // south sikkim


-- update enrolment set district = 'East Sikkim' where pincode between 737101 and 737110;
-- update enrolment set district = 'West Sikkim' where pincode between 737111 and 737115;
-- update enrolment set district = 'North Sikkim' where pincode between 737116 and 737125;
-- update enrolment set district = 'South Sikkim' where pincode between 737126 and 737128;


-- Update for Gangtok (formerly East Sikkim)
UPDATE enrolment SET district = 'Gangtok' 
WHERE pincode BETWEEN 737101 AND 737103 
   OR pincode = 737107 
   OR pincode BETWEEN 737134 AND 737138;

-- Update for Gyalshing (formerly West Sikkim)
UPDATE enrolment SET district = 'Gyalshing' 
WHERE pincode = 737111 OR pincode = 737113;

-- Update for Mangan (formerly North Sikkim)
UPDATE enrolment SET district = 'Mangan' 
WHERE pincode BETWEEN 737116 AND 737120;

-- Update for Namchi (formerly South Sikkim)
UPDATE enrolment SET district = 'Namchi' 
WHERE pincode = 737121 
   OR pincode = 737126 
   OR pincode = 737128 
   OR pincode = 737139;

UPDATE enrolment 
SET district = 'Pakyong' 
WHERE pincode IN (737131, 737132, 737133);


delete from enrolment where pincode=100000;


-- Analysis
select count(*) from enrolment;
select state,count(*) from enrolment group by state having state='Gujarat' order by count(*) desc;


select extract(month from enroll_date),count(*)from enrolment 
group by extract(month from enroll_date);
select * from enrolment;

select state,count(*) as No_of_Enrolment_Entry from enrolment group by state order by  No_of_Enrolment_Entry desc;
select district,count(*) as No_of_Enrolment_Entry from enrolment group by district order by  No_of_Enrolment_Entry desc;
select distinct(state),dense_rank() over (order by age_0_5) as new_ from enrolment order by new_ ;

Based on the table structure you provided, here are several SQL queries to extract meaningful insights from your enrollment data.

---

-- ## 1. Demographic Insights

-- These queries help you understand the age distribution and geographic concentration of your enrollees.

-- **Total Enrollees by Age Group**
-- Find out which age category has the highest representation.


SELECT 
    SUM(age_0_5) AS Total_Under_5,
    SUM(age_5_17) AS Total_School_Age,
    SUM(age_18_greater) AS Total_Adults
FROM enrolment;



-- **Top 5 Districts with Highest Total Enrollment**
-- Identify geographic "hotspots" for your program.


SELECT  state,district, 
       (age_0_5 + age_5_17 + age_18_greater) AS Total_Enrolled
FROM enrolment
ORDER BY Total_Enrolled DESC
LIMIT 5;


---

-- ## 2. Geographic Trends

-- Analyze how enrollments are spread across different states and specific areas.

-- **Average Adult Enrollment per State**
-- Useful for comparing regional engagement.


SELECT state, 
       ROUND(AVG(age_18_greater), 2) AS Avg_Adults_Per_Entry
FROM enrolment
GROUP BY state
ORDER BY Avg_Adults_Per_Entry DESC;



-- **Pincode Analysis**
-- Find areas where there is a high concentration of children (ages 0-17).


SELECT pincode, district, 
       (age_0_5 + age_5_17) AS Total_Children
FROM Enrolment
WHERE (age_0_5 + age_5_17) > 0
ORDER BY Total_Children DESC;



---

-- ## 3. Time-Based Insights

-- Use the `Enroll_Date` to see how the data has grown over time.

-- **Monthly Enrollment Growth**
-- Track how many new records are added each month.


SELECT MONTH(Enroll_Date) AS Month, 
       COUNT(*) AS Record_Count
FROM Enrolment
GROUP BY Month;


---

-- ## 4. Advanced "Winning" Insights

-- If you are using this for a hackathon project (similar to the toolkit provided in your file), these queries can help find specific problem areas.

-- **Districts with Zero Child Enrollment**
-- Identify regions that might be underserved or require different outreach.


SELECT district,state
FROM Enrolment
GROUP BY district,state
HAVING SUM(age_0_5 + age_5_17) = 0;



-- **Percentage Contribution by Age Group (State-wise)**


SELECT state,
       SUM(age_0_5) * 100.0 / SUM(age_0_5 + age_5_17 + age_18_greater) AS Pct_Under_5,
       SUM(age_5_17) * 100.0 / SUM(age_0_5 + age_5_17 + age_18_greater) AS Pct_School_Age,
       SUM(age_18_greater) * 100.0 / SUM(age_0_5 + age_5_17 + age_18_greater) AS Pct_Adults
FROM Enrolment
GROUP BY state;

-- ### Target Underserved Demographics

SELECT district, state, age_18_greater
FROM Enrolment
WHERE age_0_5 = 0 AND age_5_17 = 0
ORDER BY age_18_greater DESC;



-- **Q: How does identifying regions with high adult populations but zero child enrollment help you nail down the "Problem Understanding" required for a winning hackathon project?** 

-- ### Assessing Innovation & Impact


SELECT state, 
       SUM(age_0_5) * 100.0 / SUM(age_0_5 + age_5_17 + age_18_greater) AS infant_percentage
FROM Enrolment
GROUP BY state
ORDER BY infant_percentage DESC;



-- **Q: Can analyzing age-group ratios across different states demonstrate the "Innovation" and "Impact" that judges look for during a pitch?** 


-- ### Technical Complexity & Data Integrity


SELECT pincode, COUNT(*) AS entry_count
FROM Enrolment
GROUP BY pincode
HAVING COUNT(*) < 2;



-- **Q: Why is it important to use queries like this to ensure "Functionality and Reliability" before you finalize your submission checklist?** 

---


SELECT 
    SUM(age_0_5 + age_5_17 + age_18_greater) AS total_lives_impacted,
    COUNT(DISTINCT district) AS districts_covered
FROM Enrolment;

-- ### Target Underserved Demographics


SELECT district, state, age_18_greater
FROM enrolment
WHERE age_0_5 = 0 AND age_5_17 = 0
ORDER BY age_18_greater DESC;



-- Q: How does identifying regions with high adult populations but zero child enrollment help you nail down the "Problem Understanding"  required for a winning hackathon project?

---

-- ### Assessing Innovation & Impact


SELECT state, 
       SUM(age_0_5) * 100.0 / SUM(age_0_5 + age_5_17 + age_18_greater) AS infant_percentage
FROM enrolment
GROUP BY state
ORDER BY infant_percentage DESC;

```

-- Q: Can analyzing age-group ratios across different states demonstrate the "Innovation" and "Impact"  that judges look for during a pitch?

-- ---

-- ### Technical Complexity & Data Integrity


SELECT pincode, COUNT(*) AS entry_count
FROM enrolment
GROUP BY pincode
HAVING entry_count < 2;


-- Q: Why is it important to use queries like this to ensure "Functionality and Reliability" before you finalize your submission checklist? 

-- ---

-- ### Scalability for Presentation Slides


SELECT 
    SUM(age_0_5 + age_5_17 + age_18_greater) AS total_lives_impacted,
    COUNT(DISTINCT district) AS districts_covered
FROM enrolment;

select * from enrolment;

-- Query: Finding Districts with Declining Enrollment (Month-over-Month)

SELECT 
    district,
    COUNT(CASE WHEN EXTRACT(MONTH FROM Enroll_Date) = 1 THEN 1 END) as Jan_Count,
    COUNT(CASE WHEN EXTRACT(MONTH FROM Enroll_Date) = 2 THEN 1 END) as Feb_Count
FROM Enrolment
GROUP BY district
HAVING COUNT(CASE WHEN EXTRACT(MONTH FROM Enroll_Date) = 1 THEN 1 END) > 
       COUNT(CASE WHEN EXTRACT(MONTH FROM Enroll_Date) = 2 THEN 1 END);





