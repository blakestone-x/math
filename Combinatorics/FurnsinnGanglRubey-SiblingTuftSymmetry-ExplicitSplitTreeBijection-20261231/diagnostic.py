# Independent constructive diagnostic for the all-size sibling–tuft map.
# Finite grammar generation is used only to test it and parse canonical small split trees,
# never to rank-match graphs. The actual f/g, Z/Zi, uswap, and exact maps follow the proof.
from functools import cache
from collections import Counter
from itertools import permutations
import json,sys
X=('X',); EMPTY=('0',)
def C(xs):return ('C',tuple(sorted(xs)))
def S(c,xs):return ('S',c,tuple(sorted(xs)))
def B(t):return ('B',t)
@cache
def size(x):
 k=x[0]
 if k=='X':return 1
 if k=='0':return 0
 if k=='B':return x[1]+2
 if k=='C':return sum(map(size,x[1]))
 if k=='S':return size(x[1])+sum(map(size,x[2]))
 raise AssertionError(x)
@cache
def stat(x):
 k=x[0]
 if k=='X': return (0,0)
 if k=='C':
  a=max(0,x[1].count(X)-1);b=0
  children=x[1]
 elif k=='S':
  a=0;b=x[2].count(X) if x[1]==X else 0
  children=(x[1],)+x[2]
 else:raise AssertionError(x)
 for y in children:
  c,d=stat(y);a=max(a,c);b=max(b,d)
 return a,b
def F(s,t,r,L):
 assert L
 if r[0]=='S':return r,L
 if r!=X or L.count(X)<=t:return S(r,L),()
 L=list(L)
 for _ in range(t+1):L.remove(X)
 return B(t),tuple(L)
def Fi(s,t,z,L):
 if z==B(t):return X,tuple(sorted(L+(X,)*(t+1)))
 if L:return z,L
 assert z[0]=='S'
 return z[1],z[2]
def Pack(s,t,r,a,b):
 if r==EMPTY:L=()
 elif r[0]=='C':L=r[1]
 else:L=(r,)
 return L.count(X)+(s+2)*a,tuple(sorted(tuple(x for x in L if x!=X)+(B(t),)*b))
def Unpack(s,t,z,L):
 a,rem=divmod(z,s+2)
 b=L.count(B(t));q=tuple(sorted((X,)*rem+tuple(x for x in L if x!=B(t))))
 r=EMPTY if not q else q[0] if len(q)==1 else C(q)
 return r,a,b
steps=Counter()
@cache
def g(s,t,z):
 if s==t:return z
 n=size(z);L=();seen=set()
 while True:
  assert (z,L) not in seen;seen.add((z,L));steps['g']+=1
  r,bag=Fi(s,t,z,L)
  assert bag and size(r)<n
  r=f(s,t,r);bag=tuple(sorted(f(s,t,x) for x in bag))
  z2,L2=F(t,s,r,bag)
  if not L2:
   assert size(z2)==n
   return z2
  assert size(z2)<n
  z=g(t,s,z2);L=tuple(sorted(f(t,s,x) for x in L2))
@cache
def f(s,t,r):
 if s==t or r==EMPTY:return r
 n=size(r);a=b=0;seen=set()
 while True:
  assert (r,a,b) not in seen;seen.add((r,a,b));steps['f']+=1
  z,L=Pack(s,t,r,a,b)
  L=tuple(sorted(g(s,t,x) for x in L))
  r2,a2,b2=Unpack(t,s,z,L)
  if not (a2 or b2):
   assert size(r2)==n
   return r2
  assert size(r2)<n
  r=f(t,s,r2);a,b=b2,a2
@cache
def bags(pool,n,start=0):
 if n==0:return ((),)
 res=[]
 for i in range(start,len(pool)):
  x=pool[i];w=size(x)
  if w<=n:
   res.extend((x,)+L for L in bags(pool,n-w,i))
 return tuple(res)
@cache
def trees(n):
 if n==1:return (X,)
 pool=tuple(sorted(x for j in range(1,n) for x in trees(j)))
 cs=[C(L) for L in bags(tuple(x for x in pool if x[0]!='C'),n) if len(L)>=2]
 ss=[S(c,L) for c in pool if c[0]!='S' for L in bags(pool,n-size(c)) if L]
 out=tuple(sorted(set(cs+ss)));assert len(out)==len(cs+ss)
 return out
