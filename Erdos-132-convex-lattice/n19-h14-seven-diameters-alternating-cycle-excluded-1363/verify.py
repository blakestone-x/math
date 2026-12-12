"""Exact hull incidence test; independent of the earlier 1,471 masks and rank solver."""
from itertools import combinations
from math import comb
H=range(14)
def pair(i,j):
 assert i!=j
 return tuple(sorted((i%14,j%14)))
walk=[(6*i)%14 for i in range(7)]
G={pair(walk[i],walk[(i+1)%7]) for i in range(7)}
def ok(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f);diags={(a,c),(b,d)}
 return e in diags or diags<=G
Q={e for e in combinations(H,2) if e not in G and all(ok(e,f) for f in G)}
T={pair(walk[i],walk[(i+3)%7]) for i in range(7)}
O={pair(i,(i+7)%14) for i in range(0,14,2)}
assert len(G)==len(O)==len(T)==7 and O.isdisjoint(T) and Q==O|T
for i,B in enumerate(walk):
 A,C=walk[i-1],walk[(i+1)%7];op=(B+7)%14
 assert {(op-1)%14,(op+1)%14}=={A,C}
 # The lone vertex between consecutive even endpoints is opposite the pivot.
print('diameter cycle:',*walk)
print('diagonal-eligible hull pairs:',*sorted(Q))
print('three-step pairs excluded:',*sorted(T))
print('remaining hull pairs:',*sorted(O))
print('upper bound on second-distance pairs:',len(O)+2*(len(range(19))-len(H)))
print('all raw subsets of size at least ten:',sum(comb(len(Q),s) for s in range(10,len(Q)+1)))
