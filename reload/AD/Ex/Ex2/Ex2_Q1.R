set.seed(123)

PF.nao.ajustado <- 3500
#nCaracteristicas <- 14
#notas <- c(0,1,2,3,4,5)

# FA <- 0.65 + 0.01 * sum(caracteristicas)
# PF.ajustado <- PF.nao.ajustado * FA

nSamples <- 10000

PF.ajustado.total         <- rep(0, nSamples)
tempo.semanas.total       <- rep(0, nSamples)
custo.total               <- rep(0, nSamples)

for (i in 1:nSamples)
{
  distrib.dados   <- sample(c(2,3,4),   1, prob=c(0.2,0.6,0.2))
  req.desempenho  <- sample(c(3,4,5),   1, prob=c(0.1,0.7,0.2))
  reusabilidade   <- sample(c(1,2,3),   1, prob=c(0.1,0.7,0.2))
  complex.process <- sample(c(2,3,4,5), 1, prob=c(0.1,0.6,0.2,0.1))
  
  outras <- 0
  for (j in 1:10)
  {
    outras <- outras + sample(c(1,2,3), 1, prob=c(0.2,0.6,0.2))
  }
  
  somaCaracteristicas <- distrib.dados + req.desempenho + reusabilidade + complex.process + outras
  FA <- 0.65 + 0.01 * somaCaracteristicas
  PF.ajustado <- PF.nao.ajustado * FA
  
  # produtividade (h/PF) e custo por hora
  produtividade    <- sample(c(4,5,6), 1, prob=c(0.2,0.7,0.1))
  custo.por.hora   <- sample(c(80,100,120), 1, prob=c(0.2,0.6,0.2))
  
  tempo.horas   <- PF.ajustado * produtividade
  tempo.semanas <- tempo.horas/40
  custo         <- tempo.horas * custo.por.hora
  
  PF.ajustado.total[i]   <- PF.ajustado
  tempo.semanas.total[i] <- tempo.semanas
  custo.total[i]         <- custo
}

# a) O valor médio esperado de 𝑃𝐹𝑎𝑗𝑢𝑠𝑡𝑎𝑑𝑜 .
mean(PF.ajustado.total)

# b) O tempo médio em semanas (40h/semana) para o desenvolvimento.
mean(tempo.semanas.total)

# c) O custo médio do sistema.
mean(custo.total)

# d) A probabilidade de o custo ser menor que R$ 1.500.000,00.
mean(custo.total < 1500000)

# e) A probabilidade de o tempo ser menor que 450 semanas.
mean(tempo.semanas.total < 450)

# f) Represente graficamente, por histogramas, as distribuições simuladas de 𝑃𝐹𝑎𝑗𝑢𝑠𝑡𝑎𝑑𝑜 , tempo (semanas) e custo (R$).
par(mfrow= c(1,3))

hist(PF.ajustado.total, breaks=30, col=2, main="Distribuição do PF ajustado", xlab="PF ajustado")
hist(tempo.semanas.total, breaks=30, col=3, main="Distribuição do Tempo (semanas)", xlab="Tempo (semanas)")
hist(custo.total, breaks=30, col=4, main="Distribuição do Custo (R$)", xlab="Custo (R$)")