"""Exact checks for the colored-tree Poisson hierarchy. Python 3, no dependencies."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import factorial
from fractions import Fraction
from decimal import Decimal, getcontext

# OEIS A242249 and A255517, flattened antidiagonals 0 through 11
A = [0,0,1,0,1,0,0,1,1,0,0,1,2,2,0,0,1,3,7,4,0,0,1,4,15,26,9,0,0,1,5,26,
82,107,20,0,0,1,6,40,188,495,458,48,0,0,1,7,57,360,1499,3144,2058,
115,0,0,1,8,77,614,3570,12628,20875,9498,286,0,0,1,9,100,966,7284,37476,111064,142773,44947,719,0]
B = [0,0,1,0,1,0,0,1,1,0,0,1,2,1,0,0,1,3,5,2,0,0,1,4,12,18,3,0,0,1,5,22,
64,66,6,0,0,1,6,35,156,363,266,12,0,0,1,7,51,310,1193,2214,1111,25,0,
0,1,8,70,542,2980,9748,14043,4792,52,0,0,1,9,92,868,6273,30526,82916,91857,21124,113,0]

def column(k, N, rigid):
    # root not colored. Euler transform (sets or multisets).
    a=[0,1]; L=[0]*N
    for i in range(1,N):
        for j in range(i,N,i):
            L[j]+=(-1 if rigid and j//i%2==0 else 1)*i*k*a[i]
        val=sum(L[j]*a[i+1-j] for j in range(1,i+1))
        assert val%i==0
        a.append(val//i)
    return a

for rigid,ref in enumerate((A,B)):
    cols=[column(k,11,rigid) for k in range(12)]
    assert ref==[cols[s-n][n] for s in range(12) for n in range(s+1)]
print('Both OEIS arrays: 156/156 values match')

def parts(n,lo=1):
    if not n:
        yield ()
    for a in range(lo,n+1):
        for tail in parts(n-a,a):
            yield (a,)+tail

def literal(k,N):
    # type IDs within each size; each line is (all repeats, leaf pairs,
    # leaf triples, double size-two branches, identity indicator).
    db=[[]]
    for n in range(1,N+1):
        row=[]
        for p in parts(n-1):
            groups=list(Counter(p).items())
            choices=[combinations_with_replacement(range(len(db[s])),m) for s,m in groups]
            for tup in product(*choices):
                v=[0]*4; rigid=True
                for (s,_),ids in zip(groups,tup):
                    for idx,m in Counter(ids).items():
                        child=db[s][idx]
                        for i in range(4):v[i]+=m*child[i]
                        v[0]+=m>=2;v[1]+=s==1 and m>=2
                        v[2]+=s==1 and m>=3;v[3]+=s==2 and m>=2
                        rigid=rigid and child[4] and m==1
                assert (v[0]==0)==rigid
                row.extend([tuple(v)+(rigid,)]*k)
        db.append(row)
    return db

def marked(N,k,marks):
    # integer log derivative of the marked Euler product with root colored.
    @lru_cache(None)
    def f(n,power):
        if n==1:return k
        val=0
        for d in range(1,n):
            L=0
            for s in range(1,d+1):
                if d%s:continue
                m=d//s; w=1
                for j,q,u in marks:
                    if (j is None or s==j) and m%q==0:
                        w-=q*(1-u**power)**(m//q)
                L+=s*w*f(s,power*m)
            val+=L*f(n-d,power)
        assert val%(n-1)==0
        return val//(n-1)
    return [0]+[f(n,1) for n in range(1,N+1)]

count=trees=0
for k,N in [(1,10),(2,8),(3,7)]:
    db=literal(k,N)
    trees+=sum(map(len,db))
    for n in range(1,N+1):
        assert len(db[n])==k*column(k,N,False)[n]
        assert sum(r[4] for r in db[n])==k*column(k,N,True)[n]
    marks=[(None,2),(1,2),(1,3),(2,2)]
    for I in [(0,),(1,),(2,3)]:
        for pt in product((-1,0,1,2),repeat=len(I)):
            res=marked(N,k,[marks[i]+(u,) for i,u in zip(I,pt)])
            for n in range(1,N+1):
                s=0
                for r,m in Counter(db[n]).items():
                    for i,u in zip(I,pt):m*=u**r[i]
                    s+=m
                assert s==res[n]
                count+=1
print('Explicit colored types:',trees,'marked evaluations:',count,'all matched')
getcontext().prec=20
for n in (40,80,160,320):
    p=Fraction(column(n,n,True)[n], column(n,n,False)[n])
    print('n=k=%3d exact rigidity ratio (rounded):'%n,Decimal(p.numerator)/Decimal(p.denominator))
print('limiting prediction:',(-Decimal(-2).exp()).exp())
