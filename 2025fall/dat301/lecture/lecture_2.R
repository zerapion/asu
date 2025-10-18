# DAT301 — Lecture 2: Vectors & Custom Functions ----
# Scope: vector creation, coercion, names, arithmetic,
#        recycling, indexing/filtering, ordering/membership,
#        NA/Inf/NaN handling, sequences/rep/sampling,
#        and custom functions (vector-friendly).

# Check the outline in Rstudio to jump to sections.
# To do this, use the "Show Document Outline" button in the top-right
# of the script editor pane (looks like a bulleted list).
# Or use the shortcut: Alt+Shift+O (Windows) or Option+Shift+O (Mac).
# (it is the letter captial O, not zero, for the shortcut)

# 0) Vector creation & basic properties ----
num <- c(10, 20, 30, 40)
chr <- c("Arizona", "is", "sunny")
lgc <- c(TRUE, FALSE, TRUE)

num; chr; lgc
length(num)  # 4

# 1) Coercion examples (and resulting types) ----
coercion1 <- c(1, 2, 3, "4")         # character
coercion1; typeof(coercion1)

coercion2 <- c(TRUE, FALSE, 1, 0)    # numeric (double; integer if using L)
coercion2; typeof(coercion2)

coercion3 <- c(1.5, 2.5, TRUE, FALSE) # numeric
coercion3; typeof(coercion3)

coercion4 <- c("A", "B", TRUE)       # character
coercion4; typeof(coercion4)

# 2) Special values (NA, Inf, -Inf, NaN) ----
specials <- c(1, 2, NA, Inf, -Inf, NaN)
specials; typeof(specials)
# NA   = missing
# Inf  = +infinity  (e.g., 1/0)
# -Inf = -infinity  (e.g., -1/0)
# NaN  = not-a-number (e.g., 0/0)

# 3) Naming vector elements ----
scores <- c(88, 91, 79, 95)
names(scores)            # NULL (no names yet)
names(scores) <- c("A", "B", "C", "D")
scores                    # prints with names

# 4) Vectorized arithmetic & recycling ----
v <- c(1, 2, 3, 4, 5)

v + 10
v * 2
v / 2
v ^ 2
v ** 2  # same as ^ but can be confusing

2 * 2 ^ 3
2 * 2 ** 3  # can be confusing; prefer ^

# Recycling (shorter vector repeats to match length)
v + c(1, 2)             # warning: length mismatch
v + c(1, 2, 3)          # warning: length mismatch
v + c(1, 2, 3, 4, 5)    # exact match, no warning

# 5) Comparisons & logical operators ----
v > 3                    # FALSE FALSE FALSE TRUE TRUE
(v > 2) & (v <= 4)       # FALSE FALSE TRUE TRUE FALSE
(v < 2) | (v > 4)        # TRUE FALSE FALSE FALSE TRUE
!(v == 3)                # TRUE TRUE FALSE TRUE TRUE
# &  AND (elementwise)
# |  OR  (elementwise)
# !  NOT
# == equality, != inequality, <, <=, >, >=

# 6) Logical summaries & preview of flow ----
any(v > 4)               # TRUE
any(v < 0)               # FALSE
all(v > 0)               # TRUE
all(v > 3)               # FALSE

# Preview only; not covered yet
if (any(v < 0)) {
  print("Not really...")
} else {
  print("Sure is!")
}

# 7) Numeric summaries ----
sum(v); mean(v); median(v); min(v); max(v); range(v)
var(v); sd(v)

two_vals <- c(min(v), max(v))
names(two_vals) <- c("Minimum value", "Maximum value")
two_vals

summary(v)                # min, 1Q, median, mean, 3Q, max
names(summary(v))

# Modulo operator
v %% 2
v %% 3

# 8) Practice: mean of even numbers in w ----
w <- c(3, 6, 9, 12, 15)
evens <- w[w %% 2 == 0]
mean_evens <- mean(evens)
mean_evens
mean(w[w %% 2 == 0])

# 9) Indexing & filtering ----
v <- c(1, 2, 3, 4, 5)
v[1]
v[2:4]
v[-1]
v[c(1, 3, 5)]

v[v > 3]                 # logical filtering
v_in <- v[v >= -3 & v <= 3]
which(v %% 2 == 0)
which.min(v); which.max(v)
min(v); max(v)

