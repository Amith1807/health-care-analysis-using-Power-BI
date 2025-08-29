-- Each Medical condition per age group

SELECT
    CASE
        WHEN Age BETWEEN 20 AND 30 THEN '20-30 (Youths)'
        WHEN Age BETWEEN 30 AND 40 THEN '30-40 (Young Adults)'
        WHEN Age BETWEEN 40 AND 50 THEN '40-50 (Middle-Aged Adults)'
        WHEN Age BETWEEN 50 AND 60 THEN '50-60 (Older Adults)'
        WHEN Age >= 60 THEN '60+ (Senior)'
        ELSE 'Unknown/Other' 
    END AS age_group,
    Medical_Condition,
    COUNT(gender) AS g
FROM
    hc_detail
GROUP BY
    age_group,
    Medical_Condition
ORDER BY
    age_group,
    g DESC;


-- Revenue of top 5 hospitals
SELECT
    Hospital,
    SUM("billing_amount") AS total_billing_amount
FROM
    hc_detail
GROUP BY
    Hospital, 
ORDER BY
    total_billing_amount DESC
LIMIT 5;


-- Distribution of medications
SELECT medication, 
COUNT(patient_name) AS patients
FROM
hc_detail
GROUP BY
medication
ORDER BY
patients DESC
LIMIT 5;

-- Most diagnosed medical condition
SELECT medical_condition,
COUNT(medical_condition) AS mc, gender
FROM
hc_detail
GROUP BY
medical_condition, gender
ORDER BY
medical_condition,
mc DESC;

-- Insurance providers
SELECT insurance_provider,
COUNT(gender) AS g, gender
FROM
hc_detail
GROUP BY
insurance_provider,
gender
ORDER BY
insurance_provider, gender,
g ASC;

-- Type of admission
SELECT admission_type,
COUNT(gender) AS g, gender
FROM
hc_detail
GROUP BY
admission_type,
gender
ORDER BY
admission_type,
g DESC;


-- Top hospitals preferred by patients
WITH HospitalPatientCounts AS (
    -- First, count total patients for each hospital and gender combination
    SELECT
        Hospital,
        Gender,
        COUNT(*) AS patients_by_gender
    FROM
        hc_detail
    GROUP BY
        Hospital,
        Gender
),
HospitalTotalPatients AS (
    -- Next, calculate the overall total patients for each hospital (summing across genders)
    SELECT
        Hospital,
        SUM(patients_by_gender) AS total_patients_overall
    FROM
        HospitalPatientCounts
    GROUP BY
        Hospital
),
RankedHospitals AS (
    -- Now, rank hospitals based on their overall total patient count
    SELECT
        Hospital,
        total_patients_overall,
        DENSE_RANK() OVER (ORDER BY total_patients_overall DESC) AS hospital_rank
    FROM
        HospitalTotalPatients
)
-- Finally, join back to the gender breakdown and filter for the top 5 hospitals
SELECT
    hpc.Hospital,
    hpc.Gender,
    hpc.patients_by_gender
FROM
    HospitalPatientCounts hpc
INNER JOIN
    RankedHospitals rh ON hpc.Hospital = rh.Hospital
WHERE
    rh.hospital_rank <= 5 -- This line is crucial for limiting to the top 5 overall hospitals
ORDER BY
    rh.hospital_rank, -- Ensures top ranked hospitals appear first
    hpc.Hospital,
    hpc.patients_by_gender DESC; -- Orders genders by count within each hospital (e.g., Male then Female if Male has more)

