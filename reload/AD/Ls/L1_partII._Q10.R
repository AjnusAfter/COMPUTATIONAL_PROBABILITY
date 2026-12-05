quantia.rodada <- 1    # dólar
quantias.inicial <- c(150, 70, 240)
probs.vitoria <- c(0.3, 0.4, 0.3)

nJogadores <- length(quantias.inicial)

# A
nRodadas <- 1000

simula.campeonato <- function(nRodadas, quantias, probs) 
{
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

campeonato <- simula.campeonato(nRodadas, quantias.inicial, probs.vitoria)

sprintf("Pedro = %d", campeonato[1])
sprintf("Simone = %d", campeonato[2])
sprintf("Ivo = %d", campeonato[3])

sum(campeonato)  # tem que retornar 460


# B
nCampeonatos <- 100
campeonatos <- NULL
jogador.sem.dinheiro.algum <- 0
for (i in 1:nCampeonatos)
{
  campeonato <- simula.campeonato(nRodadas, quantias.inicial, probs.vitoria)
  
  # se alguém ficar sem dinheiro
  if (min(campeonato) <= 0)
  {
    jogador.sem.dinheiro.algum <- jogador.sem.dinheiro.algum+1
  }
  
  campeonatos <-c(campeonatos, campeonato)
}

# para cálculo das médias
quantias.total.campeonatos <- rep(0, nJogadores)

# avança de campeonato em campeonato, de acordo com número de jogadores
for (quantia.total.um in seq(1, length(campeonatos), by = nJogadores))
{
  # num mesmo campeonato
  for (i in seq_len(nJogadores))
  {
    quantias.total.campeonatos[i] <- quantias.total.campeonatos[i] +
      campeonatos[quantia.total.um+i-1]
  }
}

for (i in 1:nJogadores)
{
  media <- quantias.total.campeonatos[i]/nCampeonatos
  print(sprintf("A média do jogador %d é: US$ %.2f", i, media))
}

print(sprintf("Em %d torneios pelo menos um jogador ficou sem dinheiro algum.", 
      jogador.sem.dinheiro.algum))