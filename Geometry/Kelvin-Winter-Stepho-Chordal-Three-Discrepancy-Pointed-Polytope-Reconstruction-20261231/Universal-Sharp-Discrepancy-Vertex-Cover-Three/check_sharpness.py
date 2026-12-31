from itertools import combinations
from sympy import Matrix
from math import prod
Z=[(1,0),(0,2),(-1,-2)]
def points(q):
    out=[]
    for group in range(3):
        for i in range(3):
            base=[(5,-2,-2),(-5,2,2), ((9,-10,22) if q else (-9,-22,10))][group]
            v=tuple(base[(j-i)%3] for j in range(3))
            w=tuple(7*Z[i][j] if group==2 else 3*Z[i][j]+4*Z[(i+(1 if group==0 else -1))%3][j] for j in range(2))
            out.append(v+w)
    return out
def all_data(P):
    A=[tuple(p)+(1,) for p in P]
    assert Matrix(A[:6]).det()!=0
    assert all(sum(p[k] for p in P[:6])==0 for k in range(5))
    supports=set()
    for I in combinations(range(9),5):
        B=Matrix([A[i] for i in I])
        null=B.nullspace()
        if len(null)!=1: continue
        vals=Matrix(A)*null[0]
        if not (min(vals)<0<max(vals)):
            supports.add(frozenset(i for i,v in enumerate(vals) if v==0))
    def face(I):
        return set.intersection(set(range(9)),*(set(F) for F in supports if set(I)<=F))
    assert all(face([i])=={i} for i in range(9))
    edges={I for I in combinations(range(9),2) if face(I)==set(I)}
    Gram=Matrix(P)*Matrix(P).T
    dist={(i,j):Gram[i,i]+Gram[j,j]-2*Gram[i,j] for i,j in combinations(range(9),2)}
    return supports,edges,Gram,dist
P,Q=points(False),points(True)
FP,EP,GP,DP=all_data(P);FQ,EQ,GQ,DQ=all_data(Q)
assert EP==EQ and len(EP)==30
assert GP.diagonal()==GQ.diagonal()
assert all(DP[e]==DQ[e] for e in EP)
D={e for e in DP if DP[e]!=DQ[e]}
covers=[k for k in range(1,10) if any(all(i in C or j in C for i,j in D) for C in combinations(range(9),k))]
assert min(covers)==3
print(len(FP),len(FQ),len(EP),D)
print('cover',min(covers),'rank', (GQ-GP).rank(), 'eigenvalues', (GQ-GP).eigenvals())

