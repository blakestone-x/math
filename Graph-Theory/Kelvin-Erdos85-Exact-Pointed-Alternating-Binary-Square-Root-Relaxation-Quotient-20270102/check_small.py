"""Exhaustive independent finite diagnostic of pointed F2 root criterion.

This checks all alternating even-row-parity matrices of orders 2,4,6.
It does not prove the unbounded theorem or any regular graph feasibility.
Bit j of a row is its entry in column j.
"""
from itertools import combinations

def identity(n):
    return tuple(1 << i for i in range(n))

def mul(a,b):
    out=[]
    for row in a:
        v=0
        for j,bj in enumerate(b):
            if row>>j & 1: v ^= bj
        out.append(v)
    return tuple(out)

def rank(a):
    piv={}
    for x in a:
        while x:
            j=x.bit_length()-1
            if j in piv: x ^= piv[j]
            else:
                piv[j]=x
                break
    return len(piv)

def pmod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def irreducibles(n):
    for d in range(1,n+1):
        for low in range(1<<d):
            p=(1<<d)|low
            if all(pmod(p,(1<<k)|r) for k in range(1,d//2+1) for r in range(1<<k)):
                yield p,d

def p_eval(a,p):
    n=len(a); out=(0,)*n; z=identity(n)
    for j in range(p.bit_length()):
        if p>>j & 1: out=tuple(x^y for x,y in zip(out,z))
        z=mul(z,a)
    return out

def half_lists(a):
    n=len(a); result={}
    for p,d in irreducibles(n):
        z=p_eval(a,p); w=identity(n); ranks=[n]
        for _ in range(n+1):
            w=mul(w,z); ranks.append(rank(w))
            if ranks[-1]==ranks[-2]: break
        counts=[]
        for j in range(1,len(ranks)-1):
            m=ranks[j-1]-2*ranks[j]+ranks[j+1]
            if m%(2*d):
                return None
            counts.extend([j]*(m//(2*d)))
        if counts: result[p]=counts
    return result

def pairable(parts):
    a=list(parts)
    while a:
        top=a.pop()
        if top==1: return True
        if a and a[-1] in (top,top-1): a.pop()
        else:return False
    return True

def is_feasible(d):
    n=len(d); lists=half_lists(d)
    if lists is None or any(not pairable(p) for p in lists.values()):
        return False
    # height of c=1 in im D^j; symmetry permits row-space test.
    c=(1<<n)-1; z=identity(n); h=0
    for j in range(1,n+1):
        z=mul(z,d)
        if rank(z+(c,))!=rank(z): break
        h=j
    else:
        raise AssertionError("c in stable image despite D killing c")
    # pointed condition via shortening one zero-primary half block.
    k=h+1; u=list(lists.get(2,()))
    if k not in u: return False
    u.remove(k)
    if k>1: u.append(k-1)
    return pairable(sorted(u))

def all_even(n):
    edges=list(combinations(range(n-1),2))
    for bits in range(1<<len(edges)):
        a=[0]*n
        for k,(i,j) in enumerate(edges):
            if bits>>k&1:a[i]^=1<<j; a[j]^=1<<i
        for i in range(n-1):
            if a[i].bit_count()%2:a[i]^=1<<(n-1);a[-1]^=1<<i
        assert all(r.bit_count()%2==0 for r in a)
        yield tuple(a)

for n in (2,4,6):
    universe=list(all_even(n))
    actual={mul(a,a) for a in universe}
    predicted={d for d in universe if is_feasible(d)}
    assert actual==predicted, (n,len(actual-predicted),len(predicted-actual))
    print(f"n={n} matrices={len(universe)} feasible={len(actual)} exact iff PASS")
