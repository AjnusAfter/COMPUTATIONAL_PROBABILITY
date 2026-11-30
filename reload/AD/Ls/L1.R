# 1
# R _ SP _ R
# R 3 SP 2 R
3 * 2 # = 6

# 2
3 * 4 * 4 * 1 # = 48

# 3
   # 3.1)  9 * 8 * 1 (0)       = 72
   #       8 * 8 * 4 (2,3,4,6) = 256
         72 + 256           # = 328
         
   # 3.2)  9 * 8 * 5           = 360
   #       1(0) * 8 * 4        = 32
         360 - 32            # = 328
         
# 4
    #   Rapazes:        Moças:
    # R1 -> 10 modos |  5 moças
    # R2 -> 8 modos  |  5 lugares
    # R3 -> 6 modos  |  5! modos: 120
    # R4 -> 4 modos
    # R5 -> 2 modos
8 * 6 * 4 * 2 * 120

# 5
# (5 - 1)! = 4! 
factorial(4)

# 6
J = 2/3; M = 3/4

#R: J resolve OU M resolve OU J&M resolvem

pJ = J * (1-M)
pM = (1-J) * M
pJM = J * M

pJ + pM + pJM
11/12

# 7
B = 6; U = 3

# formas de distribuir 6 bolas em 3 urnas 
n.omega = U**B # 3⁶ = 729

n.urna1.vazia   = (U-1)**B # 2⁶ = 64
n.urna2.vazia   = (U-1)**B # 2⁶ = 64
n.urna3.vazia   = (U-1)**B # 2⁶ = 64

n.2urnas.vazias = 3 #(3) (combinação de 3, 2 a 2)
                    #(2)

n.alguma.vazia = (n.urna1.vazia + n.urna2.vazia + n.urna3.vazia) - n.2urnas.vazias
# (3 * 2⁶) - 3 = 189

n.pelo.menos.1.vazia = n.alguma.vazia / n.omega # 189/729 = 7/27
n.nenhuma.vazia = 1  - n.pelo.menos.1.vazia     # 27/27 - 7/27 = 20/27
print(n.nenhuma.vazia)
20/27


# 8
nSamples <- 300
# eventoA -> divisível por 3; eventoB -> divisível por 5
# P(AUB) = ?

nA   <- nSamples / 3        # 100
nB   <- nSamples / 5        # 60
nAUB <- nSamples / (5*3)    # 20

pA <- nA / nSamples         # 1/3
pB <- nB / nSamples         # 1/5
pAInterB <- nAUB / nSamples # 1/15

pAUB <- pA + pB - pAInterB; print(pAUB)
7/15


# 9
nBot = 0.8;             nNotBot = 1 - nBot       # 0.2
pGolBot = 0.4;      pNotGolBot  = 1 - pGolBot    # 0.6
pGolNotBot = 0.7; pNotGolNotBot = 1 - pGolNotBot # 0.3

# a
nBot * pGolBot

# b
pGol <- nBot*pGolBot + nNotBot*pGolNotBot; print(pGol)

# c
#P(A|B) = P(AInterB) / P(B)
pADadoB <- (nBot*pNotGolBot) / (1 - pGol); print(pADadoB)


# 10
# a
# "pelo menos um" = 1 - oposto
1 - (5/6 * 5/6 * 5/6 * 5/6)

# b
pDuplo6 <- 1/6 * 1/6          # 1/36
pNenhumDuplo6 <- 1 - pDuplo6  # 35/36
# em 24 lançamentos
pNenhumDuplo6 <- pNenhumDuplo6**24

pPeloMenosUmDuplo6 <- 1 - pNenhumDuplo6; print(pPeloMenosUmDuplo6)