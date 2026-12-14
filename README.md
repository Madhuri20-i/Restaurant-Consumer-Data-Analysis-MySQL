# Restaurant & Consumer Data Analysis (MySQL)

## 📌 Project Overview
An end-to-end relational database design and SQL data analysis project examining customer demographics, cuisine preferences, restaurant attributes, and dining ratings across **5 normalized tables** in **MySQL 8.0**.

---

## 🗄️ Database Schema & Dataset
* **`consumers` (138 rows):** Customer demographics, age, occupation, city, budget tier, and transportation method.
* **`restaurants` (130 rows):** Venue location, price bracket, alcohol service, smoking rules, franchise status, and parking.
* **`consumer_preferences` (330 rows):** Preferred cuisines mapped to each consumer (`pref_id` primary key).
* **`restaurant_cuisines` (112 rows):** Cuisine categories offered by each restaurant.
* **`ratings` (1,161 rows):** Review scores on a `0–2` scale (`0 = Poor`, `1 = Okay`, `2 = Great`) across Overall, Food, and Service quality.

### Entity-Relationship Diagram
![ER Diagram](ER_Diagram.png)

---

## 🛠️ Key SQL Concepts Used (32 Queries)
* **Schema & Integrity:** Primary Keys, Foreign Keys with `ON DELETE CASCADE` / `ON UPDATE CASCADE`, and `NULL`-safe imports.
* **Filtering & Joins:** `WHERE`, `INNER JOIN`, `LEFT JOIN`, `IN`, and `NOT IN`.
* **Aggregations:** `GROUP BY`, `HAVING`, `COUNT`, `AVG`, and `DISTINCT` derived tables.
* **Advanced Analytics:** Common Table Expressions (`WITH`), Window Functions (`DENSE_RANK`, `ROW_NUMBER`, `LEAD`, `AVG() OVER`), Reusable Views (`CREATE VIEW`), and Parameterized Stored Procedures (`CREATE PROCEDURE`).

---

## 📊 Key Findings & Business Insights
* **Student-Driven Market:** **82% of active reviewers (113 of 138)** are students who consistently review 3+ restaurants, making campus-friendly pricing vital.
* **Price Sensitivity:** **91% of diners (126 users)** hold Low or Medium budgets, showing high-priced menus restrict customer volume.
* **Service Quality Bottleneck:** Average **Food Rating (`1.22 / 2.0`)** outperforms **Service Rating (`1.09 / 2.0`)**, proving slow or inconsistent service pulls down overall scores.
* **Top Mexican Performers:** Local leaders such as *La Estrella De Dimas* (`1.80`) and *Log Yin* (`1.75`) demonstrate strong customer satisfaction.
* **Untapped Demand:** **68 Mexican-food lovers** have never visited any of the top 5 Mexican restaurants—an immediate opportunity for targeted promotions.

---

## 💡 Business Recommendations
1. **Student & Budget Meal Combos:** Introduce affordable value meals tailored to students and Low/Medium budget diners.
2. **Staff & Service Training:** Improve table turnaround and hospitality to close the gap between Service (`1.09`) and Food (`1.22`) scores.
3. **Targeted Cuisine Campaigns:** Send discovery offers for top-rated Mexican restaurants to the 68 unreached Mexican-food fans.
4. **Transit-Accessible Promotions:** Focus local offers in San Luis Potosi and along public transit routes used by 74 diners in their 20s.
5. **Automated SQL Reporting:** Use the saved SQL Views and Stored Procedures for monthly tracking of restaurant ratings and spending segments.

---

## 📂 Repository Contents
* `Restaurant_Consumer_Data_Analysis.sql` — Complete database schema, data import setup, and 32 analytical SQL queries.
* `Restaurant_Consumer_Data_Analysis.pdf` — 17-slide executive presentation deck.
* `er_diagram.png` — MySQL Workbench Entity-Relationship diagram.
