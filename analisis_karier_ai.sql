-- 1. Bandingkan jumlah data & rata-rata gaji 3 posisi utama (Full-Time)
SELECT 
    job_title,
    COUNT(*) AS jumlah_data,
    ROUND(AVG(salary_in_usd), 0) AS rata_rata_gaji_usd
FROM gaji_data
WHERE employment_type = 'FT'
  AND job_title IN ('Data Analyst', 'Data Scientist', 'Machine Learning Engineer')
GROUP BY job_title
ORDER BY rata_rata_gaji_usd DESC;

-- 2. Bandingkan gaji berdasarkan tingkat pengalaman
SELECT 
    CASE 
        WHEN experience_level = 'EN' THEN '1. Entry-level (Pemula)'
        WHEN experience_level = 'MI' THEN '2. Mid-level (Menengah)'
        WHEN experience_level = 'SE' THEN '3. Senior'
        WHEN experience_level = 'EX' THEN '4. Executive'
    END AS level_pengalaman,
    COUNT(*) AS jumlah_pekerja,
    ROUND(AVG(salary_in_usd), 0) AS rata_rata_gaji_usd
FROM gaji_data
WHERE employment_type = 'FT'
GROUP BY level_pengalaman
ORDER BY level_pengalaman ASC;

-- 3. Bandingkan sistem kerja (WFO vs Hybrid vs Full Remote)
SELECT 
    CASE 
        WHEN remote_ratio = 0 THEN 'WFO (100% Kantor)'
        WHEN remote_ratio = 50 THEN 'Hybrid'
        WHEN remote_ratio = 100 THEN 'Full Remote'
    END AS sistem_kerja,
    COUNT(*) AS jumlah_pekerja,
    ROUND(AVG(salary_in_usd), 0) AS rata_rata_gaji_usd
FROM gaji_data
WHERE employment_type = 'FT'
GROUP BY sistem_kerja
ORDER BY jumlah_pekerja DESC;

-- 4. Cek pertumbuhan jumlah data & rata-rata gaji per tahun
SELECT 
    work_year AS tahun,
    COUNT(*) AS jumlah_pekerja,
    ROUND(AVG(salary_in_usd), 0) AS rata_rata_gaji_usd
FROM gaji_data
WHERE employment_type = 'FT'
GROUP BY work_year
ORDER BY tahun ASC;