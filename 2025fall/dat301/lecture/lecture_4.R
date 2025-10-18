# DAT301 — Lecture 4: Lists (continued) • Data Frames ----
# Focus: lists (nested ops); data.frames (inspect, subset,
# ordering, factors, missing values, duplicates, dates, I/O basics,
# quick summaries & a simple plot with iris).

# 0) Quick recap ----
# Lists = heterogeneous containers; Data frames = lists of equal-length vectors.
# Use [[ ]] or $ for element access; [ ] returns a sublist (lists) or a slice/data.frame (data.frames).

# 1) Lists — advanced patterns ----

# 1.1 Nested modifications ----
student <- list(
  id = 101L,
  name = "Alice",
  scores = list(
    math    = c(90, 85, 88),
    english = c(95, 92),
    cs      = c(100, 98, 99)
  ),
  passed = TRUE
)
str(student)
student$scores$math <- c(student$scores$math, 91)
student$scores$math

# 2) Data Frames ----
# Data frames are tabular objects (columns may differ in type).
# Each column is a vector; all columns must have the same length.

# 2.1 Create & inspect ----
df <- data.frame(
  id     = 1:6,
  name   = c("Alice", "Bob", "Charlie", "Diana", "Evan", "Frank"),
  group  = rep(c("A", "B"), each = 3),
  score1 = c(88, 92, 76, 95, 83, 79),
  score2 = c(91, 89, 80, 97, 84, 75),
  passed = rep(c(TRUE, TRUE, FALSE), times = 2),
  stringsAsFactors = FALSE
)
df
str(df)
names(df)
nrow(df)
ncol(df)
dim(df)

# 2.2 Indexing & selecting ----
df[1, ]                      # first row (data.frame)
df[, "score1"]               # column as vector
df[, "score1", drop = FALSE] # keep as 1-column data.frame
df[1:3, c("id", "name")]     # multiple columns -> data.frame
df$name
df$score1 > 85

# 2.3 Filtering rows ----
subset(df, score1 >= 90)                          # helper function
df[df$passed & df$score1 >= 85, ]                 # logical indexing
df[df$group == "A" & df$score2 < 85, c("id", "name", "score2")]

# 2.4 Add / modify / remove columns ----
# Scale to z-scores: (x - mean)/sd
df$zscore1 <- as.numeric(scale(df$score1))
# First letter of name
df$initial <- substr(df$name, 1, 1)
df
df$initial <- NULL
df

# Factors and ordered factors
df$group <- factor(df$group)                                      # levels: A, B
df$group <- factor(df$group, levels = c("B", "A"), ordered = TRUE)
df$group > "B"            # TRUE for A, FALSE for B (since A > B by our order)
df[df$group > "B", ]      # only group A (without explicitly matching "A")

# 2.5 Built-in dataset (iris): quick summaries & simple plot ----
# Common built-ins include: mtcars, airquality, iris, ...
# Index of datasets: https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/00Index.html

head(iris)
str(iris)
summary(iris)

# Simple tabulation
table(iris$Species)

# Mean Sepal.Length by Species
aggregate(Sepal.Length ~ Species, data = iris, FUN = mean)

# Rename the aggregated column to something clearer
mean_sepal_length <- aggregate(Sepal.Length ~ Species, data = iris, FUN = mean)
colnames(mean_sepal_length)[2] <- "Mean.Sepal.Length"

# Multiple stats per group (returns a small named vector)
mean_sd_sepal_stats <- aggregate(
  Sepal.Length ~ Species,
  data = iris,
  FUN = function(x) c(Mean = mean(x), Sd = sd(x))
)
mean_sd_sepal_stats

# Simple scatter with legend to see clusters
plot(
  iris$Sepal.Length, iris$Sepal.Width,
  col = iris$Species,
  main = "Iris: Sepal Length vs Width",
  xlab = "Sepal Length (cm)",
  ylab = "Sepal Width (cm)"
)
points(iris$Sepal.Length, iris$Sepal.Width, col = as.numeric(iris$Species), pch = 19)
legend("topright", legend = levels(iris$Species),
       col = 1:length(levels(iris$Species)), pch = 19)

# 2.6 Missing values ----
df$score1[c(3, 6)] <- NA
df$score2[c(5)]    <- NA
df$missing_any <- is.na(df$score1) | is.na(df$score2)

# (We could also handle this with control structures such as if/for/while later.)
# Keep only complete cases for selected columns
# (demonstration: not necessarily the best choice in real analyses)
df_complete <- df[complete.cases(df[, c("score1", "score2")]), ]
df_complete

# 2.7 Detecting duplicates and key integrity ----
duplicated(df)      # row-wise duplicates (logical vector)
duplicated(df$id)   # check for duplicate ids
unique_names <- unique(df$name)
unique_names

# 2.8 Dates and simple time operations ----
# Typical workflow: character -> Date, then derive parts and filter
df$date <- c("2025-09-04", "2025-09-05", "2025-09-06",
             "2025-09-07", "2025-09-08", "2025-09-09")
df$date <- as.Date(df$date)                 # capital D
df$day_of_week <- weekdays(df$date)
df
df[df$date >= as.Date("2025-09-06"), ]      # date filtering
df$month <- format(df$date, "%m")           # "09"
df$year  <- format(df$date, "%Y")           # "2025"
df$day   <- format(df$date, "%d")           # "06"

# 2.9 I/O basics (CSV roundtrip) ----
write.csv(iris, "iris.csv", row.names = FALSE)
iris_from_csv <- read.csv("iris.csv", stringsAsFactors = FALSE)
all.equal(iris, iris_from_csv)
str(iris)
str(iris_from_csv)

# End of Lecture 4 ----