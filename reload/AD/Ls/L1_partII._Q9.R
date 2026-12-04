pA <- 0.4
pB <- 0.6
# partida não empata
max.partidas <- 5 # até alguém alcançar 3 vitórias (2*3 - 1)
nSamples <- 100000


count.vitoria.A_campeonato <- 0; count.vitoria.B_campeonato <- 0
count.mais.de.tres.partidas <- 0
count.A.perde.2.primeiras.partidas <- 0
count.vitoria.A_campeonato_perdendo.2.primeiras <- 0


for (i in 1:nSamples)
{
  count.vitoria.A_partida <- 0; count.vitoria.B_partida <- 0
  A.perde.2.primeiras <- FALSE

  for (j in 1:max.partidas)
  {
    vencedor.partida <- sample(c("A","B"), 1, prob=c(pA, pB))
    
    if (vencedor.partida == "A")
    {
      count.vitoria.A_partida <- count.vitoria.A_partida+1
    }
    else 
    {
      count.vitoria.B_partida <- count.vitoria.B_partida+1
    }
    
    if (j == 2 & count.vitoria.B_partida == 2)
    {
      A.perde.2.primeiras <- TRUE
      count.A.perde.2.primeiras.partidas <- count.A.perde.2.primeiras.partidas+1
    }
    
    if (count.vitoria.A_partida == 3 | count.vitoria.B_partida == 3) break
  }
  if (j > 3) 
  {
    count.mais.de.tres.partidas <- count.mais.de.tres.partidas+1
  }
  
  if (count.vitoria.A_partida > count.vitoria.B_partida)
  {
    count.vitoria.A_campeonato <- count.vitoria.A_campeonato+1
    
    if(A.perde.2.primeiras)
    {
      count.vitoria.A_campeonato_perdendo.2.primeiras <- 
        count.vitoria.A_campeonato_perdendo.2.primeiras+1  
    }
  }
  else
  {
    count.vitoria.B_campeonato <- count.vitoria.B_campeonato+1
  }
}

# a
count.vitoria.A_campeonato / nSamples
count.vitoria.B_campeonato / nSamples

# b
count.mais.de.tres.partidas / nSamples

# c
count.vitoria.A_campeonato_perdendo.2.primeiras / count.A.perde.2.primeiras.partidas