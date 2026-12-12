"""Finite tests for Wilf fixed points. Python standard library."""
from collections import Counter
from itertools import permutations
from math import factorial,prod

prefix=[1,1,0,0,2,1,1,0,1,1,3,0,3,3,3,0,4,3,2,1,6,4,5,2,5,7,10,2,10,10,11,4,
9,5,14,7,13,13,18,7,20,17,22,10,22,19,32,15,26,26,40,15,37,36,43,21,
44,32,55,30,46,43,75,32,67,62,83,40,82,61,104,58,89,71,136,66,114,97,149,77,143,106,176,101,160,123,222,114,190]
N=len(prefix)-1
# Each involution is a set of disjoint singleton and doubleton supports.
counts=Counter()
def extend(lo,used,weight):
    counts[weight]+=1
    for i in range(lo,N+1):
        if weight+i*i>N:break
        if used>>i&1:continue
        extend(i+1,used,weight+i*i)
        for j in range(i+1,(N-weight)//(2*i)+1):
            if not used>>j&1:extend(i+1,used|1<<j,weight+2*i*j)
extend(1,0,0)
assert [counts[n] for n in range(N+1)]==prefix
print('PASS: A217605 n=0..',N,sep='')

def matchings(vertices):
    if not vertices:
        yield ()
        return
    a=vertices[0]
    for j in range(1,len(vertices)):
        for rest in matchings(vertices[1:j]+vertices[j+1:]):
            yield ((a,vertices[j]),)+rest

def even_cycles(p):
    done=set()
    for i in range(len(p)):
        if i in done:continue
        j=i; m=0
        while j not in done:
            done.add(j);m+=1;j=p[j]
        if m%2:return False
    return True

for n in range(0,9):
    V=lambda i,j: (i+j+2)**2+3*i*j
    Z=sum(prod(V(i,j) for i,j in M) for M in matchings(tuple(range(n))))
    E=sum(prod(V(i,j) for i,j in enumerate(p)) for p in permutations(range(n)) if even_cycles(p))
    assert Z**2==E
print('PASS: weighted even-cycle identity, orders 0..8')

num=0
for q,L in [(2,2),(3,2),(4,2),(5,2),(2,4),(3,4)]:
    tables=Counter()
    for M in matchings(tuple(range(q*L))):
        N=[0]*(q*q)
        for a,b in M:
            i=a//L;j=b//L
            N[i*q+j]+=1;N[j*q+i]+=1
        tables[tuple(N)]+=1
    for N,count in tables.items():
        denom=prod(factorial(N[i*q+j]) for i in range(q) for j in range(i+1,q))
        for i in range(q):
            r=N[i*q+i]//2
            denom*=2**r*factorial(r)
        assert count*denom==factorial(L)**q
        num+=1
print('PASS: exact matching counts for',num,'symmetric transition tables')

num=0
for k in range(8,70):
    for f in range(k-4):
        if (k-f)%2:continue
        d=f+3
        for parity in (0,1):
            if parity and not f:continue
            n=10*k**3+parity
            fixed=list(range(2,f+2))
            if sum(fixed)%2!=parity: fixed[-1]+=1
            others=[i for i in range(2,d+1) if i not in fixed]
            core=list(range(d+1,k))
            pairs=[]
            for group in (others,core):
                assert not len(group)%2
                pairs.extend(zip(group[::2],group[1::2]))
            U=1+sum(i*i for i in fixed)+2*sum(a*b for a,b in pairs)
            assert (n-U+1)%2==0
            v=(n-U+1)//2
            assert v>k and 2*v-1+U==n
            pairs.append((1,v))
            assert len(set(fixed+[i for pair in pairs for i in pair]))==k
            assert len(fixed)==f
            num+=1
print('PASS: prescribed one-cycle and weight parity,',num,'exact constructions')
