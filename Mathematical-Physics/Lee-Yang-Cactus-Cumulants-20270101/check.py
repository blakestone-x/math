"""Exact zero-field checks for the cactus cumulant comparison. Python 3.10+.

An edge (u,v,c,p) has exp(2 J)=c and sends sheet i at u to p[i] at v.
The common spin-independent constants cancel. No floating point is used.
"""
from itertools import product, combinations_with_replacement, permutations
from math import prod, comb
from functools import lru_cache
from collections import Counter


@lru_cache(None)
def indices(n, limit):
    return tuple(tuple(a.count(i) for i in range(n))
                 for d in range(limit+1)
                 for a in combinations_with_replacement(range(n), d))


def restrictions(a):
    for b in product(*(range(k+1) for k in a)):
        yield b, tuple(x-y for x,y in zip(a,b)), prod(comb(x,y) for x,y in zip(a,b))


def rooted_moments(m, groups, edges, order):
    """Sum spin monomials. Freeze the copies of 0 and factor the rest by branch."""
    n = 1 + sum(map(len, groups))
    assert sorted(i for block in groups for i in block) == list(range(1,n))
    w = n*m
    groups = [(0,), *groups]
    owner = {v:k for k,g in enumerate(groups) for v in g}
    terms = [[] for _ in groups]
    for u,v,c,p in edges:
        assert u != v and c>1 and sorted(p)==list(range(m))
        assert owner[u]==owner[v] or min(u,v)==0
        terms[max(owner[u],owner[v])] += [(u*m+i,v*m+j,c) for i,j in enumerate(p)]
    ordinary = [a for a in indices(n,order-1) if sum(a)%2==0]
    rooted = [a for a in indices(n,order-1) if sum(a)%2==1]
    S = {a:0 for a in ordinary}
    R = {a:[0]*w for a in rooted}
    align = {a:[tuple(a[i] for i in g) for g in groups] for a in S|R}
    for hub in product((-1,1), repeat=m):
        spins = list(hub)+[0]*(w-m)
        H = {(d,):[(sum(hub)**d)*u for u in (1,*hub)] for d in range(order)}
        states = [H]
        for k,g in enumerate(groups[1:],1):
            reps = [i*m+l for i in g for l in range(m)]
            # Compress by fibre sums. Keep the individual rooted spin totals.
            hist = {}
            for word in product((-1,1), repeat=len(reps)):
                for i,v in zip(reps,word):
                    spins[i]=v
                weight = prod(c for i,j,c in terms[k] if spins[i]==spins[j])
                sig = tuple(sum(spins[m*i:m*i+m]) for i in g)
                row = hist.setdefault(sig,[0]*(len(reps)+1))
                row[0] += weight
                for j,v in enumerate(word,1):
                    row[j] += v*weight
            M = {}
            for a in indices(len(g),order-1):
                row = [0]*(1+len(reps))
                for sig,vals in hist.items():
                    z=prod(v**d for v,d in zip(sig,a))
                    if z:
                        for j,u in enumerate(vals):
                            row[j] += z*u
                M[a]=row
            states.append(M)
        for a in S:
            S[a] += prod(s[t][0] for s,t in zip(states,align[a]))
        for a,totals in R.items():
            entries = [s[t] for s,t in zip(states,align[a])]
            for l,g in enumerate(groups):
                scale = prod(z[0] for h,z in enumerate(entries) if l!=h)
                for j,v in enumerate(g):
                    for i in range(m):
                        totals[v*m+i] += scale*entries[l][1+j*m+i]
    return S,R


def direct(m,groups,edges,order):
    """Independent all-spin sum, used on a small connected cover."""
    n=1+sum(map(len,groups))
    labels=[(u*m+i,v*m+j,c) for u,v,c,p in edges for i,j in enumerate(p)]
    S={a:0 for a in indices(n,order-1) if sum(a)%2==0}
    R={a:[0]*(n*m) for a in indices(n,order-1) if sum(a)%2}
    for t in product((-1,1),repeat=n*m):
        z=prod(c for i,j,c in labels if t[i]==t[j])
        f=[sum(t[i*m:(i+1)*m]) for i in range(n)]
        for a in S:
            S[a]+=z*prod(x**d for x,d in zip(f,a))
        for a in R:
            r=z*prod(x**d for x,d in zip(f,a))
            for j,x in enumerate(t):
                R[a][j]+=r*x
    return S,R


