# load packages
library(tidyr)
library(tidyverse)
library(rvest)

#import armed forces data
raw_forces_data <- read.csv("Us_Armed_Forces.csv")

group_forces <- raw_forces_data %>%
  # remove rows that arent needed
  .[-c(1,2,12, 18, 29, 30, 31),] %>%
  #remove columns that arent needed
  .[,-c(4,7,10,13,16,17,18,19)] %>%
  rename(
    pay_grade = Active.Duty.Personnel,
    male.army = X,
    female.army = X.1,
    male.navy =  X.3,
    female.navy = X.4,
    male.marines = X.6,
    female.marines = X.7,
    male.air_force = X.9,
    female.air_force = X.10,
    male.space_force = X.12,
    female.space_force = X.13
  ) %>%
  # Convert the data from wide format to long format
  # Separate the column names into gender and branch
  pivot_longer(
    cols = !pay_grade,
    names_to = c("gender", "branch"),
    names_sep = "\\.",
    values_to = "total"
  ) %>%
  #make personnel counts into numbers(no commas)
  mutate(total = parse_number(total))

# Create a data frame with one row for each individual service member
individual_forces <- group_forces %>%
  filter(!is.na(total), branch != "total") %>%
  # Repeat each row according to the number of personnel in that group
  uncount(weights = as.integer(total)) %>%
  #keep pay grade gender and branch
  select(pay_grade, gender, branch)

# scrape website for rank names
rank_data <- read_html("https://neilhatfield.github.io/Stat184_PayGradeRanks.html") %>%
  html_elements("table") %>%
  html_table(header = FALSE, convert = FALSE) %>%
  # select the first table
  .[[1]] %>%
  #remove rows that arent needed
  slice(-(1:2)) %>%
  slice(-(25)) %>%
  rename(
    category = X1,
    pay_grade = X2
  ) %>%
  #create rank and branch columns
  pivot_longer(
    cols = X3:X8,
    names_to = "branch",
    values_to = "rank"
  ) %>%
  #replace with branch names
  mutate(
    branch = recode(
      branch,
      X3 = "army",
      X4 = "navy",
      X5 = "air_force",
      X6 = "marines",
      X7 = "space_force"
    )
  ) %>%
  #get rid of empty pay grades
  filter(
    !is.na(pay_grade),
    pay_grade != "",
    !is.na(rank),
    rank != ""
  ) %>%
  # Keep pay grade, rank, and branch columns
  select(pay_grade, rank, branch)

# Join the rank information to the grouped personnel data
final_group_rank_data <- left_join(
  x = group_forces,
  y = rank_data,
  # Match rows using both pay grade and military branch
  by = join_by(pay_grade, branch)
) %>%
  # Keep the pay grade, gender, rank, branch, and personnel count
  select(pay_grade, gender, rank, branch, total)

final_individual_rank_data <- left_join(
  x = individual_forces,
  y = rank_data,
  # Match rows using both pay grade and military branch
  by = join_by(pay_grade, branch)
) %>%
  # Keep the pay grade, gender, rank, and branch for each individual
  select(pay_grade, gender, rank, branch)
