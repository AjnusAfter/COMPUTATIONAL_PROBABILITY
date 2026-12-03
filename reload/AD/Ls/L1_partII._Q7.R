# A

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


# B

MOEDA <- function(U,p)
{
  n <- length(U)
  CC <- NULL
  
  for (i in 1:n)
  {
    if (U[i] < (1.0-p))
    {
      CC <- c(CC, 0) # cara
    }
    else
    {
      CC <- c(CC, 1) # coroa
    }
  }
  return (CC)
}

DADO_VICIADO <-function(U, l)
{
  n <- length(U)
  dado = NULL
  #l = 10
  
  for (i in 1:n)
  {
    for (j in 1:l)
    {
      prob <- ifelse (j == 2, 0,
                      ifelse(j < 2, as.double(j)/as.double(l-1), as.double(j-1)/as.double(l-1)))
      
      if (U[i] < prob)
      {
        dado <- c(dado, j)
        break
      }
    }
  }
  return (dado)
}

U_MOEDA <- LCG(x0, a, c, M, nSamples)
moeda <- MOEDA(U_MOEDA, 0.45)

U_DADO = runif(nSamples)
dado = DADO_VICIADO(U_DADO, l)

cara.e.seis <- 0
coroa.e.nove <- 0
oito <- 0
for (i in 1:nSamples)
{
  if ((moeda[i] == 0) && (dado[i] == 6)) cara.e.seis <- cara.e.seis+1
  if ((moeda[i] == 1) && (dado[i] == 9)) coroa.e.nove <- coroa.e.nove+1
  if (dado[i] == 8) oito <- oito+1
}

#cara.e.seis/nSamples
#coroa.e.nove/nSamples
#oito/nSamples

#i
pelo.menos.um <- (cara.e.seis + coroa.e.nove + oito) / nSamples
print(pelo.menos.um)

# ii
nenhum <- nSamples - (cara.e.seis + coroa.e.nove + oito)
pelo.menos.um <- 1 - nenhum / nSamples
print(pelo.menos.um)