#!/usr/bin/env python3
"""Finite exact diagnostics for small-bias Mallows / independent score coupling."""
from itertools import combinations,permutations,product
from fractions import Fraction as F
from collections import defaultdict
from math import prod

def inv(s): return sum(s[i]>s[j] for i,j in combinations(range(len(s)),2))
def tags(n):
    return ([('D',i,i,i+1) for i in range(n-1)]
          + [('P',i,i,i+2) for i in range(n-2)]
          + [('N',i,i-2,i) for i in range(2,n)])
def good_tag_patterns(n):
    """Generate every tag subset satisfying the exact stronger event E."""
    T=tags(n);m=len(T)
    for mask in range(1<<m):
        if mask&(mask>>1)&(mask>>2)&((1<<max(0,n-3))-1):continue
        active=[T[j] for j in range(m) if mask>>j&1]
        if any((a[0]!='D' or b[0]!='D') and max(a[2],b[2])<=min(a[3],b[3])+1
               for a,b in combinations(active,2)):continue
        yield active
def score_rank(n, active):
    score=[100*n*i for i in range(n)]
    ti={i:k for k,i,_,_ in active}
    for i,k in ti.items():
        delta=10*n+i+1
        score[i]+= {'D':100*n+delta,'P':200*n+delta,'N':-200*n-delta}[k]
    assert len(set(score))==n
    return tuple(sorted(range(n),key=lambda i:score[i]))
def greedy(n, active):
    j=n-1;pieces=[]
    while j>=0:
        proposals=[t for t in active if t[3]==j]
        if not proposals: pieces.append((j,));j-=1
        else:
            k,i,l,r=min(proposals,key=lambda t:('P','N','D').index(t[0]))
            pieces.append({'D':(l+1,l),'P':(l+1,l+2,l),'N':(l+2,l,l+1)}[k])
            j=l-1
    return sum(reversed(pieces),())
goodchecks=0
for n in range(1,9):
    count=0
    for active in good_tag_patterns(n):
        assert greedy(n,active)==score_rank(n,active),(n,active)
        count+=1
    goodchecks+=count
    print('good patterns',n,count)

# Four-label covariance exactly, various rational q.
covchecks=0
for q in [F(1,100),F(1,20),F(1,7),F(1,3),F(1,2),F(1),F(2),F(7)]:
    weights={s:q**inv(s) for s in permutations(range(4))}
    Z=sum(weights.values())
    def prob(f):return sum(w for s,w in weights.items() if f(s))/Z
    A=lambda s:s.index(2)<s.index(0)
    B=lambda s:s.index(3)<s.index(1)
    a=prob(A);b=prob(B);ab=prob(lambda s:A(s) and B(s))
    Delta=q**3*(q-1)**2/((1+q)**2*(1+q*q)*(1+q+q*q)**2)
    assert a==b==(2*q*q+q**3)/(1+2*q+2*q*q+q**3)
    assert ab-a*b==Delta
    covchecks+=1

# Exact tiling weights and transition expansions for representative small q.
ratio_checks=0
for q in [F(1,100),F(1,50),F(1,20),F(1,10)]:
    T=[F(1),F(1),1+q]
    for j in range(3,101):
        T.append(T[-1]+q*T[-2]+2*q*q*T[-3])
    a=q-2*q*q;b=q*q
    h=[(1-b)**2*(1-a),(1-b)**2*a,b,(1-b)*b]
    assert q/(1+q)>=a
    for j in range(3,101):
        r=T[j]/T[j-1]
        assert abs(r-(1+q+q*q))<=10*q**3
        g=[T[j-1]/T[j],q*T[j-2]/T[j],q*q*T[j-3]/T[j],q*q*T[j-3]/T[j]]
        assert sum(g)==sum(h)==1
        assert all(abs(x-y)<=12*q**3 for x,y in zip(g,h))
        ratio_checks+=1
    # Verify recurrence counts by exact enumeration for the small n.
    for n in range(1,8):
        Zgood=F(0)
        for s in permutations(range(n)):
            blocks=[];last=0
            for j in range(1,n+1):
                if max(s[:j])==j-1:
                    blocks.append(tuple(x-last for x in s[last:j]));last=j
            if all(x in [(0,),(1,0),(1,2,0),(2,0,1)] for x in blocks):
                Zgood+=q**inv(s)
        assert Zgood==T[n]

# Exact algebraic arithmetic in Q(p), p^2=m, for the n=3 construction.
def check3(q):
    Z=1+2*q+2*q*q+q**3;m=(1+2*q)/Z
    def plus(x,y):return (x[0]+y[0],x[1]+y[1])
    def neg(x):return (-x[0],-x[1])
    def mul(x,y):return (x[0]*y[0]+m*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
    def div(x,y):
        norm=y[0]*y[0]-m*y[1]*y[1]
        z=mul(x,(y[0],-y[1]))
        return (z[0]/norm,z[1]/norm)
    def c(a):return (F(a),F(0))
    one=c(1);p=(F(0),F(1));s=plus(one,neg(p))
    u=c(1/(1+2*q))
    v=div(plus(c(q**3*m),neg(mul(s,s))),mul(s,c(2*(1+2*q))))
    w=plus(c(q/(1+2*q)),neg(v))
    def nonnegative(x):
        a,b=x
        if a>=0 and b>=0:return True
        if a<0 and b<=0:return False
        if a>=0 and b<0:return a*a>=m*b*b
        if a<0 and b>0:return m*b*b>=a*a
        return a>=0
    assert all(nonnegative(x) for x in [p,s,u,v,w])
    laws=[[(-2,p),(4,s)],[(-5,w),(-3,v),(0,u),(3,v),(5,w)],[(-4,s),(2,p)]]
    masses=defaultdict(lambda:c(0))
    for outcomes in product(*laws):
        perm=tuple(sorted(range(3),key=lambda i:outcomes[i][0]))
        mass=one
        for x,px in outcomes:mass=mul(mass,px)
        masses[perm]=plus(masses[perm],mass)
    assert all(masses[s]==c(q**inv(s)/Z) for s in permutations(range(3)))
for q in [F(1,1000),F(1,100),F(1,20),F(1,10),F(1,5),F(1,3),F(1,2),F(2,3),F(4,5),F(9,10),F(99,100),F(1)]:
    check3(q)
print(f'PASS good_tag_patterns={goodchecks} covariance={covchecks} tiling_ratios={ratio_checks} small_tiling_partitions=28 three_item_algebraic=12')
