#!/usr/bin/env python3
"""Sufficient-site and slot diagnostics accompanying the analytic 2756 proof."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import isqrt

# Exact Q(sqrt(19),sqrt(83)) arithmetic.
def field(*x):
    return tuple(map(F, x+(0,)*(4-len(x))))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,h):return tuple(F(h)*x for x in a)
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    out=[F(0)]*4
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i^j]+=x*y*(19 if i&j&1 else 1)*(83 if i&j&2 else 1)
    return tuple(out)
g=10**12
root=((F(1),F(1)),)+tuple((F(isqrt(s*g*g),g),F(isqrt(s*g*g)+1,g)) for s in (19,83,1577))
def pos(x):
    return sum(a*root[j][a<0] for j,a in enumerate(x))>0
def vs(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def square(a,b):
    x,y=vs(a,b)
    return add(mul(x,x),mul(y,y))
def cross(a,b):
    return sub(mul(a[0],b[1]),mul(a[1],b[0]))

D=F(21,20);D2=field(D*D);one=field(1);zero=field(0)
P=[(field(F(-21,40)),zero),(field(F(21,40)),zero),
   (field(F(1,2)),field(0,0,F(1,40))),
   (field(F(-1,2)),field(0,0,F(1,40))),
   (field(F(21,50)),field(0,F(21,200))),
   (field(F(-21,50)),field(0,F(21,200)))]
dist={p:square(P[p[0]],P[p[1]]) for p in combinations(range(6),2)}
assert all(pos(x) for x in dist.values())
assert {p for p,x in dist.items() if x==D2}=={(0,1),(0,2),(0,4),(1,3),(1,5)}
assert {p for p,x in dist.items() if x==one}=={(2,3)}
d2=dist[2,5]
assert {p for p,x in dist.items() if x==d2}=={(2,5),(3,4)}
lo=[dist[1,2],dist[2,4],dist[1,4],dist[4,5],d2]
assert set(dist.values())==set(lo+[one,D2])
assert all(pos(sub(b,a)) for a,b in zip(lo,lo[1:]+[one]))
assert all(pos(sub(scale(a,4),b)) for a,b in zip(lo,lo[1:]+[one]))
assert pos(sub(field((2-D)**2),d2))
p=D*D-1;delta=sub(one,d2)
assert pos(sub(delta,field(2*p/3))) and pos(sub(field(p),delta))
m2=lo[0]
assert pos(sub(m2,field(F(1,25)))) and pos(sub(field(F(1,16)),m2))
assert p<F(1,25)+F(17,50) and p*5+F(1,4)<F(17,10)
cyc=[0,1,2,4,5,3]
for i,j,k in combinations(cyc,3):
    assert pos(cross(vs(P[j],P[i]),vs(P[k],P[i])))
cells=[(4,0),(2,0),(1,0),(1,3),(1,5)]
marks=[]
for a,b,c in zip(cells,cells[1:],cells[2:]):
    if a[0]!=b[0] and b[1]!=c[1]:marks.append(tuple(sorted((a[0],c[1]))))
assert marks==[(2,3)]
owners={2:(3,4),3:(2,5)}
assert all(dist[p]==d2 for p in owners.values())
assert len(set(owners.values()))==2
print("adjacent real fans: 15 positive pairs; 5 D; sole unit switch (2,3); 2 distinct hidden-owner third-rank pairs")
print("exact scalar and five-low factor-two checks PASS")

# Finite role check; use integer incidence sets only, not hypothetical coordinates.
# Empty/leg defects at the same original jump release the same termini; repeated
# local labels are conservatively allowed as overcounting. P4 shared switches
# release both of their own terminal pivots. H releases only its true terminal.
survive=0; allwords=0; seen=set()
for k in range(4,8):
  for w in product("BTHL",repeat=k):   # bare, star, hinge P4, longer
    if w.count("B")<3 or w>min(w[i:]+w[:i] for i in range(k)): continue
    need=set((j,side) for j,c in enumerate(w) if c in "HL" for side in (0,1))
    if not need: continue
    allwords+=1
    events=[("inert",frozenset())]
    for j in range(k):
      J=frozenset(((j,1),((j+1)%k,0))) & need
      events += [("empty",J),("leg",J)]
    for j,c in enumerate(w):
      if c not in "HL": continue
      events += [("hidden",frozenset(((j,s),))) for s in (0,1)]
      if c=="H":events.append(("switch",frozenset(((j,0),(j,1)))))
      else:events.extend(("switch",frozenset(((j,s),))) for s in (0,1))
    for a,b in combinations_with_replacement(events,2):
      if (a[1]|b[1])!=need:continue
      if "L" not in w and all(g[0]!="hidden" for g in (a,b)):continue # genuine hinges
      assert len(need)==2 and "inert" not in (a[0],b[0])
      assert ((0 in [s for _,s in a[1]] and 1 in [s for _,s in b[1]]) or
              (1 in [s for _,s in a[1]] and 0 in [s for _,s in b[1]]))
      seen.add(tuple(sorted((a[0],b[0])))); survive+=1
assert seen==set(combinations_with_replacement(("empty","hidden","leg","switch"),2))
print("finite cyclic terminal diagnostic: words",allwords,"surviving releases",survive,"unordered classes",len(seen))

# For a bare edge with two vacancies, build all allowed endpoint nomination
# lists with optional absence/name coincidence, all mate matchings, and all
# possible directions of mixed double charges not blocked by local rules.
checked=refunded=0
for sel in product((-1,0,1),repeat=2):
  for leg in product((False,True),repeat=4):
    for presence in product((0,1),repeat=4):
      for merge in product((0,1),repeat=2):
        groups=[]
        for a in range(2):
          q=[]
          for j in range(2):
            if sel[j]==a:q.append(("D",j))
            elif presence[2*a+j]:q.append(("S",a,0 if merge[a] else j))
          groups.append(tuple(dict.fromkeys(q)))
        E=list(product(*groups))
        avail=[j for j in range(2) if sel[j]>=0 and leg[2*sel[j]+(1-j)]]
        for z in range(1<<len(avail)):
          mix={j for i,j in enumerate(avail) if z>>i&1}
          if len({sel[j] for j in mix})<len(mix):continue
          for mask in range(1<<len(E)):
            edges=[p for j,p in enumerate(E) if mask>>j&1]
            if len({p[0] for p in edges})<len(edges) or len({p[1] for p in edges})<len(edges):continue
            if any((p[sel[j]][0]=="S" or p[sel[j]]==("D",j)) for p in edges for j in mix):continue
            # The mixed/cross cap at the actual opposite support excludes the
            # second condition above for all partners of the mixed double.
            assert len(edges)+len(mix)<=2
            checked+=1
            for a,j in product(range(2),repeat=2):
              if sel[j]==a or leg[2*a+j] or not leg[2*a+(1-j)]:continue
              # Loss at this U, actual untouched predicate there. At its mate
              # both predicates full in the sole-affected-bare refund reading.
              if not all(leg[2*(1-a)+b] for b in range(2)):continue
              if any(p[a][0]=="S" for p in edges):continue
              if any(sel[b]==a for b in mix):continue
              assert len(edges)+len(mix)<=1
              refunded+=1
assert checked>10000 and refunded>100
print("bare pairing and distinct unused refund transactions:",checked,refunded)
print("PASS (diagnostics only; geometry and all-order coverage are analytic)")
