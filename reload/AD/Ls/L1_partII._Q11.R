dias <- 3 # de evento

#    H1        H2        H3        H4        n homens
#                                                X
# M2|M3|M4  M1|M3|M4  M1|M2|M4  M1|M2|M3     n-1 mulheres

nSamples <- 10000

# a.funcao <- function(n)
# {
#   dia1 <- n*(n-1)
#   dia2 <- n*(n-1)
# }

# Sorteia uma disposição válida nas 2*n cadeiras.
# Hj e Mj representam os integrantes do casal j.
# Cada posição corresponde a uma cadeira fixa:
# rotações da sequência são consideradas diferentes.
selecionasequencia <- function(n)
{
  if (length(n) != 1L || !is.finite(n) ||
      n < 3 || n != floor(n))
  {
    stop("n deve ser um número inteiro maior ou igual a 3.")
  }
  
  homens <- paste0("H", seq_len(n))
  mulheres <- paste0("M", seq_len(n))
  
  posicoes.impares <- seq(1, 2 * n, by = 2)
  posicoes.pares <- seq(2, 2 * n, by = 2)
  
  repeat
  {
    sequencia <- character(2 * n)
    
    # Escolhe aleatoriamente qual sexo ocupa a primeira cadeira.
    # Depois sorteia a ordem das pessoas de cada sexo.
    if (sample.int(2, 1) == 1)
    {
      sequencia[posicoes.impares] <- sample(homens)
      sequencia[posicoes.pares] <- sample(mulheres)
    } else
    {
      sequencia[posicoes.impares] <- sample(mulheres)
      sequencia[posicoes.pares] <- sample(homens)
    }
    
    # Extrai o número que identifica o casal de cada pessoa.
    casais <- substring(sequencia, 2)
    
    # Identifica o vizinho seguinte de cada cadeira.
    # A última cadeira tem a primeira como vizinha.
    vizinhos <- c(seq.int(2, 2 * n), 1L)
    
    # Aceita somente se nenhum casal ocupar cadeiras vizinhas.
    if (!any(casais == casais[vizinhos]))
    {
      return(sequencia)
    }
  }
}


# Verifica se cada pessoa ocupa a mesma cadeira nos dois dias.
validaposicao <- function(sequencia1, sequencia2)
{
  identical(sequencia1, sequencia2)
}


# Estima P(dia 1 = dia 2 e dia 3 diferente de ambos).
mesmaForma <- function(n, nsamples = 1000)
{
  cont <- 0
  
  # Exibe o progresso aproximadamente a cada 10% da execução.
  intervalo <- max(1, floor(nsamples / 10))
  
  for (i in seq_len(nsamples))
  {
    primeirodia <- selecionasequencia(n)
    segundodia <- selecionasequencia(n)
    
    # Só é necessário sortear o terceiro dia se os dois
    # primeiros forem iguais.
    if (validaposicao(primeirodia, segundodia))
    {
      terceirodia <- selecionasequencia(n)
      
      # Como os dias 1 e 2 são iguais, basta comparar com o dia 1.
      if (!validaposicao(primeirodia, terceirodia))
      {
        cont <- cont + 1
      }
    }
    
    if (i %% intervalo == 0 || i == nsamples)
    {
      cat(sprintf(
        "Primeira probabilidade: %d de %d simulações concluídas.\n",
        i, nsamples
      ))
    }
  }
  
  return(cont / nsamples)
}


# Estima P(os três dias terem disposições diferentes entre si).
formaDiferente <- function(n, nsamples = 1000)
{
  cont <- 0
  intervalo <- max(1, floor(nsamples / 10))
  
  for (i in seq_len(nsamples))
  {
    primeirodia <- selecionasequencia(n)
    segundodia <- selecionasequencia(n)
    
    # Se os dois primeiros dias forem iguais, o evento não ocorreu.
    if (!validaposicao(primeirodia, segundodia))
    {
      terceirodia <- selecionasequencia(n)
      
      # O terceiro dia deve ser diferente dos dois anteriores.
      if (
        !validaposicao(primeirodia, terceirodia) &&
        !validaposicao(segundodia, terceirodia)
      )
      {
        cont <- cont + 1
      }
    }
    
    if (i %% intervalo == 0 || i == nsamples)
    {
      cat(sprintf(
        "Segunda probabilidade: %d de %d simulações concluídas.\n",
        i, nsamples
      ))
    }
  }
  
  return(cont / nsamples)
}


# Configuração da simulação.
n <- 3
nsamples <- 1000  # Depois, pode aumentar para 100000.

# Permite reproduzir os resultados ao executar novamente.
set.seed(123)

cat("Calculando a primeira probabilidade...\n")
p1 <- mesmaForma(n, nsamples)

cat(sprintf(
  "\nPrimeira probabilidade estimada: %.6f (%.2f%%)\n\n",
  p1, 100 * p1
))

cat("Calculando a segunda probabilidade...\n")
p2 <- formaDiferente(n, nsamples)

cat(sprintf(
  "\nSegunda probabilidade estimada: %.6f (%.2f%%)\n",
  p2, 100 * p2
))