CREATE OR ALTER VIEW  gold.healthcare_analy AS 

SELECT
patient_name,
Age,
Gender,
Medical_Condition,
Doctor,
Hospital,
Medication,
Test_Results,
Blood_group,
Admission_Type,
Date_of_Admission,
Duration_of_Stay
FROM silver.healthcare_cleaned

GO