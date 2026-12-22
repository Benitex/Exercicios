simulate <- function(people_count) {
  liers <- sum(runif(people_count) < 0.02)

  liers_identified <- sum(runif(liers) < 0.9)
  liers_not_identified <- liers - liers_identified

  falsely_accused <- sum(runif(people_count - liers) < 0.08)
  normal_guys <- (people_count - liers) - falsely_accused

  print(liers_identified / (liers_identified + falsely_accused))
  print(normal_guys / (liers_not_identified + normal_guys))
}
