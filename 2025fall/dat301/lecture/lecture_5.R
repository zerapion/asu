# DAT301 — Lecture 5: Control Structures • Basic Plots ----
# Focus: if/else (scalar & vectorized), for/while/repeat loops, next/break,
# input checks (stop/warning/message), quick diagnostics with plot(), hist(), boxplot().

# 0) Setup & reproducibility ----
set.seed(101) # for reproducibility, especially with random numbers
options(digits = 4) # limit printed digits for readability

# 1) Relational & logical operators (recap) ----
# Operators: ==, !=, >, >=, <, <= ; logical: & (and), | (or), ! (not), xor()
a <- 5
b <- 7 # Note ; to put multiple commands on one line
a == b
a < b
(a < 10) & (b > 3) # Compound logical expressions!TRUE # exclamation = NOT
xor(TRUE, FALSE) # TRUE only if exactly one is TRUE

# Computers don’t represent most real numbers (like √2) 'exactly' —
# they store approximations! We would expect TRUE below, but:
# Due to floating point precision:
# sqrt(2)^2 == 2 may be FALSE!
x <- sqrt(2)^2
x == 2 # may be FALSE due to precision issues!

# Use a tolerance check instead.
# 1e-12 is scientific notation in R (and many languages):
# 1e-12 = 1 × 10^(-12) = 0.000000000001
# Tolerance check, not exact equality.
# We are checking if x is "close enough" to 2.
abs(x - 2) < 1e-12

# So, what is the lesson here, practically?
# Avoid exact equality checks (==) with non-integer numbers.
# Instead, use a tolerance check like above or avoid equality checks altogether
# in such cases.

# 2) if / else (scalar) ----
score <- 88
grade <- NULL # initialize variable, good practice

# What is the implication of not initializing (preallocating) grade?
#
# If we don't initialize 'grade', and the 'if' conditions are not met,
# 'grade' will remain undefined. This can lead to errors later in the code
# when we try to use 'grade', as R will not know what 'grade' is.
#
# By initializing 'grade' to NULL, we ensure that it has a defined state
# before we enter the conditional statements. This is especially important
# in more complex scenarios where multiple conditions might not cover all
# possible cases, potentially leaving 'grade' unset.

if (score >= 90) {
  grade <- "A"
} else if (score >= 80) {
  grade <- "B"
} else if (score >= 70) {
  grade <- "C"
} else {
  grade <- "D or F"
}
grade

# 2.1 Vectorized ifelse() (element-wise) ----
# ifelse(condition, value_if_true, value_if_false)
scores <- c(95, 82, 67, 57, 32, 60, 74, 90)
pass <- ifelse(scores >= 70, "pass", "fail")
cbind(scores, pass)

# Let's make it a data.frame instead
data.frame(scores, pass)
# And the pass column is suitable as a factor
data.frame(scores, pass = factor(pass))
# Plot
boxplot(
  scores ~ pass,
  # ~ formula interface, i.e., 'scores by pass'
  main = "Scores by Pass/Fail",
  xlab = "Pass/Fail",
  ylab = "Scores",
  col = c("tomato", "lightgreen")
)

# 2.2 Multiple categories with nested ifelse (keep simple) ----

# Let's test this function with random scores within the given range
# And to not have too many F, we set the mean to 65 and force the distribution
# to be confined within 0-100
set.seed(101)
scores <- round(pmin(pmax(rnorm(100, mean = 80, sd = 15), 0), 100))

# pmin and pmax are parallel min and max functions
# meaning they operate element-wise on vectors
# pmax(rnorm(10, mean = 50, sd = 30), 0) # force non-negative
# pmin(rnorm(10, mean = 50, sd = 30), 100) # force <= 100

# Retrieve letter grades
letter <- ifelse(scores >= 90, "A", 
                 ifelse(scores >= 80, "B", 
                        ifelse(scores >= 70, "C", 
                               ifelse(scores >= 60, "D", "F")
)))

# Let's plot the distribution of scores by letter grade again
boxplot(
  scores ~ letter,
  main = "Scores by Letter Grade",
  xlab = "Letter Grade",
  ylab = "Scores",
  col = c("gold", "lightblue", "lightgreen", "orange", "tomato")
)

