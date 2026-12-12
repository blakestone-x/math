"""Exact diagnostics for the finite-grid rank law. Requires Python 3.10+.
All arithmetic is integral or rational. The asymptotic theorem is analytic.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations, product
from math import factorial, prod

stats = Counter()


def colored():
    """Check the anchored membership-word coding with two colors.

    A compatible order names the vertices 0..m-1. For each such tuple
    enumerate all its other orders and every choice of one anchor per
    component. Common fixed and unused vertices must already be removed.
    """
    for m in range(2, 6):
        allV = set(range(m))
        for k in range(1, m):
            opts = list(combinations(range(m),k))
            for X,Y,Z in product(opts,repeat=3):
                if set(X)|set(Y)|set(Z)!=allV:
                    continue
                if any(i==j==l for i,j,l in zip(X,Y,Z)):
                    continue
                arrows = [dict(zip(X,Y)),dict(zip(X,Z))]
                nb = {i:set() for i in allV}
                for g in arrows:
                    for i,j in g.items():
                        nb[i].add(j)
                        nb[j].add(i)
                parts=[]
                seen=set()
                for i in range(m):
                    if i in seen:
                        continue
                    stack=[i]
                    part=set()
                    while stack:
                        j=stack.pop()
                        if j not in part:
                            part.add(j)
                            stack.extend(nb[j]-part)
                    assert part & set(X) and part-set(X)
                    seen |= part
                    parts.append(part)
                stats["two-color tuples"]+=1
                orders=[]
                for w in permutations(range(m)):
                    dom=[i for i in w if i in X]
                    if all([g[i] for i in dom]==[i for i in w if i in image]
                           for g,image in zip(arrows,(Y,Z))):
                        orders.append(w)
                for anchors in product(*parts):
                    keyset=set()
                    for w in orders:
                        key=(tuple(i for i in w if i in anchors),
                             tuple((i in X,i in Y,i in Z,i in anchors) for i in w))
                        assert key not in keyset
                        keyset.add(key)
                        stats["anchored colored words"]+=1


def weak():
    """A=anchor, U=other active, F=common fixed. Test all small slot
    orders allowed by the gap condition, including repeated cell indices.
    """
    width=5
    sets=defaultdict(set)
    for m in range(3,7):
        lists=list(combinations_with_replacement(range(width),m))
        for word in product("AUF", repeat=m):
            if set(word)!=set("AUF") or word.count("U")<word.count("A"):
                continue
            if any("U" in run and "A" not in run for run in "".join(word).split("F")):
                continue
            cuts=[-1]+[i for i,w in enumerate(word) if w=="A"]+[m]
            runs=[]
            for i,j in zip(cuts,cuts[1:]):
                fix=[t for t in range(i+1,j) if word[t]=="F"]
                if fix:
                    assert fix[-1]-fix[0]+1==len(fix)
                    h,h2=fix[0],fix[-1]+1
                else:
                    h=h2=j if i>=0 else i+1
                for anchor,run in [(i,list(range(i+1,h))),
                                   (j,list(range(j-1,h2-1,-1)))]:
                    if run:
                        assert 0<=anchor<m
                        runs.append((anchor,run))
            assert sum(len(run) for _,run in runs)==word.count("U")
            for z in lists:
                forbidden=set()
                total=0
                F=tuple(z[t] for t in range(m) if word[t]=="F")
                A=tuple(z[t] for t in range(m) if word[t]=="A")
                for anchor,run in runs:
                    dist=[abs(z[t]-z[anchor]) for t in run]
                    assert sorted(dist)==dist
                    total+=max(0,dist[-1]-1)
                    lo,hi=sorted((z[anchor],z[run[-1]]))
                    forbidden.update(range(lo+1,hi))
                assert len(forbidden)==total
                assert forbidden.isdisjoint(F)
                sets[A,F].add(frozenset(forbidden))
                stats["weak order witnesses"]+=1
                if len(set(z))<m:
                    stats["witnesses with tied indices"]+=1
    for family in sets.values():
        for x,y,z in product(family,repeat=3):
            assert len(x)+len(y)+len(z)<=3*len(x|y|z)
            stats["three-copy union tests"]+=1
            if x&y:
                stats["overlapping forbidden regions"]+=1
    for length in range(1,7):
        for num in range(1,5):
            q=Q(num,5)
            lhs=sum(q**w[-1] for w in combinations_with_replacement(range(8),length))
            assert lhs<=(1-q)**(-length)


def grid(n,d):
    # Two diagonal systems of segments: choosing each offset gives a
    # bijection on every coordinate. Counts 2 and 1 give u=2/3 and 1/3.
    w={tuple((i+j*shift)%n for j in range(d)):2-shift
       for i in range(n) for shift in (0,1)}
    assert len(w)==2*n
    assert all(sum(v for a,v in w.items() if a[j]==i)==3
               for j in range(d) for i in range(n))
    return w


def hits(A,data):
    return {a for a in A if a in data}


def isolated(data):
    return {a for i,a in enumerate(data)
            if all(all(x!=y for x,y in zip(a,b))
                   for j,b in enumerate(data) if j!=i)}


def exposure(n,d,k):
    w=grid(n,d)
    den=3*n
    energy=Q(sum(v*v for v in w.values()),9)
    mx={(j,i):max(w[a] for a in w if a[j]==i)
        for j in range(d) for i in range(n)}
    bound={a:sum(mx[j,a[j]] for j in range(d)) for a in w}
    assert sum(Q(w[a],den)*Q(bound[a],3)**2 for a in w)<=d*d*energy/n
    score=lambda chosen: Q(sum(w[a] for a in isolated(chosen)),3)
    V={}
    for X in product(w,repeat=k):
        V[X]=score(X)
        for i,a in enumerate(X):
            assert abs(V[X]-score(X[:i]+X[i+1:]))<=Q(bound[a],3)
            stats["exposure changes"]+=1
        A=isolated(X)
        # Direct joint empty-set sum versus product upper bound.
        avoid=sum(Q(1,2**len(hits(A,Y)))*prod(w[b] for b in Y)
                  for Y in product(w,repeat=n-k))/den**(n-k)
        rhs=prod((1+(1-Q(w[a],den))**(n-k))/2 for a in A)
        assert avoid<=rhs
        stats["joint avoidance tests"]+=1
    for i in reversed(range(k)):
        for prefix in product(w,repeat=i):
            mean=sum(Q(w[a],den)*V[prefix+(a,)] for a in w)
            delta={a:V[prefix+(a,)]-mean for a in w}
            assert all(abs(t)<=2*d for t in delta.values())
            assert sum(Q(w[a],den)*delta[a]**2 for a in w)<=d*d*energy/n
            V[prefix]=mean
            stats["exact conditional variances"]+=1
    if n>=2*d:
        assert V[()]>=Q(k,n)*energy*(1-Q(d,n))**(k-1)
    print("exposure n,d,k",n,d,k,"Q",energy,"mean S",V[()])


def singular_hosts(d):
    """n=4,k=2. Within each cell, all coordinates come from one
    independent continuous mark t, using t or 1-t according to axis.
    Therefore a uniform permutation of the n mark ranks is exact.
    """
    n=4
    w=grid(n,d)
    mark=list(permutations(range(n)))
    pairs=list(combinations(range(n),2))
    mass=first=square_damped=inv_damp=recip12=0
    perhost=Counter()
    for pts in product(w,repeat=n):
        A=isolated(pts[:2])
        D=len(hits(A,pts[2:]))
        H=sum(1 for a in pts if w[a]==2)
        wt=prod(w[a] for a in pts)
        for rank in mark:
            words=[]
            for i,j in pairs:
                bits=[(x<y if x!=y else (rank[i]<rank[j])^(l%2==1))
                      for l,(x,y) in enumerate(zip(pts[i],pts[j]))]
                words.append(tuple(b==bits[0] for b in bits[1:]))
            M=words.count(words[0])
            assert M>=2**D
            perhost[len(set(words))]+=wt
            mass+=wt
            first+=wt*M
            square_damped+=wt*M*M*2**(n-H)
            inv_damp+=wt*2**H
            recip12+=wt*(60//M)
            stats["singular labeled hosts"]+=1
            stats["nonempty toggle tests"]+=int(D>0)
    assert mass==(3*n)**n*factorial(n)
    assert sum(i*v for i,v in perhost.items())*10==recip12
    assert 2**n*first**2<=square_damped*inv_damp
    print("singular d",d,"mean M",Q(first,mass),"mean L",Q(recip12,60*mass),
          "mean damped square",Q(square_damped,mass*2**n))


if __name__=="__main__":
    assert __debug__
    colored()
    weak()
    exposure(4,2,2)
    exposure(5,2,3)
    exposure(6,3,3)
    for dim in (2,3,4):
        singular_hosts(dim)
    assert stats["overlapping forbidden regions"] and stats["nonempty toggle tests"]
    for name,count in sorted(stats.items()):
        print(name,count)
