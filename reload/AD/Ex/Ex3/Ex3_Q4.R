#!/usr/bin/env Rscript
# -*- coding: utf-8 -*-
# Created on Mon Oct 19 19:49:22 2026
# @author: ajna


LCG <- function(seed, a, c, M, nSamples)
{
  x <- seed
  u <- NULL
  
  for (i in 1:nSamples)
  {
    nx <- (a * x + c) %% M
    u <- c(u,as.double(nx) / as.double(M))
    x <- nx
  }
  
  return(u)
}

a  <- 39373
c  <- 0
M  <- 2^31 - 1
x0 <- 3

nSamples <- 100

LCG_temperatura <- LCG(x0,     a, c, M, nSamples)
LCG_umidadeAr   <- LCG(x0 + 1, a, c, M, nSamples)   # seed diferente
LCG_umidadeSolo <- LCG(x0 + 2, a, c, M, nSamples)   # seed diferente

#6 preenche os vetores (operação vetorizada, sem laço)
vetorTemperatura <- 15  + LCG_temperatura * (35  - 15)
vetorUmidadeAr   <- 0.3 + LCG_umidadeAr   * (0.9 - 0.3)
vetorUmidadeSolo <- 0.2 + LCG_umidadeSolo * (0.8 - 0.2)

#7 calcula as médias a partir dos vetores
mediaTemperatura <- mean(vetorTemperatura)
mediaUmidadeAr   <- mean(vetorUmidadeAr) * 100
mediaUmidadeSolo <- mean(vetorUmidadeSolo) * 100

#8 imprime as médias
cat(sprintf("O valor médio da Temperatura é: %.2f°C.\n", mediaTemperatura))
cat(sprintf("O valor médio da Umidade do Ar é: %.2f%%.\n", mediaUmidadeAr))
cat(sprintf("O valor médio da Umidade do Solo é: %.2f%%.\n", mediaUmidadeSolo))