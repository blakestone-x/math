from itertools import combinations,product,permutations
import itertools as it,sys
from collections import Counter
def matchings(A):
 if not A:yield ();return
 a,*tail=A
 for b in tail:
  for M in matchings([x for x in tail if x!=b]):yield ((a,b),)+M
def tiles(h):
 P=list(it.combinations(range(h),2));T=list(it.combinations(range(h),3)); out={}
 def add(L,kind):
  L=[tuple(sorted(e)) for e in L]
  pc=Counter(p for f in L for p in it.combinations(f,2));tc=Counter(t for f in L for t in it.combinations(f,3) if max(t)<h)
  a=[pc[p] for p in P]
  if not any(a):return
  b=[tc[t]%2 for t in T]
  c=[sum(i in p and max(p)>=h for p in pc) for i in range(h)]
  d=sum(max(p)>=h for p in pc)
  key=tuple(a+b+[x%6 for x in c]+[d%24])
  out.setdefault(key,(kind,L))
 # pair filler
 for x,y in P:
  slots=[(x,h),(y,h+1),(h+2,h+3),(h+4,h+5)]
  add(list(it.product(*slots)),('filler',x,y))
 # partial crosspolytopes E4 E5
 for S in it.combinations(range(h),4):
  slots=[(x,h+i) for i,x in enumerate(S)]
  add([x for x in it.product(*slots) if max(x)>=h],('partial4',S))
 for S in it.combinations(range(h),5):
  for a,b in it.combinations(S,2):
   slots=[(a,b)]+[(x,h+i) for i,x in enumerate(y for y in S if y not in (a,b))]
   add([x for x in it.product(*slots) if max(x)>=h],('partial5',S,(a,b)))
 for S in it.combinations(range(h),4):
  for M in matchings(list(S)):
   cross=[tuple(sorted(x)) for x in it.product(*M)]
   for q in (3,5,6):
    R=list(range(h,h+q));add([(*yx,*p) for yx in zip(R,R[1:]+R[:1]) for p in cross],('cycle',M,q))
   for z,w in it.combinations([x for x in range(h) if x not in S],2): # same endpoints equivalent to cycle+fillers
    for q in range(2,6):
     R=list(range(h,h+q));add([(*yx,*p) for yx in zip(R,R[1:]) for p in cross]+[(R[0],z,*p) for p in cross]+[(R[-1],w,*p) for p in cross],('path',M,q,z,w))
 for S in it.combinations(range(h),6):
  for M in matchings(list(S)):add([(h,*p) for p in it.product(*M)],('apex',M))
 pure=[]
 for S in it.combinations(range(h),4):
  a=[int(set(p)<=set(S)) for p in P];b=[int(set(t)<=set(S)) for t in T]
  pure.append((tuple(a+b+[0]*h+[0]),('pure',S),[S]))
 return P,T,[(k,kind,L) for k,(kind,L) in out.items()]+pure,len(pure)
def weighted_graphs(ds):
 h=len(ds);P=list(it.combinations(range(h),2)); out=[]
 def rec(i,rem,vals):
  if i==len(P):
   if not any(rem):yield tuple(vals)
   return
  a,b=P[i]
  for x in range(min(rem[a],rem[b])+1):
   rr=rem.copy();rr[a]-=x;rr[b]-=x
   if i==len(P)-1 or P[i+1][0]!=a:
    if rr[a]:continue
   if max(rr)>sum(rr)-max(rr):continue
   yield from rec(i+1,rr,vals+[x])
 yield from rec(0,list(ds),[])
def partitions(n,k,minimum=1):
 if k==0:
  if n==0:yield ()
  return
 for i in range(minimum,n//k+1):
  for tail in partitions(n-i,k-1,i):yield (i,)+tail
u,h=map(int,sys.argv[1:]);P,T,L,npure=tiles(h);special=[x for x in L if x[1][0]!='filler'];eset=[]
for ds in partitions(u,h):
 ds=tuple(4*d for d in ds);seen=set()
 perms=[[P.index(tuple(sorted((p[a],p[b])))) for a,b in P] for p in it.permutations(range(h)) if all(ds[i]==ds[p[i]] for i in range(h))]
 for es in weighted_graphs(ds):
  if es in seen:continue
  seen.update(tuple(es[i] for i in p) for p in perms)
  eset.append(es)
print(h,len(special),len(eset))
for vec,kind,F in special:print(*vec,int(kind[0]=='pure'))
for es in eset:print(*es)
