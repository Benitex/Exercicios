brazil <- dhyper(0, 2, 8, 3)
italy <- dhyper(0, 3, 7, 4)
1 - brazil * italy

n <- 10000
mean(rhyper(n, 2, 8, 3) >= 1 | rhyper(n, 3, 7, 4) >= 1)
