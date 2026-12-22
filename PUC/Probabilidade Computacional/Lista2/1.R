set.seed(123)

simulation <- function(rounds) {
  pfs <- numeric(rounds)
  times <- numeric(rounds)
  costs <- numeric(rounds)

  for (round in 1:rounds) {
    pf <- 3500

    data <- sample(c(2, 3, 4), 1, prob = c(20, 60, 20))
    performance <- sample(c(3, 4, 5), 1, prob = c(10, 70, 20))
    reusability <- sample(c(1, 2, 3), 1, prob = c(10, 70, 20))
    complexity <- sample(c(2, 3, 4, 5), 1, prob = c(10, 60, 20, 10))
    other <- sum(sample(c(1, 2, 3), 10, replace = T, prob = c(20, 60, 20)))

    fa <- 0.65 + 0.01 * (data + performance + reusability + complexity + other)
    pf <- pf * fa

    pfs[round] <- pf

    productivity <- sample(c(4, 5, 6), 1, prob = c(20, 70, 10))
    times[round] <- productivity * pf / 40

    cost <- sample(c(80, 100, 120), 1, prob = c(20, 60, 20))
    costs[round] <- cost * productivity * pf
  }

  print(mean(pfs))
  print(mean(times))
  print(mean(costs))

  print(sum(costs < 1500000) / rounds)
  print(sum(times < 450) / rounds)

  par(mfrow = c(1, 3))
  hist(pfs)
  hist(times)
  hist(costs)
}

simulation(10000)
