"""Exact combinatorial trigger for the analytic odd-core rejection."""
from itertools import combinations

def edges(U):
    return {tuple(sorted(e)) for e in U}

def odd_cores(U):
    U=edges(U)
    active=sorted({j for e in U for j in e})
    for m in range(5,min(len(U),len(active))+1,2):
        k=m//2
        for V in combinations(active,m):
            if edges((V[i],V[(i+k)%m]) for i in range(m))<=U:
                yield V

def perimeter(V):
    return edges((V[i],V[(i+1)%len(V)]) for i in range(len(V)))

def reject(h,U,second_pairs):
    D=edges(second_pairs)
    for V in odd_cores(U):
        m=len(V)
        if (h>m or m>=7) and len(D&perimeter(V))>=m-2:
            return V
    return None
