# Power BI Dashboard - Step-by-Step Instructions

## 📊 Customer Churn Analysis Dashboard

This guide walks you through creating a comprehensive churn analysis dashboard in Power BI Desktop.

---

## Prerequisites

1. **Power BI Desktop** installed (free download from Microsoft)
2. **Processed data file**: `data/processed/telco_churn_cleaned.csv`

---

## Step 1: Import Data

1. Open **Power BI Desktop**
2. Click **Home** → **Get Data** → **Text/CSV**
3. Navigate to `customer-churn-analysis/data/processed/`
4. Select `telco_churn_cleaned.csv`
5. Click **Load**

### Verify Data Load
- Check the **Fields** panel on the right
- You should see all columns from the dataset

---

## Step 2: Create Measures

Click **Modeling** → **New Measure** and create these measures:

```dax
// Measure 1: Total Customers
Total Customers = COUNTROWS(telco_churn_cleaned)

// Measure 2: Churned Customers
Churned Customers = CALCULATE(
    COUNTROWS(telco_churn_cleaned),
    telco_churn_cleaned[Churn] = "Yes"
)

// Measure 3: Churn Rate
Churn Rate = DIVIDE([Churned Customers], [Total Customers], 0)

// Measure 4: Retained Customers
Retained Customers = [Total Customers] - [Churned Customers]

// Measure 5: Average Monthly Charges
Avg Monthly Charges = AVERAGE(telco_churn_cleaned[MonthlyCharges])
```

---

## Step 3: Dashboard Layout

### Recommended Layout (1920x1080)

```
┌─────────────────────────────────────────────────────────────┐
│  CUSTOMER CHURN ANALYSIS DASHBOARD                          │
├─────────────┬─────────────┬─────────────┬─────────────┬─────┤
│   Total     │   Churned   │   Churn     │   Avg       │     │
│   Customers │   Customers │   Rate      │   Charges   │     │
│   (KPI)     │   (KPI)     │   (KPI)     │   (KPI)     │     │
├─────────────┴─────────────┼─────────────┴─────────────┴─────┤
│                           │                                  │
│   Churn by Contract       │   Churn by Payment Method        │
│   (Bar Chart)             │   (Bar Chart)                    │
│                           │                                  │
├───────────────────────────┼──────────────────────────────────┤
│                           │                                  │
│   Tenure vs Churn         │   Monthly Charges Distribution   │
│   (Line Chart)            │   (Histogram)                    │
│                           │                                  │
├───────────────────────────┴──────────────────────────────────┤
│                     Filters / Slicers                        │
└──────────────────────────────────────────────────────────────┘
```

---

## Step 4: Create Visualizations

### 4.1 KPI Cards (Top Row)

**Card 1: Total Customers**
1. Click **Visualizations** → **Card**
2. Drag `Total Customers` measure to the card
3. Format: Font size 40, Bold

**Card 2: Churned Customers**
1. Add another Card
2. Drag `Churned Customers` measure
3. Format: Red color (#E74C3C)

**Card 3: Churn Rate**
1. Add another Card
2. Drag `Churn Rate` measure
3. Format as percentage (Format → Display units → None, Values → %)

**Card 4: Average Monthly Charges**
1. Add Card
2. Drag `Avg Monthly Charges` measure
3. Format as currency

---

### 4.2 Churn by Contract Type (Bar Chart)

1. Click **Clustered Bar Chart**
2. **Y-axis**: `Contract`
3. **X-axis**: `Churn Rate` (measure)
4. **Format**:
   - Data colors: Use conditional formatting (red for high churn)
   - Add data labels

---

### 4.3 Churn by Payment Method (Bar Chart)

1. Click **Clustered Bar Chart**
2. **Y-axis**: `PaymentMethod`
3. **X-axis**: `Churn Rate` (measure)
4. **Sort**: Descending by Churn Rate

---

### 4.4 Tenure Analysis (Line/Area Chart)

1. Click **Line Chart**
2. **X-axis**: `TenureGroup`
3. **Y-axis**: `Churn Rate` (measure)
4. **Sort**: 0-12, 12-24, 24-48, 48+ months order

---

### 4.5 Monthly Charges vs Churn (Scatter/Box Plot)

1. Click **Scatter Chart**
2. **X-axis**: `MonthlyCharges`
3. **Legend**: `Churn`
4. **Details**: `customerID`

---

### 4.6 Add Slicers (Filters)

Add slicers for interactive filtering:

1. **Contract Slicer**: Drag `Contract` to a Slicer visual
2. **Internet Service Slicer**: Drag `InternetService`
3. **Tenure Group Slicer**: Drag `TenureGroup`

---

## Step 5: Formatting & Theme

### Apply Professional Theme
1. Click **View** → **Themes**
2. Select a dark or modern theme
3. Or import custom JSON theme

### Color Scheme Recommendation
- **Churned**: Red (#E74C3C)
- **Retained**: Green (#2ECC71)
- **Background**: Dark Gray (#2C3E50)
- **Text**: White or Light Gray

### Add Title
1. Click **Insert** → **Text Box**
2. Add: "Customer Churn Analysis Dashboard"
3. Font: 24pt, Bold

---

## Step 6: Publish & Share

### Save Local Copy
1. Click **File** → **Save As**
2. Save as `ChurnAnalysis.pbix`

### Publish to Power BI Service (Optional)
1. Click **Home** → **Publish**
2. Sign in with Microsoft account
3. Select workspace
4. Share dashboard link

---

## Sample Dashboard Preview

Your final dashboard should display:

| Visual | Insight |
|--------|---------|
| KPI Cards | Quick overview of key metrics |
| Contract Chart | Month-to-month has highest churn (42%) |
| Payment Chart | Electronic check has highest churn (45%) |
| Tenure Chart | New customers (0-12 mo) churn most |
| Charges Chart | Higher charges correlate with higher churn |

---

## Troubleshooting

### Data Not Loading?
- Ensure CSV is UTF-8 encoded
- Check for special characters in column names

### Measures Not Working?
- Verify table name in DAX formulas
- Check for typos in column names

### Slow Performance?
- Reduce data size if needed
- Remove unnecessary columns

---

## Next Steps

1. Add drill-through pages for detailed analysis
2. Create mobile-optimized layout
3. Set up scheduled data refresh
4. Add email subscriptions for alerts

---

**Dashboard Created By:** Data Analyst Portfolio Project  
**Data Source:** IBM Telco Customer Churn Dataset
