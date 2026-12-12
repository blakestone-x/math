"""Finite integer/rational checks of the gap-template proof.
Standard Python 3.10+. Run python3 -I -B verify.py.
This checks finite combinatorics, not a numerical extrapolation.
"""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations,permutations,product
from math import factorial as fac,comb

checks=Counter()


def falling(x,a):
    return fac(x)//fac(x-a) if x>=a else 0


@lru_cache(None)
def entries(mask):
    return tuple(i for i in range(mask.bit_length()) if mask>>i&1)


def rank(vals):
    v=sorted(vals)
    return tuple(v.index(t) for t in vals)


def seg(mask,z):
    """Run ID at rank z if mask has a cut after every set bit."""
    return (mask&((1<<z)-1)).bit_count()


def moved(X,Y):
    return sum(1<<i for i in {q for x,y in zip(X,Y) if x!=y for q in (x,y)})


def view(pi,X,T):
    """Recover the active template from host and mask."""
    F=entries(X&~T)
    active=entries(T)
    A=sum(1<<i for i,x in enumerate(active) if X>>x&1)
    values=[pi[x] for x in active]
    def cuts(a,g):
        return sum(1<<i for i,(x,y) in enumerate(zip(a,a[1:]))
                   if any(x<z<y for z in g))
    return rank(values),A,cuts(active,F),cuts(sorted(values),[pi[x] for x in F])


def parameters(T):
    pi,A,U,V=T
    v=U.bit_count()+1 if pi else 0
    w=V.bit_count()+1 if pi else 0
    return len(pi)-v-w,len(pi)-A.bit_count(),v,w


@lru_cache(None)
def local(T):
    """Realized choices using both orders, including identity.
    Record all nonloop incident slots for each choice; classify separation
    relative to the fixed subset in THIS map, not all local maps.
    """
    pi,A,U,V=T
    x=entries(A)
    orders=lambda row:rank([pi[i] for i in row])
    typ=orders(x)
    def cell(i):
        return seg(U,i),seg(V,pi[i])
    loc=list(map(cell,x))
    M=Counter()
    H=Counter()
    union=0
    for y in combinations(range(len(pi)),len(x)):
        if list(map(cell,y))!=loc or orders(y)!=typ:
            continue
        s=moved(x,y)
        union|=s
        M[s]+=1
        active=[a for a,b in zip(x,y) if a!=b]
        fixed=[a for a,b in zip(x,y) if a==b]
        if any(a!=b and (A>>b&1) for a,b in zip(x,y)):
            continue
        col={(seg(U,i),sum(j<i for j in fixed)) for i in active}
        row={(seg(V,pi[i]),sum(pi[j]<pi[i] for j in fixed)) for i in active}
        if len(col)==len(row)==len(active):
            H[len(active)]+=1
    if union!=(1<<len(pi))-1:
        return None
    return M,H


def small():
    table=Counter()
    terms=[]
    for u in range(2,5):
        for pi in permutations(range(u)):
            for A in range(1,2**u-1):
                for U,V in product(range(2**(u-1)),repeat=2):
                    T=pi,A,U,V
                    d,b,v,w=parameters(T)
                    if d>1:
                        continue
                    checks['small raw templates']+=1
                    result=local(T)
                    if result is None:
                        continue
                    M,H=result
                    assert d>=0
                    if d==0:
                        assert all(H[j]==comb(v,j) for j in range(v+1))
                        assert sum(M.values())==2**v
                        continue
                    # Any retained cost-one template on at most four slots
                    # is connected (otherwise it needs at least 3+2 slots).
                    assert max(H)==1 and H[0]==1
                    c=Q(1,fac(v)*fac(w))
                    table[u,b,sum(M.values()),H[1]]+=c
                    terms.append((u,b,c,M))
    assert table=={(3,2,3,2):18,(3,1,3,1):4,(3,1,3,2):2,
                   (4,2,3,1):16,(4,2,3,2):8,(4,2,4,2):32}
    for row,c in sorted(table.items()):
        print("connected (u,b,m0,h1)",row,"weight / x^b",c)
    return table,terms


