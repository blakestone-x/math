"""Nine cyclic hull letters. Enumerate every diagonal-compatible mark set."""
from itertools import combinations
from collections import Counter

H = set(range(9))

def pairs(S):
    return tuple(combinations(sorted(S), 2))

def ok(x,y,G):
    if set(x) & set(y):
        return True
    i,j,k,l = sorted(x+y)
    diagonals = {(i,k),(j,l)}
    return x in diagonals or len(G & diagonals) >= 1+(x in G)+(y in G)

def count(a):
    counts = Counter()
    for choice in combinations(range(9),a):
        if 0 not in choice:
            continue
        A = set(choice)
        B = H-A
        for d in range((a+1)//2,a):
            for G0 in combinations(pairs(A),d):
                G = set(G0)
                if set().union(*G) != A:
                    continue
                if not all(ok(x,y,G) for x,y in pairs(G)):
                    continue
                pool = [x for x in pairs(H) if x not in G and
                        all(ok(x,y,G) for y in G)]
                def visit(M,Q):
                    L = [x for x in M if set(x)<=B]
                    if all(any(set(x) <= set(t) for x in L)
                           for t in combinations(sorted(B),4)):
                        covers = [A|set(t) for t in combinations(sorted(B),6-a)
                                  if all(set(x) & set(t) for x in L)]
                        assert covers
                        cost = min(sum(set(x)<=C for x in M) for C in covers)
                        assert cost <= 4
                        counts[d,len(L),cost] += 1
                    for i,x in enumerate(Q):
                        visit(M+[x],[y for y in Q[i+1:] if ok(x,y,G)])
                visit([],pool)
    print('active',a,'total',sum(counts.values()))
    for d,k in sorted({(d,k) for d,k,v in counts}):
        print('diameters',d,'inactive marks',k,
              'costs 0..4',[counts[d,k,v] for v in range(5)])

if __name__ == '__main__':
    count(3)
    count(4)
