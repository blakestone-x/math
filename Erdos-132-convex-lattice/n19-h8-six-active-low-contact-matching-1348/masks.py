"""Cyclic upper masks, compressed W endpoints, and local rejection certificates."""
from collections import Counter
from itertools import combinations, product


H = range(8)
def p(i,j):
    return tuple(sorted((i,j)))
def pairs(X):
    return tuple(combinations(sorted(X),2))
def crosses(x,y):
    a,b=x; c,d=y
    return a<c<b<d or c<a<d<b
def ok(G,x,y):
    if set(x)&set(y) or crosses(x,y):
        return True
    a,b,c,d=sorted(x+y)
    return sum(q in G for q in ((a,c),(b,d)))>=1+(x in G)+(y in G)

def masks():
    # Strict hull: U=0, other inactive V. G = diameter edges in A.
    for V in range(1,8):
        A=tuple(i for i in H if i not in (0,V))
        C=(0,)+A
        for m in (3,4,5):
            for G in combinations(pairs(A),m):
                if set().union(*G)!=set(A):continue
                if not all(crosses(q,(0,V)) for q in G):continue
                if not all(ok(G,q,t) for q,t in pairs(G)):continue
                pool=[x for x in pairs(C) if x not in G and
                      all(ok(G,x,y) for y in G+((0,V),))]
                for M in (M for k in range(5,len(pool)+1) for M in combinations(pool,k)):
                    if not all(ok(G,x,y) for x,y in pairs(M)):continue

                    u=sum(0 in x for x in M)
                    for v in range(u,3):
                        for L in combinations(A,v):
                            Ledges=tuple(p(i,V) for i in L)
                            if all(ok(G,q,t) for q in Ledges for t in G+M):
                                yield A,G,M,V,set(L)



# Stabilizer of the unordered opposite inactive pair.
def transform(E,k,d):
    return tuple(sorted(p((k+d*i)%8,(k+d*j)%8) for i,j in E))

def shape(G,marks):
    return min((transform(G,k,d),transform(marks,k,d)) for k,d in product([0,4],[-1,1]))

def read(s):
    return tuple(sorted(tuple(map(int,x)) for x in s.split()))

match=read("15 26 37")
classes=[
    (match,read("03 04 05 14 16 25 27 47")),
    (match,read("03 04 14 16 25 27 36")),
    (match,read("03 04 16 25 27 36 47")),
    (match,read("03 04 14 16 25 27 36 47")),
    (match,read("03 04 05 14 16 25 27 36 47")),
    (read("15 16 26 37"),read("03 04 05 14 25 27 36 47")),
    (read("15 16 26 27 37"),read("03 04 05 14 17 25 36 47"))]
index={shape(*rep):k for k,rep in enumerate(classes,1)}
assert len(index)==7
counts=Counter()
for A,G,M,V,L in masks():
    assert V==4
    marks=M+((0,V),)+tuple(p(i,V) for i in L)
    k=index[shape(G,marks)]
    counts[k]+=1
    print(k, G, tuple(sorted(marks)))
print(sorted(counts.items()))
assert sum(counts.values())==17

