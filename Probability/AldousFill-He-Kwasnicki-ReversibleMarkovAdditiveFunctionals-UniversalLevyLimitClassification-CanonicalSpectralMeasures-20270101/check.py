#!/usr/bin/env python3
"""Exact standalone Gaussian-rational Schur and balanced multi-rare-star checks."""
from fractions import Fraction as F
from itertools import product
import json
def c(x=0,y=0): return (F(x),F(y))
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def sub(x,y): return add(x,neg(y))
def mul(x,y): return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def inv(x):
    a,b=x; d=a*a+b*b
    assert d
    return (a/d,-b/d)
def div(x,y): return mul(x,inv(y))
def sumc(xs):
    z=c()
    for x in xs:z=add(z,x)
    return z
def solve(A,b):
    rows=[r[:]+[y] for r,y in zip(A,b)]
    n=len(rows)
    for j in range(n):
        k=next(k for k in range(j,n) if rows[k][j]!=c())
        rows[j],rows[k]=rows[k],rows[j]
        d=rows[j][j]
        rows[j]=[div(x,d) for x in rows[j]]
        for i in range(n):
            if i!=j:
                h=rows[i][j]
                rows[i]=[sub(x,mul(h,y)) for x,y in zip(rows[i],rows[j])]
    return [r[-1] for r in rows]
def dot(x,y,pi): return sumc(mul(c(p),mul(a,b)) for a,b,p in zip(x,y,pi))
def matmul(X,Y):
    return [[sumc(mul(X[i][k],Y[k][j]) for k in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]
def verify_schur(n,shift):
    # Reversible complete weighted graph, uniform stationary law, centered reward.
    A=[[c(-F((i+j+shift)%4+1)) if i!=j else c() for j in range(n)] for i in range(n)]
    for i in range(n):A[i][i]=neg(sumc(A[i]))
    pi=[F(1,n)]*n
    P=[[c(F(1,n)) for j in range(n)] for i in range(n)]
    I=[[c(int(i==j)) for j in range(n)] for i in range(n)]
    H=[[sub(I[i][j],P[i][j]) for j in range(n)] for i in range(n)]
    v=[c(F(2*i-n+1,shift+1)) for i in range(n)]
    B=[[v[i] if i==j else c() for j in range(n)] for i in range(n)]
    D=matmul(matmul(H,B),H)
    C=[[add(A[i][j],P[i][j]) for j in range(n)] for i in range(n)]
    r=dot(v,solve(C,v),pi)
    assert r[1]==0 and r[0]>0
    s=1/(2*r[0])
    checks=0
    for q,u in product([F(1,4),F(1),F(3,2)],[F(0),F(1,2),F(-2),F(4)]):
        Cq=[[add(C[i][j],add(mul(c(q/s),I[i][j]),mul(c(0,-u),D[i][j]))) for j in range(n)] for i in range(n)]
        Aq=[[add(A[i][j],add(mul(c(q/s),I[i][j]),mul(c(0,-u),B[i][j]))) for j in range(n)] for i in range(n)]
        full=dot([c(1)]*n,solve(Aq,[c(1)]*n),pi)
        lhs=mul(c(1/s),full)
        center=dot(v,solve(Cq,v),pi)
        rhs=inv(add(c(q),mul(c(s*u*u),center)))
        assert lhs==rhs
        checks+=1
    return checks
def verify_star(k,t,M):
    eps=[(-1)**i for i in range(k)]
    q=[F(i+1,t) for i in range(k)]
    rho=[F(i+1) for i in range(k)]
    p0=1/(1+sum(qi/ri for qi,ri in zip(q,rho)))
    p=[p0*qi/ri for qi,ri in zip(q,rho)]
    m=-sum(pi*ei for pi,ei in zip(p,eps))/p0
    if abs(m)>=1:return 0
    a=[(1+m)/2,(1-m)/2]
    pi=[p0*a[0],p0*a[1]]+p
    n=k+2
    Q=[[F(0) for j in range(n)] for i in range(n)]
    Q[0][1]=M*a[1];Q[1][0]=M*a[0]
    for i in range(k):
        for j in (0,1):
            Q[j][i+2]=q[i];Q[i+2][j]=rho[i]*a[j]
    for i in range(n): Q[i][i]=-sum(Q[i])
    g=list(map(c,[1,-1]+eps))
    assert dot(g,[c(1)]*n,pi)==c(0)
    assert dot(g,g,pi)==c(1)
    for i,j in product(range(n),repeat=2):assert pi[i]*Q[i][j]==pi[j]*Q[j][i]
    A=[[c(-Q[i][j]+pi[j]) for j in range(n)] for i in range(n)]
    v=solve(A,g)
    sig=mul(c(2),dot(g,v,pi))
    expected=c(2*(sum(p[i]/rho[i] for i in range(k))+p0*(1-m*m)/(M+sum(q))))
    assert sig==expected
    return 1
def main():
    schur=sum(verify_schur(n,j) for n in range(2,7) for j in range(1,5))
    stars=sum(verify_star(k,t,M) for k,t,M in product(range(1,6),[7,13,29,61],[1,3,19,101]))
    print(json.dumps({"exact_schur_identities":schur,"exact_balanced_star_cases":stars,"status":"PASS"},indent=2))
if __name__=="__main__":main()
