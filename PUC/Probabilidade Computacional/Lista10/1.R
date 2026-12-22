dpois(7, 10)

1 - dpois(0, 10 / 60 * 6)

1 / 10

1 - pexp(15/60, 10)

plot(dpois(0:20, 10), type = 'h')

values <- seq(0, 1, length = 1000)
plot(dexp(values, 10), type = 'l')

(1 - pexp(15/60, 10)) / (1 - pexp(5/60, 10))