for n in range(1,10):
 Ts=trees(n);checks=0
 for s in range(4):
  for t in range(4):
   for x in Ts:
    a,b=stat(x)
    if a<=s and b<=t:
     y=f(s,t,x);c,d=stat(y)
     assert size(y)==n and c<=t and d<=s and f(t,s,y)==x,(s,t,x,y)
     checks+=1
 print('rooted',n,len(Ts),checks,dict(steps),flush=True)

class Tree:
 def __init__(self):self.adj={};self.kind={};self.center={}
 def node(self,k):
  i=len(self.adj);self.adj[i]=set();self.kind[i]=k;return i
 def edge(self,a,b):self.adj[a].add(b);self.adj[b].add(a)
 def branch(self,x):
  k=x[0];a=self.node(k)
  if k=='C':
   for y in x[1]:self.edge(a,self.branch(y))
  if k=='S':
   b=self.branch(x[1]);self.edge(a,b);self.center[a]=b
   for y in x[2]:self.edge(a,self.branch(y))
  return a
 def reprbranch(self,a,p):
  k=self.kind[a]
  if k=='X':assert self.adj[a]=={p};return X
  if k=='C':return C(self.reprbranch(y,a) for y in self.adj[a] if y!=p)
  assert self.center[a]!=p
  return S(self.reprbranch(self.center[a],a),(self.reprbranch(y,a) for y in self.adj[a] if y not in (p,self.center[a])))
 def reach(self,a,banned=None):
  seen={a};stack=[a]
  while stack:
   x=stack.pop()
   for y in self.adj[x]:
    if (x,y)==banned or y in seen:continue
    seen.add(y);stack.append(y)
  return seen
 def region(self):
  R=set(self.adj)
  for a,b in self.center.items():R &= self.reach(a,(a,b))
  assert R and R==self.reach(min(R))&R # connected checked below
  while len(R)>2:
   leaves={a for a in R if len(self.adj[a]&R)<=1}
   assert leaves
   R-=leaves
  return tuple(sorted(R))
 def rootedV(self,a):
  k=self.kind[a]
  if k=='X':return ('VL',self.reprbranch(next(iter(self.adj[a])),a))
  if k=='C':return ('VC',tuple(sorted(self.reprbranch(y,a) for y in self.adj[a])))
  return ('VS',self.reprbranch(self.center[a],a),tuple(sorted(self.reprbranch(y,a) for y in self.adj[a] if y!=self.center[a])))
 def rootedE(self,a,b,directed=False):
  p,q=self.reprbranch(a,b),self.reprbranch(b,a)
  return ('D',p,q) if directed else ('E',)+tuple(sorted((p,q)))
 def canonical(self):
  cent=self.region()
  return ('U',self.rootedV(cent[0]) if len(cent)==1 else self.rootedE(*cent))
 def distance_center(self,a,cent):
  seen={a};layer={a};d=0
  while not (layer&set(cent)):
   layer=set().union(*(self.adj[x] for x in layer))-seen
   seen|=layer;d+=1
  return d
 def path(self,a,b):
  todo=[(a,[a])];seen={a}
  while todo:
   v,P=todo.pop()
   if v==b:return P
   for w in self.adj[v]:
    if w not in seen:seen.add(w);todo.append((w,P+[w]))
 def graph(self):
  leaves=sorted(i for i in self.adj if self.kind[i]=='X')
  A=[0]*len(leaves)
  for i,a in enumerate(leaves):
   for j,b in enumerate(leaves[:i]):
    P=self.path(a,b)
    if all(self.kind[v]=='C' or self.center[v] in (P[k-1],P[k+1]) for k,v in enumerate(P[1:-1],1)):
     A[i]|=1<<j;A[j]|=1<<i
  return A
def build(rec):
 if rec[0]=='U':return build(rec[1])
 T=Tree();k=rec[0]
 if k=='VC':
  a=T.node('C')
  for x in rec[1]:T.edge(a,T.branch(x))
  mark=(a,)
 elif k=='VS':
  a=T.node('S');b=T.branch(rec[1]);T.edge(a,b);T.center[a]=b
  for x in rec[2]:T.edge(a,T.branch(x))
  mark=(a,)
 elif k=='VL':
  a=T.node('X');T.edge(a,T.branch(rec[1]));mark=(a,)
 elif k in ('D','E'):
  a=T.branch(rec[1]);b=T.branch(rec[2]);T.edge(a,b);mark=(a,b)
 else:raise AssertionError(rec)
 return T,mark
