#!/usr/bin/env python3
# Exact finite checks of the two cardinality-obstruction families.
from itertools import product, combinations

def con(A,E):
    A=set(A)
    if not A:return False
    seen={next(iter(A))}
    while True:
        nxt=seen|{v for u,v in E if u in seen and v in A}|{u for u,v in E if v in seen and u in A}
        if nxt==seen:return seen==A
        seen=nxt

def graph(r,t,leaf):
    X=[('x',i) for i in range(r)];Y=[('y',i) for i in range(r)];V=X+Y;E=set(map(frozenset,combinations(X,2)))|set(map(frozenset,combinations(Y,2)))
    for i in range(r):
        for j in range(t):
            a=('a',i,j);b=('b',i,j);V += [a,b];E.update(map(frozenset,[(a,b),(X[i],a),(Y[i],b)]))
        if leaf:
            l=('l',i);V.append(l);E.add(frozenset((X[i],l)))
    return V,E

def cut(V,E,L):
    F={e for e in E if len(e&L)==1};D={v:sum(v in e for e in F) for v in V};return F,D

a=b=0
for r in range(3,6):
    for t in range(1,4):
        for leaf in (False,True):
            V,E=graph(r,t,leaf);seen=set()
            for J in product(range(t),repeat=r):
                L={v for v in V if v[0] in ('x','a') or (v[0]=='b' and v[2]==J[v[1]])}
                F,D=cut(V,E,L);assert max(D.values())<=1 and F
                if not leaf:
                    assert con(L,E) and con(set(V)-L,E);a+=1
                else:
                    assert all(any(D[v]==1 for v in e) for e in E-F)
                    for d in range(1,4):
                        W=[(v,j) for v in V for j in range(d)];LL={(v,j) for v in L for j in range(d)}
                        EE={frozenset(((u,i),(v,j))) for u,v in E for i in range(d) for j in range(d)}|{frozenset(((v,i),(v,j))) for v in V for i,j in combinations(range(d),2)}
                        FF,DD=cut(W,EE,LL);assert max(DD.values())<=d
                        for e in EE-FF:
                            if any(DD[v]==d for v in e):continue
                            u,v=e
                            assert u[0]==v[0] and any(DD[z]==d and frozenset((u,z)) in EE-FF and frozenset((v,z)) in EE-FF for z in W)
                        b+=1
                assert frozenset(F) not in seen;seen.add(frozenset(F))
            assert len(seen)==t**r
print('minimal witness cuts checked:',a)
print('maximal blow-up witness cuts checked:',b)
