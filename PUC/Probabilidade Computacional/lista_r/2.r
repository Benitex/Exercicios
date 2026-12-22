chance_of_a <- length(Filter(a_condition, simulate(1000)))

a_condition <- function(round) (round[1] == "heads" && round[2] == "tails") || (round[1] == "tails" && round[2] == "heads")

chance_of_b <- length(Filter(b_condition, simulate(1000)))

b_condition <- function(round) round[2] == "tails" && round[3] == "tails"

coin_round <- function() sample(c("heads", "tails"), 3, prob = c(2/5, 3/5), replace = TRUE)

simulate <- function(number_of_rounds) lapply(1:number_of_rounds, function(index) coin_round())
