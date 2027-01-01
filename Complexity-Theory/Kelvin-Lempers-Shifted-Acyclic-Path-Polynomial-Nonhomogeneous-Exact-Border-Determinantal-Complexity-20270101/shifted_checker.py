"""Exact construction checks for constant-shift read-once formula determinant upper.
The universal lower bound is analytical; finite checks do not prove it."""
from functools import lru_cache
from random import Random
from itertools import product
import sympy as sp

@lru_cache(None)
def shapes(n):
    if n==1: return ("x",)
    return tuple((op,L,R) for i in range(1,n) for L in shapes(i)
                 for R in shapes(n-i) for op in ("+","*"))

def formula(T,X):
    if T=="x":return X.pop(0)
    a=formula(T[1],X);b=formula(T[2],X)
    return a+b if T[0]=="+" else a*b

def abp(T,X,s,t,edges,nxt):
    if T=="x":
        edges.append((s,t,X.pop(0)));return
    if T[0]=="+":
        abp(T[1],X,s,t,edges,nxt);abp(T[2],X,s,t,edges,nxt)
    else:
        u=nxt[0];nxt[0]+=1
        abp(T[1],X,s,u,edges,nxt);abp(T[2],X,u,t,edges,nxt)

def pencil(T,X,c):
    edges=[];nxt=[2];abp(T,X.copy(),0,1,edges,nxt);N=nxt[0]-1
    M=sp.zeros(N);M[0,0]=c
    for i in range(1,N):M[i,i]=1
    for u,v,a in edges:
        if u==0 and v==1:M[0,0]+=a
        elif u==0:M[0,v-1]-=a
        elif v==1:M[u-1,0]+=a
        else:M[u-1,v-1]-=a
    return M

def adds(T):return 0 if T=="x" else int(T[0]=="+")+adds(T[1])+adds(T[2])
rng=Random(20270101)
identities=0;ranks=0;evals=0
for n in range(1,7):
    ts=list(shapes(n))
    if len(ts)>100:ts=rng.sample(ts,100)
    symbols=list(sp.symbols("x0:"+str(n)))
    for T in ts:
        p=n-adds(T)
        f=formula(T,symbols.copy())
        M=pencil(T,symbols,1)
        assert M.rows==p
        exps=sp.Poly(f,*symbols).monoms()
        assert sp.Matrix(exps).rank()==adds(T)+1
        ranks+=1
        # exact symbolic polynomial comparison on all <=4-variable formulas and sampled larger trees
        if n<=4 or rng.randrange(8)==0:
            assert sp.expand(M.det(method='berkowitz')-f-1)==0
            identities+=1
        # Evaluate over three prime fields, with coefficient shift -1 and squarefree factor two extra variables.
        for mod in (2,3,5):
            vals=[rng.randrange(mod) for _ in symbols];c=mod-1
            g=int(formula(T,vals.copy()))+c
            N=pencil(T,vals,c);z,w=rng.randrange(mod),rng.randrange(mod)
            D=sp.diag(N,z,w)
            assert (int(D.det())-g*z*w)%mod==0
            evals+=1
print("PASS:",ranks,"support-rank checks,",identities,"symbolic determinant identities,",evals,"finite-field determinant-with-gates evaluations")
