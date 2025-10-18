
# Numeric Precision and Tolerance in R
# DAT301 — Exploring Data in R and Python

# In class, we saw that R sometimes struggles with exact equality:
# Example: x <- sqrt(2)^2
# x == 2 may be FALSE because of tiny floating-point errors.

# ------------------------------------------------------------
# Real-life scenario: Loan payoff calculation
# ------------------------------------------------------------
# Suppose a student takes out a loan of 10,000 units (dollars, SEK, etc.)
# with 5% annual interest. They make fixed yearly payments
# that *should* exactly pay off the loan in 10 years.

# Let's simulate this process:
balance <- 10000       # initial loan amount
rate <- 0.05           # annual interest rate (5%)
years <- 10            # repayment period in years
# yearly payment chosen to repay in 10 years.
# This is the exact formula for an amortizing loan, and
# should ensure the balance is exactly 0 after 10 years.
# Note the use of ^ for exponentiation in R.
payment <- balance * rate / (1 - (1 + rate)^(-years))     

# Loop over the years and apply interest + payment
for (i in 1:years) {
  balance <- balance * (1 + rate) - payment
}

# Let's see what the balance is after 10 years:
balance
# You might expect it to be exactly 0.
# Instead, R gives something like:
# [1] 1.364242e-11
#
# This is NOT really a debt of 0.00000000001364242 units,
# but a tiny rounding error due to how computers represent numbers.
# A stingy lender might try to charge you this tiny amount!
# (Or vice versa, you might try to claim they owe you a tiny refund,
# if the rounding went the other way.)

# ------------------------------------------------------------
# Why exact equality can fail
# ------------------------------------------------------------
balance == 0
# This gives FALSE, even though we *know* the loan is paid off.
# R is storing a very tiny rounding error, not a real debt.

# ------------------------------------------------------------
# Solution: Use a tolerance check
# ------------------------------------------------------------
# Instead of checking exact equality, check if the numbers
# are "close enough" within a small margin of error.

abs(balance - 0) < 1e-8
# TRUE → this tells us the loan *is effectively zero*.

# ------------------------------------------------------------
# Visualizing the precision issue
# ------------------------------------------------------------
# To make the problem easier to see, we plot the loan balance
# after each year of repayment.

balance <- 10000
balances <- numeric(years + 1)  # store yearly balances
balances[1] <- balance

for (i in 1:years) {
  balance <- balance * (1 + rate) - payment
  balances[i + 1] <- balance
}

# Plot the loan balance over time
plot(0:years, balances, type = "b", pch = 19, col = "blue",
     xlab = "Year", ylab = "Loan balance",
     main = "Loan payoff simulation with floating-point precision")

# Add a dashed line at the true zero level for reference
abline(h = 0, col = "red", lty = 2)

# Annotate the final balance to highlight the small error
text(years, balances[years + 1],
     labels = paste("Final balance =", format(balances[years + 1], scientific = TRUE)),
     pos = 3, col = "darkred")

# Plot the loan balance over time (zoomed in around 0)
plot(0:years, balances, type = "b", pch = 19, col = "blue",
     xlab = "Year", ylab = "Loan balance",
     main = "Floating-point rounding near zero",
     ylim = c(-1e-12, 1e-10))  # <- zoom in very tight around 0

# Add a dashed line at the true zero level
abline(h = 0, col = "red", lty = 2)

# Annotate the final balance
text(years, balances[years + 1],
     labels = paste("Final balance =", format(balances[years + 1], scientific = TRUE)),
     pos = 3, col = "darkred")

# Add an arrow pointing to the final value
arrows(x0 = years - 1, y0 = 5e-12,
       x1 = years, y1 = balances[years + 1],
       length = 0.1, col = "darkred", lwd = 2)

# Add a frowny face in the middle of the plot (for fun)
mid_x <- years / 2
mid_y <- 4e-11
text(mid_x, mid_y, labels = "Still owe the bank... :,(", cex = 2, col = "gray40")

# The plot shows that the loan balance decreases each year,
# but instead of ending exactly at 0, the final value is a tiny
# positive number due to floating-point rounding.
# This is why we use a tolerance check rather than exact equality.
# ============================================================
