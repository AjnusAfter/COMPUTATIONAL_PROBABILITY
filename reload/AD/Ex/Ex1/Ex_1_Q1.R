LCG <-function(seed, a, c, M, nSamples)
{
  x <- seed
  u <- NULL
  
  for (i in 1:nSamples)
  {
    nx <- (a*x + c) %% M
    u <-c(u, as.double(nx)/as.double(M))
    x <- nx
  }
  
  return (u)
}

a  <- 39373
c  <- 0
M  <- 2**31 - 1
x0 <- 3
nSamples <- 30

U <- LCG(x0, a, c, M, nSamples)

limites.inf <- c(10, 5, 8) 
limites.sup <- c(20, 15, 18) 

cat("------------------\n")
for (i in 1:10)
{
  forca        <- limites.inf[1] + U[i]    * (limites.sup[1]-limites.inf[1])
  agilidade    <- limites.inf[2] + U[i+10] * (limites.sup[2]-limites.inf[2])
  inteligencia <- limites.inf[3] + U[i+20] * (limites.sup[3]-limites.inf[3])
  
  
  cat(sprintf("Personagem %d:\n", i))
  cat(sprintf("Força: %.1f\n", forca))
  cat(sprintf("Agilidade: %.1f\n", agilidade))
  cat(sprintf("Inteligência: %.1f\n", inteligencia))
  cat("------------------\n")
}

# B

U <- runif(nSamples)

cat("------------------\n")
for (i in 1:10)
{
  forca        <- limites.inf[1] + U[i]    * (limites.sup[1]-limites.inf[1])
  agilidade    <- limites.inf[2] + U[i+10] * (limites.sup[2]-limites.inf[2])
  inteligencia <- limites.inf[3] + U[i+20] * (limites.sup[3]-limites.inf[3])
  
  
  cat(sprintf("Personagem %d:\n", i))
  cat(sprintf("Força: %.1f\n", forca))
  cat(sprintf("Agilidade: %.1f\n", agilidade))
  cat(sprintf("Inteligência: %.1f\n", inteligencia))
  cat("------------------\n")
}

