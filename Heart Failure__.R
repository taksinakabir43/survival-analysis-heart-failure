# ==============================
# Survival Analysis: Heart Failure Dataset
# ==============================

# Install required packages (run once)
# install.packages("survival")
# install.packages("survminer")
install.packages("survival")
install.packages("survminer")
library(survival)
library(survminer)
# Load data
data=heart_failure_clinical_records_dataset
# Create survival object
survival_object=Surv(time=data$time, event=data$DEATH_EVENT)
# Kaplan–Meier survival curve by sex
fit=survfit(survival_object~data$sex,data=data)
summary(fit)
# Log-rank test
log_rank=survdiff(survival_object~data$sex, data=data)
print(log_rank)
# Plot survival curve
km_plot=ggsurvplot(fit, data=data, risk.table=TRUE,conf.int =TRUE,pval = TRUE,title="SurvivalAnalysis:Heart Failure Patients", legend.labs=c('Female','Male'),  palette = c("#E7B800", "#2E9FDF"))
# Cox proportional hazards model
cox_model=coxph(survival_object~age+high_blood_pressure+serum_creatinine,data=data)
summary(cox_model)
# Proportional hazards assumption test
test.cox=cox.zph(cox_model)
print(test.cox)
cox_plot=ggcoxzph(test.cox)
# Save Kaplan–Meier plot
ggsave(
  filename = "KM_survival_by_sex.png",
  plot = km_plot$plot,
  width = 7,
  height = 6,
  dpi = 300
)

# Save Cox PH plot
cox_plot <- ggcoxzph(test.cox)
cox_gg <- cox_plot$plot
ggsave(
  filename = "Cox_PH_assumption.png",
  plot = cox_gg,
  width = 7,
  height = 6,
  dpi = 300
)
