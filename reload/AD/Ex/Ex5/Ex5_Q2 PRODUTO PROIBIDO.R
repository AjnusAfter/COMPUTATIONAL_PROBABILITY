#!/usr/bin/env Rscript
# -*- coding: utf-8 -*-
# Created on Sat Oct 24 19:42:25 2026
# @author: ajna
# Tradução para R da simulação de Monte Carlo (probabilidade condicional / Bayes)

# set.seed(42)   # descomente para ter resultados reprodutíveis

naoApresentam                          <- 0.92
apresentam                             <- 0.08

apresentam_avaliadasAsApresentam       <- 0.95
apresentam_avaliadasAsNaoApresentam    <- 0.05

naoApresentam_avaliadasAsApresentam    <- 0.15
naoApresentam_avaliadasAsNaoApresentam <- 0.85

nSamples <- 10000

#A
nAvaliadasAsNaoApresentam <- 0
nRealmenteNaoApresentam   <- 0
#B
nAvaliadasAsApresentam    <- 0
nRealmenteApresentam      <- 0

for (k in seq_len(nSamples)) {
  # sorteia situação real
  naoApresenta <- runif(1) < naoApresentam
  
  # sorteia avaliação do equipamento
  if (naoApresenta) {
    avaliadoAsNaoApresenta <- runif(1) < naoApresentam_avaliadasAsNaoApresentam
  } else {
    avaliadoAsNaoApresenta <- runif(1) < apresentam_avaliadasAsNaoApresentam
  }
  
  #A
  # mapeia (só) as malas avaliadas como não apresenta:
  if (avaliadoAsNaoApresenta) {
    nAvaliadasAsNaoApresentam <- nAvaliadasAsNaoApresentam + 1
    
    # destas mapeia (só) as malas que realmente não apresentam:
    if (naoApresenta) {
      nRealmenteNaoApresentam <- nRealmenteNaoApresentam + 1
    }
    
    #B
    # mapeia (só) as malas avaliadas como apresentam:
  } else {
    nAvaliadasAsApresentam <- nAvaliadasAsApresentam + 1
    
    # destas mapeia (só) as malas que realmente apresentam:
    if (!naoApresenta) {
      nRealmenteApresentam <- nRealmenteApresentam + 1
    }
  }
}

#A
# evitando divisão por 0
if (nAvaliadasAsNaoApresentam > 0) {
  probNao <- nRealmenteNaoApresentam / nAvaliadasAsNaoApresentam
  cat(sprintf("P(realmente não apresenta | avaliada como não apresenta): %.4f (%.2f%%)\n",
              probNao, probNao * 100))
} else {
  cat("Nenhuma mala foi avaliada como não apresentando.\n")
}

#B
# evitando divisão por 0
if (nAvaliadasAsApresentam > 0) {
  probSim <- nRealmenteApresentam / nAvaliadasAsApresentam
  cat(sprintf("\nP(realmente apresenta | avaliada como apresenta): %.4f (%.2f%%)\n",
              probSim, probSim * 100))
} else {
  cat("Nenhuma mala foi avaliada como apresentando.\n")
}
