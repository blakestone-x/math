"""Exact finite hollow-matrix classification checks via additive compounds."""
from itertools import product,combinations
from fractions import Fraction as F
from sympy import Matrix

def compound(M,k):
    n=len(M);sets=list(combinations(range(n),k)); ix={s:i for i,s in enumerate(sets)}
    B=[[0]*len(sets) for _ in sets]
    for j,s in enumerate(sets):
        for u,i in enumerate(s):
            for r in range(n):
                if r in s and r!=i:continue
                t=list(s);t[u]=r
                inv=sum(t[v]>t[w] for v in range(k) for w in range(v+1,k))
                B[ix[tuple(sorted(t))]][j]+=(-1)**inv*M[r][i]
    return Matrix(B)

def is_extreme(M):
    n=len(M);unseen=set(range(n))
    while unseen:
        i=min(unseen);S={i};todo=[i]
        while todo:
            j=todo.pop()
            for k in list(unseen):
                if M[j][k] and k not in S: S.add(k);todo.append(k)
        unseen-=S
        if len(S)==1:continue
        if len(S)%2==0:return False
        j=next(j for j in S if j!=i);w=abs(M[i][j])
        if not w:return False
        sign={i:1}
        sign.update({k:-M[i][k]//w for k in S if k!=i})
        if any(abs(sign[j])!=1 or M[j][k]!=-w*sign[j]*sign[k] for j,k in combinations(S,2)):return False
    return True

checks=eq=0
for n in (2,3,4):
    pairs=list(combinations(range(n),2))
    for vals in product((-1,0,1),repeat=len(pairs)):
        M=[[0]*n for _ in range(n)]
        for (i,j),v in zip(pairs,vals): M[i][j]=M[j][i]=v
        H=max(sum(2*M[i][j]*s[i]*s[j] for i,j in pairs) for s in product((-1,1),repeat=n))
        # H >= trace positive from the theorem's prior inequality. Equality iff it
        # is an eigenvalue of some additive compound (or all-zero).
        actual=H==0 or any((compound(M,k)-H*Matrix.eye(len(list(combinations(range(n),k))))).det()==0 for k in range(1,n))
        assert actual==is_extreme(M),(n,vals,H)
        checks+=1;eq+=actual
print('Exact additive-compound classification cases:',checks,'equality:',eq)
