simulations_count <- 1000

simulate_points <- function(number_of_points) {
  x <- sample(0:1000, number_of_points, replace = TRUE)
  y <- sample(0:1000, number_of_points, replace = TRUE)
  lapply(1:number_of_points, \(index) c(x[index], y[index]))
}

is_in_circle_section <- function(point, circle_center, radius = 1000) {
  distance <- sqrt((circle_center[1] - point[1])^2 + (circle_center[2] - point[2])^2)
  distance <= radius
}

final_price <- function(area) {
  area * 200 * 12
}

final_price(length(Filter(
  \(point) is_in_circle_section(point, c(0, 1000)) && is_in_circle_section(point, c(1000, 0)),
  simulate_points(simulations_count)
)) / simulations_count)
