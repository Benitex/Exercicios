set.seed(42)

get_new_results <- function(population) {
  number_of_contacts <- sample(c(3, 4, 5), population["S"], replace = T, prob = c(.10, .30, .60))

  for (person in 1:population["S"]) {
    encounters <- sample(c("S", "E", "I", "R"), number_of_contacts[person], replace = T, prob = population)

    encounters_with_infected <- runif(length(Filter(\(encounter) encounter == "I", encounters)))
    if (any(encounters_with_infected <= 0.05)) {
      population["S"] <- population["S"] - 1
      population["E"] <- population["E"] + 1
    }
  }

  new_infected <- Filter(\(chance) chance <= 0.2, runif(population["E"]))
  population["E"] <- population["E"] - length(new_infected)
  population["I"] <- population["I"] + length(new_infected)

  new_recovered <- Filter(\(chance) chance <= 0.1, runif(population["I"]))
  population["I"] <- population["I"] - length(new_recovered)
  population["R"] <- population["R"] + length(new_recovered)

  return(population)
}

simulation_round <- function(number_of_days) {
  population <- c("S" = 9990, "E" = 0, "I" = 10, "R" = 0)
  duration <- 0
  max_duration <- duration
  max_infections <- 0

  infected <- c()
  exposed <- c()
  susceptible <- c()
  recovered <- c()

  for (day in 1:number_of_days) {
    if (population["I"] > max_infections) max_infections <- population["I"]
    if (population["I"] > 0 | population["E"] > 0) {
      duration <- duration + 1
    } else {
      if (duration > max_duration) max_duration <- duration
      duration <- 0
    }

    infected <- c(infected, population["I"])
    exposed <- c(exposed, population["E"])
    susceptible <- c(susceptible, population["S"])
    recovered <- c(recovered, population["R"])

    plot(1:number_of_days, infected, type = "l", col = "red", ylab = "Infectados")
    lines(1:number_of_days, exposed, col = "yellow", ylab = "Expostos")
    lines(1:number_of_days, susceptible, col = "black", ylab = "Suscetiveis")
    lines(1:number_of_days, recovered, col = "green", ylab = "Recuperados")
    
    population <- get_new_results(population)
  }

  total <- population["I"] + population["R"]
}

number_of_days <- 51
