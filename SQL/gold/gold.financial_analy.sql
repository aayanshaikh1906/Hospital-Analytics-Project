CREATE OR ALTER VIEW gold.financial_analy AS

SELECT
patient_name,
Hospital,
Insurance_Provider,
Medical_Condition,
Admission_Type,
Billing_Amount,
Date_of_Admission,
Discharge_Date,
Duration_of_Stay
FROM silver.healthcare_cleaned

GO