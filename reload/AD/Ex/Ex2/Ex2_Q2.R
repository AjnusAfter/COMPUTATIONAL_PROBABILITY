set.seed(123)

nEE <- 25; nSE <- 20; nCE <- 15; nALI <- 12; nAIE <- 8

# EE  <- sample(c(3,4,6),   1, prob=c(0.3,0.5,0.2))
# SE  <- sample(c(4,5,7),   1, prob=c(0.25,0.60,0.15))
# CE  <- sample(c(3,4,6),   1, prob=c(0.40,0.40,0.20))
# ALI <- sample(c(7,10,15), 1, prob=c(0.20,0.50,0.30))
# AIE <- sample(c(5,7,10),  1, prob=c(0.35,0.45,0.20))
# 
# FA              <- sample(c(1.05,1.15,1.25), 1, prob=c(0.2,0.6,0.2))
# produtividade   <- sample(c(4,5,6),          1, prob=c(0.2,0.6,0.2))
# custo.por.hora  <- sample(c(80,100,120),     1, prob=c(0.2,0.6,0.2))

nSamples <- 10000

PF.ajustado.total <- rep(0, nSamples)
tempo.semanas.total <- rep(0, nSamples)
custo.total <- rep(0, nSamples)

for (i in 1:nSamples)
{
  PF.nao.ajustado <- 0
  
  for (j in 1:nEE)
  {
    PF.nao.ajustado <- PF.nao.ajustado + sample(c(3,4,6),   1, prob=c(0.3,0.5,0.2)) 
  }
  for (j in 1:nSE)
  {
    PF.nao.ajustado <- PF.nao.ajustado + sample(c(4,5,7),   1, prob=c(0.25,0.60,0.15)) 
  }
  for (j in 1:nCE)
  {
    PF.nao.ajustado <- PF.nao.ajustado + sample(c(3,4,6),   1, prob=c(0.40,0.40,0.20)) 
  }
  for (j in 1:nALI)
  {
    PF.nao.ajustado <- PF.nao.ajustado + sample(c(7,10,15), 1, prob=c(0.20,0.50,0.30)) 
  }
  for (j in 1:nAIE)
  {
    PF.nao.ajustado <- PF.nao.ajustado + sample(c(5,7,10),  1, prob=c(0.35,0.45,0.20)) 
  }
   
  
  FA              <- sample(c(1.05,1.15,1.25), 1, prob=c(0.2,0.6,0.2))
  PF.ajustado     <- PF.nao.ajustado * FA
  
  produtividade   <- sample(c(4,5,6),          1, prob=c(0.2,0.6,0.2))
  custo.por.hora  <- sample(c(80,100,120),     1, prob=c(0.2,0.6,0.2))
  
  tempo.horas     <- PF.ajustado * produtividade
  tempo.semanas   <- tempo.horas / 40
  custo           <- tempo.horas * custo.por.hora
  
  PF.ajustado.total[i] <- PF.ajustado
  tempo.semanas.total[i] <- tempo.semanas
  custo.total[i] <- custo
}

# a) O valor médio esperado dos Pontos de Função Ajustados (PFA).
mean(PF.ajustado.total)

# b) O tempo médio em semanas (40h/semana) para o desenvolvimento.
mean(tempo.semanas.total)

# c) O custo médio do sistema.
mean(custo.total)

# d) A probabilidade de o custo ser menor que R$ 280.000,00.
mean (custo.total < 280000)

# e) A probabilidade de o tempo ser menor que 60 semanas.
mean(tempo.semanas.total < 60)

# f) Represente graficamente, por histogramas, as distribuições simuladas de Pontos de Função Ajustados, tempo
# (semanas) e custo (R$).
par(mfrow = c(1,3))

hist(PF.ajustado.total, breaks=30, col = 4, main="Distribuição de Pontos de Função Ajustados", xlab="PF ajustado")
hist(tempo.semanas.total, breaks=30, col = 3, main="Distribuição do Tempo (semanas)", xlab="Semanas")
hist(custo.total, breaks=30, col = 2, main="Distribuição do Custo (R$)", xlab="Custo (R$)")