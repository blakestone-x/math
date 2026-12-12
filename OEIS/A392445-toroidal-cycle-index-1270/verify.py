#!/usr/bin/env python3
"""Exact arithmetic and independent literal orbit checks for the toroidal packet."""
from itertools import product
from math import gcd,lcm,prod,comb
from collections import Counter
from functools import lru_cache

def divisors(n):return [d for d in range(1,n+1) if n%d==0]
def factor(n):
    out={};p=2
    while p*p<=n:
        while n%p==0:out[p]=out.get(p,0)+1;n//=p
        p+=1
    if n>1:out[n]=1
    return out

def mobius(n):
    ff=factor(n)
    return 0 if any(a>1 for a in ff.values()) else (-1)**len(ff)

def phi(n):return sum(gcd(n,k)==1 for k in range(1,n+1))
def spectrum(sides):
    L=lcm(*sides)
    return {s:sum(mobius(s//t)*prod(gcd(t,n) for n in sides) for t in divisors(s)) for s in divisors(L)}
def key(sp):return tuple(sorted((s,c) for s,c in sp.items() if c))
def profile(sides):
    ff=[factor(n) for n in sides];ps=set().union(*(set(f) for f in ff))
    return tuple((p,tuple(sorted(f.get(p,0) for f in ff if f.get(p,0)))) for p in sorted(ps))

literal=shifts=0
for q in range(1,17):
    for r in range(1,17):
        sp=Counter()
        for a,b in product(range(q),range(r)):
            seen=set();lens=[]
            for start in product(range(q),range(r)):
                if start in seen:continue
                x=start;k=0
                while x not in seen:
                    seen.add(x);k+=1;x=((x[0]+a)%q,(x[1]+b)%r)
                lens.append(k)
            assert len(set(lens))==1
            sp[lens[0]]+=1;shifts+=1
        assert key(sp)==key(spectrum((q,r)))
        old=Counter()
        for d in divisors(q):
            for f in divisors(r):old[lcm(d,f)]+=phi(d)*phi(f)
        assert key(sp)==key(old)
        g=gcd(q,r)
        assert key(sp)==key(spectrum((g,q*r//g)))
        literal+=1
print('Literal rectangular permutation actions:',literal,'translations:',shifts)

pk={};sk={};boxes=0;elements=0
for d in range(1,5):
    for sides in product(range(1,7),repeat=d):
        sp=Counter(lcm(*(n//gcd(n,x) for n,x in zip(sides,point))) for point in product(*(range(n) for n in sides)))
        k=key(sp);p=profile(sides)
        assert k==key(spectrum(sides))
        assert pk.setdefault(p,k)==k and sk.setdefault(k,p)==p
        boxes+=1;elements+=prod(sides)
assert key(spectrum((2,2,8)))!=key(spectrum((2,4,4)))
print('Dimension 1..4 boxes:',boxes,'literal elements:',elements,'distinct types:',len(pk))

@lru_cache(None)
def strong(n,k):
    if k==0:return int(n==1)
    ff=factor(n)
    def weak(j):return int(n==1) if j==0 else prod(comb(a+j-1,j-1) for a in ff.values())
    return sum((-1)**(k-j)*comb(k,j)*weak(j) for j in range(k+1))

def orbit_formula(n,q,r):
    N=q*r;ff=factor(n);ans=0
    for s,c in spectrum((q,r)).items():
        if all(a%s==0 for a in ff.values()):
            root=prod(p**(a//s) for p,a in ff.items())
            ans+=c*strong(root,N//s)
    assert ans%N==0
    return ans//N

def grouped(n,N):
    return sum(2**len(factor(N//(g*g)))*orbit_formula(n,g,N//g) for g in divisors(N) if N%(g*g)==0)

@lru_cache(None)
def tuples(n,k):
    if k==0:return ((),) if n==1 else ()
    return tuple((d,)+v for d in divisors(n) if d>=2 for v in tuples(n//d,k-1))

def literal_orbits(n,q,r):
    reps=set()
    for tup in tuples(n,q*r):
        images=[tuple(tup[((i+a)%q)*r+(j+b)%r] for i in range(q) for j in range(r)) for a in range(q) for b in range(r)]
        reps.add(min(images))
    return len(reps)

orbits=groupchecks=0
for n in range(2,301):
    for N in range(1,sum(factor(n).values())+1):
        assert strong(n,N)==len(tuples(n,N))
        direct=sum(orbit_formula(n,q,N//q) for q in divisors(N))
        assert direct==grouped(n,N)
        groupchecks+=1
        if n<=100:
            for q in divisors(N):
                assert literal_orbits(n,q,N//q)==orbit_formula(n,q,N//q)
                orbits+=1
expected={2:[1],3:[1],4:[1,2],5:[1],6:[1,2],7:[1],8:[1,2,2],9:[1,2],10:[1,2],11:[1],12:[1,4,2],13:[1],14:[1,2],15:[1,2],16:[1,4,2,3]}
for n,row in expected.items():assert [grouped(n,N) for N in range(1,len(row)+1)]==row
print('Literal factorization orbit cases:',orbits,'grouped row cases:',groupchecks,'primary small rows:',len(expected))
for N in range(1,513):
    types={key(spectrum((q,N//q))) for q in divisors(N)}
    assert len(types)==prod(a//2+1 for a in factor(N).values())
print('Exact rectangular type counts checked N=1..512')
example=[orbit_formula(2125764,q,12//q) for q in divisors(12)]
assert example==[444,450,444,444,450,444] and grouped(2125764,12)==2676
print('Primary 12-slot example:',example,'sum:',sum(example))
print('PASS all exact checks. General claims follow from theorem, not finite coverage.')
