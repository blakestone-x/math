"""Exact finite checks supplementary to the analytic proofs; Python 3 stdlib."""
from itertools import permutations
from fractions import Fraction
from math import comb, prod
count_graph = count_perm = count_orders = count_steps = count_mgf = count_bin = 0
for n in range(1,5):
    orders = list(permutations(range(n)))
    for bits in range(1 << (n*n)):
        A = [[(bits >> (i*n+j)) & 1 for j in range(n)] for i in range(n)]
        d = sum(A[0])
        if not d or any(sum(row)!=d for row in A) or any(sum(A[i][j] for i in range(n))!=d for j in range(n)):
            continue
        count_graph += 1
        cs = []
        for p in orders:
            if not all(A[i][p[i]] for i in range(n)):
                continue
            count_perm += 1
            seen=set(); lengths=[]
            for i in range(n):
                if i in seen: continue
                j=i; l=0
                while j not in seen:
                    seen.add(j); j=p[j]; l+=1
                lengths.append(l)
            cs.append(len(lengths))
            ranks=[[0]*(d+1) for _ in range(n)]
            for order in orders:
                count_orders+=1; used=set(); prev={}; c=0
                for i in order:
                    s=sum(A[i][j] and j not in used for j in range(n)); ranks[i][s]+=1
                    start=i
                    while start in prev: start=prev[start]
                    c+=int(p[i]==start); used.add(p[i]); prev[p[i]]=i
                    count_steps+=1
                assert c==len(lengths)
            assert all(all(row[s]*d==len(orders) for s in range(1,d+1)) for row in ranks)
            # For independent priorities, a cycle closes early iff each of its vertices is early.
            for r in (Fraction(1,3), Fraction(1,2)):
                expected=Fraction(0)
                for mask in range(1<<n):
                    weight=r**mask.bit_count()*(1-r)**(n-mask.bit_count())
                    visited=set(); closed=0
                    for i in range(n):
                        if i in visited: continue
                        j=i; cycle=[]
                        while j not in visited:
                            visited.add(j); cycle.append(j); j=p[j]
                        closed+=int(all(mask>>v&1 for v in cycle))
                    expected+=weight*closed
                assert expected==sum(r**l for l in lengths)
        for z in (2,3,5):
            assert sum(z**c for c in cs)**d <= prod(z+s-1 for s in range(1,d+1))**n
            count_mgf+=1
for d in range(1,101):
    for t in (Fraction(0),Fraction(1,3),Fraction(1,2),Fraction(2,3)):
        lhs=sum(Fraction(comb(d-1,k),k+1)*(1-t)**k*t**(d-1-k) for k in range(d))
        assert lhs==(1-t**d)/(d*(1-t)); count_bin+=1
print(f"PASS: {count_graph} regular graphs, {count_perm} supported permutations, {count_orders} reveal orders, {count_steps} reveal steps, {count_mgf} integer moment bounds, {count_bin} exact binomial identities.")
