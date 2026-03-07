library(ggplot2)

# --- 1. Scatter Plot (mtcars) ---
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  labs(title = "Car Weight vs. MPG", x = "Weight (1000 lbs)", y = "Miles per Gallon", color = "Cylinders") +
  theme_minimal()

# --- 2. Bar Chart (diamonds) ---
ggplot(diamonds, aes(x = cut, fill = cut)) +
  geom_bar() +
  labs(title = "Diamond Count by Cut", x = "Cut", y = "Count") +
  theme_classic() +
  theme(legend.position = "none")

# --- 3. Histogram (faithful) ---
ggplot(faithful, aes(x = eruptions)) +
  geom_histogram(binwidth = 0.25, fill = "steelblue", color = "white") +
  labs(title = "Old Faithful Eruption Durations", x = "Duration (minutes)", y = "Count") +
  theme_minimal()

# --- 4. Box Plot (iris) ---
ggplot(iris, aes(x = Species, y = Sepal.Length, fill = Species)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "Sepal Length by Species", x = "Species", y = "Sepal Length (cm)") +
  theme_bw() +
  theme(legend.position = "none")

# --- 5. Line Chart (economics) ---
ggplot(economics, aes(x = date, y = unemploy)) +
  geom_line(color = "darkred", linewidth = 0.8) +
  labs(title = "US Unemployment Over Time", x = "Date", y = "Unemployed (thousands)") +
  theme_minimal()

# --- 6. Faceted Scatter Plot (mpg) ---
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point(alpha = 0.7) +
  facet_wrap(~ class) +
  labs(title = "Engine Displacement vs. Highway MPG by Vehicle Class",
       x = "Displacement (L)", y = "Highway MPG", color = "Drive") +
  theme_light()
