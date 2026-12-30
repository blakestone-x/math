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


import sys
no_private_prune='--no-private-prune' in sys.argv
def typed(p,a,b,loss):
 # p includes primary a; choose descending types in equal groups
 def rec(i,last,B):
  if i==len(p):yield ()
  else:
   s=p[i]; top= b if s==a else 3
   if s==p[i-1]:top=min(top,last)
   for q in range(top,0,-1):
    z=3*(3-q)*s
    if z<=B:
     for rest in rec(i+1,q,B-z):yield (q,)+rest
 if loss>=3*(3-b)*a:
  for rest in rec(1,b,loss-3*(3-b)*a):yield (b,)+rest
def testmix(a,x,T,p,ts,b,r3):
 c=2*a+b+x;n=a+T+c
 ls=[3*s+z-1 for s,z in zip(p,ts)]
 qsum=ts.count(3)
 if qsum>r3:return True
 cap=r3-qsum+sum(comb(l,2) for l in ls)
 if cap<comb(n,2):return True
 L=ls[0];tot=0;top=0
 for i,l in enumerate(ls):
  top+=l;tot+=comb(l,2)
  P=max(0,2*n-top)
  lower=(P*min(2*(n-L),n-1)+3)//4
  if i>=1:
   h=i+1;C=comb(h,2);E=max(0,top-n)
   q,R=divmod(E,C)
   sumdup=C*comb(q,2)+R*q
   dup=(2*sumdup+h-1)//h
   dup=max(dup,comb(max(0,ls[0]+ls[1]-n),2))
   lower=max(lower,comb(n,2)-tot+dup)
  else: lower=max(lower,comb(n,2)-tot)
  if lower>cap-tot:return True
 return False
bad=[];partct=typect=enum=0
for a in range(1,50):
 for b in (1,2,3):
  L=3*a+b-1;q=int(b==3)
  for x in range(a+5-b):
   c=2*a+b+x;r3=min(comb(c,2)-1,comb(a+c,2)-comb(L,2)+q-1)
   if r3<q:continue
   for T in range(1,max(0,3*a+10-2*b-2*x)):
    if 4*T<=3*a+b+x-5:continue
    F=T*(3*a+2*b+x-7-T)+x*x+3*x+2-3*a*(x+b)+2*(1-q)
    if not no_private_prune and F>0 and T+x<=3*a+b-3:continue
    S=a+T;n=S+c
    Q=(2*(comb(n,2)-r3-comb(L,2)+q)-9*T+8)//9
    for tail in parts(T,a,Q):
     p=(a,)+tail;partct+=1
     loss=r3+sum(9*s*(s+1)//2 for s in p)-comb(n,2)
     for ts in typed(p,a,b,loss):
      typect+=1
      if testmix(a,x,T,p,ts,b,r3):continue
      ls=[3*s+z-1 for s,z in zip(p,ts)]
      need=comb(n,2)-(r3-ts.count(3))
      enum+=1;out,calls=maxcover(n,ls,need)
      print('exact',a,b,x,T,r3,p,ts,'n',n,'need',need,'feasible',out,'calls',calls,flush=True)
      if out:bad.append((a,b,x,T,r3,p,ts))
 print('a',a,'part',partct,'types',typect,'enum',enum,'bad',len(bad),flush=True)
print('FINAL',partct,typect,enum,bad)