# Bonus content: We can instead check the violin plot to see the distribution
library(ggplot2)
library(ggthemes)

# Convert letter to factor to control the order in the plot
letter <- factor(letter, levels = c("A", "B", "C", "D", "F"))

# Create a data frame for ggplot
df <- data.frame(scores, letter)

# Violin plot, with theme wsj = Wall Street Journal style
ggplot(df, aes(x = letter, y = scores, fill = letter)) +
  geom_violin(trim = FALSE) +
  geom_boxplot(width = 0.1, position = position_dodge(0.9), outlier.shape = NA) +
  labs(title = "Scores by Letter Grade", x = "Letter Grade", y = "Scores") +
  ggthemes::theme_wsj() +
  scale_fill_brewer(palette = "Set3")

# 3) for loops ----
# Pattern: for (i in sequence) { ... }
nums <- c(3, 6, 9, 12)
out <- numeric(length(nums)) # preallocate output vector, good practice
for (i in seq_along(nums)) {
  out[i] <- nums[i]^2
}
out

# 3.1 next and break ----
res <- c()
for (k in 1:10) {
  if (k %% 2 == 1)
    next      # skip odd numbers
  if (k > 8)
    break     # stop after 8
  res <- c(res, k)
}
res  # 2, 4, 6, 8

# 4) while and repeat ----
# while(condition) { ... }
count <- 0
while (count < 3) {
  count <- count + 1
}
count

# In Python this would be:
#
# count = 0
# while count < 3:
#     count += 1
# 
# where += is shorthand for incrementing a variable
#
# This shorthand is not available in R!

# repeat { ...; if(cond) break }
count2 <- 0
repeat {
  count2 <- count2 + 2
  if (count2 >= 6)
    break
}
count2

# 5) Vectorized operations vs loops ----
v <- 1:10
# loop:
squared_loop <- numeric(length(v))
for (i in seq_along(v))
  squared_loop[i] <- v[i]^2
# vectorized:
squared_vec <- v^2
identical(squared_loop, squared_vec)

# 6) Input checks & messages ----
safe_mean <- function(x) {
  if (!is.numeric(x))
    stop("x must be numeric")
  if (length(x) == 0)
    warning("x has length 0; returning NA")
  mean(x)
}
safe_mean(1:5)
# safe_mean("oops")  # uncomment to see error

# 7) Basic plots (quick diagnostics) ----
# 7.1 Scatter plot + fitted line ----
xv <- rnorm(100, mean = 0, sd = 1)
yv <- 2 * xv + rnorm(100, sd = 0.5)
plot(
  xv,
  yv,
  main = "Scatter: y vs x",
  xlab = "x",
  ylab = "y",
  pch = 19,
  col = "steelblue"
)
abline(lm(yv ~ xv), col = "tomato", lwd = 2)

# 7.2 Histogram ----
hist(
  yv,
  main = "Histogram of y",
  xlab = "y",
  col = "gray80",
  border = "white"
)

# 7.3 Boxplot by group ----
grp <- sample(c("Control", "Treatment"),
              size = 100,
              replace = TRUE)
boxplot(
  yv ~ grp,
  main = "Boxplot of y by group",
  xlab = "Group",
  ylab = "y",
  col = c("lightblue", "lightgreen")
)

# 8) Small worked examples (inline) ----
# 8.1 Compute factorials 1..8 using a loop
facts <- numeric(8)
facts[1] <- 1
for (i in 2:8)
  facts[i] <- facts[i - 1] * i
facts

# 8.2 Count even numbers between 1 and 50 using while
k <- 1
even_ct <- 0
while (k <= 50) {
  if (k %% 2 == 0)
    even_ct <- even_ct + 1
  k <- k + 1
}
even_ct

# 8.3 Vectorized grading on 'scores'
grade_points <- ifelse(scores >= 90, 4, ifelse(scores >= 80, 3, ifelse(scores >= 70, 2, ifelse(scores >= 60, 1, 0))))
cbind(scores, grade_points)

# End of Lecture 5 ----
