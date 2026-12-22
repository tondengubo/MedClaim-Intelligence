# MedClaim Intelligence

## Healthcare Claims Forensic Analytics and Risk Modelling

An end-to-end forensic analytics project designed to identify potential healthcare claims irregularities, quantify financial exposure and prioritise healthcare providers for investigation.

## 1. Business Problem

Healthcare financing organisations face financial exposure arising from duplicate claims, excessive billing, eligibility irregularities and abnormal provider billing patterns.

This project demonstrates a data-driven approach to identifying these risks and supporting forensic investigation decisions.

## 2. Project Objectives

- Identify potentially irregular healthcare claims.
- Quantify financial exposure associated with flagged claims.
- Develop a composite provider risk scoring model.
- Compare rule-based and machine learning detection methods.
- Develop management dashboards and investigation workpapers.

## 3. Dataset

The project uses synthetic healthcare claims data covering January to November 2026.

| Dataset | Records |
|---|---:|
| Healthcare Claims | 20,000 |
| Members | 5,000 |
| Healthcare Providers | 150 |
| Medical Tariffs | 20 |
| Medical Plans | 5 |
| Injected Anomalies | 600 |

## 4. Technology Stack

- Python
- Pandas and NumPy
- SQL and SQLite
- Scikit-learn
- Jupyter Notebook
- Microsoft Power BI
- Microsoft Excel

## 5. Analytical Methodology

### Data Extraction and Reconciliation

SQL was used to integrate claims, member, provider, tariff and medical plan datasets.

### Data Cleaning and Feature Engineering

Data types, missing values, billing ratios, tariff variances and eligibility indicators were prepared for forensic analysis.

### Rule-Based Detection

Five forensic detection rules were implemented:

- Duplicate claims
- Excessive billing
- Post-termination claims
- Abnormal provider billing
- Unusual treatment frequency

### Machine Learning

Isolation Forest was implemented as an unsupervised anomaly detection technique and evaluated against injected synthetic anomalies.

### Provider Risk Modelling

A composite provider risk score was developed using:

- Rule-based anomaly rate: 50%
- Financial exposure rate: 40%
- Machine learning anomaly rate: 10%

Providers were classified into Low, Medium and High risk categories using relative percentile thresholds.

## 6. Key Findings

| Metric | Result |
|---|---:|
| Total Claims Analysed | 20,000 |
| Flagged Claims | 1,505 |
| Anomaly Rate | 7.53% |
| Total Paid | $1,046,344.04 |
| Flagged Payments | $102,245.18 |
| Financial Exposure Rate | 9.77% |
| High-Risk Providers | 15 |
| Priority Cases Selected | 4 |

Abnormal provider billing was the most frequently triggered detection rule.

## 7. Model Performance

| Detection Method | Precision | Recall | F1 Score |
|---|---:|---:|---:|
| Rule-Based | 33.95% | 85.17% | 48.55% |
| Isolation Forest | 19.00% | 19.00% | 19.00% |
| Hybrid | 26.42% | 85.33% | 40.35% |

Rule-based detection is recommended as the primary screening approach for this simulated portfolio because it achieves the highest F1 score while generating fewer alerts than the hybrid approach.

## 8. Power BI Dashboards

### Executive Forensic Overview

![Executive Overview](images/executive_overview.png)

### Provider Risk and Investigation

![Provider Risk](images/provider_risk.png)

### Model Performance and Validation

![Model Performance](images/model_performance.png)

## 9. Excel Forensic Workpapers

The operational investigation workbook contains:

- Executive Summary
- Claims Exceptions Register
- Provider Risk Register
- Investigation Tracker

![Excel Executive Summary](images/excel_summary.png)

## 10. Management Report

The forensic management report summarises analytical findings, financial exposure, provider investigation priorities and recommended preventive controls.

[View Management Report](reports/MedClaim_Forensic_Management_Report.pdf)

## 11. Recommendations

- Prioritise high-risk providers for evidence-based investigation.
- Strengthen claims eligibility and tariff validation controls.
- Improve duplicate claims screening.
- Use rule-based detection as the primary screening method.
- Validate model performance on independently reviewed real-world claims before deployment.

## 12. Reproducibility

Install the Python dependencies using:

    pip install -r requirements.txt

Run the four notebooks in numerical order, using the supplied synthetic datasets.

Power BI Desktop and Microsoft Excel are required to explore the original dashboard and investigation workbook.

## 13. Limitations

This project uses synthetic data for educational and portfolio demonstration purposes.

Flagged claims represent potential irregularities, not confirmed fraud. Flagged payments do not represent confirmed financial losses.

Model performance was evaluated in-sample using injected anomaly labels. The Isolation Forest contamination parameter was informed by the synthetic anomaly prevalence. The model requires independent real-world validation before operational deployment.

## Author

Tonderai Ishmael Ngubo

Actuarial Science | Financial Analytics | Risk Modelling | Data Science