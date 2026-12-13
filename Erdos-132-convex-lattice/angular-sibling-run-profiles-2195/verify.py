"""Finite integer-lattice checks for the angular profile theorem.

One angular unit in the proof is P ticks below. No floating arithmetic.
A path maximum is computed without assuming the proposed word structure.
Finite tests only; the analytic proof covers real angles and arbitrary sizes.
"""
from collections import deque, Counter
from bisect import bisect_left
from itertools import product

P = 100

def data(z,l):
    a,b=P+2*z,2*P-2*z
    if a<l:
        return 0,2*l,lambda n:(n-1)//2
    if z<P//4:
        return 1,b,lambda n:n//2-int(n%4==0)
    if z==P//4:
        return 2,a,lambda n:n//4
    if b>=l:
        return 3,a,lambda n:n//3
    if z<P//2:
        return 4,2*l,lambda n:n//2
    return 5,2*P,lambda n:n//2

def lattice(length,z,l,T):
    # Each state records the best contact count minus path count
    # ending at a particular single. No leaf can be contacted twice:
    # its two candidate angles differ by 2z<=P<l.
    # Extend a path on [l,T), start a new one for spacing >=T.
    lo=-z
    n=(length-1)*P+2*z+1
    hits=Counter(i*P+s for i in range(length) for s in set((-z,z)))
    V=[-10**6]*n
    end=0
    top=deque()
    for i in range(n):
        if i>=T:
            end=max(end,V[i-T])
        if i>=l:
            while top and V[top[-1]]<=V[i-l]:
                top.pop()
            top.append(i-l)
        if top and top[0]<=i-T:
            top.popleft()
        x=i+lo
        r=x%P
        if min(r,P-r)<z:
            continue
        # Coordinates are in the z-extended run, so the endpoint
        # comparison with an infinite lattice is equivalent here.
        best=end-1
        if top:
            best=max(best,V[top[0]])
        V[i]=best+hits[x]
    return max(0,max(V))

def layout(n,z,l):
    k,T,G=data(z,l)
    a=[]
    if k==0:
        a=[i*P+z for i in range(0,n,2)]
    elif k in (1,4):
        for i in range(0,n-1,4):
            a.extend([i*P-z,(i+1)*P+z])
            if k==1 and i+4<n:
                a.append(i*P+5*P//2)
        if n%4==1:
            a.append((n-1)*P-z)
        if k==4 and n%4==0:
            a.append((n-1)*P+z)
    elif k in (2,3):
        width=4 if k==2 else 3
        for i in range(0,n,width):
            a.append(i*P+z)
            if i+width<=n:
                if k==2:
                    a.append(i*P+3*P//2)
                a.append((i+width-1)*P-z)
    else:
        a=[i*P+P//2 for i in range(0,n,2)]
    while a[-1]<(n-1)*P-z:
        a.append(a[-1]+l)
    return a

def test_word(L,z,l):
    k,T,G=data(z,l)
    leaves=[]
    singles=[]
    for n in L:
        a=layout(n,z,l)
        base=0
        if singles:
            base=singles[-1]+2*l-a[0]
            singles.append(base+a[0]-l)
        leaves.extend(base+i*P for i in range(n))
        singles.extend(base+x for x in a)
    assert all(y-x>=l for x,y in zip(singles,singles[1:]))
    assert all(y-x>=P for x,y in zip(leaves,leaves[1:]))
    assert sum(y-x>P for x,y in zip(leaves,leaves[1:]))==len(L)-1
    contacts=0
    for x in leaves:
        i=bisect_left(singles,x)
        nearest=min(abs(x-u) for u in singles[max(0,i-1):i+1])
        assert nearest>=z
        contacts+=nearest==z
    C=1+sum(y-x>=T for x,y in zip(singles,singles[1:]))
    assert contacts-C==len(L)-1+sum(G(n) for n in L)

def closed_failure(z,l):
    k,T,G=data(z,l)
    if k in (0,4):
        n=2
        a=[10*P+i*l for i in range(5)]
    elif k==5:
        n=3
        a=[P//2,5*P//2]
    else:
        n=5
        a=[-z,P+z,3*P-z,4*P+z]
    hits=edges=0
    for j in range(n):
        d=min(abs(j*P-x) for x in a)
        assert d>=z
        hits+=d==z
    for i,y in enumerate(a):
        for x in a[:i]:
            assert y-x>=l
            edges+=y-x<=T
    # One run, no other support lists. Compare the score to 2159.
    assert hits+edges-len(a)>n//2>=G(n)

counts=Counter()
tests=profiles=failures=0
for z,l in product(range(51),range(101,109)):
    k,T,G=data(z,l)
    counts[k]+=1
    for n in range(2,19):
        assert lattice(n,z,l,T)==G(n),(k,n,z,l)
        tests+=1
    for n in range(2,46):
        test_word([n],z,l)
        profiles+=1
    for L in ([2,3,4,5,6,7,8,9],[29,6,11,3,4,38,5],[2]*32):
        test_word(L,z,l)
        profiles+=1
    closed_failure(z,l)
    failures+=1
print('Angular regimes (table order):',*(counts[k] for k in range(6)))
print('Exact lattice maxima:',tests)
print('Single and multiple runs:',profiles)
print('Closed-end failures of matching formula:',failures)
