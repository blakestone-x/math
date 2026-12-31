#!/usr/bin/env python3
"""Exact finite checks of local witness and conditional matching mechanisms."""
from itertools import combinations,permutations
from collections import Counter
from fractions import Fraction

matrices=bad_roots=witnesses=events=placements=0
for n in range(1,5):
    labels=tuple(range(n))
    arcs=tuple((i,j) for i in labels for j in labels if i!=j)
    perms=tuple(permutations(labels))
    for mask in range(1<<len(arcs)):
        A=[[int(i==j) for j in labels] for i in labels]
        for t,(i,j) in enumerate(arcs):
            A[i][j]=mask>>t&1
        matrices+=1
        out=[{j for j in labels if A[i][j]} for i in labels]
        inc=[{j for j in labels if A[j][i]} for i in labels]
        weak=[out[i]|inc[i] for i in labels]
        matching=[M for M in perms if all(A[i][M[i]] for i in labels)]
        assert labels in matching
        candidates=[]
        for i,j in permutations(labels,2):
            if A[i][j] and not A[j][i]:
                candidates.append((i,frozenset((i,j)),(Fraction(1),)))
        for x,y,z in permutations(labels,3):
            if A[x][y] and A[y][x] and A[y][z] and A[z][y] and not(A[x][z] or A[z][x]):
                candidates.append((x,frozenset((x,y,z)),(Fraction(1,3),Fraction(2,3))))
        for i in labels:
            comp={i}
            while True:
                new=set().union(*(weak[j] for j in comp))
                if new==comp:break
                comp=new
            if all(out[j]==comp for j in comp):continue
            bad_roots+=1
            radius=set().union(*(weak[j] for j in weak[i]))
            valid=[]
            for s,W,wanted in candidates:
                if W<=radius and i in set().union(*(out[j] for j in out[s])):
                    valid.append((s,W,wanted))
            assert valid,(A,i)
            # exact existence independent of the constructive case split
            witnesses+=len(valid)
            s,W,wanted=valid[0]
            external=set().union(*(out[j] for j in W))-W
            event_count=0
            for order in perms:
                pos=order.index(s)
                prefix=set(order[:pos])
                if not(external<=prefix and not(prefix&W)):continue
                event_count+=1
                # Condition only on observed earlier matches M(j)=j, not on
                # the witness or the unobserved part of the identity M.
                complete=[M for M in matching if all(M[j]==j for j in prefix)]
                avail=out[s]-prefix
                assert len(avail)==2
                counts=Counter(M[s] for M in complete)
                assert set(counts)<=avail
                got=tuple(sorted(Fraction(c,len(complete)) for c in counts.values()))
                assert got==wanted,(A,s,W,order,got,wanted)
                events+=1
                placements+=len(complete)
            from math import factorial
            expected=Fraction(factorial(len(external))*factorial(len(W)-1),
                              factorial(len(external)+len(W)))
            assert Fraction(event_count,len(perms))==expected
print(f"PASS diagonal_one_matrices={matrices} bad_roots={bad_roots} witness_options={witnesses} conditioned_orders={events} completion_counts={placements}")
