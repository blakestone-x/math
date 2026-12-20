"""Independent exact sign and rank diagnostics for cauchy.md, compact.md and cost.md."""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
from random import Random

def detsign(A):
    # Integer Bareiss elimination.
    M=[]
    for row in A:
        den=lcm(*(x.denominator for x in row))
        M.append([int(x*den) for x in row])
    s=1
    b=1
    for i,row in enumerate(M):
        if not row[i]:
            k=next((j for j in range(i+1,len(M)) if M[j][i]),None)
            if k is None:
                return 0
            M[i],M[k]=M[k],M[i]
            row=M[i]
            s=-s
        for lower in M[i+1:]:
            for j in range(i+1,len(M)):
                x,rem=divmod(lower[j]*row[i]-row[j]*lower[i],b)
                assert rem==0
                lower[j]=x
        b=row[i]
    return s if b>0 else -s

def cauchy(n):
    tags=range(1,2*n+1)
    count=0
    for X in combinations(tags,n):
        Y=[y for y in tags if y not in X]
        sign=(-1)**(n*(n-1)//2+sum(x<y for x in X for y in Y))
        assert detsign([[F(min(x,y),x-y) for y in Y] for x in X])==sign
        count+=1
    return count

def paired(n):
    tags=range(1,3*n+1)
    count=0
    for Y in combinations(tags,n):
        X=[x for x in tags if x not in Y]
        sign=(-1)**n
        assert detsign([[t for y in Y for t in (F(min(x,y),x-y),F(x,(x-y)**2))] for x in X])==sign
        count+=1
    return count

def interpolation(m,n,rng):
    # Exact values at dyadic nodes: divide the logarithmic columns by log(2).
    for q in (1,2):
        for trial in range(n):
            P=sorted(rng.sample(range(1,51),m))
            T=sorted(rng.sample(range(1,42),2*m*q))
            cols=[(p,k) for p in P for k in range(2,2+q)]
            A=[[F(t**l,(2**t+p)**k) for p,k in cols for l in (0,1)] for t in T]
            cur=detsign(A)
            assert cur != 0
            if not trial: ref=cur
            assert cur==ref
    return 2*n

if __name__=='__main__':
    print('Unpaired interlacings',sum(cauchy(n) for n in range(1,8)))
    print('Confluent interlacings',sum(paired(n) for n in range(1,6)))
    rng=Random(7165)
    print('Dyadic interpolation matrices',sum(interpolation(m,20,rng) for m in range(1,6)))
