#!/usr/bin/env python3
from itertools import product,combinations

def rank(rows,p,k):
    a=[list(r) for r in rows];r=0
    for c in range(k):
        pivot=next((i for i in range(r,len(a)) if a[i][c]%p),None)
        if pivot is None:continue
        a[r],a[pivot]=a[pivot],a[r]
        inv=pow(a[r][c]%p,-1,p);a[r]=[(x*inv)%p for x in a[r]]
        for i in range(len(a)):
            if i!=r:
                v=a[i][c]%p
                a[i]=[(x-v*y)%p for x,y in zip(a[i],a[r])]
        r+=1
    return r

# Small exhaustive Laurent rows and arbitrary finite integer shift sets.
# The sole missing column is u=0 in the integer-linear orbit.
count=0
positions=range(-2,3)
for p in (2,3):
    for vals in product(range(p),repeat=len(positions)):
        coeff={s:a for s,a in zip(positions,vals) if a}
        for k in (1,2,3):
            for H in combinations(positions,k):
                all_u={s+h for s in coeff for h in H}
                full=[[coeff.get(u-h,0) for h in H] for u in all_u]
                omitted=[[coeff.get(u-h,0) for h in H] for u in all_u if u!=0]
                old=rank(full,p,k);new=rank(omitted,p,k)
                if not coeff:expected=0
                elif len(coeff)>1:expected=k
                else:expected=k-int(-next(iter(coeff)) in H)
                assert old==(k if coeff else 0)
                assert new==expected
                assert old-new<=1
                count+=1
print(f'missing unit-root column rank: {count} cases PASS')

# Exact root marking on unit residues and Hensel root-count check
# for a fixed list, after excluding primes with root collisions.
def prime(n):return n>=2 and all(n%d for d in range(2,int(n**.5)+1))
def f(i,x):return [x,x+1,x*x+1,x**3-2][i]
checks=0
for p in range(3,100):
    if not prime(p):continue
    marks=[[r for r in range(1,p) if f(i,r)%p==0] for i in range(4)]
    if any(set(a)&set(b) for a,b in combinations(marks,2)):continue
    # Singular roots can only occur for p=2 or 3; skip these.
    if p==3:continue
    assert not marks[0] # t has no unit roots
    for i in range(4):
        full=[r for r in range(p) if f(i,r)%p==0]
        assert len(marks[i])==len(full)-(i==0)
        lifted=[r for r in range(1,p*p) if r%p and f(i,r)%(p*p)==0]
        assert len(lifted)==len(marks[i])
        checks+=1
print(f'unit-residue marking and simple Hensel lift: {checks} checks PASS')
