"""Shorter spoke counts with several nonvertices; 1276 tests reproduced here."""
from collections import Counter
from itertools import combinations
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
def outer(r):
    V=range(7)
    P=list(combinations(V,2))
    out=[]
    for m in range(4,8):
        for G in combinations(P,m):
            if any(not 1<=sum(i in p for p in G)<=2 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            choices=[p for p in P if p not in G and all(set(p)&set(q) or crosses(p,q) or all(d in G for d in diag(p,q)) for q in G)]
            for M in combinations(choices,r):
                if any(not set(p)&set(q) and not crosses(p,q) and not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
                for i in V:
                    fan=[tuple(sorted((i,(i+s)%7))) for s in range(1,7)]
                    both=[p for p in fan if p in G+M]
                    if set(both[1:-1])&set(M):break
                else:out.append((G,M))
    return out

def crosses(p,q):
 i,j=p;k,l=q
 return i<k<j<l or k<i<l<j
def diag(p,q):
 i,j,k,l=sorted(p+q)
 return (i,k),(j,l)
def pq(i,j):return tuple(sorted((i,j)))
def allowed(C,G,M,n):
 for i,j in combinations(range(n),2):
  if not flank(C,[(i,j)],G,M):continue
  for side in (0,1):
   H={pair[side]:u for u,pair in enumerate(C) if pair[0]!=pair[1]}
   if i in H and j in H and j not in C[H[i]] and i not in C[H[j]] and pq(H[i],H[j]) not in G:break
  else:yield i,j

def lists(k):
    # missing junction between H_6 and H_0
    for singles in combinations([0,6],k):
        h=0;C=[]
        for i in range(7):
            j=h+(i not in singles)
            C.append((h,j));h=j
        yield C
def cgraph(n=7):
    return [(i,(i+1)%n) for i in range(n)]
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

def maps(C,G,M,m):
 N=len(set(sum(C,())))
 allowedE=list(allowed(C,G,M,N))
 for k in range(1,len(allowedE)+1):
  for E in combinations(allowedE,k):
   if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(E,2)):continue
   V=set(sum(E,()))
   Ns=[{j for j in range(N) if pq(i,j) in E} for i in range(N)]
   good=[(Ns[i]&Ns[j] if i!=j else set()) for i,j in C]
   if any(good[i] or good[j] for i,j in M):continue
   if any(good[i]-set(C[j]) or good[j]-set(C[i]) for i,j in G):continue
   # N-(5-m) plus remaining strict sites = 7 strict. m=3: two left; m=2: three.
   for omitted in combinations(range(N),5-m):
    T=set(range(N))-set(omitted)
    if any(set(p)<=T for p in E):continue
    if sum(len(Ns[i]&T)<=2 for i in omitted)>=2:break
   else:
    if m==3 and len(V)==6 and k==3:continue
    yield E

for r in (4,5):
 O=outer(r)
 print('hull marks, outer masks:',r,len(O))
 assert len(O)=={4:420,5:161}[r]
 L=[(16,3,cgraph()),(16,2,next(lists(0)))]
 if r==5:L.append((15,3,cgraph()))
 if r==5:L.extend((15,3,C) for k in range(3) for C in lists(k))
 for n,m,C in L:
  count=Counter()
  for G,M in O:
   for E in maps(C,G,M,m):
    trap=overlap(C,E,G,M)
    if not trap:
     assert (r,n,m)==(4,16,2) and E==((0,4),(1,5),(2,6),(3,7))
     assert len(inventory(C,E,G,M))==1
    if '--ledger' in sys.argv:print('row:',r,n,m,C,E,G,M,'|',trap)
    count[bool(trap)]+=1
  print(n,m,C,'overlap/other',count[True],count[False])
  expected={(4,16,3): (7,0), (4,16,2): (5,14), (5,16,2): (2,0)}.get((r,n,m),(0,0))
  if n==15 and C==next(lists(0)): expected=(2,0)
  assert (count[True],count[False])==expected

