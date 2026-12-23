"""Exact independent replay of the cited ProbXiv q=4 counterexample; prior result, not claimed new."""
import itertools as I
P=list(I.permutations(range(4)))
A=[p for p in P if sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))%2==0]
cs=list(I.product(range(4),repeat=3))
def count(p,q,r):
 return sum((4-len({a,c,e}))*(4-len({a,p[c],q[e]}))*(4-len({e,r[c]})) for a,c,e in cs)
for group in [P,A]:
 v=min(count(*g) for g in I.product(group,repeat=3))
 print(len(group),v)
 assert v==({24:384,12:388}[len(group)])