def signed(table,terms):
    # Independent tuple route to the correction to E M^h:
    # an ordered tuple of maps with full active support on one connected
    # defect-one component, plus free pairs carrying arbitrary nonempty
    # sets of moving colors (2^h-1 possibilities per pair).
    covers=Counter()
    for u,b,c,M in terms:
        dist={0:1}
        for h in range(1,9):
            r=Counter()
            for old,N in dist.items():
                for support,count in M.items():
                    r[old|support]+=N*count
            dist=r
            covers[h,b]+=c*dist[2**u-1]
    # In x=q/p all entries after multiplying by p are polynomials of
    # degree at most two. Five distinct positive rationals overdetermine them.
    for x in [Q(1,7), Q(1,3), Q(1), Q(2), Q(9,2)]:
        p=1/(1+x); q=1-p; lam=4*x
        A=1/(2*q)+7/(2*p); B=2/p
        D=Counter()
        D[4]-=A*lam**2
        D[2]+=2*A*lam**2-B*lam
        D[1]+=B*lam-A*lam**2
        for (u,b,m,h1),weight in table.items():
            scale=weight*x**b/p
            D[m]+=scale
            D[2]-=h1*scale
            D[1]+=(h1-1)*scale
        expected=[2*x+2*x*x,-20*x*x,6*x+42*x*x,-8*x-24*x*x]
        assert [D[z]*p for z in range(1,5)]==expected and sum(D.values())==0
        assert sum(t/j for j,t in D.items())==2*q/p**2
        for h in range(1,9):
            z=lam*(2**h-1)
            direct=-A*z*z-B*z+sum(covers[h,b]*x**b/p for b in [1,2])
            assert direct==sum(t*j**h for j,t in D.items())
            checks["independent signed moment tests"]+=1
        D[1]+=-4*q/p**2+8*q/p**3
        D[2]+=4*q/p**2-16*q/p**3
        D[4]+=8*q/p**3
        assert sum(D.values())==0
        assert sum(t/j for j,t in D.items())==2*q/p**3
        if x==1:
            assert [D[z] for z in range(1,5)]==[32,-96,96,-32]
            print("fair bits signed coefficients",*[D[z] for z in range(1,5)])


def census(n):
    """Unlike asymptotic counting, directly generate all true host masks
    and every planted template by forming unions of arrow supports.
    """
    counts=Counter()
    for pi in permutations(range(n)):
        groups=defaultdict(list)
        for X in range(1<<n):
            groups[rank([pi[i] for i in entries(X)])].append(X)
        for key,group in groups.items():
            k=len(key)
            for X in group:
                checks["host masks"]+=1
                moves={Y:moved(entries(X),entries(Y)) for Y in group}
                subs={0}
                for S in set(moves.values()):
                    subs|={T|S for T in subs}
                full=max(subs)
                sigma=view(pi,X,full)
                d0,b0,v0,w0=parameters(sigma)
                assert d0>=0
                assert len(sigma[0])<=2*(d0+(len(group).bit_length()-1))
                if d0==0:
                    assert len(group)==2**v0
                elif d0==1:
                    assert len(group)%3==0 or len(group)&(len(group)-1)==0
                for S in subs:
                    T=view(pi,X,S)
                    d,b,v,w=parameters(T)
                    assert d>=0
                    M,H=local(T)
                    assert sum(M.values())==sum((s&~S)==0 for s in moves.values())
                    counts[k,T]+=1
                    checks["placements"]+=1
                    for Y,t in moves.items():
                        if not (t&~S):
                            continue
                        if any(((S>>x)^(S>>y))&1 for x,y in zip(entries(X),entries(Y))):
                            assert parameters(view(pi,X,S|t))[0]>=d+1
                            checks["crossing map inequalities"]+=1
    for (k,T),number in counts.items():
        u=len(T[0])
        d,b,v,w=parameters(T)
        a=u-b
        f=k-a
        rhs=(falling(k,a)*falling(n-k,b)*Q(fac(f),fac(f+u))**2
             *comb(f+1,v)*comb(f+1,w))
        assert rhs==Q(number,fac(n)*comb(n,k))
        checks["exact planting formula tests"]+=1
    print("n",n,"template profiles",len(counts),"placements",sum(counts.values()))
    local.cache_clear()


if __name__=="__main__":
    assert __debug__
    signed(*small())
    for n in range(1,7):
        census(n)
    for name,count in sorted(checks.items()):
        print(name,count)
