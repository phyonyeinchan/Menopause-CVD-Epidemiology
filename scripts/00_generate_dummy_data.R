# လိုအပ်သော library များ
library(tidyverse)

set.seed(123) # ရလဒ်တွေ ပြန်တူအောင် constant ပေးထားခြင်း

n <- 500 # လူနာ ၅၀၀ စာ dummy data

dummy_data <- tibble(
  patient_id = 1:n,
  age = rnorm(n, mean = 55, sd = 5), # ပျမ်းမျှအသက် ၅၅ နှစ်
  menopause_status = sample(c("Pre", "Peri", "Post"), n, replace = TRUE),
  estrogen_therapy = sample(c("Yes", "No"), n, replace = TRUE),
  
  # Survival Analysis အတွက် လိုအပ်ချက်များ
  follow_up_years = runif(n, 1, 10), # ၁ နှစ်မှ ၁၀ နှစ်အတွင်း စောင့်ကြည့်ခြင်း
  cvd_event = rbinom(n, 1, 0.15),    # နှလုံးရောဂါဖြစ်နိုင်ခြေ ၁၅% ခန့်ထားခြင်း
  
  # အခြားသော confounders များ
  smoking = sample(c("Never", "Former", "Current"), n, replace = TRUE),
  bmi = rnorm(n, mean = 26, sd = 4)
)

# ဖန်တီးထားသော dummy data ကို သိမ်းဆည်းရန်
write.csv(dummy_data, "data/dummy_epidemiology_data.csv", row.names = FALSE)

