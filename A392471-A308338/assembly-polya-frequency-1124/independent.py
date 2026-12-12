"""Independent labeled-block replay; finite evidence, not the asymptotic proof."""
from itertools import combinations
from math import comb,factorial
from random import Random
from pathlib import Path

N=160
fac=[factorial(n) for n in range(N+1)]
# Recover the number of distinct-length-cycle permutations by introducing one length at a time.
w=[1]+[0]*N
for j in range(1,N+1):
    for n in range(N,j-1,-1):
        w[n]+=comb(n,j)*fac[j-1]*w[n-j]

# In each unordered assembly, choose the unique component containing the greatest label.
T=[[0]*(N+1) for _ in range(N+1)]
T[0][0]=1
for n in range(1,N+1):
    for j in range(1,n+1):
        b=comb(n-1,j-1)*w[j]
        for k in range(1,n-j+2):
            T[n][k]+=b*T[n-j][k-1]
assert T[10][1:11]==[2231280,7237296,7782720,3925340,1091265,182973,18690,1230,45,1]
assert w[1:4]==[1,1,5]

# Separate ordered convolution using the size of the first block, then quotient by k!.
M=70
u=[[0]*(M+1) for _ in range(M+1)]
u[0][0]=1
for n in range(1,M+1):
    for j in range(1,n+1):
        weight=comb(n,j)*w[j]
        for k in range(1,n-j+2):
            u[n][k]+=weight*u[n-j][k-1]
    assert u[n][:n+1]==[T[n][k]*fac[k] for k in range(n+1)]
print('PASS second ordered-block convolution through n=70')

def det(M):
    M=[r[:] for r in M]
    n=len(M); den=sgn=1
    for k in range(n-1):
        if not M[k][k]:
            p=next((i for i in range(k+1,n) if M[i][k]),None)
            if p is None: return 0
            M[k],M[p]=M[p],M[k]
            sgn=-sgn
        piv=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j],rem=divmod(piv*M[i][j]-M[i][k]*M[k][j],den)
                assert not rem
            M[i][k]=0
        den=piv
    return sgn*M[-1][-1]

rng=Random(392471); contiguous=arbitrary=0
nonpositive={}; negative={}
for n in range(1,N+1):
    for delta in (0,1):
        a=[v*(fac[k] if delta==0 else 1) for k,v in enumerate(T[n][:n+1])]
        def val(k):
            return a[k] if 0<=k<=n else 0
        for r in range(2,7):
            for k in range(1,n+1):
                h=det([[val(k+i-j) for j in range(r)] for i in range(r)])
                if h<=0: nonpositive.setdefault((delta,r),[]).append((n,k,h<0))
                contiguous+=1
            for _ in range(10):
                I=sorted(rng.sample(range(n+2*r),r))
                J=sorted(rng.sample(range(n+2*r),r))
                h=det([[val(i-j) for j in J] for i in I])
                if h<0: negative.setdefault((delta,r),[]).append((n,I,J))
                arbitrary+=1
print(f'{contiguous} contiguous and {arbitrary} sampled arbitrary minors, n=1..{N}, r=2..6')
print('Nonpositive contiguous by (delta, r): count and last (n,k,negative)', {k:(len(v),v[-1]) for k,v in nonpositive.items()})
print('Negative sampled arbitrary by (delta, r):',negative)
