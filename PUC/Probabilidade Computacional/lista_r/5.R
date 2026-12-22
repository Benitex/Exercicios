received_maintenance <- function() {
  return(runif(1) <= 0.4)
}

has_problems <- function(received_maintenance) {
  if (runif(1) <= 0.04) return(TRUE);
  if (runif(1) <= 0.04) return(TRUE);

  if (received_maintenance) {
    if (runif(1) <= 0.03) return(TRUE);
    if (runif(1) <= 0.03) return(TRUE);
  } else {
    if (runif(1) <= 0.06) return(TRUE);
    if (runif(1) <= 0.06) return(TRUE);
  }

  return(FALSE);
}

simulate <- function() {
  number_of_simulations = 1000
  machines_with_problems = length(Filter(function(machine) has_problems(received_maintenance()), 1:number_of_simulations))
  chance = machines_with_problems / number_of_simulations
}

simulate_without_maintenance <- function() {
  number_of_simulations = 1000
  machines_with_problems = length(Filter(function(machine) has_problems(FALSE), 1:number_of_simulations))
  chance = machines_with_problems / number_of_simulations
}

simulate_with_maintenance <- function() {
  number_of_simulations = 1000
  machines_with_problems = length(1:number_of_simulations[has_problems(TRUE)])
  chance = machines_with_problems / number_of_simulations
}

print(simulate_with_maintenance())
