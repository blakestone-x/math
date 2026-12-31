"""Exact finite verification of Strinyi--Andai's four graph rules.

No dependencies beyond Python's standard library.
Run as: python3 check_counterexample.py
"""
from itertools import combinations, permutations
from math import factorial
from collections import Counter

V = tuple(range(8))
H = frozenset((a,b) for a,b in
              [(0,2),(0,5),(0,7),(1,5),(1,6),(2,3),
               (2,5),(3,4),(4,6),(4,7),(6,7)])
G = frozenset(combinations(V,2)) - H

def edge(E,a,b):
    return (min(a,b), max(a,b)) in E

# First checker: literal recursive application of the four source rules.
def reduce_order(E,p):
    if len(p) == 1:
        return True
    for v, rest in ((p[0],p[1:]), (p[-1],p[:-1])):
        neighbors = tuple(w for w in rest if edge(E,v,w))
        prefix = neighbors == rest[:len(neighbors)]
        clique = all(edge(E,a,b) for a,b in combinations(neighbors,2))
        if (prefix or clique) and reduce_order(E,rest):
            return True
    return False

# Second checker: bottom-up interval DP using independent bitmask tests.
def build_tables(E):
    A = [0]*8
    for a,b in E:
        A[a] |= 1<<b
        A[b] |= 1<<a
    clique = [True]*256
    for m in range(256):
        for v in V:
            if m>>v & 1 and ((m ^ (1<<v)) & ~A[v]):
                clique[m] = False
                break
    return A,clique

def interval_dp(A,clique,p):
    n = len(p)
    dp = [[False]*n for _ in range(n)]
    for i in range(n):
        dp[i][i] = True
    for k in range(2,n+1):
        for i in range(n-k+1):
            j = i+k-1
            mask = sum(1<<p[t] for t in range(i,j+1))
            for v,lo,hi in ((p[i],i+1,j),(p[j],i,j-1)):
                if not dp[lo][hi]:
                    continue
                nb = A[v] & mask
                prefix = sum(1<<p[t] for t in range(lo,lo+nb.bit_count()))
                if nb == prefix or clique[nb]:
                    dp[i][j] = True
                    break
    return dp[0][n-1]

def certify(E):
    A,C = build_tables(E)
    checked = accepted = 0
    pos = Counter()
    for p in permutations(V):
        x = reduce_order(E,p)
        y = interval_dp(A,C,p)
        assert x == y, (p,x,y)
        checked += 1
        accepted += x
        if x:
            pos[p[0]] += 1
    assert checked == factorial(8)
    return checked, accepted, [pos[v] for v in V]

def path(E,p):
    return set(p) == set(V) and len(p) == len(V) and all(
        edge(E,a,b) for a,b in zip(p,p[1:]))

def main():
    assert H.isdisjoint(G) and H | G == frozenset(combinations(V,2))
    assert path(H,(1,5,0,2,3,4,7,6))
    assert path(G,(0,1,2,4,5,7,3,6))
    witness = (7,5,2,1,6,4,3,0)
    assert reduce_order(H,witness)
    a = certify(H)
    b = certify(G)
    assert a[:2] == (40320,464) and b[:2] == (40320,0)
    print("graph, labelings checked, accepted, accepted by first label")
    print("H (sparse):", *a)
    print("G (complement):", *b)
    print("Both independent algorithms agree for every labeling.")
    print("Both graphs are connected: explicit Hamilton paths checked.")
    print("PASS")

if __name__ == "__main__":
    main()
