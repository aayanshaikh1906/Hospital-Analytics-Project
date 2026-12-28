USE Hospital
BULK INSERT bronze.healthcare_raw
FROM 'D:\Aayan\Data Analyst\PROJECTS\Hospital_Patience_data\DATASET\healthcare_dataset.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK,
    CODEPAGE = '65001'
);