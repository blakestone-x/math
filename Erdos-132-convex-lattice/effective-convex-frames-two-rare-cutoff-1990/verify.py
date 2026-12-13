"""Rational and integer gates for the two-distance implication."""
from fractions import Fraction as F
from itertools import product

N=10**36
Q=25600
A=F(99999,10**6)
B=F(66666,10**6)
lower=F(3,2)*A*A*B
upper=F(980,10**6)
root=F(100,99)/(Q**2*A**2)+F(93,10**18)
assert min(F(15,100*32),F(32,100*224))*N>1
assert F(1,10)-A >= F(31,N) and F(1,15)-B >= F(31,N)
assert min(A,B)>=F(1,16)
assert 9*Q<=10**9 and 10**36==N and (10**18)**2==N
assert F(23*4,10**18)+F(16,N)<F(93,10**18)
assert lower>F(999,10**6)
assert upper>1/(Q*B)
assert (upper-1/(Q*B))**2>root
cutoff=2**96*Q**6
assert 128<N<cutoff<10**56
for r in range(30):
    n=N+r
    u=n//10-30
    v=n//15-30
    assert 6*(u+v+2)<=n-6*58 and u>=A*n and v>=B*n
print('chain floors: 30 residues, uniform margins at 10^36')
print('lower:',lower,'; rational upper:',upper)
print('squared upper slack:',(upper-1/(Q*B))**2-root)
print('circle exclusion sufficient cutoff:',cutoff)

# Diagnostic: the active-arc argument uses only the following pattern:
# forward convex triples, no internal diameter, a diameter mate for
# every site outside the chosen arc. Use strictly convex integer sets,
# compute the complete diameter graph, and enumerate their actual arcs.
from itertools import combinations
def dis(x,y):
    return sum((a-b)**2 for a,b in zip(x,y))
def active_checks(points):
    edges=list(combinations(range(len(points)),2))
    d=max(dis(points[i],points[j]) for i,j in edges)
    dia=[(i,j) for i,j in edges if dis(points[i],points[j])==d]
    active=sorted(set(a for e in dia for a in e))
    tests=0
    for i,j in dia:
        for S in ([a for a in active if i<a<j],
                  [a for a in active if a>j]+[a for a in active if a<i]):
            assert all(a not in S or b not in S for a,b in dia)
            for a,b,c in combinations(S,3):
                assert dis(points[a],points[c])>max(dis(points[a],points[b]),
                                                   dis(points[b],points[c]))
                tests+=1
    return tests
# Every fixture consists of integer points on one circle. Some
# antipodal pairs may be absent; include masks with sparse active sets.
r=65
circle=sorted(((x,y) for x,y in product(range(-r,r+1),repeat=2)
               if x*x+y*y==r*r),key=lambda p:(p[1]<0,-p[0] if p[1]>=0 else p[0]))
assert len(circle)==36
tot=active_checks(circle)
fixtures=1
for step in range(2,12):
    for rem in range(step):
        tot+=active_checks([x for i,x in enumerate(circle) if i%step!=rem])
        fixtures+=1
print('integer circle fixtures and active open-arc triples:',fixtures,tot)
