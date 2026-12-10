nVoosDiarios            <- 20
nPassageirosPorAeroNave <- 180
nPassagensVendidas      <- 190

#pPassageiroComparecer <- runif(1, 0.90, 0.95)

taxaAceitamNaoEmbarcar <- 0.25
compensacaoAceita      <- 1000; compensacaoForcada <- 2500

nDias <- 100
nVoos <- nVoosDiarios * nDias

set.seed(123)

# calcule: 
  # a taxa média de overbooking; 
  # o custo total 
  # e o custo médio diário das compensações; 
  # quantos passageiros foram realocados voluntariamente 
  # e quantos foram forçados.

custo.total <- 0
count.aceitaram <- 0
count.forcados <- 0
count.overbooking <- 0

fila <- 0
for (i in 1:nVoos)
{
  # sorteio de presença dos passageiros originais
  pPassageiroComparecer <- runif(nPassagensVendidas, 0.90, 0.95)
  passageiroCompareceu  <- runif(nPassagensVendidas) <= pPassageiroComparecer
  count.compareceram <- sum(passageiroCompareceu)
  
  # soma os passageiros na fila
  total.compareceram <- fila + count.compareceram
  
  if (total.compareceram > nPassageirosPorAeroNave) 
  {
    count.overbooking <- count.overbooking+1
    
    # passageiros antigos embarcam primeiro
    nEmbarcaram <-  min(fila, nPassageirosPorAeroNave)
    
    # assentos restantes para para passageiros originais
    nAssentosDisponiveis <- nPassageirosPorAeroNave - nEmbarcaram
    
    # novos passageiros excedentes
    count.excedentes <- count.compareceram - min(count.compareceram, nAssentosDisponiveis)
    
    # distribuição das compensações
    count.aceitaram.novos <- floor(count.excedentes * taxaAceitamNaoEmbarcar)
    count.forcados.novos  <- count.excedentes - count.aceitaram.novos
    
    count.aceitaram <- count.aceitaram + count.aceitaram.novos
    count.forcados  <- count.forcados  + count.forcados.novos
    
    custo.total <- custo.total + count.aceitaram.novos* compensacaoAceita + count.forcados.novos*compensacaoForcada
    
    # atualiza a fila
    fila <- count.excedentes
  }
  else
  {
    # todos embarcam
    fila <- 0
  }
}


# a taxa média de overbooking;
(count.overbooking/nVoos) *100

#o custo total 
custo.total

#e o custo médio diário das compensações; 
custo.total/nDias

# quantos passageiros foram realocados voluntariamente
count.aceitaram

# e quantos foram forçados.
count.forcados