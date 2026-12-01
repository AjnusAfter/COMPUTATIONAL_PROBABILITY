pCoroa   <- 3/5
pCara    <- 2/5
nSamples <- 10000

count.A <- 0; count.B <- 0; count.AeB <- 0

for (i in 1:nSamples)
{
  A.verdadeiro <- FALSE
  B.verdadeiro <- FALSE
  
  face1 <- sample(c("CA","CO"), 1, prob=c(pCara,pCoroa), replace = TRUE)
  face2 <- sample(c("CA","CO"), 1, prob=c(pCara,pCoroa), replace = TRUE)
  face3 <- sample(c("CA","CO"), 1, prob=c(pCara,pCoroa), replace = TRUE)
  
  if ((face1 == "CA" & face2 == "CO") | (face1 == "CO" & face2 == "CA"))
  {
    count.A <- count.A +1
    A.verdadeiro <- TRUE
  }
  if (face2 == "CO" & face3 == "CO")
  {
    count.B <- count.B +1
    B.verdadeiro <- TRUE
  }
  if (A.verdadeiro & B.verdadeiro)
  {
    count.AeB <- count.AeB+1
  }
}

# a
pA    <- count.A / nSamples; print(pA)
pB    <- count.B / nSamples; print(pB)

# b
pAeB  <- count.AeB / nSamples; print(pAeB)

pAXpB <- pA * pB; print(pAXpB)

# Como pAeB é diferente de pAXpB então os eventos NÃO são independentes.