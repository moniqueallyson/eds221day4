# Vectorization makes code easier to read

# Consider x
x <- c(0, 5, 10, 15)

# How would we double the values in x using a loop?
# how would we double the values in x using a loop? We want # [1]  2 4  6 8
y <- double(length(x))
for (i in x) {
  y <- 2 * x # Do stuff in here
}
print(y)
# Reminder: double(), integer(), logical(), and Character()

# Iterating over vector one at a time sucks
y <- double(length(x))
for (i in 1:length(x)) {
  y[i] <- 2 * x[i]
}
y

# Rather than iterating, we vectorize
y <- x * 2

# We can work on vectors in parallel
a <- 10:14
a
b <- 20:24
b

# Vectorize addition
a + b
print(a+b)

# +, *, and other arithmetic are vectorized _operators_

# Many functions are also vectorized
squares <- c(1, 4, 9, 25)
sqrt(squares)

# Vectorized functions go vector -> vector 
# **Aggregating** functions go vector -> 1 value such as: mean(x), sum(), median(), max(), sd(x), length(x)
