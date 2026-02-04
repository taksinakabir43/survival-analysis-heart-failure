
# Survival Analysis of Heart Failure Patients

This repository presents a survival analysis of heart failure patients using standard methods from survival and event history analysis. The project demonstrates Kaplan–Meier estimation, log-rank testing, and Cox proportional hazards modeling using clinical data.

## Dataset
The analysis uses the **Heart Failure Clinical Records Dataset**, which contains demographic, clinical, and laboratory information of heart failure patients along with follow-up time and mortality outcome.

**Key variables used:**
- `time`: Follow-up time (days)
- `DEATH_EVENT`: Event indicator (1 = death, 0 = censored)
- `sex`: Patient sex
- `age`: Age in years
- `high_blood_pressure`: Hypertension status
- `serum_creatinine`: Serum creatinine level

## Methods

### 1. Kaplan–Meier Survival Analysis
Kaplan–Meier curves are estimated to compare survival probabilities between male and female patients. Confidence intervals and risk tables are included for interpretability.

### 2. Log-rank Test
A log-rank test is performed to formally assess differences in survival distributions by sex.

### 3. Cox Proportional Hazards Model
A multivariable Cox model is fitted to estimate the effect of age, high blood pressure, and serum creatinine on mortality risk.

### 4. Proportional Hazards Assumption
The proportional hazards assumption is evaluated using Schoenfeld residuals.

## Software
The analysis is conducted in **R** using the following packages:
- `survival`
- `survminer
