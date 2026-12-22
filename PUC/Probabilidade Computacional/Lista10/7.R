# a

f_inv <- function(x) {
  x^(1/5)
}

rand1 <- function(n) {
  f_inv(runif(n))
}

hist(rand1(10000), probability = T)
curve(5 * x^2, add = T)

# b

g1 <- function(x) {
  (x / 2) ^ (1/2)
}

g2 <- function(x) {
  1 - sqrt((1 - x) / 2)
}

rand2 <- function(n) {
  random_stuff = runif(n)
  ifelse(random_stuff <= 0.5, g1(random_stuff), g2(random_stuff))
}

hist(rand2(1000), probability = T)
curve(4*x, 0, 0.5, add = T)
curve(4 * (1 - x), 0.5, 1, add = T)
