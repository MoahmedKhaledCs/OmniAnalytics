# Egyptian Used Cars: Market Intelligence

End-to-end analytics project on the Egyptian used-car market: **Python cleaning → SQL Server star schema → Power BI dashboards**.
# View it 
 https://drive.google.com/drive/folders/1q_x4ehOMblpj8tfaW9OrkRq60aM8aQQr?usp=drive_link

---
## Team Members

| # | Name |
|---|---|
| 1 | Mohamed Khaled Aly El Din |
| 2 | Ahmed Tarek |
| 3 | Mohamed Ashraf |
| 4 | Mohamed Bakr |

## Project Name

**Egyptian Used Cars: Market Intelligence**

## Project Idea

### The problem
Used-car prices in Egypt are hard to read. Listings mix brands, ages, fuel types and conditions, and the data is noisy (duplicates, inconsistent text, placeholder values). Buyers, sellers and dealers have no clear picture of what drives a price or how fast a car loses value.

### The solution
We built a complete analytics pipeline on **24,738 cleaned listings** (22 columns):

1. **Clean** the raw listings with Python (pandas).
2. **Load** them into SQL Server and **normalize** them into a star schema (dimension tables + a fact table).
3. **Visualize** the market in Power BI with a 6-page interactive dashboard.

### Questions the dashboard answers
- What is in the market? (brands, body shapes, fuel types, transmissions)
- What drives the price? (brand tier, horsepower, drivetrain, fuel type)
- How fast does a car lose value? (price vs. age and mileage)
- How do electric and hybrid cars compare with gas and diesel?
- Where are the good deals and the suspicious prices? (condition vs. price, flagged outliers)

### Pipeline

```
Raw CSV  →  Python (cleaning)  →  Clean CSV  →  SQL Server (staging + star schema)  →  Power BI (dashboard)
```

### Tech stack
| Layer | Tool |
|---|---|
| Cleaning & analysis | Python, pandas, NumPy (Google Colab) |
| Database | SQL Server, SQL Server Management Studio (T-SQL) |
| Dashboard | Power BI Desktop (Import mode) |
| UI / presentation design | Figma |

### Dataset
- Source: `[add dataset link / source here]`
- Raw rows: 25,223 | Clean rows: **24,738** | Columns: **22**
- Brands: 109 | Trims: 733

| Group | Columns |
|---|---|
| Identity | Brand, Model, Trim, Year, Color, Body_Shape |
| Specs | Engine, Engine_Capacity, Cylinder_Count, Turbo_Count, HP, Fuel_Type, Transmission, Drivetrain |
| Usage | Mileage, car_age, miles_per_year |
| Market | Price (EGP), Brand_Tier (1 = ultra-luxury ... 4 = economy) |
| Quality | Condition, Condition_Score (1-10), is_price_outlier |

---

## Work Plan

| Phase | Task | Status |
|---|---|---|
| 1 | Data understanding and profiling | ✅ Done |
| 2 | Data cleaning (Python) | ✅ Done |
| 3 | Load clean data into SQL Server (staging table) | ✅ Done |
| 4 | Normalization: dimension tables (fuel type, trim, color, body shape, transmission, condition) | ✅ Done |
| 5 | Normalization: remaining dimensions (brand/model, engine, year, drivetrain) and the fact table | ✅ Done |
| 6 | Power BI model, relationships and shared DAX measures |✅ Dones |
| 7 | Dashboard pages (6 pages, one owner per page) |✅ Done |
| 8 | Figma design and final presentation | ✅ Dones |
| 9 | Final review, merge of pages, delivery | ✅ Done |