def diss(rec):
 T,mark=build(rec);cent=T.region()
 if rec[0]=='U':return rec[1]
 assert rec[0]=='D'
 a,b=mark
 if len(cent)==2 and set(mark)==set(cent):return T.rootedV(a)
 if T.distance_center(a,cent)>T.distance_center(b,cent):return T.rootedV(a)
 return T.rootedE(a,b)
def dissi(rec):
 T,mark=build(rec);cent=T.region()
 if set(mark)==set(cent):return T.canonical()
 if rec[0] in ('VC','VS','VL'):
  a=mark[0]
  if len(cent)==2 and a in cent:b=next(i for i in cent if i!=a)
  else:b=min(T.adj[a],key=lambda j:T.distance_center(j,cent))
  return T.rootedE(a,b,True)
 a,b=mark
 if T.distance_center(a,cent)>T.distance_center(b,cent):a,b=b,a
 return T.rootedE(a,b,True)
def b3(s,t,rec):
 # domain (U/P extra or E); output rooted C/S or E
 k=rec[0]
 if k=='U':
  res=diss(rec)
 elif k=='E':
  a,b=rec[1:]
  # Mixed E with C then S, or two S ascending -> D
  res=diss(('D',a,b))
 elif k=='Dextra':
  res=diss(('D',rec[1],rec[2]))
 elif k in ('C2','J1'):return rec[1]
 else:raise AssertionError(rec)
 if res[0]=='VC':return C(res[1])
 if res[0]=='VS':return S(res[1],res[2])
 assert res[0]=='E' and X not in res[1:],res
 return res
def b3i(s,t,res):
 k=res[0]
 if k=='C':
  if len(res[1])==2:return ('C2',res)
  rec=dissi(('VC',res[1]))
 elif k=='S':
  if len(res[2])==1:return ('J1',res)
  rec=dissi(('VS',res[1],res[2]))
 elif k=='E':rec=dissi(res)
 else:raise AssertionError(res)
 if rec[0]=='U':return rec
 assert rec[0]=='D' and X not in rec[1:],rec
 a,b=rec[1:]
 return ('E',a,b) if a<=b else ('Dextra',a,b)
def p_to_extra(a,b):
 if a[0]=='S' and b[0]=='S':
  if a<=b:return ('C2',C((a,b)))
  return ('Dextra',a,b)
 if a[0]=='C' and b[0]=='S':return ('Dextra',b,a)
 if a==X and b[0]=='S':return ('C2',C((a,b)))
 if a[0]=='S' and b==X:return ('J1',S(X,(a,)))
 if a==X and b[0]=='C':return ('J1',S(X,(b,)))
 if a[0]=='C':return ('J1',S(a,(b,)))
 if a[0]=='S' and b[0]=='C':return ('J1',S(b,(a,)))
 raise AssertionError((a,b))
def extra_to_p(rec):
 k=rec[0]
 if k=='Dextra':
  a,b=rec[1:]
  return ('P',b,a) if b[0]=='C' else ('P',a,b)
 if k=='C2':
  a,b=rec[1][1]
  if b==X:a,b=b,a
  return ('P',a,b)
 assert k=='J1'
 c,L=rec[1][1:];y=L[0]
 if c==X and y[0]=='S':return ('P',y,X)
 if c[0]=='C' and y[0]=='S':return ('P',y,c)
 return ('P',c,y)
def Z(s,t,rec):
 if rec[0]=='P':rec=p_to_extra(*rec[1:])
 seen=set()
 while True:
  assert rec not in seen;seen.add(rec)
  val=b3(s,t,rec)
  if val[0]!='E':return val
  rec=val
def Zi(s,t,val):
 seen=set()
 while True:
  assert val not in seen;seen.add(val)
  rec=b3i(s,t,val)
  if rec[0]=='U':return rec
  if rec[0]!='E':return extra_to_p(rec)
  val=rec
