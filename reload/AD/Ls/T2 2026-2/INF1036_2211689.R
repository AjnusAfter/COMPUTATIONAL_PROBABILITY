set.seed(123)
nSamples <- 10000

par(mfrow = c(1,4))

#1

p = 0.15
n = 30

# A
x <- rep(0:n)
probs <- dbinom(x, n, p)

plot(
  x,
  probs,
  main = "Distribuição Binomial (n = 30, p = 0.15)",
  xlab = " N chamados",
  ylab = "Probabilidade",
  lwd = 3,
  col = "blue",
  type = "h"
)

# B
#i
1 - pbinom(4, n, p)
#ii
dbinom(4, n, p)
#iii
pbinom(2, n, p)

# C
# Pelo gráfico podemos observar que esperança = 4; OU:
qbinom(p, n, max(dbinom(x, n, p)))


# 2
p = 0.28


# A
x <- rep(0:n)
probs = dgeom(x, p)
print(probs)

plot(
  x,
  probs,
  main = "Distribuição Geométrica (p = 0.28)",
  xlab = " Senores Detectados",
  ylab = "Probabilidade",
  lwd = 3,
  col = "red",
  type = "h"
)

# B
#i
pgeom(7, p)
#ii
1 - pgeom(5, p)
#iii
dgeom(4, p)


# 3

#VIVEIRO_A = 20
ADEQUADO_A = 15
INADEQUADO_A = 5

#VIVEIRO_B = 14
ADEQUADO_B = 11
INADEQUADO_B = 3

K_A = 4
K_B = 6

# A
# P(PELO MENOS UMA INADEQUADA) = 1 - P(TODAS ADEQUADAS)
# P(TODAS ADEQUADAS) = P(TODAS'A' ADEQUADAS)* P(TODAS'B' ADEQUADAS)

#P(TODAS 'A' ADEQUADAS)
pTodasAdequadas_A <- dhyper(K_A, ADEQUADO_A, INADEQUADO_A, K_A)

#P(TODAS 'B' ADEQUADAS)
pTodasAdequadas_B <- dhyper(K_B, ADEQUADO_B, INADEQUADO_B, K_B)

#P(TODAS ADEQUADAS)
pTodasAdequadas <- pTodasAdequadas_A * pTodasAdequadas_B

#P(PELO MENOS UMA INADEQUADA)
pPeloMenosUmaInadequada <- 1 - pTodasAdequadas
print(pPeloMenosUmaInadequada)


# B
count.inadequadas.A <- 0; count.inadequadas.B <- 0; freq.inadequadas <- rep(0:100)
count.adequadas <- 0

for (i in 1:nSamples)
{
  count.inadequadas.A <- rhyper(1, INADEQUADO_A, ADEQUADO_A, K_A)
  count.inadequadas.B <- rhyper(1, INADEQUADO_B, ADEQUADO_B, K_B)
  
  if (count.inadequadas.A + count.inadequadas.B > 0)
  {
    freq.inadequadas[count.inadequadas.A + count.inadequadas.B] <- freq.inadequadas[count.inadequadas.A + count.inadequadas.B]+1
  }
  else
  {
    count.adequadas <- count.adequadas+1
  }
}

# P(PELO MENOS UMA INADEQUADA) = 1 - P(TODAS ADEQUADAS)
# P(TODAS ADEQUADAS) = P(TODAS'A' ADEQUADAS)* P(TODAS'B' ADEQUADAS)

#P(TODASADEQUADAS)
(count.adequadas / nSamples)


#x <- rhyper(nSamples, )

#itemB <- mean(
  #x < 2)

#print(itemB)

# 4
n = 1000
p = 0.009

# A
x <- rep(0:n)
probspois = dpois(x,n, p)
print(probs)

plot(
  x,
  probspois,
  main = "Distribuição Poisson",
  xlab = "N Espécies Invasoras",
  ylab = "Probabilidade",
  lwd = 3,
  col = "green",
  type = "h"
)



# B
dpois(6, n, p)
# C
ppois(5, n, p)

#D
# O mesmo da taxa

#5

#1
p = 0.07
n = 40

#A 
peloMenosDoisFalharam <- 1 - pbinom(1, n, p)
ExatamenteSeisFalharam <- dbinom(6, n, p)
ExatamenteSeisFalharamTalQuePrloMrnosDoisFalharam <- ExatamenteSeisFalharam / peloMenosDoisFalharam
print(ExatamenteSeisFalharamTalQuePrloMrnosDoisFalharam)


# 2
m = 8
n = 32
k = 10

# B
nenhumApresente <-dhyper(k, n, m, k)
print(nenhumApresente)

# 3
p = 1-0.25

# C
dgeom(4, p)

# D
countA <- 0; freq <- rep(0:100)
countB <- 0
for (i in 1:nSamples)
{
  countA <- rgeom(n, p)
  
  if (length(countA) != 0)
  {
    freq[countA] <- freq[countA]+1
  }
  else
  {
    countB <- countB+1
  }
}

prob <- sum(freq[4:100]) / nSamples
print(prob)

# 6

p = 0.15
n = 30

# A
x <- rep(0:10)
probs <- dpois(x, n, p)

plot(
  x,
  probs,
  main = "Distribuição Poisson aproximando Binomial (n = 30, p = 0.15)",
  xlab = " N chamados",
  ylab = "Probabilidade",
  lwd = 3,
  col = "purple",
  type = "h"
)
