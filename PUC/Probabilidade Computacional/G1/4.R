set.seed(123)

get_cost <- function(area) {
  400 * 2 * area
}

get_area <- function(number_of_points) {
  x <- runif(number_of_points)
  y <- runif(number_of_points)

  count <- 0

  for (i in 1:number_of_points) {
    if (x[i] > 0.5 & y[i] > 0.5) {

    } else if (sqrt(x[i] ^ 2 + y[i] ^ 2) < 1) {
      count <- count + 1
    }
  }

  return(count)
}

print(get_cost(get_area(1000) / 1000))
