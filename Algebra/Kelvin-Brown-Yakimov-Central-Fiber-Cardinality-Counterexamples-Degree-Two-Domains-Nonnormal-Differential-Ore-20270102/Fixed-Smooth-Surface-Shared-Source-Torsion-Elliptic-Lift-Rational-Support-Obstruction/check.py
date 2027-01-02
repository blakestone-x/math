#!/usr/bin/env python3
"""Exact integral certificate for the small RP^2 torsion comparison face."""
from itertools import combinations,product
from collections import Counter
import json

F=[(1,2,3),(1,2,4),(1,3,5),(1,4,6),(1,5,6),
   (2,3,6),(2,4,5),(2,5,6),(3,4,5),(3,4,6)]
vertices=list(range(1,7))
edges=list(combinations(vertices,2))
edge_counts=Counter(e for f in F for e in combinations(f,2))
assert set(edge_counts)==set(edges) and set(edge_counts.values())=={2}
for a in vertices:
    link=[tuple(v for v in f if v!=a) for f in F if a in f]
    deg=Counter(v for e in link for v in e)
    assert len(deg)==5 and set(deg.values())=={2}
    reached={next(iter(deg))}
    while True:
        n=reached | {v for e in link if any(w in reached for w in e) for v in e}
        if n==reached:break
        reached=n
    assert reached==set(deg)
assert len(vertices)-len(edges)+len(F)==1

# Lexicographic orientations and deterministic spanning tree.
E=sorted([(('A',a),('B',b)) for a in vertices for b in edges if a in b]+
         [(('B',b),('C',c)) for b in edges for c in F if set(b)<=set(c)]+
         [(('A',a),('C',c)) for a in vertices for c in F if a in c])
T=sorted((a,b,c) for a in vertices for b in edges for c in F
         if a in b and set(b)<=set(c))
parent={('A',a):('A',a) for a in vertices}
parent.update({('B',b):('B',b) for b in edges})
parent.update({('C',c):('C',c) for c in F})
def root(x):
    while parent[x]!=x:x=parent[x]
    return x
tree=[];non=[]
for u,v in E:
    a,b=root(u),root(v)
    if a==b:non.append((u,v))
    else:parent[a]=b;tree.append((u,v))
assert len(tree)==30 and len(non)==60 and len(T)==60 and len(E)==90
assert len({root(x) for x in parent})==1

def boundary(a,b,c):
    return {(('A',a),('B',b)):1,
            (('B',b),('C',c)):1,
            (('A',a),('C',c)):-1}

# Cycle lattice coordinates are exactly the non-tree edge coefficients.
M=[[boundary(*t).get(e,0) for t in T] for e in non]

def det_bareiss(A):
    a=[r[:] for r in A]; n=len(a); prev=1;sgn=1
    for j in range(n-1):
        p=next((i for i in range(j,n) if a[i][j]),None)
        if p is None:return 0
        if p!=j:a[j],a[p]=a[p],a[j];sgn=-sgn
        pivot=a[j][j]
        for i in range(j+1,n):
            for k in range(j+1,n):
                num=a[i][k]*pivot-a[i][j]*a[j][k]
                val,rem=divmod(num,prev)
                assert rem==0
                a[i][k]=val
        for i in range(j+1,n):a[i][j]=0
        prev=pivot
    return sgn*a[-1][-1]

assert det_bareiss(M)==-2
# Integral certificate M c=2e_7 with all c entries odd; det nonzero
# implies e_7 has no integral preimage. The index is exactly 2.
c=[1,-1,-1,-1,1,1,1,-1,-1,1,-1,1,1,-1,-1,1,-1,1,1,-1,1,1,-1,1,-1,-1,-1,1,-1,1,-1,-1,1,-1,1,1,1,-1,1,-1,-1,1,1,-1,1,-1,-1,1,-1,1,1,-1,-1,1,1,-1,-1,1,1,-1]
assert len(c)==60 and c[0]==1
assert [sum(x*y for x,y in zip(row,c)) for row in M]==[2*int(i==7) for i in range(60)]
assert non[7]==(('A',4),('B',(3,4)))
assert T[0]==(1,(1,2),(1,2,3))

# Full comparison linear exposure: nP=1 incident else3,
# nQ=1 incident else3, nR=2 incident else1.
exposure=Counter()
for a,b,c0 in product(vertices,edges,F):
    cost=(1 if a in b else 3)+(1 if set(b)<=set(c0) else 3)-(2 if a in c0 else 1)
    assert cost>=0 and (cost==0)==((a,b,c0) in T)
    exposure[cost]+=1
assert exposure[0]==60 and sum(exposure.values())==900
assert 1 not in (2,3,6)
print(json.dumps({'original_f_vector':[6,15,10],
'barycentric_f_vector':[31,90,60], 'full_comparison_lattice_rank':300,
'comparison_face_rank':60, 'determinant':-2, 'smith_invariants':[1]*59+[2],
'torsion_cycle_coordinate_zero_based':7,
'special_triangle':T[0], 'torsion_coefficient_at_special_triangle':c[0],
'exposure_counts':dict(sorted(exposure.items())),
'verified_active_triples':60,'verified_inactive_triples':840,
'nonincident_parameter_target':[1,[2,3,6]]},indent=2))
