#!/usr/bin/env Rscript
# -*- coding: utf-8 -*-
# Created on Sun Oct 18 16:20:32 2026
# @author: jn
# Tradução para R do modelo SEIR estocástico

#1 seed
set.seed(42)

#2 samples
nSamples <- 10000

#3 parâmetros do enunciado: 5 - 1 (definição sorteada no loop) = 4
SEIR <- c(Suscetivel = 9990, Exposto = 0, Infectado = 10, Recuperado = 0)
taxaTransmissao <- 0.05   # "prob de S virar E ao entrar em contato com I"
taxaProgressao  <- 0.2    # "prob de E virar I por dia"
taxaRecuperacao <- 0.1    # "prob de I virar R por dia"
# contatosPorDia <- sample(c(3, 4, 5), 1, prob = c(0.1, 0.3, 0.6))

#4 parâmetros do enunciado (letra): 1
nDias <- 365

#5 pré-parâmetros para o loop (respostas da questão): 3
maxInfectadas    <- SEIR[["Exposto"]] + SEIR[["Infectado"]]
contrairamDoenca <- 0
diasComInfeccao  <- 0

#6 para cada dia
for (dia in seq_len(nDias)) {
  # 6.1 define pessoas infectadas
  infectadas <- SEIR[["Exposto"]] + SEIR[["Infectado"]]
  
  # 6.2 se houverem infectadas, dia pandêmico
  if (infectadas > 0) {
    diasComInfeccao <- diasComInfeccao + 1
  }
  
  # 6.3 para cada suscetível (seq_len é avaliado uma vez, como o range do Python)
  for (s in seq_len(SEIR[["Suscetivel"]])) {
    # 6.3.1 sorteia quantidade de contatos com pessoas no dia
    contatosPorDia <- sample(c(3, 4, 5), 1, prob = c(0.1, 0.3, 0.6))
    
    # 6.3.1 calcula probabilidade do contato ser com uma pessoa infectada
    probContatoComPessoaInfectada <- SEIR[["Infectado"]] / nSamples
    
    # 6.3.2 para cada contato
    for (contato in seq_len(contatosPorDia)) {
      # 6.3.3 sorteia se contato com pessoa infectada, e se infecta
      if (runif(1) <= taxaTransmissao * probContatoComPessoaInfectada) {
        # 6.3.4 se sim, Suscetível vira Exposto
        SEIR[["Suscetivel"]] <- SEIR[["Suscetivel"]] - 1
        SEIR[["Exposto"]]    <- SEIR[["Exposto"]] + 1
        # 6.3.5 incrementa contador de contrairamDoenca
        contrairamDoenca <- contrairamDoenca + 1
        break
      }
    }
  }
  
  # 6.4 para cada exposto
  for (e in seq_len(SEIR[["Exposto"]])) {
    # 6.4.1 sorteia se doença progride
    if (runif(1) <= taxaProgressao) {
      # se sim, Exposto vira Infectado
      SEIR[["Exposto"]]   <- SEIR[["Exposto"]] - 1
      SEIR[["Infectado"]] <- SEIR[["Infectado"]] + 1
    }
  }
  
  # 6.5 para cada infectado
  for (i in seq_len(SEIR[["Infectado"]])) {
    # 6.5.1 sorteia se a pessoa se recupera
    if (runif(1) <= taxaRecuperacao) {
      # se sim, Infectado vira Recuperado (imune)
      SEIR[["Infectado"]]  <- SEIR[["Infectado"]] - 1
      SEIR[["Recuperado"]] <- SEIR[["Recuperado"]] + 1
    }
  }
  
  #7 atualiza total de infectadas
  infectadas <- SEIR[["Exposto"]] + SEIR[["Infectado"]]
  #8 atualiza máximo total de infectadas
  maxInfectadas <- max(maxInfectadas, infectadas)
}

#9 imprime respostas (pré-parâmetros do loop): 3
cat("número máximo de pessoas infectadas simultaneamente:", maxInfectadas, "\n")
cat("total de pessoas que contraíram a doença:", contrairamDoenca, "\n")
cat(sprintf("duração total da epidemia: %d dias\n", as.integer(diasComInfeccao)))
