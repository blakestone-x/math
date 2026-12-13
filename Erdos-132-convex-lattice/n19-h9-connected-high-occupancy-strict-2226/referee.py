from itertools import combinations, product, permutations, combinations_with_replacement
from collections import Counter
from fractions import Fraction as Q
from math import factorial
def edge(a,b):return tuple(sorted((a,b)))
def D(e):return e[1]-e[0]==1
stats=Counter(); routes=Counter(); catalog=set()
for r in range(7,10):
 R=range(1,r+1)
 cycle=sorted(R,key=lambda i:(i%2==0,i))
 assert cycle[:2]==[1,3]
 gaps=[edge(u,v) for u,v in zip(cycle,cycle[1:]+cycle[:1])]
 smax=r if r%2 else r-1
 fmax=r-1 if r%2 else r
 ordinary={edge(smax,2),edge(fmax,1)}
 legs={edge(smax,1),edge(fmax,2)}
 H=range(2,r-1)
 seams={edge(i-1,i+1):i for i in range(2,r)}
 assert set(gaps)==ordinary|seams.keys()
 assert not set(gaps)&(legs|{edge(i-1,i+2) for i in H})
 for bits in product([0,1],repeat=r):
  G=[g for g,b in zip(gaps,bits) if b]
  if len(G)<6 or len(set().union(*G))!=7:continue
  T={seams[g] for g in G if g in seams}
  low=set(); valid=set()
  for reading in combinations(cycle,6):
   for rev in (reading,reading[::-1]):
    for k in range(6):
     W=rev[k:]+rev[:k]
     B,P,K,F,U,O=W
     if all(D(edge(x,y)) for x,y in zip(W[:3],W[3:])) and all(edge(x,y) in G for x,y in ((B,P),(F,U),(P,K))):
      valid.add(W)
      for e in [edge(B,U),edge(P,F)]:
       if not D(e):low.add(e)
  forced=set()
  for rev in (False,True):
   def ck(*W):
    X=tuple((r+1-i if rev else i) for i in W);assert X in valid,(G,X,valid)
    stats['readings']+=1
   def sel(i):return (r+1-i if rev else i) in T
   def has(i,j):return edge(*[(r+1-z if rev else z) for z in (i,j)]) in G
   def ban(i):
    h=r-i if rev else i
    assert edge(h-1,h+2) in low,(r,G,h)
    forced.add(h)
   for j in range(1,r-4):
    if all(sel(i+j) for i in (1,2,3)):
     ck(*(i+j for i in (0,2,4,1,3,5)))
     ban(j+1)
     forced.add(r-(j+2) if rev else j+2)
   if has(smax,2) and has(fmax,1):
    if sel(3):ck(smax,2,4,fmax,1,3)
    if sel(2):ck(fmax,1,3,smax,2,4)
   if sel(2) and sel(3) and has(fmax,1):
    ck(3,1,fmax,4,2,smax);ban(2)
  ordinary_excluded=ordinary<=set(G) and bool(T&{2,3,r-2,r-1})
  if ordinary_excluded:assert legs<=low
  for a in (8,9):
   if a<r:continue
   stats['words']+=1
   if any(set(range(i,i+4))<=T for i in range(2,r-3)):
    stats['four']+=1;continue
   key=set(range(2,r))-T if r==7 else set(R)-set().union(*G)
   catalog.add((r,min(tuple(sorted(key)),tuple(sorted(r+1-y for y in key)))))
   assert a==9 or ordinary_excluded
   amin=5-(a==8)
   # Even when only one ordinary transition selected allow both ordinary marks.
   for split in combinations_with_replacement(range(2,r),a-r):
    stats['fan_words']+=1
    changed={h for h in H if {h,h+1}&set(split)}
    for bits in product([0,1],repeat=len(H)+2):
     A={i for i,b in zip(H,bits) if b}
     if sum(bits)<amin:continue
     stats['coarse_masks']+=1
     if (ordinary_excluded and any(bits[-2:])) or (forced-changed)&A:continue
     stats['eligible_masks']+=1
     if len(split)==1 and set(range(split[0]-1,split[0]+2))<=T and {split[0]-1,split[0]}<=A:
      routes['central_split']+=1;continue
     def keyturn(z):return 0 if z in T else z
     def keypair(h):return edge(keyturn(h),keyturn(h+1))
     full={keypair(h) for h in A-changed}
     # Even a single shortened input conflicts with an identical full marked pair
     if full & {keypair(h) for h in changed}:
      routes['strict_shortening']+=1;continue
     small={x[1] for x in full if 0==x[0]}
     def covered(i):return i in small and i not in T
     lam_high=any({h,h+1}<=T for h in forced)
     assert r>=8
     if lam_high and any({h,h+2,h+4}<=T and covered(h+1) and covered(h+3) and T-set(range(h,h+5)) for h in range(2,r-4)):
      routes['alternating7']+=1;continue
     if (r==9 and {2,4,6,8}<=T and all(map(covered,(3,5,7))) and ordinary_excluded):
      routes['alternating9']+=1;continue
     raise AssertionError((r,a,T,forced,split,A))
assert len(catalog)==7 and stats['words']==41 and stats['four']==22
print(sorted(stats.items())); print(sorted(routes.items())); print(sorted(catalog))
def F(x):return Q(str(x))
pl,ph=F(3.14159),F(3.14160)
def trig(x,k):
 return sum((-1)**(j//2)*x**j/factorial(j) for j in range(k%2,k+1,2))
assert F(.445)<2*trig(pl/14,7)
assert 2*trig(ph/14,5)<F(.446)
assert 2*trig(ph/10,5)<F(.619)
assert trig(ph/10,6)>F(.95) and trig(ph/5,6)>F(.805)
assert 2*F(.619)*trig(ph/5,6)>1
assert 2*F(.511)*trig(ph/20,6)>1
assert trig(ph/7,6)>F(.90)
assert trig(ph*2/7,5)<F(.783)
assert F(.446)*(1+2*trig(ph*2/7,6))>1
assert trig(F(.373),6)>(1+1/F(1.16))/2
assert trig(F(.531),6)>1/F(1.16)
assert 2*(F(.373)+F(.531))>4*ph/7
assert F(.445)*(F(7.25)/F(1.06)-2)>2
assert Q(4,6) < F(.385)*F(1.732)
assert F(.446)/(1-F(.446)**2)<F(.557)
assert F(2.12)*F(.555)*(1-F(.445)**2)<1
assert F(1.06)**2*(1-F(.619)**2/4)>1
assert F(.615)*F(1.61)**2>1
assert 2*Q(1,6)<F(.193)*F(1.732) and F(.60)*(F(1.90)-F(.193))>1
assert F(.619)**2<F(.384)
assert ((2-F(.384))**2+F(.90))*F(.286)>1
assert ((2-F(.286))**2+F(.90))*F(.27)>1
assert F(.615)*F(.73)**2>F(.27)
assert F(.615)*(1-F(1.36)*F(.27))>F(.36)*F(.27)
assert 2*F(.446)<F(.516)*F(1.732)
assert 2*F(.446)*F(.783)<F(.41)*F(1.732)
assert 2*F(.59)*F(.90)>1
print('rational guard checks passed')
