"""Batch 3125: exact combinatorial seating relaxation, no coordinate data."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations,permutations,product
d=Q(27,25)
for v,a in [((3-d*d)/(2*d),Q(55,100)), (1/d,Q(385,1000)), ((1+1/d)/2,Q(27,100))]:
 assert 1-a*a/2+a**4/24-a**6/720>v
assert Q(23,250)**2+Q(173,100)*Q(23,250)>d*d-1
assert 16*Q(3161,161)>256*d*d
assert (2+Q(707,500))**2*Q(3161,161)>196*d*d

E=((0,1),(4,1),(2,1),(2,3),(5,6),(7,8)); V=(0,2,5,7,1,3,6,8); C=(0,0,0,0,0,1,1,2,2)
ES=set(map(frozenset,E)); M={a:[b for b in V if frozenset((a,b)) in ES] for a in range(9)}
L,R,B=(2,3),(7,8),(5,6)
def cn(t,cut):
 if not cut:
  for l in [*[(x,) for x in L],L]:
   for r in [*[(x,) for x in R],R]:
    o=B+l+r; extra=14-t-len(o)
    if extra>=0:yield o,extra
 elif cut==1:
  for sides in (L,R):
   for lr in [*[(x,) for x in sides],sides]:
    o=B+lr
    if 14-t-len(o)>=2:yield o,14-t-len(o)
 elif 14-t-len(B)>=4:
  yield B,14-t-len(B)
def words(m,cut):
 A=tuple(x for x in range(9) if x!=m); W=set()
 for v in product(*(M[a] for a in A)):
  for S in product(*(tuple(permutations(a for a,b in zip(A,v) if b==c)) for c in V)):
   for o,k in cn(len(A),cut):
    b=sum((s+((-2-c,) if c in o else ()) for c,s in zip(V,S)),())
    for seq in combinations(range(14),k):
     i=iter(b); W.add((tuple(-1 if j in seq else next(i) for j in range(14)),v))
 return W
def run(m,cut,s):
 out=Counter();ex={}
 for W,vs in words(m,cut):
  S0={a:{x} for a,x in zip((a for a in range(9) if a!=m),vs)}
  S0.update({-2-c:{c,V[(i+1)%len(V)]} for i,c in enumerate(V)})
  for r in range(14):
   w=W[r:]+W[:r]
   for split in (range(1,14) if s==2 else (14,)):
    P={a:(int(i>=split),i if i<split else i-split) for i,a in enumerate(w) if a>=0}
    L=[(a,b,P[a],P[b]) if P[a]<P[b] else (b,a,P[b],P[a]) for a,b in E if a in P and b in P]
    if any(x[0]==y[0] and y[1]-x[1]<(10 if cut else 8) for a,b,x,y in L):continue
    out['gap']+=1
    if any(C[a]!=C[c] and x[0]==u[0] and y[0]==v[0] and abs(x[1]-u[1])+abs(y[1]-v[1])<5 for (a,b,x,y),(c,d,u,v) in combinations(L,2)):continue
    out['strong']+=1
    def dif(f,g):return abs(f[2][1]-g[2][1])+abs(f[3][1]-g[3][1])
    def buck(f):return f[2][0],f[3][0]
    if any(len({a,b,c,d})==4 and buck(F)==buck(G) and dif(F,G)< (5 if all(frozenset((e,f)) not in ES for e,f in [(a,d),(b,c)]) else 2) for F,G in combinations(L,2) for a,b,*_ in [F] for c,d,*_ in [G]):continue
    if any(len({f[i] for f in group for i in (0,1)})==6 and len({buck(f) for f in group})==1 and max(dif(f,g) for f,g in combinations(group,2))<((13 if cut else 11) if len({C[f[0]] for f in group})==3 else (11 if cut else 9)) for group in combinations(L,3)):continue
    out['triple']+=1
    bad=False
    for a,b in combinations((a for a in w if a!=-1),2):
     ia,ib=w.index(a),w.index(b)
     if (ia<split)!=(ib<split):continue
     d=abs(ia-ib)
     if d<(10 if cut else 8) and (a in S0[b] or b in S0[a]):bad=True;break
     if d<3 and any(frozenset((g,h)) in ES for g in S0[a] for h in S0[b]):bad=True;break
    if bad:continue
    out['support']+=1;ex.setdefault(split,(w,vs))
 assert not ex
 return out
for cut,s in [(0,1),(0,2),(1,2)]:
 total=Counter()
 for m in (range(-1,9) if s==1 else (-1,)):
  total.update(run(m,cut,s))
 print(f'paths {s} cut {cut}: after gap {total["gap"]}, strong pair {total["strong"]}, oriented matching {total["triple"]}, literal support {total["support"]}')
