# STAT184-HW-Template
 STAT184 Github Day 1 HW Template
 
## Introduction

The purpose of this repository is to document the work 
completed for assignment 2.3. This assignment involved 
Taking two data sets and combining them. The data used in 
this project contains information about US Armed Forces as well as Rank and Data.
The primary goal was to join the data sets so that the paygrade info from the
Armed Forces Data would match up with the ranks from the rank data.

## Implementation

This assignment was completed using R and RStudio, along
with the `tidyr`, `tidyverse`, and `rvest` packages.

The Armed Forces dataset was imported using `read.csv()`.
Unnecessary rows and columns were removed, and the remaining
columns were renamed. The `pivot_longer()` function was used
to convert the data from wide to long format, separating
gender and military branch into individual columns.

The `uncount()` function was used to create an individual
dataset containing one row for each service member.

The military rank data was collected from a website using
web scraping techniques with the `rvest` package. This data
was then cleaned and reorganized to match the format of the
Armed Forces dataset.

Finally, the `left_join()` function was used to combine the
datasets by matching both pay grade and military branch.
This process produced two final datasets, one containing
grouped personnel counts and another containing individual
service members.

### Joining the Datasets

```r
final_group_rank_data <- left_join(
  x = group_forces,
  y = rank_data,
  by = join_by(pay_grade, branch)
) %>%
  select(pay_grade, gender, rank, branch, total)
```
## Results

The final result of this assignment was two combined
datasets containing information about U.S. Armed Forces
personnel and their corresponding military ranks.

The first dataset, `final_group_rank_data`, contains
personnel counts organized by pay grade, gender, rank,
and military branch. The second dataset,
`final_individual_rank_data`, contains one row for each
individual service member.

Through this assignment, I gained experience with data
cleaning, data wrangling, web scraping, and joining
datasets. These skills will be useful in future assignments
that require combining data from multiple sources.

### Final Grouped Dataset

![Final Grouped Dataset](grouped_dataset.png)

## Contact

For any questions or additional information regarding this
repository or Assignment 2.3, please contact me using
my Penn State email address.

- **jrc7090@psu.edu**
