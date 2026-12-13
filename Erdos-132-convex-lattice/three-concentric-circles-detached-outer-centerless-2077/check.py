"""Independent radial-profile audit: integer capacity and Cartesian incidences.
No assumption that any ternary grid pattern satisfying the count screen exists.
"""
from itertools import combinations
from collections import Counter
from functools import cache

# g nonminimal gaps spend at least 60 each. Housing t>0 zero-contact
# A sites spends a further 30+20(t-1), strictly so for t>1 unless
# split between gaps (then strictly by the extra fixed charge).
upper={}
for b in range(1,13):
 cap=-1
 for g in range(b+1):
  if not g and b!=12:continue
  for t in range(18):
   if t and not g:continue
   space=360-30*(b-g)-60*g
   if space<0 or (t and space<30+20*(t-1)+(t>1)):continue
   for d in range(1,1+b//2):
    a=t+b-d  # maximize singles
    for e in (0,1):
     # d-g-P >= e+1+ceil(c/2)
     C=2*(d-g-(t>0)-e-1)
     if C>=1:cap=max(cap,a+b+e+C)
 upper[b]=cap
 assert b>=10 or cap<19
print("coarse n caps b=1..12 (-1 if infeasible):",list(upper.values()))

# Cartesian coordinates doubled; entries a+b*sqrt3.
def half(a,b):
 assert a%2==b%2==0
 return a//2,b//2
def rotate(p):
 (a,b),(c,d)=p
 return half(3*b-c,a-d),half(a+3*d,b+c)
def grid(p):
 out=[p]
 for _ in range(11):out.append(rotate(out[-1]))
 assert rotate(out[-1])==p
 return out
def dist(p,q):
 a,b=0,0
 for (i,j),(k,l) in zip(p,q):
  x,y=i-k,j-l
  a+=x*x+3*y*y
  b+=2*x*y
 return a,b
# angles 15+30j (inner B), 30j (middle A)
G=grid(((2,1),(1,0)))+grid(((2,2),(0,0)))+[((0,0),(0,0))]
def comb(pop,mi,ma):
 for n in range(mi,ma+1):yield from combinations(pop,n)
D=[[dist(p,q) for q in G] for p in G]
@cache
def above(B):
 # C phase in 7.5 degrees, B angles 2 mod 4. Endpoints of the
 # 105-255 window and all angular-bisector ties are at even phases.
 def number(t):
  gaps={min((4*j+2-t)%48,(t-4*j-2)%48) for j in B}
  return len([k for k in gaps if k>=14])
 return min(number(t) for t in range(48))
Asets=[S for S in comb(range(12,24),1,6)
       if not any(D[x][y]==(8,0) for x,y in combinations(S,2))]
assert len(Asets)==321
masks=Counter()
survive=Counter()
caps=Counter()
for B in comb(range(12),10,12):
 large=above(B)
 b=len(B)
 assert large>=2+(b==12)
 for A in Asets:
  V=A+B
  a=len(A)
  C=Counter(D[x][y] for x,y in combinations(V,2))
  l=C[4,0]
  u=C[8,4]
  assert u>0
  if a>=3:
   assert len(C)>=10+(a>=5)
  masks[b]+=1
  # No further reliance on g or on geometric realizability of C:
  # the total two-label capacity on C is <=c-1 once c<=10.
  for e in (0,1):
   for c in range(1,11):
    n=a+b+c+e
    if n<19 or l+c//2<=n:continue
    if l+u+e*b+c-1<2*(n+1):continue
    labels=len(set(C)|({D[i][24] for i in V} if e else set()))
    assert a>=3 and 2*(labels+large)>n
    caps[b,e]=max(caps[b,e],n)
    survive[b,e]+=1
print("Cartesian grid pairs incl a=1,2:",sorted(masks.items()))
print("integer candidate counts with center flag:",sorted(survive.items()))
print("candidate order maxima:",sorted(caps.items()))
print("PASS")
