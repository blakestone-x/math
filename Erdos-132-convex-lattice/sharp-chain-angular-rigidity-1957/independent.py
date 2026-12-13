"""1957. Eliminate input arguments, not output arguments.
For a fixed signed jump, look for common B=(rho/r)^2 at different
angular output indices. Integer polynomials are normalized exactly.
"""
from math import isqrt
from fractions import Fraction as F
from collections import Counter
from itertools import combinations

def signed():
    events=folded=0
    for q in [7,9,11,15,19,23,26,27,41,79]:
        c=F(q*q-2,q*q+2)
        C=[F(1),c]
        for k in range(2,90):
            x=2*c*C[-1]-C[-2]
            if x>=C[-1]:break
            C.append(x)
        M=len(C)-1
        folded+=int(C[-2]-c*C[-1]<0 and C[-1]<0)
        for e in range(1-M,M):
            if e==0:continue
            # Eliminating t yields a polynomial in B:
            # (B+x)^2+(B+y)^2-2c(B+x)(B+y)-4B(1-c^2)
            rational=Counter()
            pair=Counter()
            for m in range(1,M+1):
                if not (1<=m+e<=M):continue
                x=2*C[m]-1
                y=2*C[m+e]-1
                b=x+y-2*(1+c)
                d=(x*x+y*y-2*c*x*y)/(2-2*c)
                D=b*b-4*d
                events+=1
                if D<0:continue
                a0,b0=isqrt(D.numerator),isqrt(D.denominator)
                if a0*a0==D.numerator and b0*b0==D.denominator:
                    for B in {(-b+F(a0,b0))/2,(-b-F(a0,b0))/2}:
                        if B>0 and B!=1:rational[B]+=1
                elif b<0: # conjugate irrational real roots; test common polynomial
                    pair[b,d]+=1
            limit=1 if abs(e)==1 else 2
            assert max(rational.values(),default=0)<=limit
            assert max(pair.values(),default=0)<=limit
    return events,folded

def tie():
    count=best=0
    for i in range(1,13):
        rank=[-abs(2*j-2*i-1) for j in range(15)]
        levels=sorted(set(rank)-{-1})
        for ids in combinations(range(1,15),len(levels)):
            match=dict(zip(levels,ids))
            jumps=[match[y]-match[x] for x,y in zip(rank,rank[1:]) if -1 not in (x,y)]
            assert len(jumps)==11
            V=sum(map(abs,jumps))
            assert V<=25
            assert any(v>(1 if abs(e)==1 else 2) for e,v in Counter(jumps).items())
            best=max(best,V)
            count+=1
    return count,best

if __name__=='__main__':
    if not __debug__:raise RuntimeError
    print("quadratic signed jump candidates / final strict negative sine:",signed())
    print("15-site inner-tie injections / largest total variation:",tie())
