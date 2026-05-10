library(tidyverse)

set.seed(42)
n <- 500

dummy_data <- tibble(
  patient_id = 1:n,
  age = rnorm(n, mean = 55, sd = 7),
  smoking = sample(c("Never", "Former", "Current"), n, replace = TRUE, prob = c(0.5, 0.3, 0.2)),
  bmi = rnorm(n, mean = 26, sd = 4)
) %>%
  mutate(
    # Logic 1: အသက်ကြီးရင် Post-menopause ဖြစ်နိုင်ခြေ ပိုများစေရန်
    menopause_status = case_when(
      age < 45 ~ sample(c("Pre", "Peri"), n(), replace = TRUE, prob = c(0.8, 0.2)),
      age >= 45 & age < 55 ~ sample(c("Pre", "Peri", "Post"), n(), replace = TRUE, prob = c(0.2, 0.5, 0.3)),
      TRUE ~ "Post"
    ),
    
    # Logic 2: Estrogen therapy ကို Post-menopausal အမျိုးသမီးတွေမှာ ပိုသုံးစေရန်
    estrogen_therapy = ifelse(menopause_status == "Post", 
                              sample(c("Yes", "No"), n(), replace = TRUE, prob = c(0.4, 0.6)),
                              sample(c("Yes", "No"), n(), replace = TRUE, prob = c(0.1, 0.9))),
    
    # Logic 3: CVD Event (အသက်ကြီးခြင်း၊ ဆေးလိပ်သောက်ခြင်းနှင့် BMI များခြင်းတို့အပေါ် မူတည်၍ Risk တွက်ခြင်း)
    # ဒါက Survival analysis အတွက် အခြေခံ logic ဖြစ်ပါတယ်
    risk_score = -5 + (0.05 * age) + (0.02 * bmi) + (ifelse(smoking == "Current", 0.5, 0)),
    prob_cvd = 1 / (1 + exp(-risk_score)), # Logistic function သုံးပြီး Probability ပြောင်းခြင်း
    cvd_event = rbinom(n(), 1, prob = prob_cvd),
    
    # Follow-up time (နှလုံးရောဂါဖြစ်သူများတွင် အချိန်တိုစေရန်)
    follow_up_years = ifelse(cvd_event == 1, runif(n(), 0.5, 5), runif(n(), 5, 10))
  )

# သိမ်းဆည်းခြင်း
write.csv(dummy_data, "data/dummy_epidemiology_data.csv", row.names = FALSE)
