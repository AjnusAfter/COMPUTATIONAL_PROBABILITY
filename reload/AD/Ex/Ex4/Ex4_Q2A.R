# Created on Wed Oct 21 06:40:44 2026
# @author: ajna

#Q2
##########################
nServidores           <- 8
nServidoresEscolhidos <- 3
nSistemasOperacionais <- 3   # Linux, Windows, FreeBSD
##########################

# "escolher 3 servidores"                = escolher partes: arranjo ou combinação
# sem cargos ou posições específicas     = ordem não importa: combinação
# combinação                             = n! / (p!*(n-p)!)

combinacao <- factorial(nServidores) %/%
  (factorial(nServidoresEscolhidos) * factorial(nServidores - nServidoresEscolhidos))

cat(sprintf("É possível escolher os %d servidores para a tarefa de %d formas diferentes.\n",
            as.integer(nServidoresEscolhidos), as.integer(combinacao)))