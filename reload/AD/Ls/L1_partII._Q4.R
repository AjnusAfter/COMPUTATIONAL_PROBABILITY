nSamples <- 100000
letra.a  <-  rep(0, nSamples)
letra.b  <-  rep(0, nSamples)
letra.c  <-  rep(0, nSamples)

for (i in 1:nSamples)
{
  V1 <- sample(c("A","B","C","D","E","F"), 3, replace = T) # identificação V1
  V2 <- sample(c("A","B","C","D","E","F"), 3, replace = T) # identificação V2
  
  while ((V1[1] == V2[1]) & (V1[2] == V2[2]) & (V1[3] == V2[3])) # se igual sorteia de novo
  {
    V2 <- sample(c("A","B","C","D","E","F"), 3, replace = T) 
  }
  
  if (((V1[1] != V2[1]) & (V1[1] != V2[2]) & (V1[1] != V2[3])) & ((V1[2] != V2[1]) & (V1[2]
      != V2[2]) & (V1[2] != V2[3])) & ((V1[3] != V2[1]) & (V1[3] != V2[2]) & (V1[3] != V2[3])))
  {
    letra.a[i] <- 1   # atende o item a, coloca 1
  }
  if ((V1[1] %in% V2) & (V1[2] %in% V2) & (V1[3] %in% V2) & (V2[1] %in% V1) & (V2[2] %in% V1)
      & (V2[3] %in% V1) & (V1[1] != V2[1]) & (V1[2] != V2[2]) & (V1[3] != V2[3])) 
  {
    letra.b[i] <- 1    # atende o item b, coloca 1
  }
  if (((V1[1] == 'A') | (V1[1] == 'E')) & ((V2[1] == 'A') | (V2[1] == 'E')))
  {
    letra.c[i] <- 1      # atende o item c, coloca 1
  }
}

pA <- sum(letra.a) / nSamples; print(pA)
pB <- sum(letra.b) / nSamples; print(pB)
pC <- sum(letra.c) / nSamples; print(pC)