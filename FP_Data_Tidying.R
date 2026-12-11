# Style guide: https://style.tidyverse.org/
library(readxl)
library(dplyr)
library(tidyr)

# Load the tuition dataset (make sure the working directory is the project folder)
tuition <- read_excel("us_avg_tuition.xlsx") %>%
  rename(state = State) %>%
  # Years are currently column names, so pivot them into one column
  pivot_longer(
    cols = -state,
    names_to = "academic_year",
    values_to = "avg_tuition"
  ) %>%
  mutate(
    # Trim any leading/trailing spaces just in case
    academic_year = trimws(academic_year),
    # Take the first 4 digits (start year) so it matches the Census year column
    year = as.integer(substr(academic_year, 1, 4))
  )

# Skip rows 1-9 in the Census sheet since those are titles/footnotes
# Using col_names = FALSE so R doesn't treat row 10 ("United States") as headers
income_raw <- read_excel(
  "h08.xlsx",
  range = "A10:AV61",
  col_names = FALSE
)

# Grab col 1 (state) and only the median income columns for 2004-2015 (skip SE cols)
# Note: 2013 has two columns because of the survey redesign, so pick col 30 (marked 38)
income_wide <- income_raw[
  , c(1, 48, 46, 44, 42, 40, 38, 36, 34, 32, 30, 26, 24)
]
# Rename columns manually since we read with col_names = FALSE
names(income_wide) <- c("state", as.character(2004:2015))

# Filter to state.name to drop "United States" and "District of Columbia"
income <- income_wide %>%
  filter(state %in% state.name) %>%
  pivot_longer(
    cols = -state,
    names_to = "year",
    values_to = "median_household_income"
  ) %>%
  # Convert year from character to integer so the join with tuition works
  mutate(year = as.integer(year))

# Import the CSV extracted from the Census Survey Explorer geography page.
state_regions <- readr::read_csv(
  "state_regions.csv",
  col_types = readr::cols(
    state = readr::col_character(),
    region = readr::col_character()
  )
)

stopifnot(
  identical(names(state_regions), c("state", "region")),
  nrow(state_regions) == 50,
  !anyDuplicated(state_regions$state),
  !anyNA(state_regions),
  setequal(state_regions$state, state.name),
  setequal(state_regions$region, c("Northeast", "Midwest", "South", "West"))
)

# Inner join keeps only the overlapping 2004-2015 years (600 rows total)
# Then left join to attach each state's region
tuition_income <- tuition %>%
  inner_join(income, by = c("state", "year")) %>%
  left_join(state_regions, by = "state") %>%
  mutate(
    # Calculate tuition as a percentage of median household income (rounded to 2 decimals)
    tuition_pct_income = round((avg_tuition / median_household_income) * 100, 2)
  ) %>%
  # Put columns in a clean order and sort by year then state
  select(
    state,
    region,
    year,
    academic_year,
    median_household_income,
    avg_tuition,
    tuition_pct_income
  ) %>%
  arrange(year, state)

stopifnot(
  nrow(tuition_income) == 600,
  !anyDuplicated(tuition_income[c("state", "year")]),
  !anyNA(tuition_income$region)
)
