############
# Q1
############

#1 a 5    V, V, F, F, V
#6 a 10   V, V, F, F, V
#11 a 15  V, F, V, V, F
#16 a 20  F, V, F, F, F

############
# Q2
############

simular_licencas <- function(tempo_total) {
  tempo <- 0
  
  # No instante zero, as quatro licenças estão livres.
  liberacao <- rep(0, 4)
  
  aceitas <- c(Prioritaria = 0, Comum = 0)
  recusadas <- c(Prioritaria = 0, Comum = 0)
  
  repeat {
    # O intervalo entre solicitações tem média de 1 minuto.
    tempo <- tempo + rexp(1, rate = 1)
    
    if (tempo > tempo_total) {
      break
    }
    
    # Sorteia a categoria e determina o mínimo de licenças livres.
    if (runif(1) < 0.25) {
      categoria <- "Prioritaria"
      minimo_livres <- 1
    } else {
      categoria <- "Comum"
      minimo_livres <- 2
    }
    
    # Uma licença que termina no instante da chegada já está livre.
    livres <- which(liberacao <= tempo)
    
    if (length(livres) >= minimo_livres) {
      # A sessão ocupa uma licença e tem duração média de 2 minutos.
      licenca <- livres[1]
      duracao <- rexp(1, rate = 1 / 2)
      liberacao[licenca] <- tempo + duracao
      
      aceitas[categoria] <- aceitas[categoria] + 1
    } else {
      recusadas[categoria] <- recusadas[categoria] + 1
    }
  }
  
  cbind(Aceitas = aceitas, Recusadas = recusadas)
}

# Define a semente uma única vez para reproduzir os resultados.
set.seed(123)

tempo_total <- 24000

# Item a — totais de uma simulação.
resultado_a <- simular_licencas(tempo_total)

cat("Item a — Totais de uma simulação\n")
print(resultado_a)

# Item b — médias dos totais em 20 novas simulações.
numero_simulacoes <- 20
totais_b <- resultado_a * 0

for (i in 1:numero_simulacoes) {
  totais_b <- totais_b + simular_licencas(tempo_total)
}

medias_b <- totais_b / numero_simulacoes

cat("\nItem b — Médias por simulação\n")
print(round(medias_b, 2))


############
# Q3
############

# a)

# Como f(x) é uma função densidade de probabilidade,
# sua integral em todo o domínio deve ser igual a 1.
#
# Integral de 0 a 40 de (1/b) * (1 - x/40) dx = 1
#
# Colocando 1/b em evidência:
#
# (1/b) * [x - x²/80] de 0 a 40 = 1
#
# Resolvendo os limites de integração:
#
# (1/b) * (40 - 1600/80) = 1
# (1/b) * (40 - 20) = 1
# 20/b = 1
# b = 20

# b)

set.seed(123)

n <- 10000
u <- runif(n)
x <- 40 * (1 - sqrt(1 - u))

# Densidade teórica, com b = 20.
f <- function(t) {
  ifelse(t >= 0 & t <= 40, (1 - t / 40) / 20, 0)
}

# Classes de mesma largura cobrindo todo o intervalo de X.
h <- hist(x, breaks = seq(0, 40, by = 2), plot = FALSE)

plot(h, freq = FALSE,
     ylim = c(0, max(h$density, f(0)) * 1.05),
     main = "Potência adicional solicitada",
     xlab = "Potência (kW)", ylab = "Densidade",
     col = "lightblue", border = "white")

curve(f(x), from = 0, to = 40, add = TRUE, col = "red", lwd = 2)


# c)

excedencias <- sum(x > 30)
prob_estimada <- excedencias / n

cat("Valores acima de 30 kW:", excedencias, "\n")
cat("Probabilidade estimada:", round(100 * prob_estimada, 2), "%\n") # 5.98 %

# d)

# (1-F(30))

prob_analitica <- 1 - (1 - (1 - 30/40)^2)

cat("Probabilidade analitica:", prob_analitica * 100, "%\n") # 6.25 %

# e)

esperanca <- integrate(function(t) t * f(t), 0, 40)$value
segundo_momento <- integrate(function(t) t^2 * f(t), 0, 40)$value
variancia <- segundo_momento - esperanca^2

cat("E(X) =", round(esperanca, 4), "kW\n") # 13.3333 kW
cat("Var(X) =", round(variancia, 4), "kW²\n") # 88.8889 kW²

############
# Q4
############

# a)

# R(t) = 1 - F(t)

# b)

set.seed(123)

n <- 10000
beta <- 2
delta <- 2000  # Parâmetro de escala, em horas

tempos <- rweibull(n, shape = beta, scale = delta)

total_acima <- sum(tempos > 1200)
prob_estimada <- total_acima / n

cat("Tempos acima de 1.200 horas:", total_acima, "\n") # 7032  
cat(sprintf("Probabilidade estimada: %.2f%%\n", 100 * prob_estimada)) # 70.32%

# c)

# P(T>1200 / T>800) = R(1200)/R(800) = 81,87 %

# d)

