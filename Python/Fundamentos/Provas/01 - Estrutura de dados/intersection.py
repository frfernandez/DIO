# TODO: Crie uma função 'elementos_comuns' que receba duas listas de números inteiros separados por espaço:


def elementos_comuns(lista1, lista2):
    set1 = set(lista1)
    set2 = set(lista2)
    return list(set1.intersection(set2))

# Leitura das listas
entrada1 = input().split()
entrada2 = input().split()

try:
    # Converte todos os elementos para inteiros (aceita positivos e negativos)
    lista1 = [int(item) for item in entrada1]
    lista2 = [int(item) for item in entrada2]
    
    comuns = elementos_comuns(lista1, lista2)
    print(f"Elementos comuns às duas listas: {comuns}")
except ValueError:
    print("Entrada inválida.")
