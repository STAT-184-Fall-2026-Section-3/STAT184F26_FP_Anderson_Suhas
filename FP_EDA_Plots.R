# Style guide: https://style.tidyverse.org/
library(ggplot2)
library(scales)

# Pull in the cleaned tuition_income table from our tidying script
source("FP_Data_Tidying.R")

# Scatter plot: check if higher-income states tend to have higher tuition
p_scatter <- ggplot(
  tuition_income,
  aes(x = median_household_income, y = avg_tuition)
) +
  # Color points by region here instead of ggplot() so geom_smooth draws one overall line
  geom_point(aes(color = region)) +
  # Use se = FALSE to hide the shaded confidence band and keep the plot clean
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  # Format both axes as dollars so the numbers are easier to read
  scale_x_continuous(labels = dollar) +
  scale_y_continuous(labels = dollar) +
  labs(
    title = "Median Household Income vs. Average Tuition (2004-2015)",
    x = "Median Household Income",
    y = "Average Tuition",
    color = "Region"
  ) +
  theme_minimal()

ggsave("insight_tuition_vs_income.png", plot = p_scatter, width = 7, height = 5)

# Average the tuition-to-income percentage for each region and year
# Use .groups = "drop" so the result isn't left grouped afterward
regional_trends <- tuition_income %>%
  group_by(year, region) %>%
  summarise(mean_pct = mean(tuition_pct_income), .groups = "drop")

# Line plot with points to see how each region's tuition burden moved over time
p_burden <- ggplot(
  regional_trends,
  aes(x = year, y = mean_pct, color = region)
) +
  geom_line() +
  geom_point() +
  labs(
    title = "Tuition as % of Median Household Income by Region",
    x = "Year",
    y = "Tuition (% of Median Income)",
    color = "Region"
  ) +
  theme_minimal()

ggsave("insight_regional_burden.png", plot = p_burden, width = 7, height = 5)

# Boxplot to compare spread, medians, and outlier states across the 4 regions
p_box <- ggplot(
  tuition_income,
  aes(x = region, y = tuition_pct_income, fill = region)
) +
  geom_boxplot() +
  labs(
    title = "Tuition Burden Distribution by Region (2004-2015)",
    x = "Region",
    y = "Tuition (% of Median Income)"
  ) +
  theme_minimal() +
  # Hide the legend since region names are already on the x-axis
  theme(legend.position = "none")

ggsave("insight_regional_boxplot.png", plot = p_box, width = 7, height = 5)
