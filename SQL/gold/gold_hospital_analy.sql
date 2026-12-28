CREATE OR ALTER VIEW gold.hospital_analy
AS

SELECT
patient_name,
Hospital,
Date_of_Admission,
Discharge_Date,
Duration_of_Stay,
Room_Number,
Admission_Type,
Medical_Condition,
Billing_Amount,
Insurance_Provider
FROM silver.healthcare_cleaned;

GO

