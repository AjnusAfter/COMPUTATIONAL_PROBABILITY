# Created on Mon Oct 26 12:21:14 2026
# @author: ajna

geraAleatoriaDiscreta <- function(p, nSamples) {
  x <- numeric(nSamples)
  u <- runif(nSamples)
  n <- length(p)
  
  for (i in seq_len(nSamples)) {
    somaProb <- p[1]
    
    for (j in seq_len(n)) {
      if (u[i] <= somaProb) {
        x[i] <- j - 1          # j - 1 para manter os valores 0, 1, 2 do Python
        break
      }
      if (j < n) somaProb <- somaProb + p[j + 1]
    }
  }
  
  return(x)
}

nSamples <- 10000
p <- c(0.2, 0.5, 0.3)
U <- geraAleatoriaDiscreta(p, nSamples)

gap    <- 1                                          # valores inteiros
breaks <- seq(0, length(p)) - gap / 2               # -0.5, 0.5, 1.5, 2.5
hist(U, breaks = breaks, border = "black", col = "orange",
     main = "Histograma")