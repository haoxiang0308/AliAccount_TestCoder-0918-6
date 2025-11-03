#!/bin/bash

# Função para verificar se um número é par
is_par() {
    local numero=$1
    
    # Verifica se o número é par usando o operador de módulo
    if [ $((numero % 2)) -eq 0 ]; then
        return 0  # Retorna 0 (verdadeiro) se for par
    else
        return 1  # Retorna 1 (falso) se for ímpar
    fi
}

# Exemplo de uso da função
if [ $# -eq 1 ]; then
    if is_par $1; then
        echo "$1 é um número par."
    else
        echo "$1 é um número ímpar."
    fi
else
    echo "Uso: $0 <número>"
    echo "Exemplo: $0 4"
fi