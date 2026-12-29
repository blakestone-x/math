#!/usr/bin/env python3
"""Exact fraction diagnostic, not the analytic proof. Python standard library."""
from fractions import Fraction as F
from collections import defaultdict, Counter
from math import comb

def advance(states, m, law):
    out=defaultdict(F)
    for st,P in states.items():
        counts=Counter(st)
        bonds={i for x in counts for i in [x-1,x]}
        taken=F(0)
        for j in bonds:
            s=counts[j]+counts[j+1]
            for k,prob in enumerate(law(s)):
                if k==counts[j] or not prob: continue
                dest=tuple(sorted([x for x in st if x not in (j,j+1)]+[j]*k+[j+1]*(s-k)))
                step=prob/(2*m)
                out[dest]+=step*P
                taken+=step
        out[st]+=(1-taken)*P
    assert sum(out.values())==1
    return out

def uniform(s): return [F(1,s+1)]*(s+1)
def asymmetric(s): return [F(k+1,(s+1)*(s+2)//2) for k in range(s+1)]
def endpoints(s): return [F(2,3)]+[F(0)]*(s-1)+[F(1,3)]

def run(m, law):
    a=law(m)[0]/(2*m)
    c=1-F(1,2*m)
    states={((0,)*m):F(1)}
    checks=0
    for n in range(1,11):
        states=advance(states,m,law)
        for q in range(min(4,n)):
            X=n-q
            prob=sum(P for st,P in states.items() if min(st)==X)
            lower=a**X*comb(X,q)*c**q if q<=X else F(0)
            assert prob>=lower,(m,n,q,prob,lower)
            if q==0: assert prob==a**X
            checks+=1
    return checks,len(states)

if __name__=='__main__':
    total=0
    for law in (uniform,asymmetric,endpoints):
        for m in range(1,4):
            checks,states=run(m,law)
            print(law.__name__,m,'checks',checks,'states at n=10',states)
            total+=checks
    print('PASS',total,'exact checks')
