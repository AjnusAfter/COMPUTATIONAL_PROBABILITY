# Created on Thu Oct 22 08:44:08 2026
# @author: ajna

nScripts <- 5

# "ordem":          permutação ou arranjo
# ordena os totais: deve ser permutação
# permutação:       P(n) = n!

nFormasExecucao <- factorial(nScripts)

cat(sprintf("Para executar os %d scripts ordenados existem %d formas diferentes.\n",
            as.integer(nScripts), as.integer(nFormasExecucao)))

# "script1 e script2 devem sempre estar juntos (um seguido do outro) em qualquer ordem"
# 2 viram 1
nFormasExecucao <- factorial(nScripts - 2 + 1)

# caso 1: (...) S1 S2 (...) OU
# caso 2: (...) S2 S1 (...)

nFormasExecucao <- nFormasExecucao * 2

cat(sprintf("\nPara executar os %d scripts ordenados com a restrição dada existem agora %d formas diferentes.\n",
            as.integer(nScripts), as.integer(nFormasExecucao)))