set.seed(123)

get_active_passengers <- function(passengers_count) {
  passengers <- runif(passengers_count)
  chances <- runif(passengers_count, 0.9, 0.95)
  sum(passengers < chances)
}

get_passengers_that_accept_compensation <- function(passengers_count) {
  sum(runif(passengers_count) < 0.25)
}

total_flights <- 20 * 100
max_passengers <- 180

overbooking_count <- 0
total_overbooking_cost <- 0

costs_per_day <- c()
costs_up_to_this_day <- 0

total_passengers_left_behind <- 0
total_volunteers <- 0

for (flight in 1:total_flights) {
  passengers <- get_active_passengers(190)

  if (passengers > max_passengers) {
    passengers_left <- passengers - max_passengers

    overbooking_count <- overbooking_count + 1
    volunteers <- get_passengers_that_accept_compensation(passengers_left)

    total_passengers_left_behind <- total_passengers_left_behind + passengers_left
    total_volunteers <- total_volunteers + volunteers

    total_overbooking_cost <- total_overbooking_cost + volunteers * 1000
    total_overbooking_cost <- total_overbooking_cost + (passengers_left - volunteers) * 2500

    cost <- volunteers * 1000 + (passengers_left - volunteers) * 2500
    costs_up_to_this_day <- costs_up_to_this_day + cost
  }

  if (flight %% 20 == 0) {
    costs_per_day <- c(costs_per_day, costs_up_to_this_day)
    costs_up_to_this_day <- 0
  }
}

print(overbooking_count / total_flights)
print(total_overbooking_cost)
print(mean(costs_per_day))
print(total_volunteers)
print(total_passengers_left_behind - total_volunteers)
