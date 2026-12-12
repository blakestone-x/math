"""Finite checks of connected-map counting, area moments, and conditional avoidance.
Standard Python 3.10+, assertions enabled. No fitted constants or extrapolation.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import comb, factorial, prod

count=Counter()


def ff(n,a):
    return factorial(n)//factorial(n-a)


def gap_components(X,Y,pi):
    """Return nonempty connected restriction maps as position tuples.

    By the no-crossing condition, each arrow has a pair of gap indices
    determined by the original fixed labels. Merge arrows sharing either gap.
    """
    fixed=[i for i,j in zip(X,Y) if i==j]
    pieces=[]
    for i,j in zip(X,Y):
        if i==j:
            continue
        gx=sum(h<i for h in fixed)
        gy=sum(pi[h]<pi[i] for h in fixed)
        assert (gx,gy)==(sum(h<j for h in fixed),sum(pi[h]<pi[j] for h in fixed))
        cur=({gx},{gy},{i})
        later=[]
        for part in pieces:
            if cur[0]&part[0] or cur[1]&part[1]:
                cur=tuple(a|b for a,b in zip(cur,part))
            else:
                later.append(part)
        pieces=later+[cur]
    for cx,cy,starts in pieces:
        images=tuple(j if i in starts else i for i,j in zip(X,Y))
        assert tuple(sorted(set(images)))==images
        s=len(set(images)-set(X))
        assert len(cx)+len(cy)<=s+1
        yield images


def single_area_moments(k,m):
    """Integrate (1-Z)^m exactly over the two independent simplex vectors.

    Reorder first spacings by value ranks. A monomial is a product of
    selected edges in the bipartite incidence graph i--i and i--i+1.
    Expand by repeated multiplication, then use simplex factorial moments.
    """
    zero=(0,)*(2*k+2)
    f=Counter({zero:1})
    moments=[]
    for r in range(m+1):
        num=sum(c*prod(factorial(e) for e in exps) for exps,c in f.items())
        moments.append(Q(num*factorial(k)**2,factorial(k+r)**2))
        if r==m:
            break
        nxt=Counter()
        for key,c in f.items():
            for i in range(k):
                for j in (k+1+i,k+2+i):
                    v=list(key)
                    v[i]+=1
                    v[j]+=1
                    nxt[tuple(v)]+=c
        f=nxt
    if m:
        assert moments[1]==Q(2*k,(k+1)**2)
    if m>=2:
        assert moments[2]<=Q(12*k*k,(k+1)**4)
    return sum((-1)**r*comb(m,r)*v for r,v in enumerate(moments))


def tau(f,s,v):
    return Q(comb(f+1,v)*comb(s-1,v-1),comb(f+s,s))


def census(n):
    layers=[list(combinations(range(n),k)) for k in range(1,n+1)]
    C=Counter()
    no_single=Counter()
    earliest=Counter()
    for pi in permutations(range(n)):
        for k,layer in enumerate(layers,1):
            groups=defaultdict(list)
            for X in layer:
                stamp=tuple(pi[i]<pi[j] for i,j in combinations(X,2))
                groups[stamp].append(X)
            earliest[k]+=len(groups)
            for row in groups.values():
                lookup=set(row)
                for X in row:
                    count["masks"]+=1
                    found=single=False
                    for Y in row:
                        if Y==X:
                            continue
                        count["ordered nonidentity maps"]+=1
                        parts=tuple(gap_components(X,Y,pi))
                        assert all(Z in lookup for Z in parts)
                        if Y<X:
                            assert any(Z<X for Z in parts)
                        if len(parts)>1:
                            count["disconnected maps"]+=1
                            continue
                        a=sum(i!=j for i,j in zip(X,Y))
                        s=len(set(Y)-set(X))
                        C[k,a,s]+=1
                        if Y<X:
                            found=True
                            single|=(a==1)
                    assert found==(X!=row[0])
                    no_single[k]+=int(not single)
                    if found and not single:
                        count["earlier without earlier single"]+=1
    for k in range(1,n+1):
        m=n-k
        den=factorial(n)*comb(n,k)
        assert Q(no_single[k],den)==single_area_moments(k,m)
        count["simplex comparisons"]+=1
        for a in range(1,k+1):
            f=k-a
            for s in range(1,min(m,a)+1):
                base=Q(3**(a+s)*factorial(f+s),factorial(k+s))
                tau_sum=sum(tau(f,s,v)*tau(f,s,w)
                            for v in range(1,s+1) for w in range(1,s+2-v))
                candidates=ff(k,a)*comb(m,s)*comb(a-1,s-1)
                assert Q(C[k,a,s],den)<=candidates*base**2*tau_sum
                count["connected count comparisons"]+=1
    print("n",n,"earliest",sum(earliest.values()),"no earlier single",
          sum(no_single.values()),"connected maps",sum(C.values()))


def conditional():
    """Small conditional models with independent omitted labels.

    Omitted positions occupy discrete boxes. Within a repeated box both
    coordinates increase together; relabeling its copies has no effect on
    the existence of an event using exactly a prescribed subset.
    """
    k=4
    m=3
    subsets=[frozenset(S) for j in range(1,m+1)
             for S in combinations(range(m),j)]
    from itertools import product as cart
    for perm in permutations(range(1,k+1)):
        base=[(10*(i+1),10*perm[i]) for i in range(k)]
        choices=base[:2]+base[-1:]+[(60,60)]
        choices=[(x-1,y-1) for x,y in choices]
        weights=(1,1,1,4093)
        hist=Counter()
        for data in cart(range(4),repeat=m):
            coords=[(x,y,-1) for x,y in base]+[(*choices[t],j) for j,t in enumerate(data)]
            order=sorted(range(k+m),key=lambda i:(coords[i][0],coords[i][2]))
            pi=[(coords[i][1],coords[i][2]) for i in order]
            X=tuple(j for j,i in enumerate(order) if i<k)
            key=tuple(pi[i]<pi[j] for i,j in combinations(X,2))
            fired=set()
            first=True
            for Y in combinations(range(m+k),k):
                if Y>=X or tuple(pi[i]<pi[j] for i,j in combinations(Y,2))!=key:
                    continue
                first=False
                if len(tuple(gap_components(X,Y,pi)))==1:
                    fired.add(frozenset(order[i]-k for i in Y if order[i]>=k))
            assert first==(not fired)
            hist[frozenset(fired)]+=prod(weights[t] for t in data)
        den=sum(weights)**m
        prob=lambda H: Q(sum(v for f,v in hist.items() if H(f)),den)
        p={S:prob(lambda f:S in f) for S in subsets}
        for S in subsets:
            assert len({p[T] for T in subsets if len(S)==len(T)})==1
            free=[T for T in subsets if S.isdisjoint(T)]
            for N in subsets_of(free):
                avoid=lambda f:all(T not in f for T in N)
                assert prob(lambda f:avoid(f) and S in f)==p[S]*prob(avoid)
                count["joint nonneighbor tests"]+=1
        R=sum(len(S)*2**len(S)*p[S] for S in subsets)/m
        assert R<=Q(1,4)
        w={S:(1+4*R if len(S)==1 else 2**len(S))*p[S] for S in subsets}
        for S in subsets:
            assert w[S]*prod(1-w[T] for T in subsets if S!=T and S&T)>=p[S]
        assert Q(hist[frozenset()],den)>=prod(1-t for t in w.values())
        assert all(Q(0)<=t<=R for t in w.values())
        count["conditional models"]+=1
        count["positive multisite events"]+=sum(len(S)>1 and p[S]>0 for S in subsets)


def subsets_of(items):
    for k in range(len(items)+1):
        yield from combinations(items,k)


if __name__=="__main__":
    assert __debug__
    conditional()
    for n in range(1,7):
        census(n)
    for f in range(50):
        for s in range(1,31):
            assert sum(tau(f,s,v) for v in range(1,s+1))==1
            for v in range(1,s+1):
                assert tau(f,s,v)<=2**s*Q(s,f+s)**(s-v)
                count["weak composition comparisons"]+=1
    assert count["disconnected maps"]>0 and count["positive multisite events"]>0
    for key,v in sorted(count.items()):
        print(key,v)
