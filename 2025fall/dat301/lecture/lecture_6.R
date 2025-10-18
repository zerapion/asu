# DAT301 — Lecture 6: Normal Distribution • Probability Histograms • Expected Value & Variance ----
# Focus: normal distribution functions (dnorm, pnorm, qnorm, rnorm);
#        probability histograms; expectation and variance (theory + simulation).

# 0) Orientation ----
# Many random variables in data science are modeled as Normal ~ N(mu, sigma^2).
# R has four key functions for distributions: d* (density), p* (CDF), q* (quantiles), r* (random samples).

# 1) Normal distribution functions ----

# 1.1 Density function dnorm() ----
x <- seq(-4, 4, length.out = 200) # x values from -4 to 4
y <- dnorm(x, mean = 0, sd = 1) # standard normal PDF values for x

# The plot of the standard normal PDF (Probability Density Function)
# Note: area under curve = 1, but height can exceed 1.
plot(
  x,
  y,
  type = "l",
  lwd = 2,
  main = "Standard Normal PDF",
  xlab = "x",
  ylab = "density"
)
abline(v = 0, lty = 2)

# 1.2 CDF with pnorm() ----
# The plot of the standard normal CDF (Cumulative Distribution Function)
# Z ~ N(0,1) => P(Z <= z) = pnorm(z) for any z.
pnorm(0)                      # P(Z <= 0)
pnorm(1.96)                   # P(Z <= 1.96)
pnorm(-1.96)                  # P(Z <= -1.96)
pnorm(1.96) - pnorm(-1.96)    # central 95%

# Shade left tail from -4 to 1.96
x_fill <- seq(-4, 1.96, length.out = 100)
y_fill <- dnorm(x_fill)
# Add shaded area to the existing plot of the PDF using polygon()
# let's describe what is happening here:
# - We create a sequence of x values from -4 to 1.96 (x_fill).
# - We compute the corresponding y values using the standard normal density function (y_fill).
# - The polygon function is used to create a filled shape.
# - The x-coordinates of the polygon are formed by combining x_fill and its reverse (to close the shape).
# - The y-coordinates are formed by combining y_fill and a series of zeros (to bring the shape down to the x-axis).
polygon(c(x_fill, rev(x_fill)), c(y_fill, rep(0, length(y_fill))), col = "lightblue")

# Add text annotation in the middle
text(0, 0.1, expression(Phi(1.96) == 0.975), cex = 1.2)
# cex = text size, cex used as abbreviation since cex means "character expansion" (odd, I know...)
# Phi is the CDF of standard normal (uppercase Greek letter)

# Shade right tail
x_fill_rt <- seq(1.96, 4, length.out = 100)
y_fill_rt <- dnorm(x_fill_rt)
polygon(c(x_fill_rt, rev(x_fill_rt)), c(y_fill_rt, rep(0, length(y_fill_rt))), col = "lightgreen")

# Add arrow to point at the right tail
arrows(2.5, 0.07, 2.1, 0.02, length = 0.1)
text(3, 0.1, expression(1 - Phi(1.96) == 0.025), cex = 0.8)

# 1.3 Quantiles with qnorm() ----
# Z ~ N(0,1) => z_alpha = qnorm(alpha) for any alpha in (0,1).
# E.g., find z such that P(Z <= z) = 0.975
qnorm(0.975)                  # 97.5th percentile ~ 1.96 (note the rounding error, due to finite precision)
qnorm(c(0.025, 0.975))        # symmetric bounds

# 1.4 Random generation with rnorm() ----
set.seed(123)
n_sample <- 10
samp <- rnorm(n_sample, mean = 100, sd = 15)
hist(
  samp,
  breaks = 100,
  col = "lightgray",
  main = paste0("Histogram of N(", n_sample, ",15^2) sample"),
  xlab = "Value"
)
abline(v = mean(samp),
       col = "red",
       lwd = 2)

# The larger the sample, the closer the sample mean to the population mean
# i.e., the Law of Large Numbers (LLN)

# 2) Probability histograms ----

