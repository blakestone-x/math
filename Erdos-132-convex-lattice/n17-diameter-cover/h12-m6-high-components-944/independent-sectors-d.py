"""Independent rank-8 and rank-7 mark count on twelve strict hull vertices.
Usage: python3 independent-all-d.py DIAMETERS MODULUS RESIDUE ; use 1 0
as the last two arguments for the entire census. No third-rank/terminal step.
"""
from itertools import combinations
from collections import Counter
n=12
edges=list(combinations(range(n),2)); epos={e:i for i,e in enumerate(edges)}
def edge(a,b):return tuple(sorted((a%n,b%n)))
group=[[1<<epos[edge(a+sg*x,a+sg*y)] for x,y in edges] for sg in (1,-1) for a in range(n)]
def allowed(e,f):
 a,b=e;c,d=f
 return len(set(e+f))<4 or (a<c<b)!=(a<d<b)
def solve(m):
 ok=[i for i,(a,b) in enumerate(edges) if min(b-a,n-(b-a))>=3]; valid=0;orb={};typ=Counter();kept=[]
 def cl(a,avail):
  nonlocal valid
  if len(a)==m:
   mask=sum(1<<i for i in a)
   for i in a:
    x,y=edges[i]
    if (x-y)%n==3:x,y=y,x
    if (y-x)%n==3 and (not mask>>epos[edge(x,y+1)]&1 or not mask>>epos[edge(x-1,y)]&1):return
   valid+=1;ca=min(sum(g[i] for i in a) for g in group)
   if ca in orb:orb[ca]+=1;return
   orb[ca]=1
   verts=set(t for i in a for t in edges[i]);d=list(range(n))
   def f(k):
    while k!=d[k]:k=d[k]
    return k
   cycle=False
   for i in a:
    u,v=map(f,edges[i]);cycle|=u==v;d[u]=v
   cover=any(all(j in s or k in s for j,k in [edges[i] for i in a]) for s in combinations(verts,3))
   typ[('c' if cycle else 'f',len(verts)-m,cover)]+=1
   if not cover:kept.append(tuple(edges[i] for i in a))
   return
  while len(a)+len(avail)>=m:
   i,*avail=avail;cl(a+[i],[j for j in avail if allowed(edges[i],edges[j])])
 cl([],ok);return kept

def profilecaps(U):
 N=[{(x+y)-a for x,y in U if a in (x,y)} for a in range(n)]
 induced=any(len(set(e+f))==4 and not any(edge(x,y) in U for x in e for y in f) for e,f in combinations(U,2))
 def sgn(u,v,w):
  if w in (u,v):return 0
  return 1 if (v-u)%n < (w-u)%n else -1
 def faces(P,i,j):
  s=[sgn(i,j,w) for w in P];r=set(s)-{0}
  if -1 in r and 1 in r or s.count(0)>=2:r.add(0)
  return r
 regions=[]
 for a,A in enumerate(N):
  bounds=[sorted((u-a)%n for u in e) for e in U if a not in e]
  lo=max(c[0] for c in bounds);hi=min(c[1] for c in bounds);R=[]
  if lo<=hi:
   W={a}|{(a+i)%n for i in range(lo,hi+1)}
   for w in A:
    if (w-1)%n in A:continue
    t=w
    while t in A:t=(t+1)%n
    BEFORE=(w-1)%n;E={(BEFORE+k)%n for k in range((t-BEFORE)%n+1)}
    e=edge(BEFORE,t)
    R.append(tuple((faces(E,i,j)&faces(W,i,j)) if (i,j)!=e else faces(E,i,j)&faces(W,i,j)&{sgn(i,j,w)} for i,j in edges))
  regions.append(R)
 def ok(sub):
  if any(len(A&set(sub))>2 for A in N):return False
  def go(j,s):
   if j==len(sub):return True
   for v in regions[sub[j]]:
    nxt=[a&b for a,b in zip(s,v)]
    if all(nxt) and go(j+1,nxt):return True
   return False
  return go(0,[{-1,0,1}]*len(edges))
 # No three d-neighbors possible for these four-component types? Compute,
 # do not assume. Anti-monotonicity permits stopping at first empty size.
 profiles=[]
 for k in range(1,n+1):
  P=[sub for sub in combinations([a for a in range(n) if N[a]],k) if ok(sub)]
  if not P:break
  profiles+=P
 A=[]
 for P in profiles:
  if len(P)==2 and induced:
   a,b=P
   shared=N[a]&N[b]
   if shared:
    h=next(iter(shared))
    v=sorted(N[h],key=lambda x:(x-h-1)%n)
    if {a,b}!={v[0],v[-1]}:continue
  A.append(P)
 hi=max(map(len,A),default=0)
 return 5*hi if hi>2 or not induced else 5+min(5,sum(len(t)==2 for t in A))
def masks(U,minimal):
 S=set(U)
 def X(e,f):return len(set(e+f))<4 or allowed(e,f)
 def diagonals(e,f):
  a,b,c,d=sorted(e+f);return (a,c),(b,d)
 def tip(a,b,c,d):
  return any(edge(t,c) not in S and edge(t,d) not in S for t in range(n) if 0<(t-a)%n<(b-a)%n)
 Q=[e for e in edges if e not in S and all(X(e,f) or all(p in S for p in diagonals(e,f)) for f in U)]
 active=set(t for e in U for t in e)
 Q=[(a,b) for a,b in Q if a in active or b in active or min((a-b)%n,(b-a)%n)>=4]
 needs={}
 for a,b in Q:
  if a in active or b in active:continue
  if (a-b)%n>(b-a)%n:a,b=b,a
  if (b-a)%n==8:needs[edge(a,b)]={edge(a,b-1),edge(a+1,b)}
 forced=set()
 for e in U:
  for a,b in (e,e[::-1]):
   for i,j in combinations(range((b-a)%n+1),2):
    if i==0 and j==(b-a)%n:continue
    p=edge(a+i,a+j)
    if j-i>8 or (j-i==8 and p not in S):return 0
    if j-i>=7 and p not in S:forced.add(p)
 if not forced.issubset(Q):return 0
 forbid=set()
 for e,f in combinations(U,2):
  if len(set(e+f))<4:continue
  a,b,c,d=sorted(e+f)
  if tip(a,b,c,d) and tip(c,d,a,b):forbid.add(frozenset((edge(a,d),edge(b,c))))
  if tip(b,c,a,d) and tip(d,a,b,c):forbid.add(frozenset((edge(a,b),edge(c,d))))
 def compat(e,f):
  return frozenset((e,f)) not in forbid and (X(e,f) or any(p in S for p in diagonals(e,f)))
 if any(not compat(e,f) for e,f in combinations(forced,2)):return 0
 q=[e for e in Q if e not in forced and all(compat(e,f) for f in forced)]
 def enum(q,selected):
  sz=len(selected)
  if sz+len(q)<minimal:return 0
  if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))
  e,*rest=q;return enum(rest,selected)+enum([f for f in rest if compat(e,f)],selected|{e})
 return enum(q,forced)
if __name__=='__main__':
 import sys
 m=int(sys.argv[1]);k=int(sys.argv[2]);j=int(sys.argv[3]);out=[]
 for z,u in enumerate(solve(m)):
  if z%k!=j:continue
  if len(sys.argv)>4 and (len(set(x for e in u for x in e))-m) not in set(map(int,sys.argv[4:])):continue
  cap=profilecaps(u);d=masks(u,18-cap);out.append((cap,d))
 print(m,k,j,len(out),sum(d for cap,d in out),sorted(Counter(cap for cap,d in out).items()),flush=True)
