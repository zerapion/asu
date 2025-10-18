# DAT301 — Lecture 2: R Essentials Recap ----
# Scope: Packages, Help, Variables, Workspace, Types, Vectors

# Genral advice. Please read the comments below carefully,
# as they contain useful information about using Rstudio and
# also about Github Copilot Pro which can be a great help when coding.

# Check the outline in Rstudio to jump to sections.
# To do this, use the "Show Document Outline" button in the top-right
# of the script editor pane (looks like a bulleted list).
# Or use the shortcut: Alt+Shift+O (Windows) or Option+Shift+O (Mac).
# (it is the letter captial O, not zero, for the shortcut)

# For global options, navigate to Tools > Global Options > Code > Display
# or Edit > Settings. There you can change the appearance, font size,
# and other settings for R scripts as well as activate copilot.

# ADVICE: You can get access to Github Copilot Pro for free as a student.
# https://docs.github.com/en/copilot/how-tos/manage-your-account/get-free-access-to-copilot-pro
# This can then be activated within Rstudio to help you write code,
# and also be activated within VScode!
#
# Disclaimer: We are here to learn R, so use copilot wisely!

# 0) Warm-up ----
# "Let's confirm our console is alive by printing."
print("hello!") # meaningful output: prints "hello!"

# 1) Packages: install vs load, and function masking ----
# "We install a package once per machine; we load it in every new session."
# "Skip install.packages() if you've already installed it."
install.packages("tidyverse") # runs once; no output here if already installed

# "Now load the package so its functions are available."
library(tidyverse) # loads package, prints a message (not an object)

# "Sometimes different packages define functions with the same name."
# "Use pkg::fun() to call a specific package's version."
# "Example: stats::lag() vs dplyr::lag()."
stats::lag() # no meaningful output (just shows the function definition)
lag() # no meaningful output (prints the masked dplyr::lag function)
# NOTE: does not actually compute anything without input

# 2) Getting Help: help(), ?, vignettes, and search ----
# "Use help() or ? for docs. Vignettes are longer, narrative tutorials."
help(tidyverse) # opens help in Help pane, no console output
help(ggplot2) # same — opens docs
vignette("ggplot2") # opens vignette in Viewer/Help, not in console
vignette() # lists available vignettes in console
help.search("normal distribution") # lists matching topics in console

# 3) Variables: assign, inspect, remove ----
# "Create variables with <- ."
x <- 5
y <- 7

# "List objects in the current workspace."
ls() # outputs character vector of object names

# "Remove a single variable or clear everything. Careful!"
rm(x) # no console output
rm(list = ls()) # no console output

# "Garbage collection reclaims memory. Usually not needed, but good to know."
gc() # prints memory usage info
?gc # opens help in Help pane (no console output)

# 4) Explore a Package’s Contents ----
# "ls('package:NAME') shows exported objects from a loaded package."
ls("package:readr") # outputs character vector of functions
ls("package:ggplot2") # same

# 5) Data Types: numeric (double vs integer), character, logical ----
# "R numeric defaults to double-precision."
x <- 50000000
typeof(x) # "double"
class(x) # "numeric"

# "Add L to get an integer."
y <- 5000000L
typeof(y) # "integer"

# "Characters (strings) are in quotes. Escape quotes inside."
z <- 'Charlie\'s bicycle is "good" at programming'
typeof(z) # "character"
class(z) # "character"

# "Logical (boolean) values are TRUE/FALSE (T/F works but TRUE/FALSE is safer)."
bool <- TRUE
typeof(bool) # "logical"
class(bool) # "logical"

# 6) Comparisons: produce logical results ----
# "Comparison operators return TRUE/FALSE."
5 < 10 # TRUE
2 > 4 # FALSE

10 == 10 # TRUE
10 != 10 # FALSE

15 >= 12 # TRUE
3 <= 4 # TRUE

# 7) Vectors: the basic 1D container ----
# "Vectors hold elements of a single type. Use c() to combine values."
# "You can read ?c for details; ?list shows how lists differ (next week)."
?c # opens help page (no console output)
?list # opens help page (no console output)

# Simple numeric vector
my_vec <- c(1, 2, 3, 4, 5)
length(my_vec) # 5
my_vec # prints 1 2 3 4 5
print(my_vec) # same as above

# "The colon operator creates integer sequences quickly."
my_vec <- 1:1000 # creates a vector, console doesn’t print unless called

# Character vector
my_char_vec <- c("Charlie", "likes", "Arizona")
my_char_vec # prints vector contents

# "NA represents missing values; many functions have na.rm = TRUE."
my_vec <- c(1, 2, NA, 4, NA, 6)
is.na(my_vec) # TRUE/FALSE vector
sum(my_vec, na.rm = TRUE) # 13
mean(my_vec, na.rm = TRUE) # 3.25

# "Mixing types in a single vector forces coercion to a common type (usually character)."
my_vec <- c(1, 2, "Hello!", 4, 5)
my_vec # prints as character vector
typeof(my_vec) # "character"
class(my_vec) # "character"

# End of Script ----
# "This recap reinforced package workflow, help tools, variables,
# workspace hygiene, data types, comparisons, and vector basics,
# including NA handling and type coercion."
