quantia.rodada <- 1    # dólar
quantias.inicial <- c(150, 70, 240)
probs.vitoria <- c(0.3, 0.4, 0.3)

# A
nRodadas <- 1000

simulador <- function(nRodadas, quantias, probs) 
{
  nJogadores <- length(quantias)
  jogadores <- seq(1:nJogadores)
  quantias.final <- quantias
  for (i in 1:nRodadas)
  {
    # se alguém não puder pagar o pingo (1), pára
    if (any(quantias.final < quantia.rodada)) break
    # pingo na mesa
    quantias.final <- quantias.final - quantia.rodada
    # sorteia vencedor
    vencedor.rodada <- sample(jogadores, 1, prob=probs)
    # vencedor leva tudo
    quantias.final[vencedor.rodada] <- quantias.final[vencedor.rodada] + 
      nJogadores*quantia.rodada
  
  }
  return(quantias.final)
}

campeonato <- simulador(nRodadas, quantias.inicial, probs.vitoria)

sprintf("Pedro = %d", campeonato[1])
sprintf("Simone = %d", campeonato[2])
sprintf("Ivo = %d", campeonato[3])

sum(campeonato)  # tem que retornar 460