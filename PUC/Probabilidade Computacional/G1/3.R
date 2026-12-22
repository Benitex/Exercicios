set.seed(123)

get_fa <- function(characteristics) {
  0.65 * 0.01 * characteristics
}

get_characteristics <- function() {
  characteristics <- 0

  characteristics <- characteristics + sample(c(2, 3, 4), 1, prob = c(20, 60, 20))
  characteristics <- characteristics + sample(c(3, 4, 5), 1, prob = c(10, 70, 20))
  characteristics <- characteristics + sample(c(1, 2, 3), 1, prob = c(10, 70, 20))
  characteristics <- characteristics + sample(2:5, 1, prob = c(10, 60, 20, 10))
  characteristics <- characteristics + sample(c(1, 2, 3), 1, prob = c(20, 60, 20))
  characteristics <- characteristics + sum(sample(1:3, 10, replace = T, c(20, 60, 20)))

  return(characteristics)
}

simulate <- function(count) {
  pfs <- numeric(count)
  weeks_count <- numeric(count)
  costs <- numeric(count)

  for (i in 1:count) {
    pf <- 4500
    pf <- pf * get_fa(get_characteristics())
    pfs[i] <- pf

    productivity_per_hour <- sample(4:6, 1, prob = c(20, 70, 10))
    hours <- pf * productivity_per_hour
    weeks_count[i] <- hours / 40

    cost_per_hour <- sample(c(80, 100, 120), 1, prob = c(20, 60, 20))
    total_cost <- cost_per_hour * hours
    costs[i] <- total_cost
  }

  print(mean(pfs))
  print(mean(weeks_count))
  print(mean(costs))
  print(sum(weeks_count < 400) / count)
  hist(costs)
}

simulate(10000)
