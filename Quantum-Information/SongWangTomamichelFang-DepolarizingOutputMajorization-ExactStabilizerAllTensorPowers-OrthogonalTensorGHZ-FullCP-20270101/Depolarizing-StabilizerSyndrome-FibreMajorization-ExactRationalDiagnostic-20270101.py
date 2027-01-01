"""Exact rational stabilizer syndrome checks, independent enumeration."""
from fractions import Fraction as F
from itertools import product
from random import Random

rng=Random(20270101)

def check(p,groups,parameters,A):
    N=sum(groups)
    offs=[0]
    for k in groups:offs.append(offs[-1]+k)
    xs=list(product(range(p),repeat=N))
    weights=[]
    for k,a in zip(groups,parameters):
        q=p**k
        weights.append(((1+(q*q-1)*a)/(q*q),(1-a)/(q*q)))
    out={x:F(0) for x in xs}
    for x in xs:
        for z in xs:
            mass=F(1)
            for i,(z0,z1) in enumerate(weights):
                lo,hi=offs[i:i+2]
                mass*=z0 if not(any(x[lo:hi]) or any(z[lo:hi])) else z1
            y=tuple((x[i]+sum(A[i][j]*z[j] for j in range(N)))%p for i in range(N))
            out[y]+=mass
    ref=[]
    for x in xs:
        mass=F(1)
        for i,(k,a) in enumerate(zip(groups,parameters)):
            lo,hi=offs[i:i+2]
            q=p**k;b=(1-a)/q
            mass*=b if any(x[lo:hi]) else a+b
        ref.append(mass)
    assert sum(out.values())==sum(ref)==1
    acc=F(0)
    for q,r in zip(sorted(out.values(),reverse=True),sorted(ref,reverse=True)):
        acc+=r-q
        assert acc>=0
    assert acc==0

cases=0
for p,groups in [(2,[1,1,1]),(2,[1,1,1,1]),(3,[1,1,1]),(2,[2,1,1]),(2,[2,2]),(3,[2,1])]:
    N=sum(groups)
    for trial in range(8):
        A=[[0]*N for _ in range(N)]
        for i in range(N):
            for j in range(i):
                A[i][j]=A[j][i]=rng.randrange(p)
        pars=[]
        for k in groups:
            q=p**k
            pars.append(rng.choice([-F(1,q*q-1),-F(1,2*(q*q-1)),F(0),F(1,3),F(3,4),F(1)]))
        check(p,groups,pars,A)
        cases+=1
print(f"PASS {cases} exact rational graph-state syndrome cases (prime and grouped prime power, heterogeneous signed CP noise)")
