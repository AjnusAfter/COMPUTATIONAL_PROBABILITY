#!/usr/bin/env Rscript
# -*- coding: utf-8 -*-
# Created on Mon Oct 30 16:56:12 2026
# @author: ajna
# Tradução para R (versão vetorizada: sem laços de 1 milhão de iterações)

# P(A|B) = (P(B|A) * P(A)) / P(B)
Bayes <- function(pBA, pA, pB) {
  (pBA * pA) / pB
}

pSerAte30_A   <- 0.3
pSerAcima30_A <- 0.7
pSerAte30_B   <- 0.5
pSerAcima30_B <- 0.5

pSinistroAte30_A   <- 0.03
pSinistroAcima30_A <- 0.015
pSinistroAte30_B   <- 0.06
pSinistroAcima30_B <- 0.04

pA <- 0.6
pB <- 0.4

nSamples <- 1000000

pSinistro_C1 <- pA * pSerAte30_A   * pSinistroAte30_A
pSinistro_C2 <- pA * pSerAcima30_A * pSinistroAcima30_A
pSinistro_C3 <- pB * pSerAte30_B   * pSinistroAte30_B
pSinistro_C4 <- pB * pSerAcima30_B * pSinistroAcima30_B

pSinistro <- pSinistro_C1 + pSinistro_C2 + pSinistro_C3 + pSinistro_C4

# A ------------------------------------------------------------------------
# Equivale ao laço "for i in range(nSamples)" do Python, mas sorteando
# todos os clientes de uma vez (cada linha abaixo trata o vetor inteiro).

# sorteia o plano
plano <- ifelse(runif(nSamples) <= pA, "A", "B")

# sorteia a faixa etária conforme plano
pAte30_doPlano <- ifelse(plano == "A", pSerAte30_A, pSerAte30_B)
faixa <- ifelse(runif(nSamples) <= pAte30_doPlano, "Até 30 anos", "Acima de 30 anos")

# sorteia a ocorrência de Sinistro
ehAte30 <- faixa == "Até 30 anos"
pSinistro_doCliente <- ifelse(plano == "A",
                              ifelse(ehAte30, pSinistroAte30_A, pSinistroAcima30_A),
                              ifelse(ehAte30, pSinistroAte30_B, pSinistroAcima30_B))
sinistro <- runif(nSamples) <= pSinistro_doCliente

# Contagens usadas nos denominadores (sum() de lógicos conta os TRUE)
nSinistros <- sum(sinistro)
cat("nSinistros:", nSinistros, "\n")

nSinistrosAte30 <- sum(ehAte30 & sinistro)

cat("Simulação:\n")

# A.1: P(B | Sinistro)
p1 <- sum(plano == "B" & sinistro) / nSinistros
cat(sprintf("P(B | Sinistro): %s (%.2f%%)\n", format(p1), p1 * 100))

# A.2: P(Até 30 anos | Sinistro)
p2 <- sum(ehAte30 & sinistro) / nSinistros
cat(sprintf("P(Até 30 anos | Sinistro): %s (%.2f%%)\n", format(p2), p2 * 100))

# A.3: P(B | Sinistro e Até 30 anos)
p3 <- sum(plano == "B" & ehAte30 & sinistro) / nSinistrosAte30
cat(sprintf("P(B | Sinistro e Até 30 anos): %s (%.2f%%)\n", format(p3), p3 * 100))

# B ------------------------------------------------------------------------
cat("Analítico:\n")

pSinistroDadoB <- pSerAte30_B * pSinistroAte30_B + pSerAcima30_B * pSinistroAcima30_B
pBDadoSinistro <- Bayes(pSinistroDadoB, pB, pSinistro)
cat(sprintf("P(B | Sinistro): %s (%.2f%%)\n", format(pBDadoSinistro), pBDadoSinistro * 100))

pAte30Anos         <- pA * pSerAte30_A + pB * pSerAte30_B
pSinistroAte30     <- pSinistro_C1 + pSinistro_C3
pSinistroDadoAte30 <- pSinistroAte30 / pAte30Anos
pAte30DadoSinistro <- Bayes(pSinistroDadoAte30, pAte30Anos, pSinistro)
cat(sprintf("P(Até 30 anos | Sinistro): %s (%.2f%%)\n", format(pAte30DadoSinistro), pAte30DadoSinistro * 100))

pSinistroAte30DadoB  <- pSerAte30_B * pSinistroAte30_B
pBDadoSinistroAte30  <- Bayes(pSinistroAte30DadoB, pB, pSinistroAte30)
cat(sprintf("P(B | Sinistro e até 30 anos): %s (%.2f%%)\n", format(pBDadoSinistroAte30), pBDadoSinistroAte30 * 100))

# C - comparação entre a carteira original e a alterada ---------------------

simularCarteiraAte30 <- function(pJovens_A, pJovens_B) {
  
  # sorteia o plano
  planoCliente <- ifelse(runif(nSamples) <= pA, "A", "B")
  ehB <- planoCliente == "B"
  
  # sorteia a faixa etária conforme o plano
  ehJovem <- runif(nSamples) <= ifelse(ehB, pJovens_B, pJovens_A)
  
  # define a probabilidade de sinistro
  # ATENÇÃO: mantido igual ao original em Python, onde o plano B também usa
  # as probabilidades do plano A. Para usar as do plano B, troque a segunda
  # linha por: ifelse(ehJovem, pSinistroAte30_B, pSinistroAcima30_B)
  pSin <- ifelse(!ehB,
                 ifelse(ehJovem, pSinistroAte30_A, pSinistroAcima30_A),
                 ifelse(ehJovem, pSinistroAte30_A, pSinistroAcima30_A))
  
  # sorteia o sinistro
  teveSinistro <- runif(nSamples) < pSin
  
  # conta os eventos
  nSinistros        <- sum(teveSinistro)
  nSinistrosB       <- sum(teveSinistro & ehB)
  nSinistrosAte30   <- sum(teveSinistro & ehJovem)
  nSinistrosAte30_B <- sum(teveSinistro & ehJovem & ehB)
  
  c(nSinistros / nSamples,
    nSinistrosB / nSinistros,
    nSinistrosAte30 / nSinistros,
    nSinistrosAte30_B / nSinistrosAte30)
}

# carteira original
set.seed(42)
original <- simularCarteiraAte30(pSerAte30_A, pSerAte30_B)

# carteira alterada (20%+ jovens)
alterada <- simularCarteiraAte30(pSerAte30_A * 1.20, pSerAte30_B * 1.20)

nomes <- c("P(Sinistro)",
           "P(B | Sinistro)",
           "P(Até 30 anos | Sinistro)",
           "P(B | Sinistro e até 30 anos)")

cat("Impacto na alteração da carteira:\n")

for (i in seq_along(nomes)) {
  diferenca <- (alterada[i] - original[i]) * 100
  
  cat(sprintf("\n%s\n", nomes[i]))
  cat(sprintf("  Original: %.4f\n", original[i]))
  cat(sprintf("  Alterada: %.4f\n", alterada[i]))
  cat(sprintf("  Diferença: %+.2f%%\n", diferenca))
}
