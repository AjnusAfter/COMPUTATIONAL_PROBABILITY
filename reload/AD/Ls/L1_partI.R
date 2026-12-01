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


# 11
A = 30
# "pelo menos um" = 1 - oposto; oposto = aniversário em datas diferentes:
# 365/365 * 364/365 * 363/365 * (...) * 336/365  = 365!/335! * 1/365^30 = 
# 365!/(335!*365^30)
oposto <- prod((336:365) / 365)#  ; print(oposto)
ans <- 1 - oposto; print (ans)


#12

pAutoraOK = 0.8; pCorreioOK = 0.9; pCarteiroOK = 0.9;

# P(A|B) = Pa(InterB) / P(B)
# P(A) = P(não escreveu)
# P(B) = P(não chegou)
pChegou = pAutoraOK * pCorreioOK * pCarteiroOK
pNaoChegou = 1 - pChegou

ans <- (1-pAutoraOK)/ pNaoChegou; print(ans)

# 13

n = 10; k = 4
# C(n, k) -> (10)
#            (4)

ans <- factorial(n)/(factorial(k)*(factorial(n-k))); print(ans)

 
# 14
#k = 6; H = 7; M = 4; M >= 2

#i)
#casos:
#2M + 4H -> C(2,4) * C(4,7) -> 6 * 35 -> 210
c1 <- 6 * 35
#3M + 3H -> C(3,4) * C(3,3) -> 4 * 35 -> 140
c2 <- 4 * 35
#4M + 2H -> C(4,4) * C(2,4) -> 1 * 21-> 21
c3 <- 21

ans <- c1 + c2 + c3; print(ans)
 
# ii)
# Todos - (0 mulheres) - 4 casos de (1 mulher)
# C(6,11) - C(6,7) - 4*C(5,7)
ans <- choose(11,6) - choose(7,6) - 4*choose(7,5); print (ans)


# 15
n <- 7
#rodas com as outras crianças: 
nPosicoesOutrasCriancas <- factorial((n-2)-1)
nPosicoesCA <- 5      # 5 espaços entre as 5 crianças já sentadas
nPosicoesCB <- 6 - 2  # 6 espaços entre as 6 crianças já sentadas, menos ao lado de CA

ans <- nPosicoesOutrasCriancas * nPosicoesCA * nPosicoesCB; print (ans)


# 16
#quantos anagramas: TÁRTARA, assumindo Á = A; 
#3A; 2R; 2T : C(3,7); C(2,4); C(2,2);

ans <- choose(7, 3) * choose(4,2) * choose(2,2); print(ans)
# OU
ans <- factorial(7)/(factorial(3)*factorial(2)*factorial(2)); print(ans)


# 17
#URUGUAI, Começando com vogal: 3U; A1; 1I; 1G; 1R

#casos:
#U _ _ _ _ _ _ : P(6,2,1,1,1)
c1 <- factorial(6)/(factorial(2)*factorial(1)*factorial(1)*factorial(1)*factorial(1))
#A _ _ _ _ _ _ : P(6,3,1,1,1)
c2 <- factorial(6)/(factorial(3)*factorial(1)*factorial(1)*factorial(1)*factorial(1))
#I _ _ _ _ _ _ : P(6,3,1,1,1)
c3 <- factorial(6)/(factorial(3)*factorial(1)*factorial(1)*factorial(1)*factorial(1))

ans <- c1 + c2 + c3; print(ans)


# 18
#PIRACICABA, sem AA's: 3A; 2I; 2C; 1P; 1R; 1B
#para diferentes de A: P(7,2,2,1,1,1)
#e.g: _P_R_I_I_C_B_C -> 8 espaços para 3 A's -> C(3,8)

ans <- factorial(7)/(factorial(2)*factorial(2)*factorial(1)*factorial(1)*factorial(1)) * choose(8,3)
print (ans)


#19
#n >= 4

calculaEvento <-function(n)
{
  i   <- 2 * factorial(n) * factorial(n)
  ii  <- factorial(n) * factorial(n)
  iii <- n * factorial(2*n-1) 
  iv  <- n * (n-1) * factorial(2*n-2)
    
  return (c(i, ii, iii, iv))
}

n <- 4
v <- calculaEvento(n)
print(v)


# 20
pTemRisco_NaoAcusa       <- 0.10
pTemRisco_Acusa          <- 0.90

pNaoTemRisco_Acusa       <- 0.08
pNaoTemRisco_NaoAcusa    <- 0.92

pTemRisco                <- 0.02
pNaoTemRisco             <- 0.98

# a
# P (TemRisco|Acusa) = ?
# P (A|B) = P(AInterB) / P(B)

pTemRiscoDadoAcusa <- (pTemRisco*pTemRisco_Acusa)/(pTemRisco*pTemRisco_Acusa + pNaoTemRisco*pNaoTemRisco_Acusa)
print(pTemRiscoDadoAcusa)

# b 
# P(NaoTemRisco|NaoAcusa) = ?
# P (A|B) = P(AInterB) / P(B)

pNaoTemRiscoDadoNaoAcusa <- (pNaoTemRisco*pNaoTemRisco_NaoAcusa)/(pTemRisco*pTemRisco_NaoAcusa + pNaoTemRisco*pNaoTemRisco_NaoAcusa)
print(pNaoTemRiscoDadoNaoAcusa)


# 21
pExcessiva            <- 0.25
pNExcessiva           <- 0.75

pExcessiva_Reprovado  <- 0.99
pExcessiva_Aprovado   <- 0.01

pNExcessiva_Reprovado <- 0.17
pNExcessiva_Aprovado  <- 0.83

# P(Excessiva|Reprovado) = ?
# P(A|B) = P(AInterB) / P(B)

pExcessivaDadoReprovado <- (pExcessiva*pExcessiva_Reprovado)/(pExcessiva*pExcessiva_Reprovado + pNExcessiva*pNExcessiva_Reprovado)
print(pExcessivaDadoReprovado)


# 22
# CORAGEM: swap all
# Permutação caótica

somatorio <- 0
for (i in 0:7)
{
  somatorio <- somatorio + ((-1)**i)/factorial(i)
}

D7 <- factorial(7) * somatorio; print(D7)


# 23
# CORAGEM: só C e O permanecem
# Permutação caótica

somatorio <- 0
for (i in 0:5)
{
  somatorio <- somatorio + ((-1)**i)/factorial(i)
}

D5 <- factorial(5) * somatorio; print(D5)


# 24
# CORAGEM: só 2 letras à escolha permanecem
# Permutação caótica

somatorio <- 0
for (i in 0:5)
{
  somatorio <- somatorio + ((-1)**i)/factorial(i)
}

D5  <- factorial(5) * somatorio; print(D5)
C27 <- choose(7,2)

ans <- C27 * D5; print (ans)


# 25
n = 6; bloco = 3
novo.n <- n - bloco + 1

ans <- factorial(novo.n-1) * factorial(bloco); print(ans)

factorial(4)*factorial(5)*factorial(4)


# 26
n <- 7
# todas as crianças:
todas <- factorial(n-1)
# CA junto de CB
blocoAB <- factorial ((n-2+1)-1)
# [AB] | [BA]
permutaAB <- factorial(2)

ans <- todas - (blocoAB*permutaAB); print(ans)


# 27
n <- 5

# a
choose(5,3)

# b
choose(5,2)


# 28
choose(20,18)
choose(20,2)


# 29
n <- 3; p <- 6
# Combinação Completa (com repetição)
# CR(n,p) = C(n+p-1, p)
choose(n+p-1, p)