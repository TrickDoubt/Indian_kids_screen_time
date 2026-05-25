-- Demographic & Geographic Profiling
SELECT 
    Age,
    Gender,
    Urban_or_Rural,
    -- 1. Get accurate baseline averages for screen session lengths
    ROUND(AVG(Avg_Daily_Screen_Time_hr), 2) AS Avg_Daily_Screen_Time,
    
    -- 2. Count the raw volume of entries 
    COUNT(*) AS Record_Count,
    
    -- 3. Find out what percentage of this group violates safe viewing limits
    ROUND(
        100.0 * SUM(CASE WHEN Exceeded_Recommended_Limit = TRUE THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS Pct_Exceeded_Limit
FROM 
    Indian_Kids_Screen_Time_Pivoted
GROUP BY 
    Age, 
    Gender, 
    Urban_or_Rural
ORDER BY 
    Age ASC, 
    Avg_Daily_Screen_Time DESC;
    
    
    -- Device Dynamics & Engagement Habits
    SELECT 
    Primary_Device,
    -- 1. Hardware adoption volume
    COUNT(*) AS Total_Records,
    
    -- 2. Time metrics per screen asset
    ROUND(AVG(Avg_Daily_Screen_Time_hr), 2) AS Avg_Screen_Time,
    
    -- 3. Content consumption focus profile (Educational vs. Recreational)
    ROUND(AVG(Educational_to_Recreational_Ratio), 3) AS Avg_Content_Ratio
FROM 
    Indian_Kids_Screen_Time_Pivoted
GROUP BY 
    Primary_Device
ORDER BY 
    Total_Records DESC;
    
    -- Health & Well-being Impact Analysis
    SELECT 
    -- Clean up any NULL/empty values to explicitly represent asymptomatic kids
    CASE 
        WHEN Health_Impact IS NULL OR Health_Impact = '' THEN 'No Symptoms' 
        ELSE Health_Impact 
    END AS Specific_Symptom,
    
    -- 1. Gauge the total prevalence of each condition
    COUNT(*) AS Symptom_Prevalence_Count,
    
    -- 2. Correlate average exposure time with symptom manifestation
    ROUND(AVG(Avg_Daily_Screen_Time_hr), 2) AS Avg_Daily_Screen_Time,
    
    -- 3. See if the type of content (Ratio) shifts among symptomatic groups
    ROUND(AVG(Educational_to_Recreational_Ratio), 3) AS Avg_Content_Ratio,
    
    -- 4. Track the percentage within each symptom category that breached limit values
    ROUND(
        100.0 * SUM(CASE WHEN Exceeded_Recommended_Limit = TRUE THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS Pct_Who_Exceeded_Limit
FROM 
    Indian_Kids_Screen_Time_Pivoted
GROUP BY 
    CASE 
        WHEN Health_Impact IS NULL OR Health_Impact = '' THEN 'No Symptoms' 
        ELSE Health_Impact 
    END
ORDER BY 
    Symptom_Prevalence_Count DESC;