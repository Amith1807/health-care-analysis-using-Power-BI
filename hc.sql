DROP TABLE IF EXISTS hc_detail;

CREATE TABLE hc_detail (
Patient_Name VARCHAR (28),
Age INT,
Gender VARCHAR (6),	
Blood_Type VARCHAR (3),	
Medical_Condition VARCHAR (12),
Date_of_Admission DATE,	
Doctor VARCHAR (28),	
Hospital VARCHAR (35),	
Insurance_Provider VARCHAR (16),	
Billing_Amount DECIMAL (10,2),
Room_Number INT,	
Admission_Type VARCHAR (9),	
Discharge_Date DATE,	
Medication VARCHAR (11),	
Test_Results VARCHAR (12)
);


COPY hc_detail
FROM 'C:\cleaned_healthcare_dataset.csv'
DELIMITER ',' 
CSV HEADER;

