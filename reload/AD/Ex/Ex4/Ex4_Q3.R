# Created on Wed Oct 21 18:34:15 2026
# @author: ajna

nProgramadores      <- 7
nEngenheiras        <- 4
nPessoasEscolhidas  <- 6
nPessoasEngenheiras <- 2:nEngenheiras   # equivale a list(range(2, nEngenheiras+1))

combinacao <- function(n, p) {
  factorial(n) / (factorial(p) * factorial(n - p))
}

nFormasGrupo <- 0
for (p in nPessoasEngenheiras) {
  parcela <- combinacao(nEngenheiras, p) * combinacao(nProgramadores, nPessoasEscolhidas - p)
  nFormasGrupo <- nFormasGrupo + parcela
  cat(sprintf("Para %d engenheiras e %d programadores: C(%d,%d) * C(%d,%d) = %d\n",
              p, nPessoasEscolhidas - p,
              nEngenheiras, p,
              nProgramadores, nPessoasEscolhidas - p,
              as.integer(parcela)))
}

cat(sprintf("\nSomando:\nPodemos escolher o grupo, garantindo que haja pelo menos duas engenheiras na equipe de %d formas diferentes.\n",
            as.integer(nFormasGrupo)))