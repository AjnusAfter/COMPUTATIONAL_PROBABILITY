# Estado 1: nenhum atendente disponível (ambos estão ocupados); 
# Estado 2, um atendente está disponível; 
# Estado 3, os dois atendentes estão disponíveis.


# nSamples <- 1000
# estadoInicial <- 2

set.seed(123)

# matriz de transição
P <- matrix(c(0.6, 0.3, 0.1,
            0.2, 0.5, 0.3,
            0.1, 0.3, 0.6), byrow = TRUE, nrow = 3)

# dim(P)
# P[2, ]
# length(P[2, ])

# número de simulações
nSamples <- 1000
estadoInicial <- 2
estados <- rep(0, nSamples)
estados[1] <- estadoInicial

# simulação da cadeia
for (i in 2:nSamples)
{
  estados[i] <- sample(c(1,2,3), 1, prob=P[estados[i-1], ])
}

# frequência relativa
frequencia.relativa <- table(estados) / length(estados)

barplot(frequencia.relativa, col=4, main ="Frequência Relativa dos Estados")



