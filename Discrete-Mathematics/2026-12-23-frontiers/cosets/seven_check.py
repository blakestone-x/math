"""Finite proof checks for Sun's conjecture through seven. Pure integer Python 3.10+."""
from itertools import combinations as comb, combinations_with_replacement as multi
from itertools import groupby, permutations, product
from functools import cache
from math import gcd, lcm

if not __debug__:
    raise RuntimeError("Run without -O")


def profile_list(D):
    # gcds of proper subfamilies are already subject to Sun's inequality.
    possible = sorted(set(lcm(*v) for n in range(1,D) for v in comb(range(2,D+1),n)))
    for p in multi(possible,D+1):
        if sum(x % D == 0 for x in p) < 3:
            continue
        if not all(1 < gcd(x,y) <= D for x,y in comb(p,2)):
            continue
        if p != normalize(p):
            continue
        if all(max(gcd(x,y) for x,y in comb(s,2)) >= k
               for k in range(3,D+1) for s in comb(p,k)):
            yield p


def normalize(p):
    return tuple(lcm(*(gcd(x,y) for j,y in enumerate(p) if i != j))
                 for i,x in enumerate(p))


def owner_cases(p, D):
    # Every private prime <D has one owner, at a position of maximal p-valuation.
    def valuation(x,q):
        return 0 if x%q else 1+valuation(x//q,q)
    primes = [q for q in (2,3,5) if q<D]
    choices=[]
    for q in primes:
        top=max(valuation(x,q) for x in p)
        choices.append([i for i,x in enumerate(p) if valuation(x,q)==top])
    out=set()
    for owners in product(*choices):
        n=list(p)
        for q,i in zip(primes,owners):
            n[i]*={2:16,3:9,5:25}[q]
        out.add(tuple(sorted(n)))
    return sorted(out)


@cache
def cyclic(p):
    """The only non-elementary input: Margolis and Schnabel, Theorem B, up to four."""
    def search(r):
        i=len(r)
        if i==len(p):
            return True
        for x in range(p[i]):
            if all((x-y)%gcd(p[i],p[j]) for j,y in enumerate(r)):
                if search(r+(x,)):
                    return True
        return False
    return search((0,))


@cache
def possible(p):
    if len(p) < 2:
        return True
    if len(p) <= 4:
        return cyclic(tuple(sorted(normalize(p))))
    # Only used inside a pivot, on strictly fewer than D+1 labels.
    if max(gcd(x,y) for x,y in comb(p,2)) < len(p):
        return False
    return all(possible(p[:i]+p[i+1:]) for i in range(len(p)))


@cache
def subsets(n):
    return tuple(t for k in range(n,0,-1) for t in comb(range(n),k))


@cache
def masks(m):
    return tuple(t for t in subsets(len(m)) if possible(tuple(m[i] for i in t)))


@cache
def covered(counts, rows, r):
    # Downward closure allows any maximal mask, discarding excess entries.
    if not any(counts):
        return True
    if max(counts)>r:
        return False
    mandatory=sum(1<<i for i,d in enumerate(counts) if d==r)
    for row in rows:
        if row & mandatory != mandatory:
            continue
        new=tuple(max(0,d-((row>>i)&1)) for i,d in enumerate(counts))
        if covered(new,rows,r-1):
            return True
    return False


@cache
def fit(data,r):
    for i,(x,c) in enumerate(data):
        for y,d in data[i+1:]:
            if c+d>r and gcd(x,y)==1:
                return False
    m=tuple(x for x,d in data)
    rows=[]
    for t in masks(m):
        z=sum(1<<i for i in t)
        if all(z & row != z for row in rows):
            rows.append(z)
    return covered(tuple(d for x,d in data),tuple(rows),r)


WEIGHTS=tuple(sorted(set(product((0,1),repeat=6)).union(*(
    set(permutations(z)) for z in
    [(0,0,1,1,1,2),(0,1,1,1,1,2),(0,1,1,1,1,3),(0,1,1,1,2,2),(1,1,1,1,1,2)])) - {(0,)*6}))


@cache
def weighted(data):
    # If some integer weight reaches its slice maximum on average, reject.
    # A pivot slice has weight zero and the maximum is positive.
    m=tuple(x for x,d in data)
    rows=masks(m)
    for z in WEIGHTS:
        avg=sum(d*z[i] for i,(x,d) in enumerate(data))
        if all(avg >= 6*sum(z[i] for i in t) for t in rows):
            return False
    return True


def candidates(D, p, use_weights=False, one_way=False):
    """p contains all nonpivot indices in increasing order."""
    assert len(p)==D and tuple(sorted(p))==p
    runs=[]
    reverse=[]
    for x,g in groupby(p):
        s=len(list(g))
        j=len(reverse)
        reverse.extend(range(j+s-1,j-1,-1))
        runs.append(multi(range(D//gcd(D,x),D,D//gcd(D,x)),s))
    accepted=[]
    for parts in product(*runs):
        v=sum(parts,())
        data=tuple(sorted((x*d//D,d) for x,d in zip(p,v)))
        if (weighted(data) if use_weights else fit(data,D-1)):
            accepted.append(v)
    if one_way:
        return accepted
    # Inside a block of identical indices a matching exists precisely
    # when the increasing and decreasing orders work together.
    return [a for a in accepted if any(
        all(a[i]+b[j] <= D for i,j in enumerate(reverse)) for b in accepted)]


def slots(v):
    # Nonpivot indices 6,6,6,6,18,24, i.e. four regulars, C and B.
    m=v[:4]+(3*v[4],4*v[5])
    def visit(counts, n, prev):
        if max(counts)>n:
            return
        if n==0:
            yield ()
            return
        for t in masks(m):
            if t<prev or any(not counts[i] for i in t):
                continue
            rest=tuple(x-(i in t) for i,x in enumerate(counts))
            for s in visit(rest,n-1,t):
                yield (t,)+s
    assert not fit(tuple(zip(m,v)),4)
    count=0
    for config in visit(v,5,()):
        count+=1
        special = 4 if 4 in v[:4] else 5
        for t in config:
            if len(t)==1:
                assert t[0]<4 and v[t[0]]==1
            if special not in t:
                assert 4 not in t and 5 not in t
                assert sum(60//v[i] for i in t if i<4)==60
    assert count>0
    return count


def main():
    for D in (4,5,6):
        P=list(profile_list(D))
        print("D",D,"profiles",len(P))
        for p in P:
            print(p,end=' ')
            if all(D%x==0 for x in p) and p!=(D,)*(D+1):
                print("enlarge to common gcd")
                continue
            cases=owner_cases(p,D)
            for n in cases:
                assert D in n
                v=list(n); v.remove(D)
                if D==6 and p==(6,)*7 and not any(x%(6*16*9)==0 for x in n):
                    # Distinct owners B,C of 2,3. One direction suffices.
                    A=candidates(6,tuple(v),one_way=True)
                    b=next(i for i,x in enumerate(v) if x%(6*16)==0)
                    assert A
                    for a in A:
                        if 5 in a:
                            assert a.count(5)==5
                        else:
                            assert a[b]==3
                elif D==6 and any(x%5==0 for x in p):
                    assert not candidates(6,tuple(v),use_weights=True), (p,n)
                elif D==6 and p.count(4)>=2:
                    assert not candidates(6,tuple(v),one_way=True), (p,n)
                else:
                    assert not candidates(D,tuple(v)), (p,n)
            print(len(cases),"owner cases passed")
    # Once 5 is protected, its extra power can be dropped.
    A=candidates(6,(6,6,6,6,18,24),one_way=True)
    print("Final sorted support vectors and five-slot counts")
    assert set(A)=={(1,1,3,3,2,3),(1,3,3,3,2,3),(2,2,3,3,2,3),
                    (3,3,3,3,2,3),(1,2,2,4,4,3),(2,2,2,4,4,3),
                    (1,4,4,4,4,3),(2,4,4,4,4,3),(4,4,4,4,4,3)}
    for v in A:
        print(v,slots(v))
    print("All finite checks passed.")


if __name__=='__main__':
    main()
