# Created on Wed Oct 21 18:17:19 2026
# @author: ajna

#Q2
##########################
nServidores           <- 8
nServidoresEscolhidos <- 3
nSistemasOperacionais <- 3   # Linux, Windows, FreeBSD
##########################

# from A

# "escolher 3 servidores"                = escolher partes: arranjo ou combinação
# sem cargos ou posições específicas     = ordem não importa: combinação
# combinação                             = n! / (p!*(n-p)!)

combinacao <- factorial(nServidores) /
  (factorial(nServidoresEscolhidos) * factorial(nServidores - nServidoresEscolhidos))

# from B

# "cada servidor pode ter qualquer um dos 3 sistemas, independentemente dos outros"
# Cada servidor tem 3 opções independentes
# Total = 3 * 3 * 3 =