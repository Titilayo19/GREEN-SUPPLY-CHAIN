-- Top sustainable products
WITH RankedProducts AS (
    SELECT Product_Type, Sustainability_Score,
           RANK() OVER (ORDER BY Sustainability_Score DESC) AS RankScore
    FROM green_supply_chain_dataset
)
SELECT Product_Type, Sustainability_Score
FROM RankedProducts
ORDER BY RankScore;

--- Average carbon footprint per product type
WITH CarbonStats AS (
    SELECT Product_Type, AVG(Carbon_Footprint_kg_CO2) AS AvgCarbonFootprint
    FROM green_supply_chain_dataset
    GROUP BY Product_Type
)
SELECT * FROM CarbonStats
ORDER BY AvgCarbonFootprint ASC;

---High emissions but not recyclable
WITH HighEmission AS (
    SELECT Product_Type, Carbon_Footprint_kg_CO2, Recyclability_Score_0_1
    FROM green_supply_chain_dataset
    WHERE Carbon_Footprint_kg_CO2 > 500 AND Recyclability_Score_0_1 = 0
)
SELECT * FROM HighEmission;

---Energy vs CO₂ emissions correlation
WITH EnergyEmissions AS (
    SELECT Product_Type, Energy_Consumption_kWh, CO2_Emissions_kg
    FROM green_supply_chain_dataset
)
SELECT * FROM EnergyEmissions
ORDER BY Energy_Consumption_kWh DESC;

---Top renewable energy product
WITH RenewableLeaders AS (
    SELECT Product_Type, Renewable_Energy
    FROM green_supply_chain_dataset
)
SELECT Product_Type, Renewable_Energy
FROM RenewableLeaders
ORDER BY Renewable_Energy DESC;

---Waste efficiency ratio
WITH WasteEfficiency AS (
    SELECT Product_Type,
           (Waste_Generated_kg / Raw_Material_Usage_kg) AS WasteRatio
    FROM green_supply_chain_dataset
)
SELECT * FROM WasteEfficiency
ORDER BY WasteRatio ASC;

---Cost vs sustainability trade-off
WITH CostSustainability AS (
    SELECT Product_Type, Cost, Sustainability_Score
    FROM green_supply_chain_dataset
)
SELECT * FROM CostSustainability
ORDER BY Sustainability_Score DESC, Cost ASC;

---Delivery time by recyclability
WITH DeliveryStats AS (
    SELECT Recyclability_Score_0_1, AVG(Delivery_Time_days) AS AvgDeliveryTime
    FROM green_supply_chain_dataset
    GROUP BY Recyclability_Score_0_1
)
SELECT * FROM DeliveryStats;

---Transport distance impact
WITH TransportImpact AS (
    SELECT Product_Type, Transport_Distance_km, Carbon_Footprint_kg_CO2
    FROM green_supply_chain_dataset
)
SELECT * FROM TransportImpact
ORDER BY Transport_Distance_km DESC;

---Green leaders (recyclable + high score)
WITH GreenLeaders AS (
    SELECT Product_Type, Sustainability_Score, Recyclability_Score_0_1
    FROM green_supply_chain_dataset
    WHERE Recyclability_Score_0_1 = 1 AND Sustainability_Score > 80
)
SELECT * FROM GreenLeaders
ORDER BY Sustainability_Score DESC;






