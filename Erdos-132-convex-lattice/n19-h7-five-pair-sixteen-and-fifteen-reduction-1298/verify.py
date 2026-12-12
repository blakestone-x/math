"""Five hull marks with spokes plus nonvertices equal to 16. In seq/run, n means b, t means u."""
from collections import Counter
from itertools import combinations
import sys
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
 D=set(combinations(range(n),2))
 for i,j in M:
  for u,v in ((i,j),(j,i)):
   a,b=C[u]
   if a==b:continue
   steps=[(x+y-2*u)%7 for x,y in G if u in (x,y)]
   first=(v-u)%7<min(steps)
   assert first or (v-u)%7>max(steps)
   z=a if first else b
   for x in range(n):
    if x not in C[v]:D.discard(pq(z,x))
 for side in (0,1):
  for i,j in combinations(range(7),2):
   if C[i][0]==C[i][1] or C[j][0]==C[j][1] or (i,j) in G:continue
   x=C[i][side];y=C[j][side]
   if x not in C[j] and y not in C[i]:D.discard(pq(x,y))
 return D

from itertools import combinations_with_replacement
from collections import defaultdict

def seq(n,f):
 for t in range(20-f):
  for d in combinations(range(7),f-12+t):
   for s in combinations(range(7),26-f-n):
    if any(i in d and (i-1)%7 in d for i in s):continue
    for skip in combinations_with_replacement(range(n-t),t):
     c=[];u=0;z=0;inner=set()
     for i in range(7):
      a=u
      if i not in s:
       u+=1+skip.count(z);z+=1
       inner.update(range(a+1,u))
      c.append((a%n,u%n))
      if i not in d:u+=1+skip.count(z);z+=1
     assert z==n-t and u==n
     yield t,tuple(c),inner

def graphs(n,P):
 Q=list(map(set,combinations(range(n),3)))
 hit={p:sum(1<<j for j,t in enumerate(Q) if t&set(p)) for p in P}
 ids=defaultdict(int)
 allE=[]
 def search(E,rest,T):
  if len(E)>=4:
   L=T
   while L:
    bit=L&-L;L-=bit;t=Q[bit.bit_length()-1]
    if sum(sum(i in e and (sum(e)-i) not in t for e in E)<=2 for i in t)>=2:break
   else:
    ix=1<<len(allE)
    allE.append(tuple(E))
    for p in E:ids[p]|=ix
  for i,p in enumerate(rest):
   search(E+[p],[q for q in rest[i+1:] if set(q)&set(p) or crosses(p,q)],T&hit[p])
 search([],P,(1<<len(Q))-1)
 return ids,allE

def outercanon(G,M):
 return min(tuple(tuple(sorted(pq((i-c)*f%7,(j-c)*f%7) for i,j in A)) for A in [G,M])for c in range(7) for f in (-1,1))

def run(n,f,o,P):
 ids,allE=graphs(n,P)
 print('graphs',n,len(allE),flush=True)
 full=(1<<len(allE))-1
 patterns=list(seq(n,f))
 print('patterns',n,len(patterns),flush=True)
 for r in o:
  T=Counter()
  for G,M in o[r]:
   for t,C,bad in patterns:
    D=set(allowed(C,G,M,n))
    I=full
    for p in P:
     if p not in D or set(p)&bad:I&=~ids[p]
     if not I:break
    while I:
     z=I&-I;I-=z;E=allE[z.bit_length()-1]
     N=[set() for i in range(n)]
     for i,j in E:N[i].add(j);N[j].add(i)
     good=[(N[i]&N[j] if i!=j else set()) for i,j in C]
     if any(good[i] or good[j] for i,j in M):continue
     if any(good[i]-set(C[j]) or good[j]-set(C[i]) for i,j in G):continue
     A=marks(C,E,G,M);w=None
     if 2 in A and len(A)>1:tag='mixed'
     elif 1 in A or 2 in A:
      if (w:=opposed(C,E,G,M)):tag='opposed'
      elif (w:=fork(tuple(map(set,C)),E,G)):tag='fork'
      elif (w:=find(tuple(map(set,C)),E,G,M)):tag='chain'
      elif (w:=overlap(C,E,G,M)):tag='shared'
      else:tag='left'
     else:tag='left'
     if tag=='left':
      assert set(A)=={2}
      tag,w=check(n,t,C,E,G,M,A[2])
      if '--residual' in sys.argv and tag in ('vacant','u1 occupied'):
       print(n,t,C,E,G,M,'|',tag)
     if '--ledger' in sys.argv:print(n,t,C,E,G,M,'|',A,tag,w)
     T[tag]+=1
  print('incidences',n,sum(T.values()),sorted(T.items()),flush=True)
  assert sum(T.values())=={8:42,9:132,10:145}[n]
  assert T['vacant']=={8:1,9:1,10:4}[n]
  assert T['u1 occupied']=={8:1,9:1,10:0}[n]
  assert T['u0 occupied']=={8:2,9:5,10:3}[n]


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