def cumulants(S,R):
    # Expand a moment by the block containing the specified spin. Store
    # the order-2k cumulant multiplied by the kth power of the partition sum.
    Z=S[next(iter(S))]
    assert Z>0
    K={}
    for a,mom in R.items():
        k=(sum(a)+1)//2
        row=[v*Z**(k-1) for v in mom]
        for b,c,mult in restrictions(a):
            if b not in K:
                continue
            q=mult*S[c]*Z**(sum(c)//2-1)
            for j,v in enumerate(K[b]):
                row[j]-=q*v
        K[a]=row
    return Z,K


def example(name,m,groups,edges,order,control=False,connected=True):
    X=rooted_moments(m,groups,edges,order)
    if control:
        assert direct(m,groups,edges,4)==rooted_moments(m,groups,edges,4)
    Zh,Kh=cumulants(*X)
    Zg,Kg=cumulants(*rooted_moments(1,groups,[(i,j,c,(0,))for i,j,c,_ in edges],order))
    moving=[p for _,_,_,p in edges if tuple(p)!=tuple(range(m))]
    orbit={0}
    for _ in range(m):
        orbit|={p[i] for i in orbit for p in moving}
    assert len(orbit)==(m if connected else 1)
    if connected:
        assert any(any(p[q[i]]!=q[p[i]] for i in range(m)) for p in moving for q in moving)
        centralizer=sum(all(all(p[q[i]]==q[p[i]] for i in range(m))for p in moving)
                        for q in permutations(range(m)))
        assert centralizer==1
    sizes=Counter()
    separate=Counter()
    for a,H in Kh.items():
        k=(sum(a)+1)//2
        sign=(-1)**(k-1)
        for j,h in enumerate(H):
            v=j//m
            g=Kg[a][v]
            gap=sign*(h*Zg**k-g*Zh**k)
            assert sign*g>0 and (gap>0 if connected else gap==0),(name,a,j,gap)
            sizes[2*k]+=1
            if max(a)==1 and not a[v]:
                separate[2*k]+=1
    print(name,'strict' if connected else 'equality',dict(sizes),'distinct',dict(separate))


def run():
    I=(0,1,2,3)
    A=(1,2,3,0)
    B=(1,3,0,2)
    front=[(0,1,2,I),(1,2,3,I),(2,0,4,A)]
    back=[(0,3,5,I),(3,0,2,B)]
    example('triangle+pair',4,[(1,2),(3,)],front+back,8,control=True)
    tail=[(0,4,2,I),(4,5,3,I),(5,0,5,A)]
    example('three-cycles',4,[(1,2),(3,),(4,5)],front+back+tail,8)
    J=(0,1,2,3,4)
    P=(1,2,3,4,0)
    Q=(0,2,3,4,1)
    edges=[(0,1,3,J),(1,2,2,J),(2,0,5,P),(0,3,2,J),(3,4,3,J),(4,0,4,Q),
           (0,5,7,J),(0,5,2,P)]
    example('five-sheets',5,[(1,2),(3,4),(5,)],edges,6)
    clique=[(i,j,2+(i+j)%5,I) for i,j in combinations_with_replacement((0,3,4,5),2) if i!=j]
    twisted=[(0,1,2,I),(0,1,3,A),(0,2,5,I),(0,2,2,B)]
    example('untwisted-K4',4,[(1,),(2,),(3,4,5)],clique+twisted,6)
    example('four-copies',4,[(1,2),(3,)],[(i,j,c,I)for i,j,c,p in front+back],6,connected=False)


if __name__=='__main__':
    run()
