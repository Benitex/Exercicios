n <- 1000

d1 <- rpois(n, 30/7)
d2 <- rpois(n, 30/7)
d3 <- rpois(n, 30/7)
d4 <- rpois(n, 30/7)
d5 <- rpois(n, 30/7)

mean(d1 > 3 & d2 > 3 & d3 > 3 & d4 > 3 & d5 > 3)

mean(d1 > 3 | d2 > 3 | d3 > 3 | d4 > 3 | d5 > 3)
