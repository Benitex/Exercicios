dbinom(1, 10, 0.15)
dbinom(0, 10, 0.15)
pbinom(1, 10, 0.15)

mean(rbinom(10000, 10, 0.15) == 1)
mean(rbinom(10000, 10, 0.15) == 0)
mean(rbinom(10000, 10, 0.15) < 2)

plot(dbinom(0:10, 10, 0.15), type = 'h')

dhyper(2, 5, 15, 3)
1 - phyper(1, 5, 15, 3)
dhyper(0, 5, 15, 3)

mean(rhyper(10000, 5, 15, 3) == 2)
mean(rhyper(10000, 5, 15, 3) >= 2)
mean(rhyper(10000, 5, 15, 3) == 0)
