#!/usr/bin/env python3
"""Finite exact diagnostic for trace-center profiles; not a proof."""
from itertools import combinations, combinations_with_replacement
from math import comb
from collections import Counter

def rows_for(n, ds):
    if not ds:
        if n == 0:
            yield ()
        return
    for a in range(n // ds[0] + 1):
        for rest in rows_for(n-a*ds[0], ds[1:]):
            yield (a,)+rest

def connected(rows):
    supports = [{i for i, a in enumerate(row) if a} for row in rows]
    seen = supports[0].copy()
    pending = supports[1:]
    while pending:
        next_pending = [s for s in pending if not s & seen]
        if len(next_pending) == len(pending):
            return False
        for s in pending:
            if s & seen:
                seen |= s
        pending = next_pending
    return len(seen) == len(rows[0])

def polynomial(n,r,p):
    # Independent multiplication of X and (X-1), ascending coefficient order.
    a=[1]
    for sign in [0]*(n-r)+[-1]*r:
        b=[0]*(len(a)+1)
        for i,c in enumerate(a):
            b[i]+=sign*c
            b[i+1]+=c
        a=b if p==0 else [c%p for c in b]
    expected=[0]*(n-r)+[(-1)**(r-k)*comb(r,k) for k in range(r+1)]
    if p:
        expected=[c%p for c in expected]
    assert a==expected
    return tuple(a)

def run():
    count=Counter()
    feasible_triples=set()
    for n in range(1,6):
        for t in range(1,6):
            for ds in combinations_with_replacement(range(1,n+1),t):
                rs=list(rows_for(n,ds))
                count["dimension_lists"]+=1
                count["rows"]+=len(rs)
                for b in range(1,4):
                    for selected in combinations(rs,b):
                        count["candidate_row_sets"]+=1
                        if not connected(selected):
                            continue
                        count["connected_profiles"]+=1
                        feasible_triples.add((n,b,t))
                        c=[sum(row[i]>0 for row in selected) for i in range(t)]
                        edge_total=sum(c)
                        weighted_overlap=sum((r-1)*d for r,d in zip(c,ds))
                        repetition=sum((a-1)*d for row in selected for a,d in zip(row,ds) if a)
                        total=sum(ds)
                        sq=sum(d*d for d in ds)
                        deficit=b*n-total
                        assert deficit==weighted_overlap+repetition
                        assert weighted_overlap >= (b-1)*min(ds)
                        assert edge_total >= t+b-1
                        assert deficit >= b-1
                        eq=(repetition==0 and edge_total==t+b-1 and all(d==1 for r,d in zip(c,ds) if r>1))
                        assert (deficit==b-1)==eq
                        eq_weighted=(repetition==0 and edge_total==t+b-1 and all(d==min(ds) for r,d in zip(c,ds) if r>1))
                        assert (deficit==(b-1)*min(ds))==eq_weighted
                        count["unweighted_equality"]+=eq
                        count["weighted_equality"]+=eq_weighted
                        if b>1:
                            assert max(ds)<n
                            assert sq<=1+b*(n-1)**2
                            count["multi_branch_profiles"]+=1
                            count["square_equality"]+=sq==1+b*(n-1)**2
                        else:
                            assert sq<=n*n
    for n in range(1,6):
        for b in range(1,4):
            for t in range(1,6):
                feasible=(b==1 and t==1) if n==1 else (t<=1+b*(n-1) and b<=comb(n+t-1,t-1))
                assert ((n,b,t) in feasible_triples)==feasible
                count["enumerated_triple_checks"]+=1
    # Independent constructive checks beyond exhaustive row-set cutoff.
    for n in range(2,9):
        for t in range(1,9):
            all_rows=list(rows_for(n,(1,)*t))
            for b in range(1,21):
                feasible=t<=1+b*(n-1) and b<=comb(n+t-1,t-1)
                if not feasible:
                    continue
                if t==1:
                    rows=[(n,)]
                else:
                    rows=[]
                    for start in range(1,t,n-1):
                        js=range(start,min(t,start+n-1))
                        rows.append(tuple(n-len(js) if i==0 else int(i in js) for i in range(t)))
                assert len(rows)<=b
                rowset=set(rows)
                for row in all_rows:
                    if len(rows)==b:
                        break
                    if row not in rowset:
                        rows.append(row)
                        rowset.add(row)
                assert len(rows)==len(rowset)==b and connected(rows)
                assert all(sum(row)==n for row in rows)
                count["constructive_triple_checks"]+=1
    # Test every possible exponent r separately in every chosen characteristic.
    for n in range(1,33):
        for p in (0,2,3,5,7):
            polys=[polynomial(n,r,p) for r in range(n+1)]
            assert len(set(polys))==n+1
            count["polynomial_vectors"]+=n+1
            count["characteristic_pair_separations"]+=comb(n+1,2)
    # Explicit extremizers independent of enumeration's t,b cutoff.
    for n in range(2,11):
        for b in range(1,11):
            for d in range(1,n//2+1):
                ds=(d,)+(n-d,)*b
                rows=tuple(tuple(int(i==0 or i==j+1) for i in range(b+1)) for j in range(b))
                assert connected(rows) and len(set(rows))==b
                assert all(sum(a*w for a,w in zip(row,ds))==n for row in rows)
                assert sum(ds)==b*n-(b-1)*d
                if d==1:
                    assert sum(w*w for w in ds)==1+b*(n-1)**2
                count["explicit_sharp_profiles"]+=1
    for k,v in sorted(count.items()):
        print(f"{k}={v}")
    print("PASS: n<=5, 1<=t<=5, 1<=b<=3, sorted dimensions; polynomial n<=32; explicit sharp n<=10,b<=10")
if __name__=="__main__":
    run()

