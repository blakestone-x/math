from fractions import Fraction as F
from random import Random
from collections import Counter

def count(N,r,z):
    out=[]
    for a,b in zip(r,z):
        c=(N+a-1-b)//a
        out.append(c);N-=c
    return out

def frequencies(r):
    q=F(1); out=[]
    for a in r:
        out.append(q/a);q*=F(a-1,a)
    return out

def physical(x,z):
    d={}
    for a,b in zip(x,z):
        i=[j for j in range(a+1) if j not in d][b]
        d[i]=a
    nxt=x[-1]+1
    P=[]
    for i in range(max(d)+1):
        if i in d:P.append(d[i])
        else:P.append(nxt);nxt+=1
    assert all(i<=d for i,d in enumerate(P))
    return P,nxt

def literal(P,nxt):
    if not P:P.append(nxt);nxt+=1
    y=P.pop(0)
    while len(P)<y:
        P.append(nxt);nxt+=1
    P.insert(y,y)
    return y,nxt

rng=Random(219);checks=0
for _ in range(240):
    m=rng.randrange(1,10);x=[];last=0
    for i in range(m):
        last+=rng.randrange(1,5);x.append(last)
    r=[a-i+1 for i,a in enumerate(x)]
    P,nxt=physical(x,[rng.randrange(d) for d in r])
    for _ in range(rng.randrange(30)):
        _,nxt=literal(P,nxt)
    for i in range(m):
        while len(P)<=x[i]:
            P.append(nxt);nxt+=1
    z=[P.index(a)-sum(P.index(b)<P.index(a) for b in x[:i]) for i,a in enumerate(x)]
    N=rng.randrange(120);C=Counter()
    for _ in range(N):
        a,nxt=literal(P,nxt);C[a]+=1
    assert count(N,r,z)==[C[a] for a in x]
    checks+=m

cases=0
for _ in range(2500):
    r=sorted(rng.randrange(2,101) for _ in range(rng.randrange(1,38)))
    z=[rng.randrange(a) for a in r]
    N=rng.randrange(1<<45)
    for i,(n,f,a) in enumerate(zip(count(N,r,z), frequencies(r), r)):
        q=F(a-1,a)
        assert abs(n-N*f)<=q*(2-q**i)<2
        cases+=1

sharp=0
for R in (2,3,5,10,31,100,1000):
    q=F(R-1,R)
    for i in (0,1,2,3,8,17,36):
        s=(2*(-1)**i)%R
        N=R-1+s*R**i
        r=[R]*(i+1)
        C=count(N,r,[R-1]*i+[0])
        assert C[i]-N*frequencies(r)[i]==q*(2-q**i)
        sharp+=1
print(f'literal stabilized windows {checks}; exact rational inequalities {cases}; sharp fixtures {sharp}.')
