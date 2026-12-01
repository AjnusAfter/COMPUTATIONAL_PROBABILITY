sem.manutencao.C1 <- 0.4
sem.manutencao.C2 <- 0.4
sem.manutencao.C3 <- 0.6
sem.manutencao.C4 <- 0.6

com.manutencao.C1 <- 0.4
com.manutencao.C2 <- 0.4
com.manutencao.C3 <- 0.3
com.manutencao.C4 <- 0.3

pTemManutencao    <- 0.4
pNaoTemManutencao <- 0.6

nSamples          <- 10000

countComDefeito    <- 0
countSemDefeito    <- 0
countComManutencao <- 0
countSemManutencao <- 0

countComManutencaoComDefeito <- 0
countComManutencaoSemDefeito <- 0
countSemManutencaoComDefeito <- 0
countSemManutencaoSemDefeito <- 0

countComManutencaoComDefeitoC1 <- 0
countComManutencaoComDefeitoC2 <- 0
countComManutencaoComDefeitoC3 <- 0
countComManutencaoComDefeitoC4 <- 0

countSemManutencaoComDefeitoC1 <- 0
countSemManutencaoComDefeitoC2 <- 0
countSemManutencaoComDefeitoC3 <- 0
countSemManutencaoComDefeitoC4 <- 0


for (i in 1:nSamples)
{
  tem.manutencao <- sample(c(TRUE,FALSE), 1, prob=c(pTemManutencao, pNaoTemManutencao))
  
  if (tem.manutencao)
  {
    countComManutencao <- countComManutencao+1
    tem.defeito.C1 <- sample(c(TRUE,FALSE), 1, prob=c(com.manutencao.C1, 1-com.manutencao.C1))
    tem.defeito.C2 <- sample(c(TRUE,FALSE), 1, prob=c(com.manutencao.C2, 1-com.manutencao.C2))
    tem.defeito.C3 <- sample(c(TRUE,FALSE), 1, prob=c(com.manutencao.C3, 1-com.manutencao.C3))
    tem.defeito.C4 <- sample(c(TRUE,FALSE), 1, prob=c(com.manutencao.C4, 1-com.manutencao.C4))
    
    if (tem.defeito.C1) countComManutencaoComDefeitoC1 <- countComManutencaoComDefeitoC1+1
    if (tem.defeito.C2) countComManutencaoComDefeitoC2 <- countComManutencaoComDefeitoC2+1
    if (tem.defeito.C3) countComManutencaoComDefeitoC3 <- countComManutencaoComDefeitoC3+1
    if (tem.defeito.C4) countComManutencaoComDefeitoC4 <- countComManutencaoComDefeitoC4+1
    
    if (!tem.defeito.C1 & !tem.defeito.C2 & !tem.defeito.C3 & !tem.defeito.C4)
    {
      countComManutencaoSemDefeito <- countComManutencaoSemDefeito+1
    }
    else
    {
      countComManutencaoComDefeito <- countComManutencaoComDefeito+1
    }
  }
  else
  {
    countSemManutencao <- countSemManutencao+1
    tem.defeito.C1 <- sample(c(TRUE,FALSE), 1, prob=c(sem.manutencao.C1, 1-sem.manutencao.C1))
    tem.defeito.C2 <- sample(c(TRUE,FALSE), 1, prob=c(sem.manutencao.C2, 1-sem.manutencao.C2))
    tem.defeito.C3 <- sample(c(TRUE,FALSE), 1, prob=c(sem.manutencao.C3, 1-sem.manutencao.C3))
    tem.defeito.C4 <- sample(c(TRUE,FALSE), 1, prob=c(sem.manutencao.C4, 1-sem.manutencao.C4))
    
    if (tem.defeito.C1) countSemManutencaoComDefeitoC1 <- countSemManutencaoComDefeitoC1+1
    if (tem.defeito.C2) countSemManutencaoComDefeitoC2 <- countSemManutencaoComDefeitoC2+1
    if (tem.defeito.C3) countSemManutencaoComDefeitoC3 <- countSemManutencaoComDefeitoC3+1
    if (tem.defeito.C4) countSemManutencaoComDefeitoC4 <- countSemManutencaoComDefeitoC4+1
    
    if (!tem.defeito.C1 & !tem.defeito.C2 & !tem.defeito.C3 & !tem.defeito.C4)
    {
      countSemManutencaoSemDefeito <- countSemManutencaoSemDefeito+1
    }
    else
    {
      countSemManutencaoComDefeito <- countSemManutencaoComDefeito+1
    }
  }
}

countComDefeito <- countComManutencaoComDefeito + countSemManutencaoComDefeito
countSemDefeito <- countComManutencaoSemDefeito + countSemManutencaoSemDefeito

# ai
countComDefeito / nSamples

# aii
countSemManutencaoComDefeito / nSamples

# aiii
countComManutencaoComDefeito / nSamples

# bi
# P(tem.manutencao|tem.defeito.C1)
countComManutencaoComDefeitoC1 / (countComManutencaoComDefeitoC1+countSemManutencaoComDefeitoC1)

# bii
# P(tem.manutencao|tem.defeito.C3)
countComManutencaoComDefeitoC3 / (countComManutencaoComDefeitoC3+countSemManutencaoComDefeitoC3)