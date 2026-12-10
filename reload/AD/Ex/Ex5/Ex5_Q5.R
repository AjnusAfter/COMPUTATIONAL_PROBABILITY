#!/usr/bin/env Rscript
# -*- coding: utf-8 -*-
# Created on Mon Oct 26 23:47:59 2026
# @author: ajna
# Tradução para R da simulação de desgaste, falhas e substituições

set.seed(123)

nSamples   <- 1000
totalHoras <- 720
a          <- 0.0005
b          <- 0.004

listaSubstituicoes     <- numeric(nSamples)   # para a: média de substituições
listaCustos            <- numeric(nSamples)   # para b: custo médio por simulação
totalFalhasInesperadas <- 0

for (s in seq_len(nSamples)) {
  vidaRestante  <- 1.0
  substituicoes <- 0
  custoTotal    <- 0
  
  for (h in seq_len(totalHoras)) {
    # verificar falha total inesperada
    pFalhaTotalInesperada <- a + b * (1 - vidaRestante)
    
    if (runif(1) < pFalhaTotalInesperada) {
      substituicoes          <- substituicoes + 1
      totalFalhasInesperadas <- totalFalhasInesperadas + 1
      custoTotal             <- custoTotal + 2000
      vidaRestante           <- 1.0      # reset
      next                               # equivale ao continue do Python
    }
    
    # sorteia desgaste
    u <- runif(1)
    
    if (u < 0.70) {
      reducao           <- 0.01
      custoSubstituicao <- 300
    } else if (u < 0.90) {
      reducao           <- 0.03
      custoSubstituicao <- 400
    } else {
      reducao           <- 0.06
      custoSubstituicao <- 800
    }
    
    # aplica desgaste
    vidaRestante <- vidaRestante - reducao
    
    # precisa substituir por desgaste?
    if (vidaRestante <= 0) {
      substituicoes <- substituicoes + 1
      custoTotal    <- custoTotal + custoSubstituicao
      vidaRestante  <- 1.0      # reset
    }
  }
  
  listaSubstituicoes[s] <- substituicoes
  listaCustos[s]        <- custoTotal
}

mediaFalhasInesperadas <- totalFalhasInesperadas / nSamples

cat("Média de substituições por simulação:", mean(listaSubstituicoes), "\n")
cat("Custo médio total por simulação: R$", mean(listaCustos), "\n")
cat("Número médio de falhas totais aleatórias:", mediaFalhasInesperadas, "\n")
