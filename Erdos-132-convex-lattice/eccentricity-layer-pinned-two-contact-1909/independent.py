#!/usr/bin/env python3
"""Exact checks for all subsets of a 4x3 integer lattice plus targeted circular fixtures. No floating angles."""
from itertools import combinations,product
from collections import Counter

def suites():
    P=list(product(range(4),range(3)))
    yield P, range(1,1<<len(P))
    for x in range(31,35):
        for y in range(35,54):
            P=[(0,0),(x,y),(x,-y),(65,0),(60,25),(60,-25),(63,16),(63,-16)]
            yield P,[7+(m<<3) for m in range(1,32)]
def d2(i,j):
    x,y=P[i]; a,b=P[j]
    return (x-a)**2+(y-b)**2

def cross(i,j,k):
    x,y=P[i]; a,b=P[j]; c,d=P[k]
    return (a-x)*(d-y)-(b-y)*(c-x)

C=Counter()
for P,masks in suites():
  D=[[d2(i,j) for j in range(len(P))] for i in range(len(P))]
  for mask in masks:
    S={i for i in range(len(P)) if mask>>i&1}
    lengths=sorted({D[i][j] for i,j in combinations(S,2)},reverse=True)
    if len(lengths)<3: continue
    C['sets']+=1
    ecc={i:max(D[i][j] for j in S) for i in S}
    for k in range(2,len(lengths)):
        L,d=lengths[k-1:k+1]
        A={i for i in S if ecc[i]>L}
        B={i for i in S if ecc[i]==L}
        I=S-A-B
        assert all(ecc[i]<=d for i in I)
        G={i:{j for j in S if D[i][j]==d} for i in S}
        I1={i for i in I if I&G[i]}
        I0=I-I1
        leaves={i for i in I1 if len(I&G[i])==1}
        T=B|I1
        C['third' if k==2 else 'later']+=1
        for i in S:
            C['pins']+=1
            b=len(B&G[i])
            assert b<=2
            if b==2:C['degree two']+=1
            if i not in I1: assert len(T&G[i])<=2
            J=G[i]-A
            if len(J)<3: continue
            C['triples or larger']+=1
            C['third triples' if k==2 else 'later triples']+=1
            # On an open arc shorter than pi, the endpoints are precisely
            # the two directions having all other directions on one side.
            low=[j for j in J if all(cross(i,j,z)>0 for z in J-{j})]
            hi=[j for j in J if all(cross(i,j,z)<0 for z in J-{j})]
            assert len(low)==len(hi)==1
            for j in J-set(low+hi):
                assert j not in B
                if j in I1:
                    assert j in leaves and G[j]&I=={i}
                    C['middle leaves']+=1
        def induced(A): return sum(len(G[i]&A) for i in A)//2
        assert 2*induced(T)<=2*len(T)+len(leaves)
        crosscount=sum(len(G[i]&A) for i in I0)
        c0=max((len(G[i]&A) for i in I0),default=0)
        assert crosscount<=min(c0*len(I0),len(A)+len(I0))
        assert 2*induced(S)<=2*(induced(A)+len(T)+2*len(A)+2*len(I0)
                                +min(c0*len(I0),len(A)+len(I0)))+len(leaves)
for key in ('sets','third','later','pins','degree two','triples or larger','third triples','later triples','middle leaves'):
    print(key,C[key])
print("Finite exact grid checks: PASS")
