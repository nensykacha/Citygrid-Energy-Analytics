-- 1. Total and average daily energy consumption by zone
use smartcityenergy;
SELECT Zone, 
       SUM(EnergyConsumed_kWh) AS Total_Consumption, 
       AVG(EnergyConsumed_kWh) AS Average_Consumption
FROM SmartCityEnergy
GROUP BY Zone;

-- 2. Identify top 5 highest energy-consuming consumers by type
SELECT MeterID, ConsumerType, EnergyConsumed_kWh
FROM SmartCityEnergy
ORDER BY EnergyConsumed_kWh DESC
LIMIT 5;

-- 3. Monthly trend of consumption across zones
SELECT Zone, DATE_FORMAT(Date, '%Y-%m') AS Month, 
       SUM(EnergyConsumed_kWh) AS Total_Consumption
FROM SmartCityEnergy
GROUP BY Zone, Month;

-- 4. Calculate average cost per zone
SELECT Zone, 
       AVG(EnergyConsumed_kWh * TariffRate) AS Average_Cost
FROM SmartCityEnergy
GROUP BY Zone;

-- 5. List meters with highest number of faults or outages
SELECT MeterID, OutageMinutes
FROM SmartCityEnergy
ORDER BY OutageMinutes DESC
LIMIT 10;

-- 6. Determine zones with lowest energy efficiency
SELECT Zone, 
       SUM(EnergyConsumed_kWh) AS Total_Usage, 
       SUM(OutageMinutes) AS Total_Outage_Minutes
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY Total_Usage DESC, Total_Outage_Minutes DESC;

-- 7. Detect patterns of peak usage during weekdays vs weekends
SELECT 
    CASE WHEN DAYOFWEEK(Date) IN (1, 7) THEN 'Weekend' ELSE 'Weekday' END AS DayType,
    AVG(PeakUsage_kWh) AS Avg_Peak_Usage
FROM SmartCityEnergy
GROUP BY DayType;