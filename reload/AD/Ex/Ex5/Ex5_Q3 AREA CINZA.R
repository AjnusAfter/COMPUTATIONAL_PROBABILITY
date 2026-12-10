# Created on Sat Oct 24 21:17:26 2026
# @author: jn

# set.seed(42)   # descomente para ter resultados reprodutíveis

ladoQuadradao   <- 1
ladoQuadradinho <- 0.5
r1              <- 1
altura          <- 6
custo           <- 250

nSamples <- 10000

dist_origem <- function(x, y) {
  sqrt((x - 0)^2 + (y - 0)^2)
}

countCaiuDentro <- 0
for (k in seq_len(nSamples)) {
  x <- runif(1, 0, 1)
  y <- runif(1, 0, 1)
  
  if (dist_origem(x, y) > r1 && x >= (ladoQuadradao - ladoQuadradinho)) {
    countCaiuDentro <- countCaiuDentro + 1
  }
}

probAreaCinza <- countCaiuDentro / nSamples
areaCinza     <- probAreaCinza * ladoQuadradao^2
gasto         <- areaCinza * altura * custo

cat(sprintf("O valor estimado do gasto do engenheiro será de R$ %.2f\n", gasto))