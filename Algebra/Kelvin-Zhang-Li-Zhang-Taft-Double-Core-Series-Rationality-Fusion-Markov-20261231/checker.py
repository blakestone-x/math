"""Exact integer checks of projected Taft stable tensor rules and core formula."""
import random
from collections import Counter
from math import comb
rng=random.Random(20261231)

def fprod(n,i,j):
    return [i+j-1-2*a for a in range(max(0,i+j-n),min(i,j))]

def s2(n,i,j):
    return [n+i+j-1-2*a for a in range(max(i,j),min(i+j,n))]

def add(a,b,mul=1):
    c=a.copy()
    for j,v in b.items(): c[j]+=mul*v
    return c

def mul(n,a,b):
    c=Counter()
    for i,ai in a.items():
        for j,bj in b.items():
            for l in fprod(n,i,j): c[l]+=ai*bj
    return c

def powf(n,a,m):
    p=Counter({1:1})
    for _ in range(m): p=mul(n,p,a)
    return p

def prod_direct(n,A,B,cut):
    C=Counter()
    for x,c in A.items():
        for y,d in B.items():
            if x[0]=='s' and y[0]=='s':
                _,a,i=x;_,b,j=y
                for l in fprod(n,i,j): C['s',a+b,l]+=c*d
            elif x[0]=='s' or y[0]=='s':
                s,b=(x,y) if x[0]=='s' else (y,x)
                _,a,i=s;_,lam,size,j=b
                if size>cut[lam]:
                    for l in (s2(n,i,j) if a%2 else fprod(n,i,j)):
                        C['b',lam,size,l]+=c*d
            else:
                _,lam,u,i=x;_,mu,v,j=y
                if lam!=mu: continue
                size=min(u,v)
                if size>cut[lam]:
                    for l in fprod(n,i,j)+s2(n,i,j):
                        C['b',lam,size,l]+=c*d
    return C

def dim(n,A):
    return sum(c*(n*abs(z[1])+(n-z[2] if z[1]%2 else z[2]) if z[0]=='s' else n*z[2])
               for z,c in A.items())

def string_polynomial(n,M,m):
    S=Counter({(0,1):1})
    A=Counter({(z[1],z[2]):c for z,c in M.items() if z[0]=='s'})
    for _ in range(m):
        T=Counter()
        for (a,i),c in S.items():
            for (b,j),d in A.items():
                for l in fprod(n,i,j): T[a+b,l]+=c*d
        S=T
    return S

def formula(n,M,m,cut):
    S0=Counter()
    Sminus=Counter()
    phi=Counter()
    for z,c in M.items():
        if z[0]=='s':
            _,a,l=z
            S0[l]+=c; Sminus[l]+=(-1)**a*c
            phi[n-l if a%2 else l]+=c
    T=string_polynomial(n,M,m)
    # twice parity offset: exact integers.
    v=2*n*sum(abs(a)*c for (a,l),c in T.items())
    v+=n*sum(powf(n,S0,m).values())
    v+=sum((2*l-n)*c for l,c in powf(n,Sminus,m).items())
    # threshold aggregate multiplicities from closed formula for each lambda.
    base=sum(powf(n,phi,m).values())
    for lam,k in enumerate(cut):
        L=max([z[2] for z in M if z[0]=='b' and z[1]==lam]+[k])
        for r in range(k+1,L+1):
            Y=Counter()
            for z,c in M.items():
                if z[0]=='b' and z[1]==lam and z[2]>=r: Y[z[3]]+=c
            count2=sum(powf(n,add(phi,Y,2),m).values())-base
            assert count2%2==0
            v+=n*(k+1 if r==k+1 else 1)*count2
    assert v%2==0
    return v//2

triples=pairs=0
for n in range(2,13):
    for i in range(1,n):
        for j in range(1,n):
            assert sorted(s2(n,i,j))==sorted(n-l for l in fprod(n,i,j))
            for k in range(1,n):
                assert (k in fprod(n,i,j))==(i in fprod(n,k,j))
                triples+=1
            pairs+=1

cases=power_checks=0
for n in range(2,9):
    for rep in range(64):
        cut=[rng.randrange(4) for _ in range(3)]
        raw=Counter()
        for _ in range(rng.randrange(0,8)):
            if rng.random()<0.5:
                raw['s',rng.randrange(-3,4),rng.randrange(1,n)]+=rng.randrange(1,4)
            else:
                raw['b',rng.randrange(3),rng.randrange(1,6),rng.randrange(1,n)]+=rng.randrange(1,4)
        M=Counter({z:c for z,c in raw.items() if z[0]=='s' or z[2]>cut[z[1]]})
        P=Counter({('s',0,1):1})
        for m in range(1,8):
            P=prod_direct(n,P,M,cut)
            assert dim(n,P)==formula(n,M,m,cut),(n,rep,m,dim(n,P),formula(n,M,m,cut))
            power_checks+=1
        cases+=1
print("fusion",pairs,"complement",triples,"symmetry PASS")
print("modules",cases,"tensor-power cases",power_checks,"PASS")
