# DAT301 — Lecture 3: Matrices • Lists ----
# Focus: matrices (construction, indexing, algebra, apply); lists (nesting, apply)

# 0) Tiny recap (vectors) ----
v_num <- c(2, 4, 6, 8)
v_chr <- c("AZ", "is", "sunny")
v_lgc <- c(TRUE, FALSE, TRUE)
length(v_num)          # number of elements
typeof(v_chr)          # type of vector elements
any(v_lgc)             # TRUE if any element is TRUE

# 1) Matrices ----
# A matrix is a 2D array where all elements must be of the same type.
# Think of it as a vector with row/column dimensions (column-major memory order).

# 1.1 Create matrices ----
M <- matrix(1:9, nrow = 3)                        # fill by column
M
M_byrow <- matrix(1:9, nrow = 3, byrow = TRUE)    # fill by row
M_byrow

r1 <- c(10, 20, 30)
r2 <- c(40, 50, 60)
M_rbind <- rbind(r1, r2)                          # bind rows
M_cbind <- cbind(r1, r2)                          # bind columns
M_rbind
M_cbind

# 1.2 Dimensions, names, indexing ----
dim(M)                 # dimensions (rows, cols)
nrow(M)                # number of rows
ncol(M)                # number of columns

# 1.2.1 paste() and paste0() for building names ----
paste("My", "name", "is", "Charlie")
paste("My", "name", "is", "Charlie", sep = "_")
paste0("My", "name", "is", "Charlie")             # no separator
# paste0(x, ...) is paste(x, ..., sep = "")
paste("My","name","is","Charlie", sep = "")
paste0("My","name","is","Charlie")

# Use paste0() to create row/column names
rownames(M) <- paste0("r", 1:nrow(M))
colnames(M) <- paste0("c", 1:ncol(M))
M

# Indexing: numeric or by name
M[1, 2]
M["r1", "c2"]

# Preserve matrix structure with drop = FALSE
M_col3 <- M[, 3, drop = FALSE]
M_row2 <- M[2, , drop = FALSE]
M_col3
M_row2

# Dropping dimensions (becomes vectors)
M[, 3]
M[2, ]

# 1.3 Reshape-like operations (base) ----
as.vector(M)                       # flatten to vector
M_row <- matrix(as.vector(M), nrow = 1)
M_col <- matrix(as.vector(M), ncol = 1)
M_row
M_col

# 1.4 Element-wise vs matrix multiplication ----
A <- matrix(c(1, 2, 3, 4), nrow = 2, byrow = TRUE)
B <- matrix(c(5, 6, 7, 8), nrow = 2, byrow = TRUE)
A + B                   # element-wise addition
A * B                   # element-wise multiplication
A %*% B                 # matrix product

# 1.5 Transpose & related products ----
t(A)                    # transpose
crossprod(A)            # t(A) %*% A
tcrossprod(A)           # A %*% t(A)

# 1.6 Linear algebra basics ----
det(A)                  # determinant
solve(A)                # inverse
solve(A, b = c(1, 0))   # solve Ax = b

# 1.7 Eigen decomposition ----
eig <- eigen(crossprod(A))
eig$values
eig$vectors

# 1.8 Row/column summaries & apply() ----
rowSums(M)
colSums(M)
rowMeans(M)
colMeans(M)
apply(M, 1, max)        # row-wise max
apply(M, 2, mean)       # column-wise mean
# We'll revisit the apply family later.

# 2) Lists ----
# Lists are flexible containers that can hold different types (including nested lists).
# Named lists in R can feel similar to Python dicts; lists also preserve order.

# 2.1 Create & inspect ----
lst <- list(
  title = "Tempe weather",
  temps = c(105, 108, 103),
  meta  = list(source = "NOAA", checked = TRUE)
)
str(lst)

# 2.2 Indexing styles ----
lst[1]                 # sub-list (length-1 list)
lst[[1]]               # the element itself
lst$title              # named access via $
lst$meta$source        # nested access
lst$meta[["source"]]   # mixed style (name string)

# 2.3 Modify / append / remove ----
lst$temps <- c(lst$temps, 100)  # append value
lst$new_field <- "added"        # add element
lst
lst$new_field <- NULL           # remove element
lst

# 2.4 Apply-family (preview) ----
nums <- list(
  a = 1:3,
  b = 10:12,
  c = c(5, NA, 7)
)
lapply(nums, mean)                     # list apply, always returns a list
lapply(nums, mean, na.rm = TRUE)       # pass additional args to function
sapply(nums, mean, na.rm = TRUE)       # tries to simplify (vector/matrix)
# sapply = "simplifying apply"; a wrapper around lapply()

# 2.5 Recursive structures ----
nested <- list(a = 1:3,
               b = list(c = 4:5,
                        d = list(e = 6:7)))
str(nested)
unlist(nested)

# End of Lecture 3 ----