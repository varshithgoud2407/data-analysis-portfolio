library(tidyverse)

# Simulate experimental data
set.seed(123)
n <- 200

data <- tibble(
  participant_id = 1:n,
  condition = rep(c("control", "treatment"), each = n/2),
  pre_test_score = rnorm(n, mean = 50, sd = 10),
  post_test_score = ifelse(condition == "treatment",
                           pre_test_score + rnorm(n, mean = 5, sd = 3),
                           pre_test_score + rnorm(n, mean = 1, sd = 3))
)

# Calculate difference scores
data <- data %>%
  mutate(change_score = post_test_score - pre_test_score)

# Hypothesis testing
t_test_result <- t.test(change_score ~ condition, data = data)
print(t_test_result)

# Visualization
library(ggplot2)

ggplot(data, aes(x = condition, y = change_score, fill = condition)) +
  geom_boxplot() +
  geom_jitter(alpha = 0.3, width = 0.2) +
  theme_minimal() +
  labs(title = "Effect of Intervention on Bias Scores",
       y = "Change Score",
       x = "Condition")
