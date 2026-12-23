"""Cyclic full preimages, two-step paths and reflection in the repair box."""
from itertools import product, combinations

def box_check(q,p,r):
    def rep(s,t):
        j,e=divmod(t,r)
        return ((s-1)%q,e+1),(1,(j*r-1)%p)
    rev=lambda z:((-z[0])%q,(-z[1])%p)
    for s,t in product(range(q),range(p)):
        x,y=rep(s,t)
        if x==y:
            a,b=rep(-s,(-t)%p)
            if a==b:
                return s,t
            x,y=rev(a),rev(b)
        assert x!=y and (x[0]+y[0])%q==s and (x[1]+y[1])%p==t
    return None

def covers(T,n):
    return all(any((s-x)%n in T for x in T) for s in range(n))

def check(n,A,m):
    N=n*m
    T={x for x in range(N) if x%n in A}
    counts=[len({x for x in T if (s-x)%N in T}) for s in range(1,N)]
    assert min(counts)>=2*m
    pairs=[{x,N-x} for x in T if x<N-x]
    for B in combinations(pairs,m-1):
        assert covers(T.difference(*B),N)
    return min(counts)

print('failure at q=4',box_check(4,8,3))
for q in range(5,22):
    for r in range(1,9):
        for p in range(2*r+1,2*r+20):
            assert box_check(q,p,r) is None
print('all 2584 repair boxes at q >= 5 passed')
for n in range(4,22,2):
    for d in range(1,n//2):
        found=False
        for a in combinations(range(1,n//2),d):
            S=set(a)|{n-x for x in a}
            if len({(x+y)%n for x,y in combinations(S,2)})==n:
                print(n,sorted(S),'minima', [check(n,S,m) for m in range(1,5)])
                found=True;break
        if found:break
