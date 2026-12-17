
CREATE OR ALTER VIEW gold.patient_analy AS

SELECT
    patient_name,
    Age,
    CASE WHEN Age<18 THEN '0-17'
	 WHEN Age BETWEEN 18 AND  30 THEN '18-30'
	 WHEN Age BETWEEN 31 AND  45 THEN '31-45'
	 WHEN Age BETWEEN 46 AND  60 THEN '45-60'
	 WHEN Age BETWEEN 61 AND  80 THEN '61-80'
	 WHEN Age BETWEEN 81 AND  100 THEN '81-100'
	 ELSE '100+'
END AS Age_group,
    Gender,
    Blood_group,
    Medical_Condition,
    Date_of_Admission,
    Discharge_Date,
    Duration_of_Stay,
    Admission_Type,
    Test_Results
FROM silver.healthcare_cleaned;
GO
