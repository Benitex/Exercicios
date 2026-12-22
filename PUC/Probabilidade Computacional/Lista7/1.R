set.seed(123)

simulation <- function(sample_size) {
  plan_a_clients <- sample_size * 0.6
  plan_b_clients <- sample_size * 0.4

  sinister <- 0

  young_sinister_a <- sum(runif(plan_a_clients * 0.3) < 0.03)
  sinister <- sinister + young_sinister_a
  old_sinister_a <- sum(runif(plan_a_clients * 0.7) < 0.015)
  sinister <- sinister + old_sinister_a
  
  young_sinister_b <- sum(runif(plan_b_clients * 0.5) < 0.06)
  sinister <- sinister + young_sinister_b
  old_sinister_b <- sum(runif(plan_b_clients * 0.5) < 0.04)
  sinister <- sinister + old_sinister_b

  print((young_sinister_b + old_sinister_b) / sinister)  
  print((young_sinister_a + young_sinister_b) / sinister)
  print(young_sinister_b / (young_sinister_a + young_sinister_b))
}

simulation(1000000)
