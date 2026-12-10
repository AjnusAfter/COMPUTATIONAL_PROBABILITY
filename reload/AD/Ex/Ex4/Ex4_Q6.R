# Created on Thu Oct 22 09:20:21 2026
# @author: ajna

# devices's probabilities
pD1 <- 0.9
pD2 <- 0.9
pD3 <- 0.9
pD4 <- 0.95
pD5 <- 0.95
pD6 <- 0.99

circuit <- list(
  "block 1" = c(pD1, pD2, pD3),
  "block 2" = c(pD4, pD5),
  "block 3" = c(pD6)
)

# para Circuito funcionar, os 3 blocos devem funcionar
# para Bloco funcionar, pelo menos um dos devices deve funcionar
# P(pelo menos um) funcionar = 1 - P(Nenhum)
# P(Nenhum) = (1-P(A)) * (1-P(B)) * (1-P(C)) ...

pCircuito <- 1   # elemento neutro para multiplicação

for (i in seq_along(circuit)) {
  pDevicesAtBlock <- circuit[[i]]
  
  pNenhumAtBlock <- 1
  for (pDevice in pDevicesAtBlock) {
    pNenhumAtBlock <- pNenhumAtBlock * (1 - pDevice)
  }
  cat(sprintf("¬P(block%d) = %s\n", i, format(pNenhumAtBlock)))
  
  pPeloMenosUmAtBlock <- 1 - pNenhumAtBlock
  cat(sprintf("P(block%d) = %s\n\n", i, format(pPeloMenosUmAtBlock)))
  
  pCircuito <- pCircuito * pPeloMenosUmAtBlock
}

cat(sprintf("(multiplicando as probabilidades de cada bloco funcionar)\nP(circuito) = %s\n",
            format(pCircuito, digits = 10)))