#!/usr/bin/env python3
"""Offline exact checks; external b-file directory (b.261780, etc.) optional."""
from math import factorial, comb, log, exp, expm1, pi, lgamma, log1p
from hashlib import sha256
from pathlib import Path
import sys

def check(i,vals,digest):
    rows=list(enumerate(vals))
    if len(sys.argv)>1:
        source=(Path(sys.argv[1])/f'b.{i}').read_text().splitlines()
        assert rows==[tuple(map(int,l.split())) for l in source if l.strip() and l[0].isdigit()]
    assert sha256(''.join(f'{j} {v}\n' for j,v in rows).encode()).hexdigest()==digest
    print(f'PASS A{i}: {len(rows)} canonical values')

N=400
fac=[factorial(i) for i in range(N+1)]
C=[[1]]
f=[[1]]
for n in range(1,N+1):
    C.append([0]+[C[-1][i-1]+(n-1)*C[-1][i] for i in range(1,n)]+[1])
    f.append([0]+[i*(f[-1][i]+f[-1][i-1]) for i in range(1,n)]+[fac[n]])
F=[sum(v) for v in f]
def op(a,n):
    num=sum(x*y for x,y in zip(a,C[n]))
    value,rem=divmod(num,fac[n])
    assert rem==0
    return value

# Independent ordinary convolution over nonempty columns, then binomial inversion.
D=140
A=[[1]*(D+1)]+[[0]*(D+1) for _ in range(D)]
for k in range(1,D+1):
    weights=[0]+[comb(k+j-1,j) for j in range(1,D+1)]
    for n in range(1,D+1):
        A[n][k]=sum(weights[j]*A[n-j][k] for j in range(1,n+1))
T=[[sum((-1)**(k-i)*comb(k,i)*A[n][i] for i in range(k+1)) for k in range(n+1)] for n in range(D+1)]
check(261780,[A[n][d-n] for d in range(D+1) for n in range(d+1)],'4d78a9817fe2cc509dc2985711bd3462aed8c1e79346f450f2187ab06a27237b')
check(261781,[v for r in T for v in r],'0783d7990cec538d29e392324b65b51d9ea66ceadd23aa54ea607f11d8f4d45d')
diag=[sum(x*x for x in row) for row in f]
check(120732,[op(diag,n) for n in range(251)],'8128dd177594467cf932e2d0fce6526bef2f2f8b01d4b09ce3fe9f1c057656db')
totals=[op([x*x for x in F],n) for n in range(401)]
check(120733,totals,'450685a3cdc45f2abfc425d0b271172524837fde1ca08e2ec34c013fe0bb755a')
for n in range(D+1):
    assert sum(T[n])==totals[n]
    for k in range(n+1):
        assert T[n][k]==op([F[j]*f[j][k] if j>=k else 0 for j in range(n+1)],n)
        assert A[n][k]==op([F[j]*k**j for j in range(n+1)],n)
print('PASS Burnside and column convolution/inclusion-exclusion agree through row 140')

def shape(n,k,m):
    if m>k: k,m=m,k
    return op([f[j][k]*f[j][m] if j>=k else 0 for j in range(n+1)],n)

def weak(n,k,m):
    if k*m==0: return 0
    return comb(n+k*m-1,n)

cases=0
for n in range(1,20):
    for k in range(1,n+1):
        for m in range(k,n+1):
            direct=sum((-1)**(k+m-i-j)*comb(k,i)*comb(m,j)*weak(n,i,j) for i in range(k+1) for j in range(m+1))
            assert shape(n,k,m)==direct
            cases+=1
print(f'PASS {cases} unordered shapes with both orientations identified (matrix axes are still ordered)')

def Hlog(t):
    return .5*log(2*pi*t)+t*log(t)-t-lgamma(t+1)

def saddle(n,m,k=None):
    # log coefficient and rho (Poisson) or y (negative binomial).
    if m==n: return (m*log(k or 1),0.)
    x=n/m
    lo,hi=0.,x
    for _ in range(70):
        y=(lo+hi)/2
        t=y if k is None else k*log1p(y/k)
        if y/(-expm1(-t))>x: hi=y
        else: lo=y
    y=(lo+hi)/2
    t=y if k is None else k*log1p(y/k)
    z=y if k is None else y/(k+y)
    V=x*(1+(0 if k is None else y/k))-x*x*exp(-t)
    c=Hlog(n-m)+(0 if k is None else Hlog(k*m))
    return (m*log(expm1(t))-n*log(z)+c-.5*log(2*pi*m*V),y)

L=log(2.)
for n in [20,50,100,140,250,400]:
    ks=sorted(set([1,2,3,n//5,n//2,3*n//4,n-2,n-1,n]))
    worst=free=0.
    for k in ks:
        coeff,rho=saddle(n,k)
        p=coeff+lgamma(n+1)-n*log(k)
        if n<=D:
            a=-log(2*k*expm1(L/k))-n*log(-expm1(-L/k))
            free=max(free,abs(expm1(a+p+(rho-n/k)*L/2-log(T[n][k]))))
        for m in ks:
            if m<k: continue
            B,_=saddle(n,m,k)
            _,rho_m=saddle(n,m)
            est=B+p+(rho-n/k)*rho_m/2
            worst=max(worst,abs(expm1(est-log(shape(n,k,m)))))
    print(f'n={n} max sampled relative error: full shape {worst:.8f}'+(f'; free column {free:.8f}' if n<=D else ''))
print('Numerical diagnostics are not proof of uniformity.')

