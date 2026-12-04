simulacaoEvento <- function(n, nSamples)
{
  pessoas <- NULL
  
  item.i       <- 0    # LTLTLT...LT ou TLTLTL...TL
  item.ii      <- 0    # LLLL...TTTT
  item.iii     <- 0    # ......T
  item.iv      <- 0    # T...T
  
  for (i in 1:n)
  {
    # preenche vetor
    pessoas <- c(pessoas, "L", "T")     # LTLTLT...LT
  }
  
  for (i in 1:nSamples)
  {
    # sorteio da fila
    v <- sample(pessoas, 2 * n, replace = FALSE)
    
    # Evento 1: não há 2 lutadores consecutivos
    atende <- TRUE
    for (j in 1:(2*n-1))
    {
      if (v[j] == "L" & v[j] == v[j+1])
      {
        atende <- FALSE
        break
      }
    }
    if (atende) item.i <- item.i+1
    
    # Evento 2: as primeiras n pessoas são todos lutadores
    atende <- TRUE
    for (j in 1:n)
    {
      if (v[j] != "L")
      {
        atende <- FALSE
        break
      }
    }
    if (atende) item.ii <- item.ii+1
    
    # Evento 3: a pessoa na posição n é um treinador
    if (v[n] == "T") item.iii <- item.iii+1
    
    # Evento 4: a primeira e a última pessoa são "T"
    if (v[1] == "T" & v[2*n] == "T") item.iv <- item.iv+1
  }
    
  return (c(item.i/nSamples, item.ii/nSamples, item.iii/nSamples, item.iv/nSamples))
}

nSamples <- 10000
n <- 4
simulacaoEvento(n, nSamples)