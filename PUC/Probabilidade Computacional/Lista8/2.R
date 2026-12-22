dbinom(3, 10, 0.1)
1 - pbinom(2, 10, 0.1)
pbinom(4, 10, 0.1)

dist <- dbinom(1:10, 10, 0.1)
plot(dist, t = 'h')

mean(rbinom(10000, 10, 0.1) == 3)
mean(rbinom(10000, 10, 0.1) > 2)
mean(rbinom(10000, 10, 0.1) <= 4)
