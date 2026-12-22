simulation <- function(collectables_amount, ghosts_amount) {
  pacman_position <- c(1, 1)
  ghost_positions <- get_random_positions(ghosts_amount)
  collectable_positions <- get_random_positions(collectables_amount)

  while (length(collectable_positions) > 0 & !is_pacman_with_ghost(pacman_position, ghost_positions)) {
    pacman_position <- get_new_position(pacman_position)
    ghost_positions <- lapply(ghost_positions, get_new_position)

    for (collectable in collectable_positions) {
      if (all(pacman_position == collectable)) {
        collectable_positions <- Filter(\(position) !all(position == collectable), collectable_positions)
      }
    }
  }

  return(length(collectable_positions) == 0)
}

get_random_positions <- function(amount) {
  lapply(1:amount, \(element) c(sample(2:11), sample(2:11)))
}

is_pacman_with_ghost <- function(pacman_position, ghost_positions) {
  length(Filter(\(ghost) all(pacman_position == ghost), ghost_positions)) > 0
}

get_new_position <- function(from_position) {
  x = from_position[1]
  y = from_position[2]
  valid_positions <- list()
  if (x > 1) valid_positions <- append(valid_positions, list(c(x - 1, y)))
  if (x < 11) valid_positions <- append(valid_positions, list(c(x + 1, y)))
  if (y > 1) valid_positions <- append(valid_positions, list(c(x, y - 1)))
  if (y < 11) valid_positions <- append(valid_positions, list(c(x, y + 1)))

  return(sample(valid_positions, 1)[[1]])
}

number_of_samples <- 1000

results <- Filter(\(n) simulation(4, 3), 1:number_of_samples)
length(results) / number_of_samples
