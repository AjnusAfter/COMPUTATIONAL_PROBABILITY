#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Wed Dec  9 20:22:14 2026

@author: jn
"""

import random

random.seed(123)

# função para movimento aleatório dentro do labirinto
def mover(posicao, dimensao):
    # direcoes possiveis: cima, baixo, esquerda, direita
    direcoes = [(-1,0), (1,0), (0,-1), (0,1)]
    x,y = posicao
    
    while True:
        dx, dy = random.choice(direcoes)
        nx,ny = x + dx, y + dy
        
        if (1 <= nx) and (nx <= dimensao) and (1 <= ny) and (ny <= dimensao):
            return(nx,ny)
        
def gerarPastilhas(pastilhas, dimensao):
    posicoes = set()
    
    while len(posicoes) < pastilhas:
        pos = (random.randint(1, dimensao), random.randint(1, dimensao))   
        if (pos != (1,1)):
            posicoes.add(pos)
            
    return list(posicoes)
        
N = 11
numeroPastilhas = 4
posicaoInicialFantasmas = [(1, N), (N, 1), (N,N)]        
vitorias = 0
nSamples = 1000

for _ in range(nSamples):
    pacman = (1,1)
    fantasmas = posicaoInicialFantasmas[:]
    pastilhas = gerarPastilhas(numeroPastilhas, N)
    coleta = set()
    
    while True:
        # movimenta o pac-man
        pacman = mover(pacman, N)
        
        # verifica se coletou todas as pastilhas
        if pacman in pastilhas:
            coleta.add(pacman)
            
        if len(coleta) == numeroPastilhas:
            vitorias+=1
            break
        
        # movimenta os fantasmas
        fantasmas = [mover(f, N) for f in fantasmas]
        
        # verifica se o pac-man foi capturado
        if pacman in fantasmas:
            break
        
probVitoria = vitorias/nSamples
print(f"Probabilidade estimada: {probVitoria:.4f}")
