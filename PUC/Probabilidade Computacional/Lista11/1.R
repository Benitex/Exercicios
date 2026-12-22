f <- function(x) {
  (8*x) ^ (1/3)
}

random <- function(n) {
  f(runif(n))
}

mean(random(1000) > 1.2)
