# 🌍 Solo Traveler Database Analytics

> A portfolio-ready ETL & Business Intelligence SQL project that models a solo traveler connection platform, demonstrates relational database design, and answers real business questions through pure SQL.

---

## 📌 Objective

This project simulates the data layer of a **Solo Traveler Connection Platform** — a service that matches independent travelers, lets them book curated trips, and collects post-trip reviews.

The SQL script performs a full **ETL & Analytics** cycle:

| Phase | What it does |
|-------|-------------|
| **Extract** | Defines and populates three normalized tables with realistic mock data |
| **Transform** | Joins, filters, and aggregates raw records into meaningful insight sets |
| **Load (Analyze)** | Delivers 5 actionable Business Intelligence queries ready for dashboarding |

---

## 🗄️ Database Schema

The schema follows **Third Normal Form (3NF)** to eliminate data redundancy.

```
travelers ─────────────┐
  traveler_id (PK)     │
  full_name            │  1 : N
  email                │
  join_date            │
                       ▼
                     trips ─────────────┐
                       trip_id (PK)     │
                       traveler_id (FK) │  1 : 0..1
                       destination      │
                       cost             │
                       trip_date        │
                       status           │
                                        ▼
                                     reviews
                                       review_id (PK)
                                       trip_id (FK)
                                       rating (1–5)
                                       review_text
```

### Table Definitions

#### `travelers`
| Column | Type | Constraint | Description |
|--------|------|------------|-------------|
| `traveler_id` | INT | PRIMARY KEY | Unique user identifier |
| `full_name` | VARCHAR(100) | NOT NULL | Full display name |
| `email` | VARCHAR(150) | NOT NULL | Contact email |
| `join_date` | DATE | NOT NULL | Account registration date |

#### `trips`
| Column | Type | Constraint | Description |
|--------|------|------------|-------------|
| `trip_id` | INT | PRIMARY KEY | Unique trip identifier |
| `traveler_id` | INT | FOREIGN KEY → travelers | The booking user |
| `destination` | VARCHAR(100) | NOT NULL | Name of the travel destination |
| `cost` | DECIMAL(10,2) | NOT NULL | Trip cost in USD |
| `trip_date` | DATE | NOT NULL | Departure date |
| `status` | VARCHAR(20) | NOT NULL | `'Completed'`, `'Booked'`, or `'Cancelled'` |

#### `reviews`
| Column | Type | Constraint | Description |
|--------|------|------------|-------------|
| `review_id` | INT | PRIMARY KEY | Unique review identifier |
| `trip_id` | INT | FOREIGN KEY → trips | The reviewed trip |
| `rating` | INT | NOT NULL | Score from 1 (worst) to 5 (best) |
| `review_text` | VARCHAR(500) | NOT NULL | Traveler's written feedback |

---

## 📊 Analytical Queries (Business Intelligence)

Five SQL queries answer critical business questions:

### 1. 🗺️ Destination Popularity
**Question:** Which destinations generate the most revenue?  
**Concepts:** `SUM()`, `COUNT()`, `AVG()`, `GROUP BY`, `ORDER BY`

### 2. ⭐ The Perfect Trips
**Question:** Which travelers left 5-star reviews and what did they say?  
**Concepts:** `INNER JOIN` (across all 3 tables), `WHERE`

### 3. 💰 High Rollers
**Question:** Which users spend more than the platform-wide average trip cost?  
**Concepts:** **Scalar Subquery**, `INNER JOIN`, `GROUP BY`, `HAVING`

### 4. 😴 Dormant Users
**Question:** Which registered users have never booked a trip (re-engagement targets)?  
**Concepts:** `LEFT JOIN`, `IS NULL` (Anti-Join pattern)

### 5. 🏆 Elite Destinations
**Question:** Which destinations earned >$2,000 from *Completed* trips only?  
**Concepts:** `INNER JOIN`, `WHERE` (status filter), `GROUP BY`, `HAVING`

---

## 🧠 Key SQL Concepts Demonstrated

| Concept | Where Used |
|---------|-----------|
| **DDL** (`CREATE TABLE`, `DROP TABLE`) | Schema setup with FK relationships |
| **DML** (`INSERT`) | 56 rows of realistic mock data |
| **Aggregation** (`SUM`, `COUNT`, `AVG`) | Revenue & popularity metrics |
| **INNER JOIN** | Linking trips ↔ travelers ↔ reviews |
| **LEFT JOIN + IS NULL** | Anti-join for dormant user detection |
| **Scalar Subquery** | Dynamic average comparison in `HAVING` |
| **HAVING** | Post-aggregation filtering (vs. `WHERE`) |
| **WHERE + BETWEEN + LIKE** | Row-level filtering |

---

## 🔧 How to Run

This script is compatible with **MySQL 8+**, **PostgreSQL 14+**, and **SQLite 3.35+**.

```bash
# MySQL
mysql -u root -p your_database < solo_traveler_analytics.sql

# PostgreSQL
psql -U postgres -d your_database -f solo_traveler_analytics.sql

# SQLite
sqlite3 solo_traveler.db < solo_traveler_analytics.sql
```

Or paste the contents directly into any SQL IDE (DBeaver, TablePlus, pgAdmin, MySQL Workbench).

---

## 📁 Project Structure

```
solo-traveler-analytics/
├── solo_traveler_analytics.sql   # Complete ETL + BI script
└── README.md                     # This file
```

---

## 👤 Author

Crafted as a portfolio demonstration of relational database design and SQL analytics skills.  
All data is synthetic and fictional.
