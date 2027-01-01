#!/usr/bin/env python3
"""Exact stationary/Poisson variance checks for directed phased rare excursions."""
from fractions import Fraction as F
from itertools import product
import json

def solve(A,b):
    n=len(b); a=[r[:]+[x] for r,x in zip(A,b)]
    for j in range(n):
        k=next(k for k in range(j,n) if a[k][j])
        a[j],a[k]=a[k],a[j]
        p=a[j][j];a[j]=[x/p for x in a[j]]
        for i in range(n):
            if i!=j:
                q=a[i][j];a[i]=[x-q*y for x,y in zip(a[i],a[j])]
    return [r[-1] for r in a]

def verify(m,rho,a,t,M):
    k=len(m); q=[z/t for z in a]
    p0=1/(1+sum(q[i]*m[i]/rho[i] for i in range(k)))
    p=[p0*q[i]/rho[i] for i in range(k)]
    signs=[(-1)**i for i in range(k)]
    mean=-sum(q[i]*m[i]*signs[i]/rho[i] for i in range(k))
    if abs(mean)>=1:return 0,0
    alpha=[(1+mean)/2,(1-mean)/2]
    pi=[p0*z for z in alpha]+[p[i] for i in range(k) for j in range(m[i])]
    g=[F(1),F(-1)]+[F(signs[i]) for i in range(k) for j in range(m[i])]
    n=len(pi);Q=[[F(0) for _ in range(n)] for _ in range(n)]
    Q[0][1]=M*alpha[1];Q[1][0]=M*alpha[0]
    ix=2
    for i in range(k):
        for z in (0,1):Q[z][ix]=q[i]
        for j in range(m[i]-1):Q[ix+j][ix+j+1]=rho[i]
        for z in (0,1):Q[ix+m[i]-1][z]=rho[i]*alpha[z]
        ix+=m[i]
    for i in range(n):Q[i][i]=-sum(Q[i])
    dot=lambda v,w:sum(pi[i]*v[i]*w[i] for i in range(n))
    assert sum(pi)==1 and dot(g,[F(1)]*n)==0 and dot(g,g)==1
    for j in range(n):assert sum(pi[i]*Q[i][j] for i in range(n))==0
    h=solve([[-Q[i][j]+pi[j] for j in range(n)] for i in range(n)],g)
    sigma2=2*dot(g,h)
    expected=p0*sum(q[i]*m[i]*(m[i]+1)/rho[i]**2 for i in range(k))+2*p0*(1-mean**2)/(M+sum(q))
    assert sigma2==expected
    assert sigma2==sum(pi[i]*Q[i][j]*(h[i]-h[j])**2 for i in range(n) for j in range(n))
    gap=min([M]+[rho[i]/(2*m[i]**2) for i in range(k)])
    tests=0
    vecs=[h,g,[F(i) for i in range(n)]]+[[F(i==z) for i in range(n)] for z in range(n)]
    for v in vecs:
        var=dot(v,v)-dot(v,[F(1)]*n)**2
        energy=sum(pi[i]*Q[i][j]*(v[i]-v[j])**2/2 for i in range(n) for j in range(n))
        assert energy>=gap*var
        tests+=1
    return 1,tests

def main():
    cases=tests=0
    for k,base,t,M in product(range(1,4),range(1,4),[F(11),F(37),F(101)],[F(2),F(17)]):
        m=[base+i for i in range(k)]
        rho=[F(i+2,base) for i in range(k)]
        a=[F(i+1,2) for i in range(k)]
        c,z=verify(m,rho,a,t,M);cases+=c;tests+=z
    print(json.dumps({"exact_directed_phase_cases":cases,"exact_dirichlet_gap_tests":tests,"status":"PASS"},indent=2))
if __name__=="__main__":main()
