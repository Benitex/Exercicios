set.seed(123)

simulate <- function(tries) {
  step_1 <- sum(runif(tries) < 0.9 | runif(tries) < 0.9 | runif(tries) < 0.9)
  step_2 <- sum(runif(step_1) < 0.95 | runif(step_1) < 0.95)
  return(sum(runif(step_2) < 0.99) / tries)
}