# 10) Ordering, duplicates, membership ----
x <- c(5, 3, 5, 2, 3, 8, 8)
unique(x)               # 5 3 2 8
duplicated(x)           # flags repeated appearances after first
sort(x)                 # ascending
order(x)                # permutation of indices that sorts x
x[order(x)]             # x sorted via order()
rev(x)                  # reverse order of elements

y <- c(3, 8)
match(y, x)             # positions of y’s first matches in x
x %in% y                # TRUE where x element is in y
y %in% x                # TRUE where y element is in x

keep_vals  <- x[x %in% y]
keep_vals
count_vals <- sum(x %in% y)
count_vals
pos_vals   <- which(x %in% y)
pos_vals

# 11) Practice: positions & unique sorted ----
z <- c(100, 55, 100, 10, 55, 200)
which(z == 55)
sort(unique(z), decreasing = TRUE)
rev(sort(unique(z)))

# 12) NA / Inf / NaN handling ----
u <- c(1, NA, 3, NA, 5, Inf, -Inf, NaN)
is.na(u)
is.infinite(u)
is.nan(u)
anyNA(u)
is.finite(u)

# Summaries (note na.rm behavior)
sum(u)                   # NA
mean(u)                  # NA
sum(u, na.rm = TRUE)     # NaN due to Inf/-Inf
mean(u, na.rm = TRUE)    # NaN due to Inf/-Inf

# Option 1: keep only finite values
u_finite <- u[is.finite(u)]
u_finite
mean(u_finite)
sum(u_finite)

# Option 2: replace NA with mean of finite values (leave Inf/NaN)
u2 <- u
u2[is.na(u2)] <- mean(u2[is.finite(u2)], na.rm = TRUE)
u2

# Optionally handle Inf/-Inf (replace with max finite)
u2[is.infinite(u2)] <- max(u2[is.finite(u2)])
u2

# Counting NAs
tab_na <- table(is.na(u))
tab_na
table(u)  # NA not counted

# 13) Generating vectors: sequences, repetition, sampling ----
seq(1, 10, by = 2)           # 1 3 5 7 9
seq(0, 1, length.out = 5)    # 0.00 0.25 0.50 0.75 1.00

rep(1:3, times = 2)          # 1 2 3 1 2 3
rep(1:3, each  = 2)          # 1 1 2 2 3 3

set.seed(42)                 # sets RNG state (no meaningful console output)
sample(1:10, size = 5)       # 5 unique integers
sample(c("Heads","Tails"), size = 8, replace = TRUE)  # with replacement

# 14) Practice: controlled composition then shuffle ----
set.seed(301)                # no meaningful console output
coins <- c(rep("H", 7), rep("T", 5))
coins_shuffled <- sample(coins, length(coins), replace = FALSE)
coins_shuffled

# 15) Custom functions (vector-friendly) ----
# Defining functions prints the function body when echoed, but does not compute until called.

my_fun <- function(x) {
  x + 2
}
my_fun(3)  # 5

# Adding return is optional; last expression is returned by default
my_fun2 <- function(x) {
  y <- x + 2
  return(y)
}

# More than one variable can be passed
my_fun3 <- function(x, z) {
  x + z
}

# Furthermore, default values can be specified
my_fun4 <- function(x, z = 10) {
  x + z
}

my_fun4(3)      # uses default z = 10
my_fun4(3, 5)   # overrides default z = 10 with z = 5
# Arguments can be named when calling
my_fun4(z = 5, x = 3)  # order doesn't matter when naming, but names must match
# Partial matching of argument names is allowed but can be confusing

# Note that functions can be vectorized, i.e., operate on vectors element wise
double_it <- function(x) {
  # Multiply elements by 2 (vectorized)
  x * 2
}  # definition: no meaningful console output
double_it(1:5)

center <- function(x, m = mean(x, na.rm = TRUE)) {
  # Subtract center m (default: mean of x)
  stopifnot(is.numeric(x))  # simple input validation to ensure numeric input
  x - m
}  # no meaningful console output until called
center(1:5)
# center("A")        # would error due to stopifnot()
center(1:5, m = 3)

# safe_mean: mean over finite, non-missing values; error if none
safe_mean <- function(x) {
  stopifnot(is.numeric(x))
  xf <- x[is.finite(x)]
  stopifnot(length(xf) != 0)
  mean(xf, na.rm = TRUE)
}  # no meaningful console output until called
safe_mean(c(1, 2, 3, NA, Inf))

# End ----