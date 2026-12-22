f <- function(x) {
  x^(1/3)
}

random <- function(n) {
  f(runif(n))
}

plot(random(1000), type = 'h')
hist(random(1000), probability = T)
curve(3 * x^2, add = T)
