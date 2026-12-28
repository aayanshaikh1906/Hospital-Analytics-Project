USE Hospital
DROP TABLE IF EXISTS silver.healthcare_cleaned;
CREATE TABLE silver.healthcare_cleaned(
patient_name	VARCHAR(100),
Age				INT,
Gender			VARCHAR(30),
Blood_group			VARCHAR(30),
Medical_Condition	VARCHAR(50),
Date_of_Admission	DATE,
Doctor				VARCHAR(100),
Hospital			VARCHAR(70),
Insurance_Provider	VARCHAR(50),
Billing_Amount		DECIMAL(10,2),
Room_Number			INT,
Admission_Type		VARCHAR(30),
Discharge_Date		DATE,
Medication			VARCHAR(30),
Test_Results		VARCHAR(30),
Duration_of_Stay	INT

)