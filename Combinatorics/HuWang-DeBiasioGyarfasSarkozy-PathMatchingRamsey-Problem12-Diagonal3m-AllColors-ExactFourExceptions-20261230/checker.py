from math import comb
from functools import lru_cache
def parts(R,b,Q):
 if R==0:
  if Q<=0:yield ()
  return
 if b<=0:return
 b=min(b,R)
 u,v=divmod(R,b)
 if u*b*b+v*v<Q:return
 for s in range(b,0,-1):
  for rest in parts(R-s,s,Q-s*s):yield (s,)+rest
def test(a,x,T,p):
 c=2*a+3+x;n=a+T+c
 r=min(comb(c,2)-1,comb(a+c,2)-comb(3*a+2,2))
 extras=[comb(3*s+2,2)-1 for s in p]
 cap=r+sum(extras)
 if cap<comb(n,2) or len(p)>r:return True
 L=3*a+2;tot=0;top=0
 for i,s in enumerate(p):
  top+=3*s+2;tot+=extras[i]+1
  P=max(0,2*n-top)
  lower=(P*min(2*(n-L),n-1)+3)//4
  if i>=1:
   h=i+1;C=comb(h,2);E=max(0,top-n)
   q,R=divmod(E,C)
   sumdup=C*comb(q,2)+R*q
   dup=(2*sumdup+h-1)//h
   dup=max(dup,comb(max(0,3*(p[0]+p[1])+4-n),2))
   lower=max(lower,comb(n,2)-tot+dup)
  else: lower=max(lower,comb(n,2)-tot)
  if lower>cap-tot:return True
 return False
# exact maximum union edge count by sequential class membership splits.
# categories are counts of vertices by previous incidence masks.
def maxcover(n,sizes,need):
 # branch only when remaining capacity can meet need; early stop on witness
 sizeedges=[comb(l,2) for l in sizes]
 calls=0
 def rec(counts,i,covered):
  nonlocal calls
  calls+=1
  if covered+sum(sizeedges[i:])<need:return False
  if i==len(sizes):return covered>=need
  l=sizes[i]; classes=[(j,v) for j,v in enumerate(counts) if v]; suffix=[0]*(len(classes)+1)
  for z in range(len(classes)-1,-1,-1):suffix[z]=suffix[z+1]+classes[z][1]
  chosen=[]
  def splits(j,left):
   if j==len(classes):
    if left:return False
    # old covered edges within new clique are pairs with intersecting old masks
    dup=0
    for a,(m,v) in enumerate(chosen):
     if m:dup+=comb(v,2)
     for m2,v2 in chosen[:a]:
      if m&m2:dup+=v*v2
    new=list(counts)+[0]*len(counts)
    for m,v in chosen:
     new[m]-=v;new[m+len(counts)]=v
    return rec(tuple(new),i+1,covered+sizeedges[i]-dup)
   m,cap=classes[j]
   for v in range(max(0,left-suffix[j+1]),min(cap,left)+1):
    if v:chosen.append((m,v))
    ok=splits(j+1,left-v)
    if v:chosen.pop()
    if ok:return True
   return False
  return splits(0,l)
 out=rec((n,),0,0)
 return out,calls

bad=[]; checked=0; enum=0
for a in range(1,30):
 for x in range(a+2):
  c=2*a+3+x
  r=min(comb(c,2)-1,comb(a+c,2)-comb(3*a+2,2))
  for T in range(1, max(0,3*a+4-2*x)):
   if 4*T<=3*a-2+x:continue
   F=T*(3*a-1+x-T)+x*x+3*x+2-3*a*(x+3)
   if F>0 and T+x<=3*a:continue
   S=a+T;n=S+c
   # need cap r+9/2*(sum squares+S)>=choose(n,2)
   Q=(2*(comb(n,2)-r)-9*S+8)//9-a*a
   for tail in parts(T,a,Q):
    p=(a,)+tail;checked+=1
    if test(a,x,T,p):continue
    sizes=[3*s+2 for s in p];need=comb(n,2)-(r-len(p));enum+=1
    out,calls=maxcover(n,sizes,need)
    print('exact',a,x,T,r,p,'n',n,'need',need,'feasible',out,'calls',calls,flush=True)
    if out:bad.append((a,x,T,r,p))
 print('a',a,'checked',checked,'enum',enum,'bad',len(bad),flush=True)
print('FINAL',checked,enum,bad)
