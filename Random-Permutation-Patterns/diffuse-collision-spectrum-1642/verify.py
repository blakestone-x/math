"""Exact finite diagnostics for rank support intensities and rare losses.
Python 3.10+, standard library, no random numbers. Run with assertions on.
"""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations,permutations,product
from math import comb,factorial as fac

stats=Counter()


@lru_cache(None)
def masks(n):
    return tuple(tuple(i for i in range(n) if z>>i&1) for z in range(1<<n))


def host(orders,n):
    """First order is identity. Read all comparison bits in all later orders."""
    groups=defaultdict(list)
    for z,inds in enumerate(masks(n)):
        groups[len(inds),tuple(tuple(o[i]<o[j] for i,j in combinations(inds,2))
                               for o in orders)].append(z)
    return groups


def supports(orders,n):
    out=[]
    for i,j in combinations(range(n),2):
        mark=0
        repeated=False
        for row in (tuple(range(n)),)+orders:
            lo,hi=sorted((row[i],row[j]))
            bits=sum(1<<a for a,x in enumerate(row) if lo<x<hi)
            repeated |= (bits&mark)!=0
            mark |= bits
        mark|=1<<i|1<<j
        stats["pairs with repeated interveners"]+=repeated
        out.append((1<<i,1<<j,mark))
    return out


def census(n,d,repeat=False):
    count=0
    size=Counter()
    moves=Counter()
    P=list(permutations(range(n)))
    sites=masks(n)
    for rows in product(P,repeat=d-1):
        count+=1
        # Repetition is a singular realization in d+1 coordinates by
        # duplicating coordinate two. All support sets should be unchanged.
        if repeat:
            old=supports(rows,n)
            rows=rows+(rows[0],)
            assert old==supports(rows,n)
        E=supports(rows,n)
        for _,_,s in E:size[s.bit_count()]+=1
        classes=host(rows,n)
        direct=Counter()
        types=Counter()
        err=Counter()
        for (k,_),group in classes.items():
            M=len(group)
            types[k]+=1
            total=0
            for X in group:
                toggles={X^i^j for i,j,s in E if (X&s) in (i,j)}
                by_order={Y for Y in group if
                          sum(u!=v for u,v in zip(sites[X],sites[Y]))==1}
                assert toggles==by_order
                J=len(toggles)
                direct[k]+=J
                total+=abs(2*(M-1)-M*J)
                stats["masks"]+=1
            err[k]+=Q(total,M)
        for k in range(n+1):
            moves[k]+=direct[k]
            predicted=sum(2*comb(n-s.bit_count(),k-1) for i,j,s in E) if k else 0
            assert predicted==direct[k]
            assert abs(2*(comb(n,k)-types[k])-direct[k])<=err[k]
            stats["conditional residual tests"]+=1
    assert count==fac(n)**(d-1)
    # For a fixed unordered pair the event that j other specified labels
    # lie outside the union amounts to adjacency separately in every order.
    # Among j+2 labels this has probability (2/(j+2))^d.
    for j in range(n-1):
        lhs=sum(number*comb(n-s,j) for s,number in size.items())
        assert Q(lhs,count*comb(n,2))==comb(n-2,j)*Q(2,j+2)**d
        stats["spectrum binomial moments"]+=1
    for k in range(1,n+1):
        assert Q(moves[k],count*comb(n,k))==k*(n-k)*Q(2,k+1)**d
        stats["fixed-size move identities"]+=1
    for p in (Q(1,3),Q(1,2),Q(4,5)):
        q=1-p
        sum1=sum(v*p**k*q**(n-k) for k,v in moves.items())
        sum2=sum(2*v*p*q**(s-1) for s,v in size.items())
        assert sum1==sum2
        stats["Bernoulli move identities"]+=1
    print("n",n,"independent orders",d,"duplicated axis",repeat,
          "hosts",count,"spectrum",*(Q(size[j],count) for j in range(2,n+1)))


def diagonal(n):
    """Plant g perfectly aligned first points ahead of a 3-order host.
    Check directly that failure of the binomial multiplicity requires one
    of the three exceptions in the counterexample proof.
    """
    errors=total=0
    for g in range(n+1):
        m=n-g
        core_rows=list(permutations(range(g,n)))
        for y,z in product(core_rows,repeat=2):
            core=(tuple(i-g for i in y),tuple(i-g for i in z))
            core_M={x:len(u) for u in host(core,m).values() for x in u}
            combined=(tuple(range(g))+y,tuple(range(g))+z)
            for group in host(combined,n).values():
                for x in group:
                    j=(x & ((1<<g)-1)).bit_count()
                    exp=comb(g,j)
                    assert len(group)>=exp
                    ext=x>>g
                    selected=masks(m)[ext]
                    total+=1
                    if len(group)==exp:
                        continue
                    errors+=1
                    if not selected or core_M[ext]>1:
                        continue
                    lo=selected[0]
                    first=all(row[lo]==min(row[a] for a in selected) for row in core)
                    earlier=any(all(row[v]<min(row[a] for a in selected) for row in core)
                                for v in range(lo))
                    assert first or earlier
    print("diagonal n",n,"host masks",total,"exceptional",errors)
    assert 0<errors<total
    stats["diagonal host masks"]+=total


def constants():
    # Exact first-order coefficient of the expected single count for
    # independent coordinates and fixed size equals its limiting value
    # times (k/(k+1))^d after scaling by n^(d-2).
    for n in (40,100,1000):
        for d in range(3,9):
            for k in (n//4,n//2,3*n//4):
                p=Q(k,n); q=1-p
                scaled=n**(d-2)*k*(n-k)*Q(2,k+1)**d
                leading=2**d*q*p**(1-d)
                assert scaled==leading*Q(k,k+1)**d
                assert 0<=1-scaled/leading<=Q(d,k+1)
                if d==3 and 2*k==n:
                    assert leading/2==8
                    assert 2**(d-1)*p*p*q*q/(1-q*q)**d==Q(16,27)
                stats["scaled single-count comparisons"]+=1


if __name__=="__main__":
    assert __debug__
    constants()
    for n in range(2,7):census(n,2,True)
    for n in range(2,6):census(n,3)
    census(4,4)
    diagonal(5)
    for name,value in sorted(stats.items()):
        print(name,value)
