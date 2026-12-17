USE Hospital
DROP TABLE IF EXISTS bronze.healthcare_raw;
CREATE TABLE bronze.healthcare_raw(
patient_name	VARCHAR(100),
Age				INT,
Gender			VARCHAR(30),
Blood_group			VARCHAR(30),
Medical_Condition	VARCHAR(50),
Date_of_Admission	VARCHAR(30),
Doctor				VARCHAR(100),
Hospital			VARCHAR(70),
Insurance_Provider	VARCHAR(50),
Billing_Amount		VARCHAR(30),
Room_Number			INT,
Admission_Type		VARCHAR(30),
Discharge_Date		VARCHAR(30),
Medication			VARCHAR(30),
Test_Results		VARCHAR(30)


)