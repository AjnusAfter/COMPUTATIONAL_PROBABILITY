# Created on Wed Oct 21 07:16:25 2026
# @author: ajna

#Q2
##########################
nServidores           <- 8
nServidoresEscolhidos <- 3
nSistemasOperacionais <- 3   # Linux, Windows, FreeBSD
##########################

# "cada servidor pode ter qualquer um dos 3 sistemas, independentemente dos outros"
# Cada servidor tem 3 opções independentes
# Total = 3 * 3 * 3 = 3^3

nFormasEscolherSistemaOperacional <- nSistemasOperacionais ^ nServidoresEscolhidos
cat(sprintf("É possível atribuir os sistemas operacionais de %d maneiras diferentes.\n",
            as.integer(nFormasEscolherSistemaOperacional)))