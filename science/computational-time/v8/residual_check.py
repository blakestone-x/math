"""Exact finite checks for the capacity comparison. No Monte Carlo."""
from fractions import Fraction as F
from itertools import product
from math import comb
from collections import defaultdict
from functools import lru_cache

def valid(a):
    x,y,z,t=a
    return x<=min(y,z) and max(y,z)<=t and x+t<=y+z

def exercise():
    # Boolean vectors suffice for the shared and private draws.
    n=m=odd=0
    vectors=[a for a in product(range(5),repeat=4) if valid(a)]
    for l in vectors:
        for u in vectors:
            if any(x>y for x,y in zip(l,u)):
                continue
            a,b,c,d=l
            A,B,C,D=u
            x=b+c-d
            y=B+C-D
            r=max(0,x-y)
            k=max(x,y)-x
            assert a<=x and A<=max(x,y) and D-r>=d
            h=B-b-k
            j=C-c-k
            assert k+h+j==D-r-d
            # Four independent pools shared across the modular square.
            core=k+min(0,h)+min(0,j)
            assert core>=0
            groups=(core,abs(h),abs(j),r,A-a)
            n+=1
            odd+=r>0
            for base,hh,jj,rr,aa in product(*(range(z+1) for z in groups)):
                m+=1
                x0=x+base+hh*(h<0)+jj*(j<0)
                b0=b+base+hh*(h>=0)+jj*(j<0)
                c0=c+base+hh*(h<0)+jj*(j>=0)
                d0=d+base+hh*(h>=0)+jj*(j>=0)+rr
                assert x0+d0-rr==b0+c0
                # In the uncorrected case use the largest admissible
                # monotonically thinned A, which gives the hardest inequality.
                z=a+aa if r else min(A,x0)
                assert valid((z,b0,c0,d0))
                for cap in range(1,5):
                    assert valid(tuple(min(cap,i) for i in (z,b0,c0,d0)))
    print('Diamond transitions:',n,'endpoint pairs,',odd,'with excess D,',m,'count combinations.')
    before=(1,4,1,4)
    caps=(4,5,5,6)
    after=tuple(min(2*x,k) for x,k in zip(before,caps))
    assert valid(before) and valid(caps) and not valid(after)
    print('Unequal-cap obstruction:',before,'to',after)

@lru_cache(None)
def one(state,k):
    out=defaultdict(F)
    # Position tuple for parents, two independent Bernoulli(1/4) children each.
    for jumps in product(range(3),repeat=len(state)):
        prob=F(1)
        pos=[]
        for x,j in zip(state,jumps):
            prob*=F(comb(2,j)*3**(2-j),16)
            pos.extend([x+1]*j+[x]*(2-j))
        out[tuple(sorted(pos,reverse=True)[:k])]+=prob
    assert sum(out.values())==1
    return out

@lru_cache(None)
def value(state,k,t):
    if t==0:
        return F(state[0])
    return sum(prob*value(y,k,t-1) for y,prob in one(state,k).items())

def compare():
    n=0
    for k in range(2,7):
        for t in range(1,9):
            g=[value((0,)*j,k,t) for j in range(1,k+1)]
            assert all(u<=v for u,v in zip(g,g[1:]))
            assert all(u+w<=2*v for u,v,w in zip(g,g[1:],g[2:]))
            for j in range((k+1)//2,k):
                delta=g[-1]-value((0,)*j,j,t)
                assert 0<=delta<=(k-j)*g[-1]/(k//2)
                n+=1
    print('Exact leader expectations: capacities 2 through 6, horizons 1 through 8,',n,'capacity comparisons.')

if __name__=='__main__':
    exercise()
    compare()
