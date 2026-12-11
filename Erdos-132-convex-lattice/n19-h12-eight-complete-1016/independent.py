from itertools import combinations
from collections import Counter,defaultdict
from pathlib import Path
import json
n=12
edges=list(combinations(range(n),2));epos={e:i for i,e in enumerate(edges)}
def edge(a,b):return tuple(sorted((a%n,b%n)))
def allowed(e,f):
 a,b=e;c,d=f
 return len(set(e+f))<4 or (a<c<b)!=(a<d<b)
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
 return (19-n)*max(map(len,profiles),default=0)
def masks(U,minimal):
 S=set(U)
 def X(e,f):return len(set(e+f))<4 or allowed(e,f)
 def diagonals(e,f):
  a,b,c,d=sorted(e+f);return (a,c),(b,d)
 def tip(a,b,c,d):
  return any(edge(t,c) not in S and edge(t,d) not in S for t in range(n) if 0<(t-a)%n<(b-a)%n)
 Q=[e for e in edges if e not in S and all(X(e,f) or all(p in S for p in diagonals(e,f)) for f in U)]
 active=set(t for e in U for t in e)
 Q=[(a,b) for a,b in Q if a in active or b in active or min((a-b)%n,(b-a)%n)>=n-8]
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

M=[(i,i+6)for i in range(6)]
Q=[e for e in edges if e not in M and all(allowed(e,f)for f in M)]
assert len(Q)==12 and all(min(b-a,n-b+a)==5 for a,b in Q)
rows={};raw=Counter()
for bits in range(1<<12):
 U=M+[e for j,e in enumerate(Q)if bits>>j&1]
 if len(U)>12 or not all(allowed(e,f)for e,f in combinations(U,2)):continue
 raw[len(U)]+=1
 ca=min(tuple(sorted(edge(a+sg*i,a+sg*j)for i,j in U))for a in range(n)for sg in [-1,1])
 rows[ca]=len(U)
pinned=json.loads((Path(__file__).resolve().parent/'diameter-types.json').read_text())
assert set(rows)=={tuple(map(tuple,r['U']))for r in pinned}
assert Counter(rows.values())=={6:1,7:1,8:5,9:9,10:14,11:10,12:5}
st=defaultdict(lambda:[0,0])
for U,m in rows.items():
 cap=profilecaps(U);assert cap==14
 count=masks(U,20-cap)
 st[m][0]+=1;st[m][1]+=count
expected={6:[1,2510],7:[1,1024],8:[5,2568],9:[9,2832],10:[14,3459],11:[10,2398],12:[5,1422]}
assert dict(st)==expected
print('PASS 4096 opposite-matching extension subsets; raw counts',dict(raw))
print('PASS 45 dihedral types; all nonextreme d-profile caps2 and seven nonextremes; hull d minimum6.')
print('PASS independent mark census',dict(sorted(st.items())))
print('PASS total marks',sum(v[1]for v in st.values()))
