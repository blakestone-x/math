"""Exact diagnostics for commuting mixed unit-power lifting.
Matrix rings over Z/4: computes target centralizers and semisimple
quotients using exact Jacobson radical tests on their mod-p images.
Scalar mixed-characteristic test directly in Z/12."""
from itertools import product
from functools import lru_cache
from math import gcd

I=(1,0,0,1); O=(0,0,0,0)
def add(a,b,q):return tuple((x+y)%q for x,y in zip(a,b))
def neg(a,q):return tuple(-x%q for x in a)
def mul(a,b,q):
    return ((a[0]*b[0]+a[1]*b[2])%q,(a[0]*b[1]+a[1]*b[3])%q,
            (a[2]*b[0]+a[3]*b[2])%q,(a[2]*b[1]+a[3]*b[3])%q)
def det(a,q):return (a[0]*a[3]-a[1]*a[2])%q
def power(a,k,q):
    r=I
    while k:
        if k&1:r=mul(r,a,q)
        a=mul(a,a,q);k//=2
    return r
def centralizer(a,matrices,q):
    return tuple(x for x in matrices if mul(x,a,q)==mul(a,x,q))
@lru_cache(None)
def quotient(p,S):
    # S is the mod-p image of the target centralizer, an actual unital subalgebra.
    # x in Jacobson radical iff 1-yx is a unit for every y in S.
    units={x for x in S if det(x,p)}
    J=tuple(x for x in S if all(add(I,neg(mul(y,x,p),p),p) in units for y in S))
    # Canonical additive cosets of J.
    rep={x:min(add(x,j,p) for j in J) for x in S}
    Q=tuple(sorted(set(rep.values())))
    one=rep[I]
    QA={(x,y):rep[add(x,y,p)] for x,y in product(Q,repeat=2)}
    QM={(x,y):rep[mul(x,y,p)] for x,y in product(Q,repeat=2)}
    qu=tuple(x for x in Q if any(QM[x,y]==QM[y,x]==one for y in Q))
    def powq(x,k):
        r=one
        for _ in range(k):r=QM[r,x]
        return r
    return rep,Q,QA,QM,qu,powq
def residue_ok(p,S,a,exps):
    rep,Q,QA,QM,units,powq=quotient(p,S)
    target=rep[tuple(x%p for x in a)]
    for roots in product(units,repeat=len(exps)):
        if any(QM[x,y]!=QM[y,x] for i,x in enumerate(roots) for y in roots[i+1:]):continue
        v=rep[O]
        for x,k in zip(roots,exps):v=QA[v,powq(x,k)]
        if v==target:return True
    return False
def actual(q,C,exps,mutual):
    units=tuple(x for x in C if gcd(det(x,q),q)==1)
    # Enumerate only tuples in the centralizer, with or without mutual commutation.
    values=[[power(x,k,q) for x in units] for k in exps]
    cm=[[mul(x,y,q)==mul(y,x,q) for y in units] for x in units]
    targetset=set()
    for idxs in product(range(len(units)),repeat=len(exps)):
        if mutual and any(not cm[i][j] for r,i in enumerate(idxs) for j in idxs[r+1:]):continue
        v=O
        for j,i in enumerate(idxs):v=add(v,values[j][i],q)
        targetset.add(v)
    return targetset

def check_matrix(q,p,expsets):
    mats=list(product(range(q),repeat=4))
    # Conjugation makes all predicates invariant; test one concrete representative
    # of every conjugacy orbit, not one per potentially nonclassifying invariant.
    GL=[x for x in mats if gcd(det(x,q),q)==1]
    def inv(x):
        d=pow(det(x,q),-1,q)
        return (d*x[3]%q,-d*x[1]%q,-d*x[2]%q,d*x[0]%q)
    seen=set();reps=[];orbit_total=0
    for a in mats:
        if a in seen:continue
        orbit={mul(mul(g,a,q),inv(g),q) for g in GL}
        assert not seen.intersection(orbit)
        seen|=orbit;reps.append(a);orbit_total+=len(orbit)
    assert len(seen)==len(mats)==orbit_total
    # Cache actual value sets by literal centralizer, not by quotient type.
    values={};checks=individual=0
    types=set()
    for a in reps:
        C=centralizer(a,mats,q);S=tuple(sorted(set(tuple(x%p for x in y) for y in C)))
        types.add((len(S),len(quotient(p,S)[1])))
        for ks in expsets:
            assert any(k%p for k in ks)
            key=(C,ks,True)
            if key not in values:values[key]=actual(q,C,ks,True)
            got=(a in values[key])
            expected=residue_ok(p,S,a,ks)
            assert got==expected,(q,a,ks,got,expected)
            checks+=1
            if len(ks)==2:
                key=(C,ks,False)
                if key not in values:values[key]=actual(q,C,ks,False)
                assert (a in values[key])==got,(q,a,ks)
                individual+=1
    print(f"modulus {q} n=2: all {len(mats)} targets in {len(reps)} exact similarity orbits; {checks} orbit/exponent checks, {individual} individual-centralizer checks; image/quotient sizes {sorted(types)}",flush=True)
    return checks,individual

def main():
    # Exhaust all admissible ordered pairs from a small mixed exponent list.
    a,b=check_matrix(4,2,[ks for ks in product((1,2,3,4,5,6),repeat=2) if any(k%2 for k in ks)]+[(1,2,4),(2,3,4),(2,2,5)])
    # Mixed-characteristic scalar check in Z/12.
    checks12=0
    for ks in product((1,2,3,4,5,6),repeat=2):
        if not all(any(k%p for k in ks) for p in (2,3)):continue
        U=[x for x in range(12) if gcd(x,12)==1]
        got={sum(pow(x,k,12) for x,k in zip(xs,ks))%12 for xs in product(U,repeat=2)}
        for t in range(12):
            expected=all(any(sum(pow(x,k,p) for x,k in zip(xs,ks))%p==t%p for xs in product(range(1,p),repeat=2)) for p in (2,3))
            assert (t in got)==expected
            checks12+=1
    assert 0 not in {(x*x+y*y)%4 for x,y in product((1,3),repeat=2)}
    # Pair replacement does not extend to arbitrarily many roots:
    # all three F2 involutions sum to 0, yet no commuting cube triple.
    GL2=tuple(x for x in product(range(2),repeat=4) if det(x,2))
    roots=((1,1,0,1),(1,0,1,1),(0,1,1,0))
    total=O
    for x in roots:
        assert power(x,3,2)==x;total=add(total,x,2)
    assert total==O and O not in actual(2,GL2,(3,3,3),True)
    print(f"PASS {a} matrix orbit/exponent checks, {b} individual-centralizer checks; {checks12} mixed-characteristic scalar checks; two strict scope examples",flush=True)
if __name__=='__main__':main()
