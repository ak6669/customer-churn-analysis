# Customer Churn Analysis Project

A data analysis project I built to understand customer churn patterns in a telecom company. This was my first end-to-end ML project where I applied everything I learned about Python, SQL, and data visualization.

## About This Project

I picked this project because customer churn is a real business problem that companies face. The goal was to:
- Figure out why customers are leaving
- Build a model to predict who might leave next
- Come up with some practical recommendations

## Dataset

Used the IBM Telco Customer Churn dataset (publicly available). It has data on 7,043 customers including their demographics, services used, and whether they churned or not.

## What I Found

After analyzing the data, here are the main reasons customers leave:

| Factor | Churn Rate |
|--------|------------|
| Month-to-month contracts | 42.7% |
| New customers (< 1 year) | 47.4% |
| Electronic check payment | 45.3% |
| Fiber optic (surprisingly!) | 41.9% |

The overall churn rate is about 26.5% which is pretty high.

## ML Model Results

Tried two models:
- **Logistic Regression**: 79.5% accuracy, 83.8% ROC-AUC
- **Random Forest**: 79.8% accuracy, 83.7% ROC-AUC

Both performed similarly. The most important features were tenure, monthly charges, and contract type.

## Tech Stack

- Python (pandas, matplotlib, seaborn, scikit-learn)
- SQL (SQLite for queries)
- Jupyter Notebooks
- Power BI (for dashboard)

## Project Structure

```
customer-churn-analysis/
├── data/
│   ├── raw/               # Original dataset
│   └── processed/         # Cleaned data + charts
├── notebooks/
│   ├── 01_data_ingestion_cleaning.ipynb
│   ├── 02_exploratory_data_analysis.ipynb
│   └── 03_churn_modeling.ipynb
├── sql/
│   └── churn_analysis.sql
├── dashboard/
│   └── powerbi_steps.md
└── README.md
```

## How to Run

```bash
# Clone and install dependencies
git clone <repo-url>
cd customer-churn-analysis
pip install -r requirements.txt

# Run Jupyter
jupyter notebook
```

Run the notebooks in order (01 → 02 → 03).

## What I Learned

- How to clean messy data (the TotalCharges column had some weird blanks)
- Feature engineering basics like creating tenure groups
- When to use different types of charts
- How to interpret ML metrics for business context
- Writing SQL queries for data analysis

## Future Improvements

If I had more time, I would:
- Try XGBoost or other boosting models
- Add more feature engineering
- Build a simple web app to show predictions
- Do customer segmentation with clustering

---

Built as part of my Data Analytics learning journey.