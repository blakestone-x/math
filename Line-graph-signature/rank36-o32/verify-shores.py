"""Integer shore audit for O32; no ordinary graphs, units masks, or markings."""
from collections import Counter

BOOST={15:5,18:6,19:6,22:7,26:8,53:15,57:16}
AFTER={26:8,53:15,57:16}
MAXC={(3,2):2,(3,3):3,(5,3):3,(5,4):4,(5,5):5}
EXPECTED={
 (3,2,2):{},
 (3,3,2):{"ring":2,"rank6":2}, (3,3,3):{},
 (5,3,2):{"ring":2}, (5,3,3):{"smalltrees":2},
 (5,4,2):{},(5,4,3):{},(5,4,4):{},
 (5,5,2):{},(5,5,3):{"ring":1},(5,5,4):{},(5,5,5):{},
}
def rows(d,t,c):
 n, B, U, F=32-t, 3*t,19-d+t,d-t
 allowed=[]
 for o in range(1,n+1):
  for b in range(2,B+1):
   if (o-b)%2 or b>o+2:continue
   tree=b==o+2
   if not tree and o<{2:14,3:13,4:12,5:11}.get(b,6):continue
   for s in range(o%2,min(o,U)+1,2):
    for ell in sorted({0,F}):
     if ell and (tree or s<{1:10,2:12}[ell]):continue
     h=(o+s)//2;m=(2*o-b+s)//2-ell;a=4*h-m-1
     if h<1 or not h-1<=m<=2*h or (m==h-1)!=tree:continue
     f=max((5*a+18)//19,BOOST.get(a,0))
     if tree:f=h
     if ell:f=max(f,1+(5*(a-3)+18)//19,1+AFTER.get(a-3,0))
     # Ordinary rank-two/three packing and tree bound (no new graph search).
     beta=m-h+1
     if beta<=3:
      k=beta
      if beta>=2 and o<6*beta:k-=1
      f=max(f,h-k)
     allowed.append((o,b,s,ell,h,m,a,min(h,f),tree))
 I={r[:4]:i for i,r in enumerate(allowed)}
 def recurse(prefix,start,remain):
  if len(prefix)==c-1:
   i=I.get(remain,-1)
   if i>=start:yield prefix+[allowed[i]]
   return
  for i in range(start,len(allowed)):
   r=allowed[i]
   new=tuple(x-y for x,y in zip(remain,r))
   left=c-len(prefix)-1
   if new[0]>=left and new[1]>=2*left and min(new)>=0:
    yield from recurse(prefix+[r],i,new)
 yield from recurse([],0,(n,B,U,F))

def repair(d,t,c,rs):
 if any((o,b,s) in {(6,6,2),(7,7,1),(8,8,0)} and (o-(0 if o==6 else 2)>t or (o,s,t)==(8,0,4))
         for o,b,s,ell,h,m,a,f,tree in rs):
  return "ring"
 if any(r[0]==1 and r[-1] for r in rs):
  if t in (3,4) and sum(r[0]==1 and r[-1] for r in rs)>=2:return "smalltrees"
  if t==3 and any(r[0]==2 and r[-1] for r in rs):return "smalltrees"
 if (d,t,c)==(3,3,2) and any((r[4],r[5])==(12,17) and r[0]<=16 and (r[0]-r[2])//2<=3 for r in rs):
  return "rank6"
 return None

for (d,t),cm in MAXC.items():
 for c in range(2,cm+1):
  tot=0;counts=Counter()
  for rs in rows(d,t,c):
   tot+=1
   if sum(r[7] for r in rs)>=17:continue
   tag=repair(d,t,c,rs)
   print("repair",d,t,c,tag,rs)
   assert tag is not None
   counts[tag]+=1
  print("counts",d,t,c,tot,*sorted(counts.items()))
  assert dict(counts)==EXPECTED[d,t,c]