@cache
def uswap(s,t,U):
 if s==t:return U
 cur=U;seen=set()
 while True:
  assert cur not in seen;seen.add(cur);steps['u']+=1
  y=Zi(t,s,f(s,t,Z(s,t,cur)))
  if y[0]=='U':return y
  cur=('P',f(t,s,y[1]),f(t,s,y[2]))
def graphstats(A):
 closed=[a|1<<i for i,a in enumerate(A)]
 s=max(Counter(closed).values())-1
 leaves={i for i,a in enumerate(A) if a.bit_count()==1};t=max(sum(a>>i&1 for i in leaves) for a in A)
 return s,t
def Us(n):return set(build(('VL',x))[0].canonical() for x in trees(n-1))
for n in range(3,9):
 Uset=Us(n);checks=0;pairchecks=0
 for s in range(4):
  for t in range(4):
   valid={u for u in Uset if all(x<=b for x,b in zip(graphstats(build(u)[0].graph()),(s,t)))}
   for u in valid:
    x=Z(s,t,u);assert Zi(s,t,x)==u
    c,d=stat(x);assert c<=s and d<=t,(x,s,t)
    y=uswap(s,t,u);assert y in Uset and uswap(t,s,y)==u
    c,d=graphstats(build(y)[0].graph());assert c<=t and d<=s
    checks+=1
   for i in range(1,n):
    for a in trees(i):
     for b in trees(n-i):
      if any(x>lim for r in (a,b) for x,lim in zip(stat(r),(s,t))):continue
      p=('P',a,b);x=Z(s,t,p);assert Zi(s,t,x)==p,(p,x,s,t)
      assert all(x<=lim for x,lim in zip(stat(x),(s,t)))
      pairchecks+=1
 print('unrooted',n,len(Uset),checks,pairchecks,dict(steps),flush=True)

from itertools import permutations
from pathlib import Path
import urllib.request
URL='https://raw.githubusercontent.com/SwagCai/qtBench/main/problems/exchanging_bijection/graph_sibling_tuft_exchange/data/instances.json'
def decode(enc):
 n,h=enc.split(':');n=int(n);z=int(h,16);A=[0]*n
 for j in range(n-1,0,-1):
  for i in range(j-1,-1,-1):
   if z&1:A[i]|=1<<j;A[j]|=1<<i
   z>>=1
 assert z==0
 return tuple(A)
def code_perm(A,p):
 z=0
 for j in range(1,len(A)):
  for i in range(j):z=(z<<1)|((A[p[i]]>>p[j])&1)
 return z
@cache
def perms(n,marked=False):
 return tuple((0,)+p for p in permutations(range(1,n))) if marked else tuple(permutations(range(n)))
@cache
def canon(A,marked=False):
 return (len(A),min(code_perm(A,p) for p in perms(len(A),marked)))
def canon_dec(A,bs):
 z=min(code_perm(A,p) for p in perms(len(A)))
 vals=min(tuple(bs[i] for i in p) for p in perms(len(A)) if code_perm(A,p)==z)
 return ('H',(len(A),z),vals)
