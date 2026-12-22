# a)

lcg <- function(generated_numbers_count, seed, a, c, m) {
  if (generated_numbers_count == 1) return(c(seed))

  previous_numbers <- lcg(generated_numbers_count - 1, seed, a, c, m)
  next_number <- (a * previous_numbers[length(previous_numbers)] + c) %% m

  return(c(previous_numbers, next_number))
}

lcg <- function(generated_numbers_count, seed, a, c, m) {
  generated_numbers_count <- generated_numbers_count - 1
  generated_numbers <- c(seed)

  if (generated_numbers_count == 0) return(generated_numbers)

  for (i in 1:generated_numbers_count) {
    next_number <- (a * generated_numbers[length(generated_numbers)] + c) %% m
    generated_numbers = c(generated_numbers, next_number)
  }

  return(generated_numbers)
}

heads_or_tails <- function(n, seed, tails_chance = 0.5) {
  max_value = 11
  numbers <- lcg(n, seed, 6, 0, max_value)

  return(lapply(numbers, \(number) number <= max_value * tails_chance))
}

coin1 <- heads_or_tails(10000, 1)
coin2 <- heads_or_tails(10000, 2)

heads1 <- Filter(\(result) result == F, coin1)
heads2 <- Filter(\(result) result == F, coin2)
length(heads1)
length(heads2)

# b)

dice <- function(throws_amount, sides_amount) {
  results <- runif(throws_amount)

  return(lapply(results, function(result) {
    for (i in 1:sides_amount) {
      if (result < i / sides_amount) return(i)
    }
  }))
}

coin <- heads_or_tails(10000, 5)

dice_throws <- dice(10000, 8)

count <- 0
for (throw in 1:10000) {
  if (dice_throws[throw] == 5 & coin[throw] == T) {
    count <- count + 1
  }
}
count

# c)

lm <- function(coin_throws_amount) {
  coin_throws <- sample(c(0, 1), coin_throws_amount, replace = T)

  number <- 0
  for (i in 1:coin_throws_amount) {
    if (coin_throws[i] == T) number <- number + 2 ^ (i - 1)
  }

  return(number / ((2 ^ coin_throws_amount) - 1))
}

broken_dice <- function(throws_amount) {
  results <- lapply(1:throws_amount, \(n) lm(10))

  return(sapply(results, function(result) {
    for (i in 1:8) {
      while (result > 2 / 8 & result <= 3 / 8) {
        result = runif(1)
      }
      if (result <= i / 8) return(i)
    }
  }))
}

dice_results <- broken_dice(10000)
coin_results <- heads_or_tails(10000, 1)

count <- 0
for (throw in 1:10000) {
  if (coin_results[throw] == F & dice_results[throw] == 8) count <- count + 1
}
count

# d)

coin_throws <- heads_or_tails(10000, 123, 0.55)
dice_rolls <- dice(10000, 8)

count <- 0
for (throw in 1:10000) {
  if (coin_throws[throw] == T) {
    if (dice_rolls[throw] == 1 | dice_rolls[throw] == 4) count <- count + 1
  } else if (dice_rolls[throw] == 7) {
    count <- count + 1
  }
}
print(count)
