# Style guide: https://style.tidyverse.org/
library(readxl)
library(dplyr)
library(tidyr)

# Reshape tuition so each row represents one state and academic year.
tuition <- read_excel(file.choose()) %>%
  rename(state = State) %>%
  pivot_longer(
    cols = -state,
    names_to = "academic_year",
    values_to = "avg_tuition"
  ) %>%
  mutate(
    academic_year = trimws(academic_year),
    year = as.integer(substr(academic_year, 1, 4))
  )

# Read the current-dollar income table below its headers.
income_raw <- read_excel(file.choose(),
  range = "A10:AV61",
  col_names = FALSE
)

# Keep the state column and median income columns for 2004–2015.
# Column 30 is the 2013 estimate marked (38) in the workbook.
income_wide <- income_raw[
  , c(1, 48, 46, 44, 42, 40, 38, 36, 34, 32, 30, 26, 24)
]
names(income_wide) <- c("state", as.character(2004:2015))

income <- income_wide %>%
  filter(state %in% state.name) %>%
  pivot_longer(
    cols = -state,
    names_to = "year",
    values_to = "median_household_income"
  ) %>%
  mutate(year = as.integer(year))

# Match each state's tuition to its income in the academic year's start year.
tuition_income <- tuition %>%
  inner_join(income, by = c("state", "year")) %>%
  select(state, year, academic_year, median_household_income, avg_tuition) %>%
  arrange(year, state)