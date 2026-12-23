# Derived from Soren Riis, version 1.0.0, Apache-2.0; modified December 2026 by Blake Stone's research project to extend this exact census to lengths 34 and 35 and seven distinct profiles.
"""Generate the profile lists by inversion, with exact Taylor data near fairness."""
from profiles import alltypes
from functools import cache
from fractions import Fraction as F
from math import comb,ceil
from collections import Counter
from pathlib import Path
import sys
if not __debug__:raise RuntimeError("Enable assertions")
DEG=9
S=1<<88
H=12

@cache
def term(j,a):
    # 2^j (1-z)^(-a) (1+z)^(a-j)
    def c(r,t):return comb(r+t-1,t) if t else 1
    return tuple((1<<j)*sum((-1)**l*c(j-a,l)*c(a,i-l) for l in range(i+1))
                 for i in range(DEG+1))

def coeffs(n,P,mask):
    # floor(2^88/2^n times coefficients of mu-J/(mu+1/2), in u=2^12 z)
    A=[0]*(DEG+1);B=A.copy()
    for b,k in P:
        for t,x in enumerate(term(b,k)):
            A[t]+=x;B[t]+=(n-b)*x
    assert A[0]==(1<<n)+mask
    D=2*A[0]+1
    ds=[D**i for i in range(DEG+2)]
    C=[];V=[]
    for i in range(DEG+1):
        # V_i / D^(i+1) is the ith coefficient of J/(mu+1/2)
        v=2*(B[i]*ds[i]-sum(A[j]*V[i-j]*ds[j-1] for j in range(1,i+1)))
        V.append(v)
        C.append(((A[i]*ds[i+1]-v)*S)//(ds[i+1]<<(n+H*i)))
    k=P[-1][1]
    assert 2*(abs((C[1]<<H)-(2*k-n)*S)+sum(j*abs(C[j])<<H for j in range(2,DEG+1)))<S
    assert sum(map(abs,C))<2*S
    # For the lower-count member X let t=mask/2^n. z<2t.
    m=F(mask,1<<n)
    E=64+ceil(S*(1280*n*n*m/(1<<(2*n))+6*(128*m)**(DEG+1)))
    assert 0<E<1<<58
    return C+[E]

def generate(n):
    assert 27<=n<=35
    W=alltypes(n)
    count=0
    with open(f'profiles{n}.txt','w') as out,open(f'taylor{n}.txt','w') as tq:
        for P in W:
            print(len(P),*(z for t in P for z in t),file=out)
            mask=sum(1<<b for b,k in P[:-1])
            if mask<=(1<<(n-H-1)):
                print(*coeffs(n,P,mask),file=tq)
                count+=1
    print('length',n,'profiles',len(W),'with small proper code',count,flush=True)
if __name__=='__main__':
    for n in map(int,sys.argv[1:]):generate(n)

