# Created on Wed Oct 21 05:47:58 2026
# @author: ajna

library(MASS)  # para fractions()

probLucas <- 2/3
probAna   <- 3/4

# P(pelo menos um) = 1 - P(nenhum)

probNenhum <- (1 - probLucas) * (1 - probAna)
cat(sprintf("P(nenhum corrigir) = %s = %.2f (%.2f%%)\n",
            as.character(fractions(probNenhum)), probNenhum, probNenhum * 100))

probPeloMenosUm <- 1 - probNenhum
cat(sprintf("P(pelo menos um corrigir) = %s = %.2f (%.2f%%)\n",
            as.character(fractions(probPeloMenosUm)), probPeloMenosUm, probPeloMenosUm * 100))