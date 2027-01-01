# Customer Churn & Unit Economics Analysis

An end-to-end data analytics project using **MySQL**, **Python**, **MS Excel**, and **Power BI** to measure customer lifetime value (LTV), predict churn risk, and calculate revenue at risk.

## Key Results
* **Total Customers Analyzed:** 7,032 active records
* **Baseline Metrics:** $64.76 Monthly ARPU | 26.5% Churn Rate
* **Model Accuracy (ROC-AUC):** 0.837 (Random Forest) vs. 0.831 (Logistic Regression)
* **Total Revenue at Risk:** $2,428,953.59 per year
* **Top Priority Segment:** 1,826 High-Risk customers (26% of base) account for $1,321,340.46 (54.4% of total revenue at risk).

## Risk Tier Breakdown

| Risk Tier | Customers | Annual Revenue at Risk | Avg Churn Probability |
| :--- | :---: | :---: | :---: |
| High Risk | 1,826 | $1,321,340.46 | 78.26% |
| Medium Risk | 1,714 | $763,092.65 | 50.69% |
| Low Risk | 3,492 | $344,520.48 | 13.66% |
| **Total** | **7,032** | **$2,428,953.59** | **39.46%** |

## What Each Tool Does
1. **MySQL (`sql/`):** Cleans raw data, removes blank charges, and groups customers by contract and tenure.
2. **Python (`python/`):**
   * `01_unit_economics.py`: Calculates ARPU, customer lifespan, LTV, and CAC payback.
   * `02_churn_ml_scoring.py`: Trains Logistic Regression and Random Forest models to score churn probability and annual revenue at risk.
3. **MS Excel (`excel/`):** Models a 5% churn-reduction scenario and ranks High-Risk customers for retention outreach.
4. **Power BI (`powerbi/`):** Displays a 2-page dashboard covering historical unit economics (Page 1) and ML churn risk (Page 2).

## Recommendations
* **Focus on High-Risk Accounts:** Target the 1,826 High-Risk customers first to protect over half (54.4%) of the revenue at risk.
* **Convert Month-to-Month Users:** Offer contract upgrade incentives to Fiber Optic and Month-to-Month customers, where churn is highest.
* **Support New Customers Early:** Check in with customers during their first 6 months to reduce early drop off.
