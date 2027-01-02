#!/usr/bin/env python3
"""Exact arithmetic diagnostics for split-refinable cyclic chain products.

Tests explicit cyclic matrix-entry exponents, tensor-simple Koszul exactness
on finite multidegrees, refined field transfer factors, and rank weights.
No assertion of existence of arbitrary CSA numerical models is made.
"""
from itertools import combinations, product
from math import lcm
from random import Random

shift_entries=shift_products=0
for e in range(1,17):
    seen=set()
    for j in range(e):
        for k in range(e):
            # shift length j sends k to k+j mod e; wraps contribute t.
            target=(k+j)%e
            val=(k+j)//e
            assert val in (0,1)
            assert val==int(target<k)
            seen.add((target,k))
            shift_entries+=1
    assert len(seen)==e*e
    for r,s,k in product(range(e),repeat=3):
        middle=(k+s)%e
        target=(middle+r)%e
        value=(k+s)//e+(middle+r)//e
        assert target==(k+r+s)%e and value==(k+r+s)//e
        assert value==((r+s)//e+(k+(r+s)%e)//e)
        shift_products+=1

def rank_mod_p(matrix,p):
    if not matrix:
        return 0
    a=[row[:] for row in matrix]
    n=len(a); m=len(a[0]); r=0
    for j in range(m):
        k=next((k for k in range(r,n) if a[k][j]%p),None)
        if k is None:
            continue
        a[r],a[k]=a[k],a[r]
        z=pow(a[r][j]%p,-1,p)
        a[r]=[(z*v)%p for v in a[r]]
        for k in range(n):
            if k==r:
                continue
            z=a[k][j]%p
            if z: a[k]=[(x-z*y)%p for x,y in zip(a[k],a[r])]
        r+=1
        if r==n:
            break
    return r

# Multidegree-slice check for the independent-coordinate Koszul resolution.
koszul_slices=koszul_groups=0
for m in range(1,6):
    for beta in product(range(2),repeat=m):
        active=tuple(j for j,b in enumerate(beta) if b)
        bases={r:list(combinations(active,r)) for r in range(m+1)}
        for p in (2,3,5):
            ranks={0:0,m+1:0}
            for r in range(1,m+1):
                rows=bases[r-1]; cols=bases[r]
                lookup={s:i for i,s in enumerate(rows)}
                mat=[[0]*len(cols) for _ in rows]
                for j,s in enumerate(cols):
                    for k in range(r):
                        t=s[:k]+s[k+1:]
                        mat[lookup[t]][j]=(-1)**k
                ranks[r]=rank_mod_p(mat,p)
            for r in range(m+1):
                hom=len(bases[r])-ranks[r]-ranks[r+1]
                assert hom==int(r==0 and not active)
                koszul_groups+=1
            koszul_slices+=1

rng=Random(20270102)
transfer_checks=rank_checks=0
for _ in range(500):
    s,c,b,r,k=[rng.randint(1,9) for _ in range(5)]
    d=rng.randint(-4,4)
    n=s*c*b*k # constant splitting extension degree
    # Split row dimension r*b over L; arithmetic simple r*b^2 over Z.
    restrict=(n//(s*c)*r*b)//(r*b*b)
    assert restrict==k
    assert s*c*(b*d)*restrict==n*d
    transfer_checks+=1
    beta=lcm(*[c*b,s*k,r])
    weights=[c*b,s*k,r,1]
    counts=[beta//w for w in weights]
    assert all(w*d==beta for w,d in zip(weights,counts))
    rank_checks+=1

# Independent quadratic and cubic finite field residues:
# both active -> field degree6, partially active -> degree2 or3,
# both inactive -> split matrix center degree1.
weights=(6,2,3,1)
beta=lcm(*weights)
assert beta==6 and tuple(beta//w for w in weights)==(1,3,2,6)
print(f"PASS: {shift_entries} cyclic shift matrix entries, {shift_products} shift products; "
      f"{koszul_slices} Koszul slices, {koszul_groups} homology dimensions; "
      f"{transfer_checks} refined transfer factors, {rank_checks} rank-weight systems; exact (1,3,2,6) example.")
