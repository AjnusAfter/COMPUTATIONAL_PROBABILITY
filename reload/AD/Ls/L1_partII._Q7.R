LCG <- function(seed, a, c, M, nSamples)
{
  x <- seed
  u <- NULL
  
  for (i in 1:nSamples)
  {
    nx <- (a*x + c) %% M
    u  <- c(u, as.double(nx) / as.double(M))
    x <- nx
  }
  
  return (u)
}

DADO <-function(U, l)
{
  n <- length(U)
  dado = NULL
  #l = 10
  
  for (i in 1:n)
  {
    for (j in 1:l)
    {
      if (U[i] < as.double(j)/as.double(l))
      {
        dado <- c(dado, j)
        break
      }
    }
  }
  return (dado)
}

a        <- 39373
c        <- 0
M        <- 2**31 -1
x0       <- 3
nSamples <- 1000
l <- 10

U = LCG(x0, a, c, M, nSamples)
dado = DADO(U, l)
cores = rep("green", l); cores[5] = "red"
barplot(table(dado), col = cores)

sum(dado==5)