# 2.1 Example: dice outcomes ----
rolls <- 1:6
probs <- rep(1 / 6, 6)
barplot(probs,
        names.arg = rolls,
        main = "Probability Histogram: Fair Die",
        ylab = "Probability")

# Theoretical probabilities are uniform: P(X=x) = 1/6 for x in {1,2,3,4,5,6}.
# Height of each bar = probability of that outcome.
# This is a discrete probability distribution, since X takes on discrete values.
# Graph does inform us of this (the truth), but it is not a very interesting graph to look at.

# 2.2 Simulated relative frequencies ----
set.seed(42)
sim <- sample(1:6, size = 60, replace = TRUE) # Replace = TRUE for independent rolls.
rel_freq <- table(sim) / length(sim)
barplot(rel_freq, main = "Empirical Frequencies", ylab = "Relative Frequency")

# Compare to theoretical
cbind(theoretical = probs, empirical = rel_freq)

# 2.3 Binomial distribution (example) ----
# Number of successes in n independent Bernoulli(p) trials.
# E.g., number of heads in 100 fair coin flips.

# Theoretical probabilities for Binomial(n=100, p=0.5)
n <- 100 # number of trials
p <- 0.5 # probability of success (range [0,1])
k <- 0:n # possible number of successes
# why not 1:n? because we can have 0 successes (all tails)

# P(X=k) = dbinom(k, size=n, prob=p) for k = 0,1,...,n
probs_binom <- dbinom(k, size = n, prob = p)
barplot(probs_binom,
        names.arg = k,
        main = paste0("Binomial(n=", n ,", p=", p,")"),
        ylab = "Probability")

# 3) Expected value & variance ----

# 3.1 Theoretical definitions ----
# Expectation E[X] = sum x_i * P(X=x_i) or integral x f(x).
# Variance Var(X) = E[(X - E[X])^2].

# 3.2 Discrete example: fair die ----
E_die <- sum(rolls * probs) # E[X] for fair die X ~ Uniform{1,2,3,4,5,6}
Var_die <- sum((rolls - E_die)^2 * probs) # Var(X) for fair die X ~ Uniform{1,2,3,4,5,6}
E_die
Var_die
# standard deviation? sqrt(Var_die)
Sd_die <- sqrt(Var_die)
Sd_die

# 3.3 Continuous example: Normal(0,1) ----
# Theoretical: mean = 0, var = 1.
# Numerical approximation via integration

# E[X] = integral x f(x) dx
f <- function(x) x * dnorm(x, mean = 0, sd = 1)
E_norm <- integrate(f, -Inf, Inf)$value

# Var(X) = E[X^2] - (E[X])^2
f2 <- function(x) (x^2) * dnorm(x, mean = 0, sd = 1)
Var_norm <- integrate(f2, -Inf, Inf)$value - E_norm^2
E_norm
Var_norm

# 3.4 Simulation check ----
set.seed(321)
sim_norm <- rnorm(1e6, mean = 0, sd = 1) 
# e6 require around 8 MB of memory (MB, megabyte, is 10^6 bytes)
# e9 require around 8 GB of memory (GB, gigabyte, is 10^9 bytes)
# e12 require around 8 TB of memory (TB, terabyte, is 10^12 bytes)
# e15 require around 8 PB of memory (PB, petabyte, is 10^15 bytes)
# e18 require around 8 EB of memory (EB, exabyte, is 10^18 bytes)
# and so on... I can squeeze out up to e10 on my laptop, but it takes a while
mean(sim_norm)
var(sim_norm)

# 3.5 Law of Large Numbers demo ----
set.seed(11)

# Simulate sample means of increasing size from N(0,1)
# cumsum (I know, weird name) computes cumulative sums
# What is happening here?
# - rnorm(10000) generates 10,000 random samples from a standard normal distribution.
# - cumsum(...) computes the cumulative sum of these samples.
# - Dividing by 1:10000 gives the running mean at each sample size from 1 to 10,000.
sim_means <- cumsum(rnorm(10000)) / 1:10000
plot(
  sim_means,
  type = "l",
  main = "LLN: Sample Mean Converges to 0",
  xlab = "n",
  ylab = "running mean"
)

# End of Lecture 6 ----

