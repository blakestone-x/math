#!/usr/bin/env python3
"""Exact rational Gram and CPSD marker identities; finite diagnostic only."""
from fractions import Fraction as F
from math import isqrt
from itertools import product
import json

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def gram(X):return [[dot(x,y) for y in X] for x in X]
def four_squares(v):
    v=F(v); assert v>=0
    n=v.numerator*v.denominator
    pairs={}
    for a in range(isqrt(n)+1):
        for b in range(isqrt(n-a*a)+1):
            pairs.setdefault(a*a+b*b,(a,b))
    for k,(a,b) in pairs.items():
        if n-k in pairs:
            c,d=pairs[n-k]
            out=[F(x,v.denominator) for x in (a,b,c,d)]
            assert dot(out,out)==v
            return out
    raise AssertionError("four-square search failed")

def check(P,Q):
    P,Q=list(map(F,P)),list(map(F,Q))
    p,q=len(P),len(Q); assert q==1
    A=[[x*Q[0]] for x in P]
    s=p+q;k0=1
    L=max(F(1),max(x[0] for x in A))
    m=1+2*s*s*L;M=2*m*m;c=M+s*L*L+1
    U=A;V=[[F(1)]]
    GL,GR=gram(U),gram(V)
    H1=gram([[x] for x in P]);H2=gram([[x] for x in Q])
    Rs=[[[M*(i==j)+G[i][j]-H[i][j] for j in range(len(G))]
         for i in range(len(G))] for G,H in [(GL,H1),(GR,H2)]]
    if p==1:Y1=[four_squares(Rs[0][0][0]/2)]
    else:
        assert Q==[F(2)]
        Y1=[[m*(i==j) for j in range(p)]+[P[i],P[i]/2,P[i]/2]
            for i in range(p)]
        for row in Y1:row.extend([F(0)]*(4*p-len(row)))
    Y2=[four_squares(Rs[1][0][0]/2)]
    for R,Y in zip(Rs,(Y1,Y2)):
        assert [[2*z for z in row] for row in gram(Y)]==R
        assert max(abs(x) for row in Y for x in row)<c
    size=9*s; width=16*s+1
    Z=[[F(0) for _ in range(size)] for _ in range(size)]
    side=lambda i:0 if i<p else 1
    basedim=(p,q)
    for i in range(s):
        for j in range(s):
            si,sj=side(i),side(j)
            if si==sj:
                ii=i-(p if si else 0);jj=j-(p if si else 0)
                Z[i][j]=8*basedim[si]*c*c+M*(i==j)+(GL,GR)[si][ii][jj]
            else:Z[i][j]=A[min(i,j)][0]
    # ordinary CP witness
    C=[[F(0)]*width for _ in range(size)]
    a=(F(3,5),F(4,5));b=(F(-4,5),F(3,5))
    pairs=[]
    for si,d in enumerate(basedim):
        for j in range(4*d):
            aa=s+2*len(pairs);pairs.append((si,j,aa,aa+1))
            for h in (aa,aa+1):
                Z[h][h]=1
                off=2*(h-s);C[h][off:off+2]=a
                for i in range(s):
                    if side(i)==si:
                        Z[i][h]=Z[h][i]=c
                        ii=i-(p if si else 0)
                        C[i][off:off+2]=[c*x+m*(ii==j)*y for x,y in zip(a,b)]
    for i,row in enumerate(P+Q):C[i][-1]=U[i][0] if i<p else 1
    assert all(x>=0 and x.denominator in (1,5) for row in C for x in row)
    assert gram(C)==Z
    # CPSD witness: first scalar block and 2x2 marker blocks; flattened for exact trace products.
    X=[]
    for i in range(size):
        row=[(P+Q)[i] if i<s else F(0)]
        for si,j,aa,bb in pairs:
            if i==aa:row.extend([F(1),F(0),F(0),F(0)])
            elif i==bb:row.extend([F(0),F(0),F(0),F(1)])
            elif i<s and side(i)==si:
                ii=i-(p if si else 0);y=(Y1,Y2)[si][ii][j]
                row.extend([c,y,y,c]);assert c>=abs(y)
            else:row.extend([F(0)]*4)
        X.append(row)
    assert gram(X)==Z
    return {"input":[[str(x) for x in row] for row in A],
            "target_order":size,"supplied_CP_width":width,
            "exact_CPSD_witness_dimension":8*s+1,"gram_entries_checked":size*size,
            "residuals_exact":True}
out=[check([1],[1]),check([1],[2]),check([F(1,2),1],[2])]
print(json.dumps({"fixtures":out,"total_gram_entries":sum(x["gram_entries_checked"] for x in out)},indent=2))