def pair(u,v):
    return tuple(sorted((u,v)))

def find(C,E,G,M):
    for b in range(7):
        N=[sum(e)-b for e in G if b in e]
        for f in N:
            for a in set(N)-{f}:
                if pair(f,a) in G+M:continue
                for p,q in G:
                    for i,j in ((p,q),(q,p)):
                        if len({a,b,i,j,f})<5:continue
                        if pair(i,f) not in M or pair(b,j) not in M:continue
                        if any(v in G+M for v in [pair(b,i),pair(f,j),pair(a,j)]):continue
                        # P and A on same side of BF
                        lo,hi=pair(b,f)
                        if (lo<i<hi)!=(lo<a<hi):continue
                        for x in C[b]&C[i]:
                            for y in C[f]&C[j]:
                                if pair(x,y) not in E or y in C[a]:continue
                                for v in C[a]&C[f]:
                                    if len({v,x,y})==3:
                                        return i,b,j,f,a,x,y,v


def check(n,t,C,E,G,M,trap):
 assert t<=1 and len(E) in (4,5)
 N=[{sum(e)-i for e in G if i in e} for i in range(7)]
 L=[{sum(e)-i for e in G+M if i in e} for i in range(7)]
 H=[(i,*sorted(N[i])) for i in range(7) if len(N[i])==2]
 F=[(i,a,b) for i,a,b in H if set(C[a])&set(C[b])]
 if not F:
  assert len(G)==4 and G==((0,3),(0,4),(1,5),(2,6))
  assert M==((0,2),(1,4),(1,6),(2,5),(3,6))
  return 'vacant',H
 assert len(F)==1 and len(G) in (4,5)
 shared=set()
 gapsteps=[]
 for i in range(7):
  j=(i+1)%7
  if C[i][1]==C[j][0]:
   shared.add(pq(i,j))
   steps={u for u in [i,j] if C[u][0]!=C[u][1]}
   assert steps
   gapsteps.append(steps)
  else:
   assert j not in L[i] and C[i][1] not in C[j] and C[j][0] not in C[i]
 assert len(shared)==4+t
 i,a,b=F[0]
 assert (a,b) in shared and b not in L[a]
 # Fix diameter neighbors for cone charges. Each pair except ab
 # is in the cone budget at one endpoint if its length is minimal.
 from itertools import product
 D=next(d for d in product(*N) if all(d[u] not in N[v] or d[v] not in N[u]
   for u,v in combinations(range(7),2) if (u,v)!=(a,b)))
 # At most one shared boundary can fail to pay for one missing inner step.
 for j in range(7):assert sum(S=={j} for S in gapsteps)<=1
 if t==1:
  p,q,r,s,x,y=trap
  assert pq(p,q) in shared and pq(r,s) in shared and len(G)==4
  return 'u1 occupied',(F,D)
 return 'u0 occupied',(F,D)

f=16
raw=outer(5)
O={5:sorted(set(outercanon(*q) for q in raw))}
assert len(raw)==161 and len(O[5])==16
print({r:len(v) for r,v in O.items()},flush=True)
for n in range(8,27-f):run(n,f,O,list(combinations(range(n),2)))