# 600 horas, com confiabilidade de 91,39%.
# Para 700 horas, a confiabilidade é 88,47%, abaixo do mínimo de 90%.
prazos <- c(600, 700)

confiabilidade <- pweibull(
  prazos, shape = 2, scale = 2000, lower.tail = FALSE
)

atende <- confiabilidade >= 0.90

data.frame(
  prazo_horas = prazos,
  confiabilidade_pct = round(100 * confiabilidade, 2),
  atende_criterio = atende
)

max(prazos[atende])
# 600

############
# Q5
############

media <- 500
desvio_padrao <- 8

# a) Probabilidade de uma garrafa conter mais de 510 mL
prob_a <- pnorm(510, mean = media, sd = desvio_padrao, lower.tail = FALSE)
cat(sprintf("a) Probabilidade: %.2f%%\n", 100 * prob_a)) # 10.56%

# b) Volume abaixo do qual estão 80% das garrafas
volume_b <- qnorm(0.80, mean = media, sd = desvio_padrao)
cat(sprintf("b) Volume: %.2f mL\n", volume_b)) # 506.73 mL

# c) Número esperado de garrafas com mais de 504 mL entre 20
prob_acima_504 <- pnorm(504, mean = media, sd = desvio_padrao, lower.tail = FALSE)
esperado_c <- 20 * prob_acima_504
cat(sprintf("c) Número esperado: %.2f garrafas\n", esperado_c)) # 6.17 garrafas

# d) Proporção simulada de garrafas entre 492 e 508 mL
set.seed(123)
volumes <- rnorm(10000, mean = media, sd = desvio_padrao)
dentro_da_faixa <- volumes >= 492 & volumes <= 508
proporcao_d <- mean(dentro_da_faixa)
cat(sprintf("d) Proporção simulada: %.2f%%\n", 100 * proporcao_d)) # 68.12%

############
# Q6
############

set.seed(123)

f <- function(x) {
  ifelse(x >= 0 & x <= 1, (6 * x - 3 * x^2) / 2, 0)
}

# a) Média e desvio padrão da população
mu <- integrate(function(x) x * f(x), 0, 1)$value
segundo_momento <- integrate(function(x) x^2 * f(x), 0, 1)$value
sigma <- sqrt(segundo_momento - mu^2)

cat(sprintf("Média de X: %.4f\n", mu))  # 0.6250
cat(sprintf("Desvio padrão de X: %.4f\n\n", sigma)) # 0.2437

# b) Geração de uma amostra pelo método da rejeição
gerar_amostra <- function(n) {
  amostra <- numeric(n)
  aceitos <- 0
  
  while (aceitos < n) {
    x <- runif(1, min = 0, max = 1)
    y <- runif(1, min = 0, max = 1.5)
    
    if (y <= f(x)) {
      aceitos <- aceitos + 1
      amostra[aceitos] <- x
    }
  }
  
  amostra
}

tamanhos <- c(5, 30, 100)
repeticoes <- 1000
medias <- matrix(0, nrow = repeticoes, ncol = length(tamanhos))

for (j in seq_along(tamanhos)) {
  n <- tamanhos[j]
  
  for (i in seq_len(repeticoes)) {
    medias[i, j] <- mean(gerar_amostra(n))
  }
}

# c) Densidade original e histogramas das médias amostrais
parametros_graficos <- par(mfrow = c(2, 2))

curve(f(x), from = 0, to = 1, lwd = 2,
      main = "Densidade original de X",
      xlab = "x", ylab = "Densidade")

for (j in seq_along(tamanhos)) {
  n <- tamanhos[j]
  desvio_media <- sigma / sqrt(n)
  
  h <- hist(medias[, j], breaks = "FD", plot = FALSE)
  
  plot(h, freq = FALSE, xlim = c(mu - 4 * desvio_media, mu + 4 * desvio_media),
       ylim = c(0, 1.05 * max(h$density, dnorm(mu, mu, desvio_media))),
       main = paste("Médias amostrais para n =", n),
       xlab = "Média amostral", ylab = "Densidade",
       col = "lightblue", border = "white")
  
  curve(dnorm(x, mean = mu, sd = desvio_media),
        from = 0, to = 1, add = TRUE, col = "red", lwd = 2)
}

par(parametros_graficos)

# Comparação numérica entre a simulação e a teoria
print(data.frame(
  n = tamanhos,
  media_simulada = round(colMeans(medias), 4),
  desvio_simulado = round(apply(medias, 2, sd), 4),
  desvio_teorico = round(sigma / sqrt(tamanhos), 4)
))

# À medida que o tamanho da amostra aumenta de 5 para 30 e 100, a distribuição
# das médias amostrais se aproxima de uma distribuição normal, conforme o
# Teorema Central do Limite. Além disso, a dispersão diminui, fazendo com que
# as médias fiquem mais concentradas em torno da média populacional (μ = 0,625).
# Portanto, quanto maior o tamanho da amostra, mais próxima da normalidade fica
# a distribuição das médias amostrais e menor sua variabilidade.