def enc_az(n,z):return str(n)+':'+format(z,'0'+str(max(1,(n*(n-1)//2+3)//4))+'x')
def induced(A,inds):
 return tuple(sum(((A[i]>>j)&1)<<k for k,j in enumerate(inds)) for i in inds)
def remove_with_parts(A,parts,leaves):
 keep=[i for i in range(len(A)) if i not in leaves]
 for i in leaves:
  partner=next(j for j in keep if A[i]>>j&1)
  parts[partner]|=parts[i]
 return induced(A,keep),[parts[i] for i in keep]
def contract(A,parts):
 groups={}
 for i,a in enumerate(A):groups.setdefault(a|1<<i,[]).append(i)
 Q=list(groups.values());reps=[q[0] for q in Q]
 return induced(A,reps),[set().union(*(parts[i] for i in q)) for q in Q]
def reduction(A):
 parts=[{i} for i in range(len(A))]
 if len(A)==2:return A,parts
 while True:
  n=len(A);L={i for i,a in enumerate(A) if a.bit_count()==1}
  if L:A,parts=remove_with_parts(A,parts,L)
  A,parts=contract(A,parts)
  if len(A)==n:return A,parts
@cache
def B_graph(x):
 T,_=build(('VL',x));A=tuple(T.graph())
 # formal marker is first leaf index
 return induced(A,list(range(1,len(A)))),(A[0]>>1)
@cache
def marked_map(n):
 W={}
 for x in trees(n):
  A=tuple(build(('VL',x))[0].graph())
  z=canon(A,True)
  assert z not in W or W[z]==x,(z,x,W.get(z))
  W[z]=x
 return W
@cache
def U_map(n):
 W={}
 for u in Us(n):
  A=tuple(build(u)[0].graph());z=canon(A)
  assert z not in W or W[z]==u,(n,z,u,W.get(z))
  W[z]=u
 return W
def parse(enc):
 A=decode(enc);n=len(A)
 if n<=2:return ('T',n)
 H,parts=reduction(A)
 if len(H)==1:return U_map(n)[canon(A)]
 sub=[]
 for P in parts:
  inds=sorted(P);B=induced(A,inds)
  a=sum(1<<i for i,j in enumerate(inds) if A[j]&~sum(1<<k for k in P))
  # p first, then branch B
  Am=(a<<1,)+tuple((b<<1)|int(a>>j&1) for j,b in enumerate(B))
  x=marked_map(len(B))[canon(Am,True)]
  sub.append(x)
 return canon_dec(H,tuple(sub))
def output(rec):
 if rec[0]=='T':return (0,) if rec[1]==1 else (2,1)
 if rec[0]=='U':return tuple(build(rec)[0].graph())
 assert rec[0]=='H'
 H=decode(enc_az(*rec[1]));bs=rec[2];parts=[];access=[];A=[]
 for x in bs:
  B,a=B_graph(x);off=len(A);A.extend(b<<off for b in B)
  parts.append(off);access.append(a<<off)
 for i in range(len(H)):
  for j in range(i+1,len(H)):
   if H[i]>>j&1:
    for k in range(len(A)):
     if access[i]>>k&1:A[k]|=access[j]
     if access[j]>>k&1:A[k]|=access[i]
 return tuple(A)
@cache
def stats(rec):
 if rec[0]=='T':return (rec[1]-1,rec[1]-1)
 if rec[0]=='U':return graphstats(output(rec))
 st=list(map(stat,rec[2]))
 return tuple(max(x[i] for x in st) for i in (0,1))
@cache
def bound(s,t,rec):
 assert all(x<=b for x,b in zip(stats(rec),(s,t)))
 if rec[0]=='T':return rec
 if rec[0]=='U':return uswap(s,t,rec)
 H=decode(enc_az(*rec[1]))
 return canon_dec(H,tuple(f(s,t,x) for x in rec[2]))
def first(s,t,rec,inv=False):
 seen=set()
 while True:
  assert rec not in seen;seen.add(rec)
  if not inv:
   y=bound(s,t,rec)
   if stats(y)[1]==s:return y
   rec=bound(t,s-1,y)
  else:
   y=bound(t,s,rec)
   if stats(y)[0]==s:return y
   rec=bound(s-1,t,y)
def exact(s,t,rec,inv=False):
 seen=set()
 while True:
  assert rec not in seen;seen.add(rec)
  if not inv:
   y=first(s,t,rec)
   if stats(y)[0]==t:return y
   rec=first(s,t-1,y,True)
  else:
   y=first(s,t,rec,True)
   if stats(y)[1]==t:return y
   rec=first(s,t-1,y,False)
def invol(rec):
 s,t=stats(rec)
 if s==t:return rec
 return exact(s,t,rec) if s<t else exact(t,s,rec,True)
R=json.load(urllib.request.urlopen(URL))
for case in R['cases']:
 n=case['n'];count=0;nontrivial=0;images=set()
 for e in case['entries']:
  A=decode(e['graph']);rec=parse(e['graph']);assert canon(output(rec))==canon(A)
  assert graphstats(A)==stats(rec)==(e['sibling_number'],e['tuft_number']),(e,rec,stats(rec))
  if rec[0]=='H':nontrivial+=1
  assert canon(reduction(A)[0])==canon(decode(e['reduction']))
  y=invol(rec);assert invol(y)==rec,(e,rec,y,invol(y))
  assert stats(y)==stats(rec)[::-1]
  Y=output(y);assert len(Y)==n and canon(reduction(Y)[0])==canon(reduction(A)[0])
  images.add(canon(Y));count+=1
 assert len(images)==count
 print('atlas',n,count,'nontrivial',nontrivial,'distinct images',len(images),flush=True)
