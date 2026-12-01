
simula.estudo <- function()
{
  count <- 0
  v <- rep(0,11)  # 11 resultados possíveis 2 a 12
  total <- sum(v)
  
  while(total != 11)
  {
    count <- count +1
    d1 <- sample(c(1,2,3,4,5,6), 1)
    d2 <- sample(c(1,2,3,4,5,6), 1)
    resultado <- d1 + d2
    
    if (v[resultado-1] == 0)
    {
      v[resultado-1] = 1     # coloca 1 se saiu pelo menos uma vez
    }
    total <- sum(v)         # todos os 11 resultados possíveis foram gerados ao menos 1 vez
  }
  return(count)
}

vetor <- c()
nSamples <- 10000

for (i in 1:nSamples)
{
  vetor <- c(vetor, simula.estudo())
}

print(mean(vetor))