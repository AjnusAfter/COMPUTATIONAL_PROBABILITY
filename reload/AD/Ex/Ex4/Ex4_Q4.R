# Created on Thu Oct 22 08:24:57 2026
# @author: ajna

nEngenheiros <- 7

# organizar TODOS:      Permutação
# mesa circular:        Permutação Circular
# permutação circular:  (PC)n = (n-1)!

# caso 1: (...) B1 S B2 (...) OU
# caso 2: (...) B2 S B1 (...)

# 3 viram 1
new_nEngenheiros <- nEngenheiros - 3 + 1

nManeirasDeOrganizar <- factorial(new_nEngenheiros - 1) * 2   # casos

cat(sprintf("Podemos organizar os %d engenheiros ao redor da mesa com a condição citada de %d maneiras diferentes.\n",
            as.integer(nEngenheiros), as.integer(nManeirasDeOrganizar)))