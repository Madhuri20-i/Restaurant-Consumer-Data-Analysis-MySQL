CREATE DATABASE IF NOT EXISTS restaurant_consumer_db;
USE restaurant_consumer_db;

CREATE TABLE consumers (
    Consumer_ID VARCHAR(10) PRIMARY KEY,
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    Latitude DECIMAL(10,7),
    Longitude DECIMAL(10,7),
    Smoker VARCHAR(10),
    Drink_Level VARCHAR(50),
    Transportation_Method VARCHAR(50),
    Marital_Status VARCHAR(20),
    Children VARCHAR(20),
    Age INT,
    Occupation VARCHAR(50),
    Budget VARCHAR(10)
);


CREATE TABLE restaurants (
    Restaurant_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    Zip_Code VARCHAR(10),
    Latitude DECIMAL(10,8),
    Longitude DECIMAL(11,8),
    Alcohol_Service VARCHAR(50),
    Smoking_Allowed VARCHAR(50),
    Price VARCHAR(10),
    Franchise VARCHAR(5),
    Area VARCHAR(10),
    Parking VARCHAR(50)
);


CREATE TABLE consumer_preferences (
    pref_id INT AUTO_INCREMENT PRIMARY KEY,
    Consumer_ID VARCHAR(10),
    Preferred_Cuisine VARCHAR(255),
    FOREIGN KEY (Consumer_ID) REFERENCES consumers(Consumer_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE restaurant_cuisines (
    Restaurant_ID INT,
    Cuisine VARCHAR(255),
    PRIMARY KEY (Restaurant_ID, Cuisine),
    FOREIGN KEY (Restaurant_ID) REFERENCES restaurants(Restaurant_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);



CREATE TABLE ratings (
    Consumer_ID VARCHAR(10),
    Restaurant_ID INT,
    Overall_Rating INT,
    Food_Rating INT,
    Service_Rating INT,
    PRIMARY KEY (Consumer_ID, Restaurant_ID),
    FOREIGN KEY (Consumer_ID) REFERENCES consumers(Consumer_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Restaurant_ID) REFERENCES restaurants(Restaurant_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);


SELECT COUNT(*) FROM consumers;

SELECT 'consumers' AS table_name, COUNT(*) AS total_rows FROM consumers
UNION ALL
SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL
SELECT 'consumer_preferences', COUNT(*) FROM consumer_preferences
UNION ALL
SELECT 'restaurant_cuisines', COUNT(*) FROM restaurant_cuisines
UNION ALL
SELECT 'ratings', COUNT(*) FROM ratings;

SELECT * FROM consumer_preferences LIMIT 10;


SHOW WARNINGS;

SELECT Consumer_ID
FROM consumer_preferences;

SELECT Consumer_ID
FROM consumers
LIMIT 10;

DESCRIBE consumer_preferences;

INSERT INTO consumer_preferences (Consumer_ID, Preferred_Cuisine)
VALUES ('U1001', 'American');

SELECT * FROM consumer_preferences;

SELECT COUNT(*) FROM consumer_preferences;





SELECT * FROM consumers
WHERE City = 'Cuernavaca';

SELECT Consumer_ID,Age,Occupation FROM consumers
WHERE Occupation = 'Student' AND Smoker = 'yes';

SELECT Name,City,Alcohol_Service,Price FROM restaurants
WHERE Alcohol_Service = 'Wine & Beer' AND Price = 'Medium';


SELECT 
    Name,
    City
FROM restaurants
WHERE Franchise = 'Yes';


SELECT 
    Consumer_ID,
    Restaurant_ID,
    Overall_Rating
FROM ratings
WHERE Overall_Rating = 2;


SELECT DISTINCT 
    r.Name,
    r.City
FROM restaurants r
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE rt.Overall_Rating = 2;


SELECT DISTINCT 
    c.Consumer_ID,
    c.Age
FROM consumers c
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
WHERE r.City = 'San Luis Potosi';


SELECT DISTINCT 
    r.Name
FROM restaurants r
JOIN restaurant_cuisines rc ON r.Restaurant_ID = rc.Restaurant_ID
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
  AND rt.Consumer_ID = 'U1001';
  
SELECT DISTINCT 
    c.*
FROM consumers c
JOIN consumer_preferences cp ON c.Consumer_ID = cp.Consumer_ID
WHERE cp.Preferred_Cuisine = 'American'
  AND c.Budget = 'Medium';  
  
  
SELECT DISTINCT 
    r.Name,
    r.City
FROM restaurants r
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE rt.Food_Rating < (
    SELECT AVG(Food_Rating) 
    FROM ratings
);  


SELECT DISTINCT 
    c.Consumer_ID,
    c.Age,
    c.Occupation
FROM consumers c
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
WHERE c.Consumer_ID NOT IN (
    SELECT DISTINCT rt2.Consumer_ID
    FROM ratings rt2
    JOIN restaurant_cuisines rc ON rt2.Restaurant_ID = rc.Restaurant_ID
    WHERE rc.Cuisine = 'Italian'
);


SELECT DISTINCT 
    r.Name
FROM restaurants r
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
JOIN consumers c ON rt.Consumer_ID = c.Consumer_ID
WHERE c.Age > 30;


SELECT DISTINCT 
    c.Consumer_ID,
    c.Occupation
FROM consumers c
JOIN consumer_preferences cp ON c.Consumer_ID = cp.Consumer_ID
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
WHERE cp.Preferred_Cuisine = 'Mexican'
  AND rt.Overall_Rating = 0;
  
  
SELECT DISTINCT 
    r.Name,
    r.City
FROM restaurants r
JOIN restaurant_cuisines rc ON r.Restaurant_ID = rc.Restaurant_ID
WHERE rc.Cuisine = 'Pizzeria'
  AND r.City IN (
      SELECT DISTINCT City 
      FROM consumers 
      WHERE Occupation = 'Student' 
        AND City IS NOT NULL
  );
  
  
  
SELECT DISTINCT 
    c.Consumer_ID,
    c.Age
FROM consumers c
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
WHERE c.Drink_Level = 'Social Drinker'
  AND r.Parking = 'No';
  
  
SELECT 
    rt.Consumer_ID, 
    COUNT(rt.Restaurant_ID) AS restaurant_count
FROM ratings rt
JOIN consumers c ON c.Consumer_ID = rt.Consumer_ID
WHERE c.Occupation = 'Student'
GROUP BY rt.Consumer_ID
HAVING COUNT(rt.Restaurant_ID) > 2;


SELECT 
    Consumer_ID,
    Age,
    (Age DIV 10) AS Engagement_Score
FROM consumers
WHERE (Age DIV 10) = 2
  AND Transportation_Method = 'Public';
  
  
SELECT 
    r.Name,
    r.City,
    AVG(rt.Overall_Rating) AS avg_overall_rating
FROM restaurants r
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE r.City = 'Cuernavaca'
GROUP BY r.Restaurant_ID, r.Name, r.City
HAVING AVG(rt.Overall_Rating) > 1.0;  


SELECT DISTINCT 
    c.Consumer_ID,
    c.Age
FROM consumers c
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
WHERE c.Marital_Status = 'Married'
  AND rt.Overall_Rating = 2
  AND rt.Food_Rating = rt.Service_Rating;
  
  
SELECT DISTINCT 
    c.Consumer_ID,
    c.Age,
    r.Name AS Restaurant_Name
FROM consumers c
JOIN ratings rt ON c.Consumer_ID = rt.Consumer_ID
JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
WHERE c.Occupation = 'Employed'
  AND c.Consumer_ID IN (
      SELECT DISTINCT rt2.Consumer_ID
      FROM ratings rt2
      JOIN restaurants r2 ON rt2.Restaurant_ID = r2.Restaurant_ID
      WHERE r2.City = 'Ciudad Victoria'
        AND rt2.Food_Rating = 0
  );
  
  
  
WITH SLP_Consumers AS (
    SELECT Consumer_ID, Age
    FROM consumers
    WHERE City = 'San Luis Potosi'
)
SELECT 
    sc.Consumer_ID,
    sc.Age,
    r.Name AS Restaurant_Name
FROM SLP_Consumers sc
JOIN ratings rt ON sc.Consumer_ID = rt.Consumer_ID
JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
JOIN restaurant_cuisines rc ON r.Restaurant_ID = rc.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
  AND rt.Overall_Rating = 2;
  
  
SELECT 
    c.Occupation,
    ROUND(AVG(c.Age), 2) AS avg_age
FROM consumers c
JOIN (
    SELECT DISTINCT Consumer_ID 
    FROM ratings
) rated_consumers ON c.Consumer_ID = rated_consumers.Consumer_ID
GROUP BY c.Occupation;


WITH Cuernavaca_Ratings AS (
    SELECT 
        rt.Restaurant_ID,
        rt.Consumer_ID,
        rt.Overall_Rating
    FROM ratings rt
    JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
    WHERE r.City = 'Cuernavaca'
)
SELECT 
    Restaurant_ID,
    Consumer_ID,
    Overall_Rating,
    DENSE_RANK() OVER (
        PARTITION BY Restaurant_ID 
        ORDER BY Overall_Rating DESC
    ) AS RatingRank
FROM Cuernavaca_Ratings;


SELECT 
    Consumer_ID,
    Restaurant_ID,
    Overall_Rating,
    ROUND(AVG(Overall_Rating) OVER (PARTITION BY Consumer_ID), 2) AS avg_consumer_rating
FROM ratings;


WITH LowBudgetStudents AS (
    SELECT Consumer_ID
    FROM consumers
    WHERE Occupation = 'Student'
      AND Budget = 'Low'
),
RankedPreferences AS (
    SELECT 
        lbs.Consumer_ID,
        cp.Preferred_Cuisine,
        ROW_NUMBER() OVER (
            PARTITION BY lbs.Consumer_ID 
            ORDER BY lbs.Consumer_ID, cp.Preferred_Cuisine
        ) AS rn
    FROM LowBudgetStudents lbs
    JOIN consumer_preferences cp ON lbs.Consumer_ID = cp.Consumer_ID
)
SELECT 
    Consumer_ID,
    Preferred_Cuisine
FROM RankedPreferences
WHERE rn <= 3;


SELECT 
    Restaurant_ID,
    Overall_Rating,
    LEAD(Overall_Rating) OVER (ORDER BY Restaurant_ID) AS Next_Overall_Rating
FROM (
    SELECT Restaurant_ID, Overall_Rating
    FROM ratings
    WHERE Consumer_ID = 'U1008'
) u1008_ratings;


CREATE OR REPLACE VIEW HighlyRatedMexicanRestaurants AS
SELECT 
    r.Restaurant_ID,
    r.Name,
    r.City
FROM restaurants r
JOIN restaurant_cuisines rc ON r.Restaurant_ID = rc.Restaurant_ID
JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
GROUP BY r.Restaurant_ID, r.Name, r.City
HAVING AVG(rt.Overall_Rating) > 1.5;

SELECT * FROM HighlyRatedMexicanRestaurants;



WITH MexicanLovers AS (
    SELECT DISTINCT Consumer_ID
    FROM consumer_preferences
    WHERE Preferred_Cuisine = 'Mexican'
)
SELECT ml.Consumer_ID
FROM MexicanLovers ml
WHERE ml.Consumer_ID NOT IN (
    SELECT DISTINCT rt.Consumer_ID
    FROM ratings rt
    JOIN HighlyRatedMexicanRestaurants hrm ON rt.Restaurant_ID = hrm.Restaurant_ID
);




DELIMITER //

CREATE PROCEDURE GetRestaurantRatingsAboveThreshold(
    IN p_Restaurant_ID INT,
    IN p_Min_Overall_Rating INT
)
BEGIN
    SELECT 
        Consumer_ID,
        Overall_Rating,
        Food_Rating,
        Service_Rating
    FROM ratings
    WHERE Restaurant_ID = p_Restaurant_ID
      AND Overall_Rating >= p_Min_Overall_Rating;
END //

DELIMITER ;

CALL GetRestaurantRatingsAboveThreshold(135085, 2);



WITH CuisineRestaurantAvg AS (
    SELECT 
        rc.Cuisine,
        r.Name AS Restaurant_Name,
        r.City,
        ROUND(AVG(rt.Overall_Rating), 2) AS Overall_Rating,
        DENSE_RANK() OVER (
            PARTITION BY rc.Cuisine 
            ORDER BY AVG(rt.Overall_Rating) DESC
        ) AS rnk
    FROM restaurant_cuisines rc
    JOIN restaurants r ON rc.Restaurant_ID = r.Restaurant_ID
    JOIN ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
    GROUP BY rc.Cuisine, r.Restaurant_ID, r.Name, r.City
)
SELECT 
    Cuisine,
    Restaurant_Name,
    City,
    Overall_Rating
FROM CuisineRestaurantAvg
WHERE rnk <= 2
ORDER BY Cuisine ASC, Overall_Rating DESC;




CREATE OR REPLACE VIEW ConsumerAverageRatings AS
SELECT 
    Consumer_ID,
    ROUND(AVG(Overall_Rating), 2) AS avg_overall_rating
FROM ratings
GROUP BY Consumer_ID;

WITH Top5Consumers AS (
    SELECT 
        Consumer_ID,
        avg_overall_rating
    FROM ConsumerAverageRatings
    ORDER BY avg_overall_rating DESC, Consumer_ID ASC
    LIMIT 5
)
SELECT 
    t5.Consumer_ID,
    t5.avg_overall_rating,
    COUNT(DISTINCT rc.Restaurant_ID) AS mexican_restaurants_rated
FROM Top5Consumers t5
LEFT JOIN ratings rt ON t5.Consumer_ID = rt.Consumer_ID
LEFT JOIN restaurant_cuisines rc 
       ON rt.Restaurant_ID = rc.Restaurant_ID 
      AND rc.Cuisine = 'Mexican'
GROUP BY t5.Consumer_ID, t5.avg_overall_rating
ORDER BY t5.avg_overall_rating DESC, t5.Consumer_ID ASC;



DELIMITER //

CREATE PROCEDURE GetConsumerSegmentAndRestaurantPerformance(
    IN p_Consumer_ID VARCHAR(10)
)
BEGIN
    SELECT 
        Consumer_ID,
        Budget,
        CASE 
            WHEN Budget = 'Low' THEN 'Budget Conscious'
            WHEN Budget = 'Medium' THEN 'Moderate Spender'
            WHEN Budget = 'High' THEN 'Premium Spender'
            ELSE 'Unknown Budget'
        END AS Spending_Segment
    FROM consumers
    WHERE Consumer_ID = p_Consumer_ID;

    -- Result Set 2: Rated Restaurants Performance & Ranking
    WITH RestaurantAllAvg AS (
        SELECT 
            Restaurant_ID,
            AVG(Overall_Rating) AS overall_avg_rating
        FROM ratings
        GROUP BY Restaurant_ID
    )
    SELECT 
        r.Name AS Restaurant_Name,
        rt.Overall_Rating AS Consumer_Overall_Rating,
        ROUND(ra.overall_avg_rating, 2) AS Restaurant_Avg_Rating,
        CASE 
            WHEN rt.Overall_Rating > ra.overall_avg_rating THEN 'Above Average'
            WHEN rt.Overall_Rating = ra.overall_avg_rating THEN 'At Average'
            ELSE 'Below Average'
        END AS Performance_Flag,
        DENSE_RANK() OVER (
            ORDER BY rt.Overall_Rating DESC
        ) AS Consumer_Restaurant_Rank
    FROM ratings rt
    JOIN restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
    JOIN RestaurantAllAvg ra ON rt.Restaurant_ID = ra.Restaurant_ID
    WHERE rt.Consumer_ID = p_Consumer_ID
    ORDER BY Consumer_Restaurant_Rank ASC, r.Name ASC;
END //

DELIMITER ;


CALL GetConsumerSegmentAndRestaurantPerformance('U1001');