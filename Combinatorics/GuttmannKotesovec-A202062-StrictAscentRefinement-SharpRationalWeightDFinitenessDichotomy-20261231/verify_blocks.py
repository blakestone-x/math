#!/usr/bin/env python3
"""Literal primitive-word enumeration versus weighted blocks and shifted-state labels."""
from collections import defaultdict, Counter
from math import comb
from fractions import Fraction as F
MAXK=5
literal=[Counter() for _ in range(MAXK+1)]
literal[0][0]=1

def dfs(w,k):
    literal[k][len(w)]+=1
    if len(w)>=3*MAXK:return
    for a in range(k+2):
        if a==w[-1]:continue
        ka=k+(a>w[-1])
        if ka>MAXK:continue
        if any(wi>a>wj for i,wi in enumerate(w) for wj in w[i+1:]):continue
        dfs(w+(a,),ka)
dfs((0,),0)
# states (A,S,h,length), block dynamics exact integer multiplicities.
state={(0,0,1,2):1,(0,0,0,3):1}
shift={(1,0,1,2):1,(0,1,0,3):1}
for k in range(1,MAXK+1):
    out=Counter()
    for (A,S,h,n),mult in state.items():out[n]+=mult
    assert out==literal[k],(k,out,literal[k])
    assert shift=={(A+h,S+1-h,h,n):v for (A,S,h,n),v in state.items()}
    print('k=',k,'primitive counts by length=', sorted(out.items()),'total=',sum(out.values()))
    if k==MAXK:break
    new=defaultdict(int); nxt=defaultdict(int)
    for (A,S,h0,n),mult in state.items():
        for j in range(h0,S+2):
            new[A+j,S+1-j,1,n+1]+=mult
            for D in range(A+j+1):
                for r in range(1,D+2):
                    new[A+j-D,S+1-j,0,n+1+r]+=mult*comb(D,r-1)
    # Independently enumerate shifted labels, using only endpoint mode constraints.
    for (X,Y,h0,n),mult in shift.items():
        for h in (0,1):
            for g in range(Y+2):
                yy=Y+1-g-h
                if yy<1-h:continue
                if h==1:
                    xx=X+g+1
                    assert xx>=1
                    nxt[xx,yy,h,n+1]+=mult
                else:
                    for D in range(X+g+1):
                        xx=X+g-D
                        for r in range(1,D+2):nxt[xx,yy,h,n+1+r]+=mult*comb(D,r-1)
    state=dict(new);shift=dict(nxt)
# Exact algebraic identities at rational saddle samples.
for a in (F(1,4),F(1,3),F(2,5),F(4,9)):
    b=1-a;x=a**3/(1-2*a);u=(1+x)/b;v=u/a
    th=a/(a+x/(1-b));l=1-th
    assert th==(1-2*a)/b and l==a/b
    assert a/b+th==1 and l*b/a==1
    VJ=a/b**2+th*l; VD=l*b/a**2+th*l*(b/a)**2; CD=-th
    assert (VJ+VD-2*CD,VJ,-VJ+CD)==(2/a,2*a/b,-1/b)
    lam=(x*u+x*x*v/(1-b))/(1-a);c=1/b
    assert lam==x*(1+x)/(b*(1-2*a))==a**3*(1-a-a*a)/(1-2*a)**3==(c-1)**3*(-c*c+3*c-1)/(c*c*(2-c)**3)
print('All literal-word, weighted-block, shifted-state, and rational saddle checks pass.')
