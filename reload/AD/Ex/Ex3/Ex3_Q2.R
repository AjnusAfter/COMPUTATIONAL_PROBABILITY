# seed
set.seed(123)

# parametros
nSamples <- 10000
areaTalhao <- 100 * 100
ladoTalhao <- 100

# categorias
categorias <- c("Ruim" = 0, "Média" = 0, "Boa" = 0, "Excelente" = 0)

calculaArea <- function(x1,y1,x2,y2,x3,y3)
{
  return (0.5 * abs(x1*(y2-y3) + x2*(y3-y1) + x3*(y1-y2)))
}

for (i in 1:nSamples)
{
  # sorteia coordenadas
  x1 <- runif(1, 0, ladoTalhao)
  y1 <- runif(1, 0, ladoTalhao)
  x2 <- runif(1, 0, ladoTalhao)
  y2 <- runif(1, 0, ladoTalhao)
  x3 <- runif(1, 0, ladoTalhao)
  y3 <- runif(1, 0, ladoTalhao)

  # calcula a area
  area <- calculaArea(x1, y1, x2, y2, x3, y3)

  # calcula a proporcao
  proporcao <- area / areaTalhao

  # classifica a cobertura
  if (proporcao < 0.05)
    categorias["Ruim"] <- categorias["Ruim"] + 1
  else if (proporcao < 0.10)
    categorias["Média"] <- categorias["Média"] + 1
  else if (proporcao < 0.20)
    categorias["Boa"] <- categorias["Boa"] + 1
  else
    categorias["Excelente"] <- categorias["Excelente"] + 1
}

# imprime resultados
print(categorias)

cat("\nRESULTADOS:\n")

for (categoria in names(categorias))
{
  quantidade <- categorias[categoria]
  percentual <- quantidade / nSamples * 100
  cat(categoria, ": ", quantidade, " (",
      sprintf("%.2f", percentual), "%)\n", sep = "")
}