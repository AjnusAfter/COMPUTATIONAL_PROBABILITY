set.seed(123)

# 1 i
dpois(3, 2.5)
dpois(2, 2.5)

# # 1 l
# m = 10
# n = 30
# k = 40
# x = 6
# 
# dhyper(x, m, n, k)

# 1 s
dbinom(0, 10, 0.2)
dbinom(1, 10, 0.2)

# 1 n
dbinom(2.5, 9, 0.35)

# 1 o
dgeom(2, 0.20)
(1-0.20)**3 * 0.20
  

# 2
nLicencas = 4
licencas = c(0, n)  # todas livres

# 1 / lambda.entre.solicitacoes = 1
lambda.entre.solicitacoes = 1

# 1 / lambda.duracao.sessoes = 2
lambda.duracao.sessoes = 1/2

pSolicitacaoPrioritaria = 0.25
pSolicitacaoComum = 0.75

T = 24000


simulador <- function(T, TMC, TMA, TT)
{
  while (tempo < TT)
    repeat
    {
      
      break
    }
  
}

nSamples = 20
for (i in 1:nSamples)
{
  simulador
  
}
  
    
# 3
fdp <- function(x)
{
  b <- 20
  fx <- ifelse(0 <= x & x <= 40, (1/b)*(1-x/40), 0)    
  return (fx)
}

fda <- function(x)
{
  Fx <- ifelse(x < 0, 0,
               ifelse(0 <= x & x <= 40, 1 - (1 - x/40)**2, 1))
  return (Fx)
}

# A
# (1/20)*(1 - x/40) = 30
# (1 - x/40) = 30 / 20
# -x/40 =
fdp(20)
  
  

# B
# calculada no verso da 1a folha
inversaFDA <- function(x)
{
  invFx <- (1-(1-x)**(1/2)) / 40
  return (invFx)
}

geraAmostraX <- function(nSamples)
{
  X <- rep(0, nSamples)
  U <- runif(nSamples)
  
  for (i in 1:nSamples)
  {
    X[i] <- inversaFDA(U[i])
  }
  
  return (X)
}

nSamples <- 10000
X <- geraAmostraX(nSamples)

par(mfrow=c(1,2))

hist(X, breaks=100, col = 4, probability = TRUE)

valorX <- seq(0, 0.025, length.out = 1000)
valorY <- fda(valorX)
plot(valorX, valorY)
curve(fda, col = 2, lwd = 3, add = TRUE)

# C
# 1 - P(X <= 30) 
count.maior.30 <- 0
for (i in 1:nSamples)
{
  if (X[i] > 30)
  {
    count.maior.30 <- count.maior.30 +1
  }
}
count.maior.30 / nSamples
  
# 4
beta =2
delta = 2000 # horas

fda_weibull <- function(x)
{
  ft <- 1 - exp(-(t/2000)**2)
  return (ft)
}
 
# A 
# R(t):
# 1 - pweibull(t, beta, delta)

# B
nSamples = 10000
rweibull(nSamples, beta, delta)


  
# 5
media = 500
sd = 8

# A
1 - dnorm(510, media, sd)

# B
qnorm(0.80, media, sd)

# C
count <- 0
vetor <- rnorm(20, media, sd)

for (i in 1:20)
{
  if (vetor[i] > 504)
  {
    count <- count +1
  }
}
print(count)

# D
nSamples <- 10000
count.aceitaveis <- 0; vetor.aceitaveis <- rep(0, nSamples)
count.nao.aceitaveis <- 0

for (i in 1:nSamples)
{
  aceitavel <- rnorm(1, media, sd)
  
  if (aceitavel > 492 & aceitavel < 508)
  {
    vetor.aceitaveis[aceitavel] <- vetor.aceitaveis[aceitavel] +1
    count.aceitaveis <- count.aceitaveis +1
  }
  else
  {
    count.nao.aceitaveis <- count.nao.aceitaveis +1
  }
}

count.aceitaveis / nSamples