simulation <- function(number_of_rounds) {
  state <- 2

  states <- c(0, 1, 0)
  
  for (round in 1:number_of_rounds) {
    state <- update_state(state)
    states[state] <- states[state] + 1
  }

  print(state)
  print(states)
}

update_state <- function(from_state) {
  if (from_state == 1) {
    return(sample(1:3, 1, prob = c(0.6, 0.3, 0.1)))
  } else if (from_state == 2) {
    return(sample(1:3, 1, prob = c(0.2, 0.5, 0.3)))
  } else if (from_state == 3) {
    return(sample(1:3, 1, prob = c(0.1, 0.3, 0.6)))
  }
}

simulation(100)
