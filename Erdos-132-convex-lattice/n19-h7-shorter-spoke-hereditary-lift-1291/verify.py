from collections import Counter,defaultdict
from itertools import combinations
from hashlib import sha256
from pathlib import Path
import sys

def flank(C,E,G,M):
 for i,j in M:
  for u,v in ((i,j),(j,i)):
   a,b=C[u]
   if a==b:continue
   first=(v-u)%7<min((x+y-2*u)%7 for x,y in G if u in (x,y))
   assert first or (v-u)%7>max((x+y-2*u)%7 for x,y in G if u in (x,y))
   z=a if first else b
   for x,y in E:
    if z in (x,y) and x+y-z not in C[v]:return False
 return True
def parse(s):return tuple(tuple(map(int,p)) for p in s.split())
R=defaultdict(set)
data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==3)
print('total',len(data.splitlines()),sha256(data.encode()).hexdigest())
assert len(data.splitlines())==115223
assert sha256(data.encode()).hexdigest()=='9098873a920d70a28dba8a8a16d1ea00c7541054665a455e95b0e57a478b042d'
for line in data.splitlines():
 h,e,g,m=line.split(' | ')
 b,t=map(int,h[:3].split())
 R[b,t,parse(h[4:]),parse(e),parse(g)].add(parse(m))
assert sum(map(len,R.values()))==115223
def rows(r):
 for (b,t,C,E,G),lists in R.items():
  for M in combinations(sorted(set().union(*lists)),r):
   if all(P in lists for P in combinations(M,3)):
    yield b,t,C,E,G,M
def pq(i,j):return tuple(sorted((i,j)))
def inventory(C,E,G,M):
    out=[]
    for (a,f),(b,c) in combinations(M,2):
        for a1,f1 in ((a,f),(f,a)):
            # b,c remain fixed. a1,b are the centers of X.
            if pq(a1,c) not in G or pq(b,f1) not in G: continue
            for x in set(C[a1])&set(C[b]):
                for y in set(C[c])&set(C[f1]):
                    if pq(x,y) in E:
                        out.append((a1,b,c,f1,x,y))
    return out

def overlap(C,E,G,M):
    T=inventory(C,E,G,M)
    for I,J in combinations(T,2):
        union=set(I[:4])|set(J[:4])
        common=set(I[:4])&set(J[:4])
        if len(common)!=2 or tuple(sorted(common)) not in G:continue
        b,f=sorted(common)
        def extract(T):
            a1,b1,c1,f1,x,y=T
            if b in (c1,f1):
                a1,b1,c1,f1,x,y=c1,f1,a1,b1,y,x
            a,=set((a1,b1))-{b}
            c,=set((c1,f1))-{f}
            return a,c,x,y
        a,c,x,y=extract(I)
        p,q,z,w=extract(J)
        assert len({x,y,z,w})==4 and len(union)==6
        assert set(C[a])&set(C[b])=={x} and set(C[c])&set(C[f])=={y}
        assert set(C[p])&set(C[b])=={z} and set(C[q])&set(C[f])=={w}
        assert {e for e in G if set(e)<=union}=={pq(a,c),pq(b,f),pq(p,q)}
        assert {e for e in M if set(e)<=union}=={pq(a,f),pq(b,c),pq(p,f),pq(b,q)}
        assert {e for e in E if set(e)<={x,y,z,w}}=={pq(x,y),pq(z,w)}
        assert sum(len(set(C[i])&{x,y,z,w}) for i in union)==8
        # pivots B,F with A and P on opposite sides of BF.
        assert (b<a<f)!=(b<p<f)
        return a,b,c,f,p,q,x,y,z,w


def opposed(C,E,G,M):
 N=[[j for j in range(7) if pq(i,j) in G] for i in range(7)]
 for p,q in G:
  if len(N[p])!=2 or len(N[q])!=2:continue
  a,=set(N[p])-{q}
  b,=set(N[q])-{p}
  if a==b or pq(a,q) in G+M or pq(b,p) in G+M:continue
  for x in set(C[a])&set(C[q]):
   for y in set(C[b])&set(C[p]):
    if pq(x,y) in E:return a,p,q,b,x,y


def marks(C,E,G,M):
    # Two radius-one circle centers at each end of the inner diameter.
    found={}
    for z,w in E:
        L=[i for i,t in enumerate(C) if z in t]
        T=[i for i,t in enumerate(C) if w in t]
        if len(L)!=2 or len(T)!=2 or set(L)&set(T):continue
        p,b=L
        for q,f in (T,T[::-1]):
            if pq(p,q) not in G or pq(b,f) not in G:continue
            if pq(p,b) in G+M or pq(q,f) in G+M:continue
            if pq(b,q) in G or pq(p,f) in G:continue
            i,j=pq(p,q)
            assert (i<b<j)!=(i<f<j)
            count=int(pq(p,f) in M)+int(pq(b,q) in M)
            found[count]=(p,b,q,f,z,w)
    return found

def fork(C,E,G):
    for p,c in enumerate(C):
        partners=[sum(e)-p for e in G if p in e]
        for a,f in combinations(partners,2):
            for v in set(c)-C[a]-C[f]:
                both={sum(e)-v for e in E if v in e}
                left=(C[a]-C[f]-c)&both
                right=(C[f]-C[a]-c)&both
                if left and right:
                    return p,a,f,v,min(left),min(right)


for r in [4,5]:
 stats=Counter()
 left=Counter()
 for b,t,C,E,G,M in rows(r):
  args=(C,E,G,M)
  if not flank(*args):tag="flank"
  else:
   L=marks(*args)
   w=None
   if 2 in L and (1 in L or 0 in L):tag="mixed"
   elif 1 in L or 2 in L:
    if (w:=opposed(*args)):tag="opposed"
    elif (w:=fork(tuple(map(set,C)),E,G)):tag="fork"
    elif (w:=overlap(*args)):tag="shared"
    else:tag="left"
   else:tag="left"
   if '--ledger' in sys.argv:print(r,b,t,C,E,G,M,'|',L,tag,w)
   if tag=="left":
    if '--residual' in sys.argv:print(r,b,t,C,E,G,M)
    left[b,t,len(set(sum(E,()))),tuple(sorted(L))]+=1
  stats[tag]+=1
 print(r,sum(stats.values()),stats,left)
 if r==4:
  assert stats==dict(flank=73717,mixed=824,shared=704,opposed=620,left=409,fork=102)
  assert left=={(9,0,8,(2,)):357,(8,0,8,(2,)):31,(9,0,9,(2,)):21}
 else:
  assert stats==dict(flank=29616,shared=190,fork=16) and not left

