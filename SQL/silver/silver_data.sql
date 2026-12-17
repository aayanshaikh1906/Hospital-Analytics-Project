
WITH duplicate_check AS
(
    SELECT
        ROW_NUMBER() OVER (
            PARTITION BY patient_name, Age, Gender, Blood_group,
                         Medical_Condition, Date_of_Admission, Doctor,
                         Hospital, Insurance_Provider, Billing_Amount,
                         Room_Number, Admission_Type, Discharge_Date,
                         Medication, Test_Results
            ORDER BY patient_name
        ) AS rn,
        patient_name, Age, Gender, Blood_group,
        Medical_Condition, Date_of_Admission, Doctor,
        Hospital, Insurance_Provider, Billing_Amount,
        Room_Number, Admission_Type, Discharge_Date,
        Medication, Test_Results
    FROM bronze.healthcare_raw
),

temp_hospital AS
(
    SELECT *,
        TRIM(
            REPLACE(
                REPLACE(
                    REPLACE(TRIM(Hospital), ', and ', ' and '),
                    ', ', ' and '
                ),
                ',', ' and '
            )
        ) AS Hospital_Cleaned
    FROM duplicate_check
    WHERE rn = 1
),

remove_leading AS
(
    SELECT *,
        CASE
            WHEN Hospital_Cleaned LIKE 'and %'
                THEN LTRIM(SUBSTRING(
                    Hospital_Cleaned, 5, LEN(Hospital_Cleaned)
                ))
            ELSE Hospital_Cleaned
        END AS Hospital_Stage2
    FROM temp_hospital
)
INSERT INTO silver.healthcare_cleaned
(
    patient_name, Age, Gender, Blood_group,
    Medical_Condition, Date_of_Admission, Doctor,
    Hospital, Insurance_Provider, Billing_Amount,
    Room_Number, Admission_Type, Discharge_Date,
    Medication, Test_Results, Duration_of_Stay
)
SELECT
    TRIM(UPPER(patient_name)) AS patient_name,
    Age,
    Gender,
    Blood_group,
    Medical_Condition,
    TRY_CONVERT(DATE, Date_of_Admission) AS Date_of_Admission,
    
    Doctor,

    CASE
        WHEN Hospital_Stage2 LIKE '% and'
            THEN RTRIM(LEFT(
                Hospital_Stage2, LEN(Hospital_Stage2) - 4
            ))
        ELSE Hospital_Stage2
    END AS Hospital,

    Insurance_Provider,
    CASE WHEN TRY_CONVERT(DECIMAL(10,2), Billing_Amount)<0 
		THEN 0.00
	 ELSE  TRY_CONVERT(DECIMAL(10,2), Billing_Amount)
END AS Billing_Amount,
    Room_Number,
    Admission_Type,
    TRY_CONVERT(DATE, Discharge_Date) AS Discharge_Date,
    Medication,
    Test_Results,
    DATEDIFF(DAY,
        TRY_CONVERT(DATE, Date_of_Admission),
        TRY_CONVERT(DATE, Discharge_Date)) AS Duration_of_Stay

FROM remove_leading;