Customer Churn & Unit Economics Analysis

Tech Stack: MySQL | Python (pandas, SQLAlchemy, scikit-learn) | MS Excel | Power BI

1. Executive Summary & Business Problem

Subscription businesses lose substantial enterprise value when high-ARPU customers churn early, yet blanket retention discounts erode gross margins. This end-to-end analytics and machine learning pipeline quantifies baseline customer unit economics, diagnoses primary churn drivers, and prioritizes retention spend by Expected Annual Revenue at Risk.

Key Headline Metrics

• Analyzed Customer Base: 7,032 active telecom records (cleaned from 7,043 raw rows)
• Baseline Unit Economics: $64.76 Monthly ARPU | 26.5% Historical Churn Rate
• Predictive Performance: 0.837 ROC-AUC (Random Forest) vs. 0.831 ROC-AUC (Logistic Regression baseline)
• Total Annual Revenue at Risk: $2,428,953.59 across all accounts
• High-Risk Pareto Concentration: 1,826 High-Risk customers (25.97% of base) generate $1,321,340.46 (54.40%) of total annual revenue exposure at an average churn probability of 78.26%.

2. ML Risk Segmentation & Financial Exposure


Risk Tier	Probability Threshold	Customer Count	% of Customer Base	Annual Revenue at Risk ($)	% of Total Exposure	Avg Churn Probability
High Risk
	> 65%	1,826	25.97%	$1,321,340.46	54.40%	78.26%
Medium Risk
	35% – 65%	1,714	24.37%	$763,092.65	31.42%	50.69%
Low Risk
	< 35%	3,492	49.66%	$344,520.48	14.18%	13.66%
Total / Portfolio
	—	7,032	100.00%	$2,428,953.59	100.00%	39.46%

2. ML Risk Segmentation & Financial ExposureExport to Sheets

3. End-to-End Pipeline Architecture

Show Code
Download diagram SVG

Technical Methodology

1. Data Engineering & SQL (MySQL): Standardized data types, filtered 11 blank TotalCharges records (tenure = 0), and computed contract-level and tenure-cohort churn aggregations.
2. Unit Economics Modeling (Python): Calculated ARPU, implied customer lifespan (1 / Churn Rate), Customer Lifetime Value (LTV), and LTV:CAC ratios across contract segments.
3. Predictive Modeling (scikit-learn):
	• Split data (80/20 stratified split) and applied StandardScaler strictly on training folds to prevent data leakage.
	• Trained class-balanced (class_weight='balanced') Logistic Regression (0.831 ROC-AUC) and Random Forest (0.837 ROC-AUC) models.
	• Computed customer-level expected exposure: Annual_Revenue_At_Risk = MonthlyCharges × 12 × Churn_Probability.
4. Decision Support (MS Excel & Power BI):
	• Built a dynamic 5% churn-reduction sensitivity model in Excel alongside a prioritized call-list sorted by Annual_Revenue_At_Risk using COUNTIF/SUMIF/AVERAGEIF summary tables.
	• Designed a 2-page 16:9 Power BI dashboard separating historical unit economics (Page 1) from predictive risk tiering (Page 2).

4. Actionable Retention Recommendations

1. Target High-Risk Fiber Optic & Month-to-Month Accounts First: Focus proactive outreach and contract-upgrade incentives on the 1,826 High-Risk accounts, capturing over 54% of total dollar exposure while touching only 26% of the customer base.
2. Early-Tenure Onboarding Intervention: Deploy automated tech-support and billing check-ins during months 1–6, where churn velocity peaks before customers reach payback.
3. ROI-Gated Discounting: Cap retention incentives using each customer's Annual_Revenue_At_Risk and gross margin rather than offering flat discounts to Low-Risk subscribers (<35% churn probability).