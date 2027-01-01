#!/usr/bin/env python3
"""Exact finite structural diagnostics; not a general root-finder implementation."""
from itertools import product, permutations, combinations
from collections import defaultdict
from fractions import Fraction
from decimal import Decimal, localcontext
from math import factorial, prod, isqrt
from random import Random

rng=Random(20270101)
def clique_count(k,edges):
    return sum(all((choice[i],choice[j]) in edges
                   for i,j in combinations(range(k),2))
               for choice in product(*(range(2*i,2*i+2) for i in range(k))))
def network(k,edges):
    n=2*k
    lab=[(j+1)+2*n*(j+1)**2 for j in range(n)]
    pairs=list(combinations(range(k),2))
    S=[tuple(lab[2*i:2*i+2]) for i in range(k)]
    central=[(2*p,2*p+1,
              tuple(lab[a]+lab[b] for a in range(2*i,2*i+2)
                    for b in range(2*j,2*j+2) if (a,b) in edges))
             for p,(i,j) in enumerate(pairs)]
    wires=[]
    for i in range(k):
        inc=[p for p,pair in enumerate(pairs) if i in pair]
        for u,v in zip(inc,inc[1:]+inc[:1]):
            wires.append((2*u+1,2*v,S[i]))
    return central,wires,2*len(pairs),2*max(lab)
def count_network(central,wires,r):
    count=0
    for values in product(*(a[2] for a in wires)):
        balance=[0]*r
        for (u,v,_),a in zip(wires,values):
            balance[u]-=a
            balance[v]+=a
        if all(balance[u]==-balance[v] and balance[u] in domain
               for u,v,domain in central):
            count+=1
    return count
def coeff_network(central,wires,r,B):
    arcs=central+wires
    h=tuple(B*sum(u==v for u,_,_ in arcs) for v in range(r))
    # Direct sparse coefficient multiplication: discard terms exceeding target.
    states={(0,)*r:1}
    for u,v,S in arcs:
        nxt=defaultdict(int)
        for p,c in states.items():
            for a in S:
                q=list(p);q[u]+=B-a;q[v]+=a
                if q[u]<=h[u] and q[v]<=h[v]:
                    nxt[tuple(q)]+=c
        states=nxt
    return states.get(h,0)
network_checks=coefficient_checks=0
for k,trials in [(2,16),(3,140),(4,120)]:
    possibilities=[(a,b) for i,j in combinations(range(k),2)
                   for a in range(2*i,2*i+2) for b in range(2*j,2*j+2)]
    for t in range(trials):
        if k==2:
            E={e for i,e in enumerate(possibilities) if t>>i&1}
        else:
            q=rng.random()
            E={e for e in possibilities if rng.random()<q}
        central,wires,r,B=network(k,E)
        expected=clique_count(k,E)
        assert count_network(central,wires,r)==expected
        network_checks+=1
        if k<=3:
            assert coeff_network(central,wires,r,B)==expected
            coefficient_checks+=1

# Gaussian integer pair arithmetic.
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def mul(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def gc(a):return (a,0)
def gcoeff(L,h):
    r=len(h)
    states={(0,)*r:(1,0)}
    for row in L:
        nxt=defaultdict(lambda:(0,0))
        for p,c in states.items():
            for v,a in enumerate(row):
                if p[v]<h[v]:
                    q=list(p);q[v]+=1;q=tuple(q)
                    nxt[q]=add(nxt[q],mul(c,a))
        states=nxt
    return states.get(tuple(h),(0,0))
def permanent(A):
    return sum(prod(A[i][j] for i,j in enumerate(p))
               for p in permutations(range(len(A))))
def ham(A):
    n=len(A)
    return sum(prod(A[u][v] for u,v in zip((0,)+p,p+(0,)))
               for p in permutations(range(1,n)))
def transpose(A):return list(map(list,zip(*A)))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def signed_pack(L,h):
    n=len(L);r=len(h)
    B=1+factorial(n)*max(1,max(abs(a)+abs(b) for row in L for a,b in row))**n
    X=[]
    for row in L:
        X.append([max(a,0)+max(-a,0)*B+max(b,0)*B**(n+1)+max(-b,0)*B**(n+2)
                  for a,b in row])
    Y=[[int(i==j) for j in range(r)] for i in range(r) for _ in range(h[i])]
    A=[[dot(x,y) for y in Y] for x in X]
    result=permanent(A)
    rem=result
    coefficient=(0,0)
    ipowers=[(1,0),(0,1),(-1,0),(0,-1)]
    for q in range(n+1):
        for p in range(n+1):
            rem,z=divmod(rem,B)
            coefficient=add(coefficient,mul(((-1)**p*z,0),ipowers[q%4]))
    assert rem==0
    assert coefficient==mul(gc(prod(factorial(a) for a in h)),gcoeff(L,h))
    return A,X,Y,result

pack_checks=psd_checks=ham_checks=0
for n in range(1,7):
    for trial in range(10):
        r=min(n,3)
        h=[1]*r
        for _ in range(n-r):h[rng.randrange(r)]+=1
        L=[]
        for _ in range(n):
            row=[(0,0)]*r
            for j in rng.sample(range(r),min(r,2)):
                row[j]=(rng.randrange(-3,4),rng.randrange(-3,4))
            L.append(row)
        A,X,Y,z=signed_pack(L,h)
        pack_checks+=1
        if n<=4:
            H=max(1,max(map(max,A)));s=1+factorial(n)*H**n;t=1+s*s
            zeros=[0]*r
            W=[x+[s*a for a in x]+zeros for x in X]+[y+zeros+[s*a for a in y] for y in Y]
            M=[[dot(x,y) for y in W] for x in W]
            assert all(M[i][j]==t*dot(X[i],X[j]) for i in range(n) for j in range(n))
            assert all(M[i][n+j]==A[i][j] for i in range(n) for j in range(n))
            residue=permanent(M)%t
            assert residue==z*z and isqrt(residue)==z
            psd_checks+=1
            C=[[0]*n+row for row in A]+[[1]*n+[0]*n for _ in range(n)]
            assert ham(C)==factorial(n-1)*z
            ham_checks+=1

# Absolute coefficient error for a particular irrational, repeated and zero root
# family f(z)=z^2(z^2+z+1)^2. The generic root-isolation theorem is cited in proof.
with localcontext() as ctx:
    ctx.prec=100
    den=2**80
    b=Fraction(int((Decimal(3).sqrt()/2)*den+Decimal('0.5')),den)
    roots=[(Fraction(0),Fraction(0))]*2+[(Fraction(-1,2),b),(Fraction(-1,2),-b)]*2
    C=[(Fraction(1),Fraction(0))]
    for a in roots:
        nxt=[(0,0)]*(len(C)+1)
        for j,v in enumerate(C):
            nxt[j]=add(nxt[j],mul(v,(-a[0],-a[1])))
            nxt[j+1]=add(nxt[j+1],v)
        C=nxt
    target=[0,0,1,2,3,2,1]
    assert sum(abs(a-z)+abs(b) for (a,b),z in zip(C,target))<Fraction(1,2**70)
    assert [round(a) for a,b in C]==target and all(b==0 for a,b in C)

print(f"PASS network={network_checks} coefficient={coefficient_checks} "
      f"digit_pack={pack_checks} integer_Gram={psd_checks} Hamiltonian={ham_checks} "
      "irrational_repeated_zero_root_case=1")
