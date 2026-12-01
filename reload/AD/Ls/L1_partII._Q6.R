nSamples <- 100000

count.caiu.dentro <- 0
for (i in 1:nSamples)
{
  x <- runif(1)
  y <- runif(1)
  
  d1 <- sqrt((x-0)**2 + (y-0)**2)
  d2 <- sqrt((x-1)**2 + (y-1)**2)
  
  if (d1 <= 1 & d2 <= 1)
  {
    count.caiu.dentro <- count.caiu.dentro+1
  }
}

p.cair.dentro <- count.caiu.dentro / nSamples

area.total <- 1

area.cultivada <- p.cair.dentro * area.total

adubo.por.km <- 200

nMeses <- 12

quantidade.adubo <- area.cultivada * adubo.por.km * nMeses; print(quantidade.adubo)
print(paste0("Quantidade (kg) = ", quantidade.adubo))