library(ggplot2)
library(esquisse)
data("diamonds")
library(palmerpenguins)
data("penguins")
data("BabyNames")
esquisser(diamonds)

library(ggplot2)

#Diamonds Plot
ggplot(
  data = diamonds, #Create the plot using the diamonds data
  mapping = aes(
    x = x,
    y = price,
    colour = color #Set axes and the rest of the mapping
  )) +
 geom_point( #Create scatter plot with semi-transparent data points
   size = 0.8,
   alpha = 0.5 
 ) +
  coord_cartesian( #Axes limits
    xlim = c(3, 11),
    ylim = c(0, 20000)
  ) +
  scale_y_continuous(n.breaks = 5, labels = scales::label_dollar()) + #Set y-axis breaks and format axis labels to have dollar sign
  scale_x_continuous(n.breaks = 6) + #Set x-axis breaks
 scale_color_hue(direction = 1) + #Set color palette for color grades in plot
  labs( #Title and axis titles
    title = "Diamond Price by Length and Color Grade",
    x = "Length (mm)", 
    y = "Price (USD)",
    color = "Color Grade",
    caption = "Source: ggplot2 Diamonds Dataset"
  ) +
  theme_bw() + #Add border
  theme( #Add grid lines
    panel.grid.major = element_line(color = "gray80"),
    panel.grid.minor = element_line(color = "gray90") 
  ) +
  guides( #Change legend to be solid color instead of matching transparent points
    colour = guide_legend(
      override.aes = list(alpha = 1, size = 3)
    ) 
  )
esquisser(penguins)


library(ggplot2)

penguins_clean <- penguins[ #Removing missing values
  !is.na(penguins$species) &
    !is.na(penguins$flipper_length_mm) &
    !is.na(penguins$sex),
]

ggplot( #Creates the plot with the data
  data = penguins_clean,
  mapping = aes(
    x = species,
    y = flipper_length_mm,
    fill = sex
  )
) +
  geom_boxplot( #Creates the box plot
    position = "dodge"
  ) +
  labs( #Adds title, axis title, and legend info
    title = "Penguin Flipper Length by Species and Sex",
    x = "Penguin Species",
    y = "Flipper Length (mm)",
    fill = "Sex",
    caption = "Source: palmerpenguins Penguins Data Set"
  ) +
  theme_bw() + #Adds white background and border
  theme( #Adds gridlines
    panel.grid.major = element_line(color = "gray80"),
    panel.grid.minor = element_line(color = "gray90")
  ) +
  stat_summary( #Adds median value inside of each box
    fun = median,
    geom = "text",
    mapping = aes(label = after_stat(y)),
    position = position_dodge(width = 0.75),
    vjust = -0.5,
    size = 3.5,
    color = "black"
  )


data("BabyNames")
load("BabyNames.rda") #Load data

#Wrangling code
selected_names <- BabyNames %>%
  filter(name %in% c("Mary", "Jennifer", "Cameron","Michael")) %>% #Filters so only wanted names are included
  group_by(name, year) %>%
  summarise(
    total_count = sum(count) #Counts totals for the names, including both sexes
  )

#Visualization Code
ggplot( # Creating the plot with the wanted features
  data = selected_names,
  mapping = aes(
    x = year,
    y = total_count,
    colour = name
  )
) +
  geom_line( #Creates the line graph, increases the thickness of each line
    linewidth = 1.2
  ) +
  labs( #Creating titles, labels, legend, and caption
    title = "Popularity of Baby Names Over Time",
    x = "Year",
    y = "Total Number of Babies",
    colour = "Name",
    caption = "Source: dcData BabyNames Data Set"
  ) +
  coord_cartesian( #Axes limits
    xlim = c(1880, 2020),
    ylim = c(0, 90000)
  ) +
  scale_y_continuous(n.breaks = 10, labels = scales::label_comma()) + #Sets number of breaks in axis and puts a comma in y-axis count
  scale_x_continuous(n.breaks = 8) + #Sets number of breaks in axis
  theme_bw() + #White background and border
  theme( #Adds gridlines
    panel.grid.major = element_line(color = "gray80"),
    panel.grid.minor = element_line(color = "gray90")
  )


