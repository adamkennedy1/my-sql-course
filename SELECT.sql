SELECT 
    PatientId
    , AdmittedDate
    , DischargeDate
    , DATEADD(WEEK, -2, AdmittedDate) AS ReminderDate
    , DATEDIFF(Day, AdmittedDate, DischargeDate) AS LengthofStay
    , Hospital 
    , Ward
FROM PatientStay
WHERE Hospital NOT IN ('Kingston', 'PRUH') 
ORDER BY AdmittedDate DESC, DischargeDate DESC, PatientId DESC

-- SELECT DATEADD(WEEK, -2, '2024-02-28') AS Result

SELECT TOP 5
    Hospital
    , Ward
    , COUNT(*) AS NumPatients 
    , SUM(Tariff) AS TotalTariff
    , AVG(Tariff) AS AvgTariff
FROM PatientStay
GROUP BY Hospital, Ward
ORDER BY TotalTariff DESC

SELECT 
    ps.AdmittedDate
    , ps.PatientId 
FROM PatientStay ps


SELECT 
    ps.AdmittedDate
    , ps.PatientId
    , h.Hospital
    , h.HospitalType
FROM PatientStay ps 
JOIN DimHospitalBad h 
ON ps.Hospital = h.Hospital

SELECT * 
From PatientStay ps
Where ps.Ethnicity IS NULL

SELECT * COUNT


-- AND AdmittedDate BETWEEN '2024-02-26' AND '2024-02-28'   
-- AND Ward = 'Dermatology'