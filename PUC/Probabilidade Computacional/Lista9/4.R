atLeast1 <- 1 - dbinom(0, 20, 0.08)
exactly2 <- dbinom(2, 20, 0.08)
exactly2 / atLeast1

dhyper(0, 19, 6, 5)

dgeom(2, 0.9)

tries <- rgeom(100000, 0.9)
mean(tries > 3)
