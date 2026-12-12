"""Independent exact checks for punctured-interval nonloss. No imports beyond stdlib."""
from functools import lru_cache
from itertools import combinations
from collections import Counter


def prices():
    counts=Counter()
    for b in range(201):
        for g in range(min(b,8)+1):
            for l in range(9):
                h=l+g
                F=h+g+1
                x=(3*b+3)//4+6*(h+1)
                K2=b+2*F
                assert 7*x>=3*(x+b)+24*(h+1)>7*(x-1)+3
                assert 2*x>K2 and x>2*h
                for s in range(b+1):
                    t=x+s
                    M2=min(K2,2*s+4*F)
                    if t<=2*x-2*l-3:
                        lo=(t-1)//2-l
                        assert 2*lo>M2 and t-lo<x and lo+l<t-lo-l
                        counts['pair']+=1
                    else:
                        n,e=divmod(t,3)
                        assert 2*t>=3*K2+12*l+12
                        assert 2*(n-2*l-1)>K2 and n+2*l+1+e<x
                        counts['triple']+=1
                    if s in {0,b,x-2*l-3,x-2*l-2}:
                        if t<=2*x-2*l-3:
                            blocks=[(j,t-j) for j in range((t-1)//2-l,(t-1)//2+1)]
                        else:
                            blocks=[(n-l-1-i,n-l+2*i,n+2*l+1-i+e) for i in range(l+1)]
                        seen=set()
                        for block in blocks:
                            assert sum(block)==t
                            for p in block:
                                assert M2<2*p<2*x and p not in seen
                                seen.add(p)
                        counts['explicit_families']+=1
    print('price cases',sorted(counts.items()))


@lru_cache(None)
def coinsets(limit,top):
    if not limit:return ((),)
    return tuple((j,)+ys for j in range(1,min(limit,top)+1)
                 for ys in coinsets(limit-j,j-1))


def trees():
    # Enumerate all witnesses and ALL minimum-cost subsets, not just singletons.
    # Prefix costs are < b here by construction since x > b.
    counts=Counter()
    def visit(x,N,holes,current,t,steps,charged):
        F=1+len(holes)+sum(h>x for h in holes)
        b=N-x
        assert 2*(t-x)>=3*steps-F
        assert len(charged)==len(set(charged))
        assert all(z>x and z in holes for z in charged)
        for w in range(t+1,N+1):
            if w not in current:continue
            C=current-{t,w}
            choices=[]
            for d in range(1,w-t):
                u=w-d
                if u not in C: continue
                choices=[ys for ys in coinsets(d,d) if u not in ys and all(z in C for z in ys)]
                if choices:break
            if not choices:
                d=w-t
                counts['stops']+=1
            assert 2*d<=min(3*steps+3*F,2*b-3*steps+F,b+2*F)
            for ys in choices:
                counts['ascents']+=1
                new=()
                if len(ys)>1:
                    new=tuple(u+p for p in ys)
                    counts['multiple']+=1
                    counts['members']+=len(new)
                visit(x,N,holes,C-set(ys),u,steps+1,charged+new)
    for b in range(1,12):
        for h in range(5):
            x=b+6*(h+1)
            N=x+b
            relevant=list(range(1,b))+list(range(x+1,N+1))
            allcoins=frozenset(range(1,N+1))
            for removed in combinations(relevant,h):
                holes=frozenset(removed)
                counts['roots']+=1
                visit(x,N,holes,allcoins-holes,x,0,())
    assert counts['multiple']>0
    print('arbitrary-witness trees',sorted(counts.items()))


@lru_cache(None)
def value(mask,d):
    # Literal single-pick minimax with same-player continuation.
    if not mask:return -int(d>0)
    choices=mask
    best=-1
    while choices:
        bit=choices & -choices
        j=bit.bit_length()
        child=mask^bit
        v=value(child,d-j) if j<d else -value(child,j-d)
        if v==1:return 1
        best=max(best,v)
        choices-=bit
    return best


def games():
    counts=Counter()
    for N in range(1,18):
        full=(1<<N)-1
        for mask in range(full+1):
            h=N-mask.bit_count()
            if 4*N<24*(h+1):continue
            for x in range(1,N+1):
                available=bool(mask & (1<<(x-1)))
                if 7*x<3*N+(24*(h+1) if available else 31*h+48):continue
                v=value(mask,x)
                assert v>=0
                counts[h,'draw' if v==0 else 'win']+=1
    print('all covered states through N=17',sorted(counts.items()))
    print('single-pick states',value.cache_info().currsize)
    # The missing-deficit result starts at N=20 (h=1).
    # Exercise the prefix transfer even when larger games are not solved.
    tests=0
    for N in range(1,51):
        for h in range(1,5):
            for x in range(1,N+1):
                if 7*x<3*N+31*h+48:continue
                assert x>2*h
                candidates=list(range(1,h+1))+list(range(x-h,x))
                for k in range(h):
                    for extra in combinations(candidates,k):
                        p=next(j for j in range(1,h+1) if j not in extra and x-j not in extra)
                        assert p<x and 7*(x-p)>=3*N+24*(h+2)
                        tests+=1
    print('missing-deficit prefix patterns through N=50',tests)


if __name__=='__main__':
    prices()
    trees()
    games()
