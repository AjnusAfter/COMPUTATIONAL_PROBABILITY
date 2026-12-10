set.seed(123)

pAvenceB   <- 0.60; pBvenceC    <- 0.65; pCvenceA   <- 0.55
pAdescansa <- 0.40;  pBdescansa <- 0.30; pCdescansa <- 0.30
count.vitorias.A <- 0; count.vitorias.B <- 0; count.vitorias.C <- 0;
nSamples   <- 1000


for (i in 1:nSamples)
{
  descansador <- sample(c("A","B","C"), 1, prob=c(pAdescansa,pBdescansa,pCdescansa))
  
  vencedor <- ifelse(descansador == "A", sample(c("B","C"), 1, prob=c(pBvenceC,1-pBvenceC)),
                     ifelse(descansador == "B", sample(c("C","A"), 1, prob=c(pCvenceA,1-pCvenceA)), 
                            sample(c("A","B"), 1, prob=c(pAvenceB,1-pAvenceB))))
  
  campeao <- ifelse((descansador == "A" && vencedor == "B") || (descansador == "B" && vencedor == "A"),
                    sample(c("A","B"), 1, prob=c(pAvenceB,1-pAvenceB)),
             ifelse((descansador == "A" && vencedor == "C") || (descansador == "C" && vencedor == "A"), 
                    sample(c("C","A"), 1, prob=c(pCvenceA,1-pCvenceA)),
                    sample(c("B","C"), 1, prob=c(pBvenceC,1-pBvenceC))))
  
  ifelse(campeao == "A", count.vitorias.A <- count.vitorias.A+1,
         ifelse(campeao == "B", count.vitorias.B <- count.vitorias.B+1, 
                count.vitorias.C <- count.vitorias.C+1))
}

# probabilidade de A vencer a etapa
count.vitorias.A / nSamples
# probabilidade de B vencer a etapa
count.vitorias.B / nSamples
# probabilidade de C vencer a etapa
count.vitorias.C / nSamples