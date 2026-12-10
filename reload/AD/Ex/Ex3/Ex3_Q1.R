LCG <- function(seed, a, c, M, nSamples)
{
  x <- seed
  u <- NULL
  
  for (i in 1:nSamples)
  {
    nx <- (a*x + c) %% M
    u  <- c(u, as.double(nx)/as.double(M))
    x  <- nx
  }
  return (u)
}

MOEDA <- function(U,p)
{
  n  <- length(U)
  CC <- NULL
  
  for (i in 1:n)
  {
    if (U[i] < (1.0 - p))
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

# LM <- function(U, n, p)
# {
#   coefs  <- MOEDA(U[1:n], p)
#   numero <- 0
#   u <- rep(0,n)
#   
#   for (j in 1:n)
#   {
#     for (i in n:1)
#     {
#       numero <- numero + coefs[i]*2**(i-1)
#     }
#     u[j] <- numero/(2**n - 1)
#   }
#   return (u)
# }

LM_10 <- function(nSamples)
{
  b <- c (2^9, 2^8, 2^7, 2^6, 2^5, 2^4, 2^3, 2^2, 2^1, 2^0)  # 10 moedas
  total.numero <- 2^10 - 1                                   # 10 moedas
  u <- NULL
  
  for (i in 1:nSamples)
  {
    a <- sample(c(0,1), 10, replace=T)
    numero <- sum(a * b)
    u <- c(u, as.double(numero) / as.double(total.numero))
  }
  
  return(u)
}

# a
nSamples <- 10000
a  <- 39373
c  <- 0
M  <- 2**31 - 1
x1 <- 3
x2 <- 123

U1 <- LCG(x1, a, c, M, nSamples)
U2 <- LCG(x2, a, c, M, nSamples)

CC1 <- MOEDA(U1, 0.5)
CC2 <- MOEDA(U2, 0.5)

count.cara.e.coroa <- 0 # cara e coroa OU coroa e cara
for (i in 1:nSamples)
{
  if (CC1[i] != CC2[i]) count.cara.e.coroa <- count.cara.e.coroa+1
}
count.cara.e.coroa


# b

nSamples <- 10000

D8 <- function(U)
{
  n <- length(U)
  dado <- NULL
  
  for (i in 1:n)
  {
    dado <- c(dado, ifelse (U[i] < 1.0/8.0, 1,
                    ifelse (U[i] < 2.0/8.0, 2,
                    ifelse (U[i] < 3.0/8.0, 3,
                    ifelse (U[i] < 4.0/8.0, 4,
                    ifelse (U[i] < 5.0/8.0, 5,
                    ifelse (U[i] < 6.0/8.0, 6,
                    ifelse (U[i] < 7.0/8.0, 7, 
                    8))))))))  
  }
  return (dado)
}

U1 <- LCG(x1, a, c, M, nSamples)
U2 <- runif(nSamples)

CC <- MOEDA(U1, 0.5)
DADO <- D8(U2)

coroa.e.cinco <- 0
for (i in 1:nSamples)
{
  if (CC[i] == 1 && DADO[i] == 5) coroa.e.cinco <- coroa.e.cinco+1
}
coroa.e.cinco

# c
D8_VICIADO <- function(U)
{
  n <- length(U)
  dado <- NULL
  
  for (i in 1:n)
  {
    dado <- c(dado, ifelse (U[i] < 1.0/7.0, 1,
                    ifelse (U[i] < 2.0/7.0, 2,
                    ifelse (U[i] < 3.0/7.0, 4,
                    ifelse (U[i] < 4.0/7.0, 5,
                    ifelse (U[i] < 5.0/7.0, 6,
                    ifelse (U[i] < 6.0/7.0, 7,
                    8)))))))
  }
  return (dado)
}

nSamples <- 10000

U1 <- LCG(x1, a, c, M, nSamples)
U_LM <- LM_10(nSamples)

CC <- MOEDA(U1, 0.5)
DADO <- D8_VICIADO(U_LM)

coroa.e.oito <- 0
for (i in 1:nSamples)
{
  if (CC[i] == 1 && DADO[i] == 8) coroa.e.oito <- coroa.e.oito+1
}
coroa.e.oito


# d
nSamples <- 10000

U1 <- runif(nSamples)
U_LM <- LM_10(nSamples)

CC <- MOEDA(U1, 0.45)
DADO <- D8(U_LM)

count <- 0
for (i in 1:nSamples)
{
  if (CC[i] == 1 && DADO[i] == 7) count <- count+1
  else if ((CC[i] == 0) && ((DADO[i] == 1) || (DADO[i] == 4))) count <- count+1
}
count/nSamples