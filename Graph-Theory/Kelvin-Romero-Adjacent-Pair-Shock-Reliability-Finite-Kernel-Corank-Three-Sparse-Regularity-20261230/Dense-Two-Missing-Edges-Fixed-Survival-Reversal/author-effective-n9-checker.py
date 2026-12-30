from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
from math import comb
def hist(n,missing):
 L=n-2;r=[sum(i in e for e in missing) for i in range(n)]
 types=Counter()
 for mm in range(1<<len(missing)):
  es=[e for i,e in enumerate(missing) if mm>>i&1];B=L-len(es)
  comps=[{i} for i in range(n)];deg=[0]*n;forest=True
  for u,v in es:
   U=next(c for c in comps if u in c);V=next(c for c in comps if v in c)
   if U==V:forest=False;break
   comps.remove(U);comps.remove(V);comps.append(U|V);deg[u]+=1;deg[v]+=1
  if not forest:continue
  non=[c for c in comps if len(c)>1]
  for hubs in product(*non):
   sh=[max(0,d-1) for d in deg]
   for i in hubs:sh[i]+=1
   assert sum(sh)==len(es)
   ty=tuple(sorted(zip(r,sh)))
   types[B,ty]+=(-1)**len(es)
 hh=Counter()
 for (B,ty),mul in types.items():
  if mul==0:continue
  dp={(0,0):1}
  for r,s in ty:
   dn=Counter()
   for (used,h),cnt in dp.items():
    for y in range(B-used+1):
     x=y+s;h2=h+comb(x,2)+r*x
     dn[used+y,h2]+=cnt*comb(used+y,y)
   dp=dn
  for (used,h),cnt in dp.items():
   if used==B:hh[h]+=mul*cnt
 assert min(hh.values())>=0
 return hh
# Fixed p=43/100, exact all-tree upper and disjoint-exact-tree lower.
p=F(43,100)
for n in range(9,19):
 M=hist(n,[(0,1),(2,3)]);A=hist(n,[(0,1),(0,2)]);L=n-2
 r=[2,1,1]+[0]*(n-3)
 Es=[((0,3),n-3),((1,2),1),((1,3),2*(n-3)),((3,4),comb(n-3,2))]
 assert sum(cnt for _,cnt in Es)==comb(n,2)-2
 H=[]
 for (u,v),cnt in Es:H.append((hist(n,[(0,1),(0,2),(u,v)]),cnt,2*n-6-r[u]-r[v]))
 U=sum(v*p**(comb(L,2)-s) for s,v in M.items())
 V=sum(v*p**(comb(L,2)-s) for s,v in A.items())
 C=sum(cnt*sum(v*p**(comb(L,2)-s+pen) for s,v in h.items()) for h,cnt,pen in H)
 gap=V-C-U
 assert gap>0
 print(n, "M/A tree totals",sum(M.values()),sum(A.values()),"normalized strict margin >",int(100*gap),"/100")
print("PASS 10 exact rational inequalities")
