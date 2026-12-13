from itertools import product, combinations, permutations
from collections import Counter,defaultdict
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def squared(a):return dot(a,a)
targets=(1,32,33,408,441,2025,2026,2433,2434,2450,2459,2466,2467)
points={t:set() for t in targets}
for x in range(51):
 for y in range(x,51):
  for z in range(y,51):
   t=x*x+y*y+z*z
   if t in points:
    for p in set(permutations((x,y,z))):
     for s in product((1,-1),repeat=3):
      points[t].add(tuple(a*b for a,b in zip(p,s)))
print("lattice sizes",[(t,len(points[t])) for t in targets])
assert not any(dot(a,b)==0 for a,b in product(points[33],points[408]))
lines=[p for p in points[32] if p>neg(p)]
classes=Counter()
supports=[]
for r in range(1,7):
 for t in combinations(lines,r):
  S=set(t)|set(map(neg,t)); counts=defaultdict(set)
  for a,b in combinations(sorted(S),2):
   c=add(a,b)
   if squared(c):counts[c].add((a,b))
  collisions=[(x,y) for ps in counts.values() for x,y in combinations(ps,2)]
  classes[(r,len(collisions))]+=1
  for x,y in collisions:
   assert len({max(a,neg(a)) for a in x+y})==4
   assert sorted(sum(p[i]==0 for p in x+y) for i in range(3))==[0,2,2]
  if r==2 or (r==4 and collisions):
   kind=("box" if r==4 else str(abs(dot(*t))))
   supports.append((kind,S))
print("support collisions",sorted(classes.items()))
# Full unordered high-pair list; compare S+S rather than shell-derived neighbor generation
for T in (2466,2467):
 bysum=defaultdict(set); candidates=0
 for q,q1 in combinations(points[T],2):
  candidates+=1
  delta=add(q,neg(q1))
  if squared(delta)<=128: bysum[delta].add((q,q1))
 totals=Counter()
 for kind,S in supports:
  small=set(add(p,r) for p,r in product(S,repeat=2))
  edges=set()
  for d in small:edges.update(bysum.get(d,()))
  assert len(set(q for e in edges for q in e))==2*len(edges)
  c=Counter(squared(add(q,neg(r))) for q,r in edges)
  totals[(kind,len(points[T])-2*len(edges),2*c[32],2*c[64],2*c[128])]+=1
  assert not(set(c)-{32,64,128})
  if kind=="box":
   J=next(i for i in range(3) if all(p[i] for p in S))
   for q,r in edges:
    d=add(q,neg(r))
    if squared(d)==32:
     assert T==2467 and not d[J] and sorted(map(abs,d))==[0,4,4]
    elif squared(d)==64:assert T==2466 and sorted(map(abs,d))==[0,0,8]
    else:assert T==2466 and tuple(x//2 for x in d) in S
  if kind=="16":
   p,r=next((a,b) for a,b in product(S,repeat=2) if dot(a,b)==16)
   assert not any(dot(l,p)==dot(l,r)==0 for l in points[2434])
 print(T,"high pairs",candidates,"matching",sorted(totals.items()))
assert {tuple(map(abs,l)) for l in points[2434] if abs(l[1])==abs(l[2])}=={(16,33,33)}
# Independent direct doubled-frequency obstruction using all pairs of projected frequencies.
for T,R,normal in [(2466,2450,(0,0,1)),(2467,2459,(1,1,0))]:
 pts=[q for q in points[R] if dot(q,normal)==0]
 forbidden={add(q,q) for s in [33,441,2466] if s<T for q in points[T-s]}
 diffs={add(q,r) for q,r in product(pts,repeat=2)}
 assert not diffs&forbidden
 print("carrier",T,"plane modes",len(pts),"distinct sums",len(diffs),"forbidden",len(forbidden))
# Direct test for support interference among all formal Fourier modes.
X={(x,y-4,0) for x,y,z in points[2450] if z==0}
W={(x,0,y) for x,y,z in X}
G={(x,y,z) for x,y,z in points[2434] if y==-z}
H={(x,y,z) for x,y,z in points[2434] if y==z}
A=X|W|G|set(map(neg,W))|H
for g in G|H:
 ds=[(p,q) for p,q in product(A,repeat=2) if add(p,neg(q))==add(g,g)]
 assert ds==[(g,neg(g))]
def pairs(A,B): return {add(p,q) for p in A for q in B}
def nset(S):return set(map(neg,S))
XX=pairs(X,nset(X)); WW=pairs(W,nset(W)); XW=pairs(X,W)
other=XX|WW|pairs(nset(X),W)|pairs(X,nset(W))|nset(XW)
assert not XW&other and (0,0,0) not in XW
print("mode checks",len(G|H),"double modes;",len(XW),"XW modes;",len(other),"alternative modes")
for T,u,v,w in [(2466,(0,4,0),(0,0,4),(7,49,0)),(2467,(2,2,4),(-2,2,0),(35,35,3))]:
 p=add(u,v); r=add(w,v)
 assert squared(add(u,neg(v)))==squared(p)==32
 assert squared(add(w,neg(v)))==squared(r)==T
 assert not dot(u,v) and not dot(w,v)
 assert squared(add(tuple(3*x for x in p),neg(r)))-squared(add(tuple(3*x for x in r),neg(p)))==8*(32-T)
 print("pair",T,[squared(x) for x in (u,v,w)],"difference if doubled meeting",8*(32-T))
