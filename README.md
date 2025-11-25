# 📊 Blinkit Sales Analysis Project

<img width="1413" height="791" alt="image" src="https://github.com/user-attachments/assets/d3d6210b-599c-43d9-8b7b-93482c7e9bb1" />


## 📈 Live Dashboard
🔗 **View Full Dashboard Here:** *[https://app.powerbi.com/view?r=eyJrIjoiYjIwMTI1ZTAtZTA1Yi00ZWU1LTg4NGItZGZiYmU3ZDZkODEyIiwidCI6IjVjZTJiMzZmLTA0OTMtNGU5MC1hOWJjLThmNWFhYTc1OTQ2ZCJ9]*  


---
## 🚀 Overview
This project focuses on analyzing sales performance for **Blinkit**, using data extracted from **MS SQL Server**.  
The goal was to clean the dataset, calculate core business KPIs, and build an interactive dashboard illustrating insights about:

- Item sales  
- Outlet performance  
- Customer ratings  
- Fat content impact  
- Location-wise sales  
- Item visibility and more  

A Power BI dashboard was created to visually present these insights.

---

## 📁 Dataset & Tools Used
**Database:** `blinkitdb`  
**Table:** `blinkit_data`  
**Tools Used:**
- **MS SQL Server** — for data cleaning & analysis  
- **Power BI** — for dashboard creation  
- **Excel/CSV** — dataset source  

---

## 🧹 Data Cleaning Performed
To ensure data consistency, basic cleaning steps were completed:
- Standardized inconsistent values in **Item_Fat_Content** (e.g., `LF`, `low fat` → `Low Fat`, `reg` → `Regular`)
- Verified unique entries and corrected text formatting
- Checked row counts and data types for accuracy

---

## 📌 KPIs Calculated
The following KPIs were generated from SQL queries:

### 🔸 **Total Sales**
Overall revenue generated across all items and outlets.

### 🔸 **Average Sales**
Average sales value per item.

### 🔸 **Number of Items / Orders**
Total count of entries representing items sold.

### 🔸 **Average Rating**
Mean customer rating across all products.

---

## 📊 Analytical Insights
The analysis further explored:

### **• Sales by Fat Content**
Comparison of **Low Fat** vs **Regular** items.

### **• Sales by Item Type**
Identification of high-performing and low-performing item categories.

### **• Sales by Outlet Establishment Year**
Trend analysis of older vs newer outlets.

### **• Sales Percentage by Outlet Size**
Distribution of revenue across **Small**, **Medium**, and **High** outlet sizes.

### **• Sales by Outlet Location Type**
Tier-wise performance comparison.

### **• Metrics by Outlet Type**
Total sales, average sales, visibility, and ratings evaluated for:
- Grocery Stores  
- Supermarket Type1  
- Supermarket Type2  
- Supermarket Type3  

---

## 🏗️ Project Workflow Summary
1. **Imported dataset into SQL Server**
2. **Cleaned and standardized** key fields  
3. **Calculated KPIs** and performed data aggregation  
4. Exported data results to **Power BI**  
5. Designed a modern, interactive **Blinkit Sales Dashboard**  
6. Added filters for:  
   - Outlet Location Type  
   - Outlet Size  
   - Item Type  

---

## 📦 Files Included
- `README.md` — project documentation  
- SQL scripts for:
  - Data cleaning  
  - KPI calculations  
  - Aggregations and grouping  
- Power BI Dashboard (PBIX file)  
- Dataset (CSV/Excel)

---

