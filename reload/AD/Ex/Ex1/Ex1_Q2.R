# A cada hora de operação: 
#  existe uma chance de ocorrer uma falha total inesperada do componente
#  o componente sofre um tipo de desgaste aleatório:
#     Tipo       Redução de vida útil       Probabilidade       Custo de substituição
#     Leve             0.01                     70%                     R$ 400
#     Moderado         0.03                     20%                     R$ 500
#     Severo           0.07                     10%                     R$ 700

set.seed(123)
nSamples <- 1000
nHoras <- 720

pFalhaTotal <- 0.002
custoFalhaTotal <- 2000

desgasteLeve <- c(0.01 , 0.7, 400)
desgasteModerado <- c(0.03 , 0.2, 500)
desgasteSevero <- c(0.07 , 0.1, 700)


vetor.substituicoes.por.simulacao <- rep(0, nSamples)
vetor.custos.por.simulacao <- rep(0, nSamples)
count.falhas.totais <- 0
# 1000 simulações
for (i in 1:nSamples)
{
  count.substituicoes.por.simulacao <- 0
  count.custo.por.simulacao <- 0
  vida.util <- 1.0
  
  # 720 horas
  for (j in 1:nHoras)
  {
    # sorteia falha total aleatória
    falha.total <- runif(1) <= pFalhaTotal
    
    if (falha.total)  
    {
      vida.util <- 0; 
      count.falhas.totais <- count.falhas.totais+1
    }
    else
    {
      desgaste <- sample(c("L","M","S"), 1, prob=c(desgasteLeve[2], 
                            desgasteModerado[2], desgasteSevero[2]))
      
      if      (desgaste == "L")  vida.util <- vida.util - desgasteLeve[1]
      else if (desgaste == "M")  vida.util <- vida.util - desgasteModerado[1]
      else                       vida.util <- vida.util - desgasteSevero[1]
    }
    
    if (vida.util <= 0)
    {
      if (falha.total) custo <- custoFalhaTotal
      else
      {
        custo <- ifelse(desgaste == "L", desgasteLeve[3],
                        ifelse(desgaste == "M", desgasteModerado[3], 
                               desgasteSevero[3]))
      }
      
      count.custo.por.simulacao <- count.custo.por.simulacao + custo  
      vida.util <- 1.0  
      count.substituicoes.por.simulacao <- count.substituicoes.por.simulacao+1
    }
  }
  vetor.substituicoes.por.simulacao[i] <- vetor.substituicoes.por.simulacao[i] + 
   count.substituicoes.por.simulacao
  vetor.custos.por.simulacao[i] <- vetor.custos.por.simulacao[i] +
    count.custo.por.simulacao
}

# a) A média de substituições por simulação. 
sum(vetor.substituicoes.por.simulacao) / nSamples

# b) O custo médio total por simulação.
sum(vetor.custos.por.simulacao) / nSamples

# c) O número médio de falhas totais aleatórias.
sum(count.falhas.totais)/ nSamples
