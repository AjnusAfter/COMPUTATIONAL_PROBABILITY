######
# 1)
######

# a)

n <- 20
p <- 0.10
x <- 0:n

probabilidade <- dbinom(x, size = n, prob = p)
print(x) # 0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20
print(probabilidade) # 1.215767e-01 2.701703e-01 2.851798e-01 ....

plot(
  x, probabilidade,
  type = "h",
  lwd = 3,
  col = "steelblue",
  main = "Distribuição Binomial",
  xlab = "Número de chamados encaminhados",
  ylab = "P(X = x)"
)

points(x, probabilidade, pch = 19, col = "blue")

# b(i) Exatamente 3 chamados
pxigual3 <- dbinom(3, size = n, prob = p)
print(pxigual3) # 0.1901199

# b(ii) No máximo 2 chamados
pxmenorigual2 <- pbinom(2, size = n, prob = p)
print(pxmenorigual2) # 0.6769268

# b(iii) Pelo menos 4 chamados
pxmaiorigual4 <- 1 - pbinom(3, size = n, prob = p)
print(pxmaiorigual4) # 0.1329533

# c) Valor esperado
valoresperado <- sum(x*probabilidade)
print(valoresperado) # 2

######
# 2)
######

# a)

p <- 0.07
t <- 1:50

# dgeom() utiliza o número de fracassos antes do primeiro sucesso
probabilidade <- dgeom(t - 1, prob = p)
print(t)
print(probabilidade)

# Gráfico da função de probabilidade
plot(
  t, probabilidade,
  type = "h",
  lwd = 3,
  col = "steelblue",
  main = "Distribuição Geométrica",
  xlab = "Tentativa do primeiro acerto",
  ylab = "P(T = t)"
)

points(t, probabilidade, pch = 19, col = "blue")

# b(i) Primeiro acerto exatamente no quarto teste
ptigual4 <- dgeom(4 - 1, prob = p)
print(ptigual4) # 0.05630499

# b(ii) Primeiro acerto no máximo até o quinto teste
ptmenorigual5 <- pgeom(5 - 1, prob = p)
print(ptmenorigual5) # 0.3043116

# b(iii) Primeiro acerto após o sétimo teste
ptmaior7 <- 1 - pgeom(7 - 1, prob = p)
print(ptmaior7) # 0.6017009


######
# 3)
######

# a)

# Viveiro A:
# 3 inadequadas, 9 adequadas, seleção de 4 mudas
pnenhumainadequadaA <- dhyper(0, m = 3, n = 9, k = 4)
print(pnenhumainadequadaA) # 0.2545455

# Viveiro B:
# 4 inadequadas, 11 adequadas, seleção de 6 mudas
pnenhumainadequadaB <- dhyper(0, m = 4, n = 11, k = 6)
print(pnenhumainadequadaB) # 0.09230769

# Probabilidade de nenhuma muda inadequada nos dois viveiros
pnenhumainadequada <- pnenhumainadequadaA * pnenhumainadequadaB
print(pnenhumainadequada) # 0.0234965

# Probabilidade de pelo menos uma muda inadequada
ppelomenosumainadequada <- 1 - pnenhumainadequada
print(ppelomenosumainadequada) # 0.9765035

# b)

set.seed(42)

mudas <- 10000

# Número de mudas inadequadas selecionadas no viveiro A
inadequadasA <- rhyper(mudas, m = 3, n = 9, k = 4)

# Número de mudas inadequadas selecionadas no viveiro B
inadequadasB <- rhyper(mudas, m = 4, n = 11, k = 6)

# Número total de mudas inadequadas em cada simulação
totalinadequadas <- inadequadasA + inadequadasB

# Estimativa da probabilidade de pelo menos uma inadequada
estimativa <- mean(totalinadequadas >= 1)
print(estimativa) # 0.9756


######
# 4)
######

# a)

n <- 500
p <- 0.008

# Parâmetro da aproximação de Poisson
lambda <- n * p

# Valores utilizados nos gráficos
x <- 0:15

# Função de probabilidade
probabilidade <- dpois(x, lambda = lambda)

# Função de distribuição acumulada
acumuladaacessos <- ppois(x, lambda = lambda)

# Gráfico da função de probabilidade
plot(
  x, probabilidade,
  type = "h",
  lwd = 3,
  col = "steelblue",
  main = "Função de probabilidade - Poisson(4)",
  xlab = "Número de acessos não autorizados",
  ylab = "P(X = x)"
)

points(x, probabilidade, pch = 19, col = "blue")

# Gráfico da função acumulada
plot(
  x, acumuladaacessos,
  type = "s",
  lwd = 2,
  col = "darkgreen",
  main = "Função de distribuição acumulada - Poisson(4)",
  xlab = "Número de acessos não autorizados",
  ylab = "P(X <= x)"
)

# b)
pxigual4 <- dpois(4, lambda = lambda)
print(pxigual4) # 0.1953668

# c)
pxmenorigual3 <- ppois(3, lambda = lambda)
print(pxmenorigual3) # 0.4334701

# d)
esperancax <- lambda
print(esperancax) # 4

varianciax <- lambda
print(varianciax) # 4


######
# 5)
######

# a)

n <- 25
p <- 0.06

# Numerador: P(X = 4)
pxigual4 <- dbinom(4, size = n, prob = p)

# Denominador: P(X >= 2)
pxmaiorigual2 <- 1 - pbinom(1, size = n, prob = p)

# Probabilidade condicional
pcondicional <- pxigual4 / pxmaiorigual2
print(pcondicional) # 0.09994086

# b)
pnenhumavulnerabilidade <- dhyper(0, m = 6, n = 24, k = 8)
print(pnenhumavulnerabilidade) # 0.1256587

# c)
psucesso <- 0.80

# dgeom() utiliza o número de fracassos antes do sucesso
ptigual4 <- dgeom(4 - 1, prob = psucesso)
print(ptigual4) # 0.0064

# d)

set.seed(42)

implantacoes <- 10000

# rgeom() gera o número de fracassos antes do primeiro sucesso.
# A probabilidade de sucesso é 0.80.
numero_fracassos <- rgeom(implantacoes, prob = 0.80)

# Número da tentativa em que ocorre o primeiro sucesso
T <- numero_fracassos + 1

# Estimativa de P(T > 5)
estimativatmaior5 <- mean(T > 5)
print(estimativatmaior5) # 3e-04

# Valor teórico
valorteoricotmaior5 <- 0.20^5
print(valorteoricotmaior5) # 0.00032

valorteoricotmaior5 <- 1 - pgeom(4, 0.8)
print(valorteoricotmaior5) # 0.00032
