"""Four pairs, sixteen spokes. Also read strict five-pair fifteen-spoke residual labels."""
from pathlib import Path
from ast import literal_eval
from hashlib import sha256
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
     if tag=='left' and 2 in A:
      if (w:=wing(tuple(map(set,C)),E,G,M)):tag='wing'
     if tag=='left' and set(A)&{1,2}:
      L=tuple(map(set,C))
      Sel=[v for k,v in instances(L,E,G,M) if k==2 or (k==1 and pair(v[1],v[2]) in M)]
      if (w:=extra(L,E,G,M,Sel)):tag='extra full' if 2 in A else 'extra half'
     if tag=='left':
      tag,w=cone(n,t,C,E,G,M,A)
      if tag=='residual':
       remain[t,tuple(sorted(A))]+=1
       if '--residual' in sys.argv:print(n,t,C,E,G,M,'|',tuple(sorted(A)))
     if '--ledger' in sys.argv:print(n,t,C,E,G,M,'|',A,tag,w)
     T[tag]+=1
  print('incidences',n,sum(T.values()),sorted(T.items()),flush=True)
  totals.update(T)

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
        if not (len({x,y,z,w})==4 and len(union)==6):continue
        if not (set(C[a])&set(C[b])=={x} and set(C[c])&set(C[f])=={y}):continue
        if not (set(C[p])&set(C[b])=={z} and set(C[q])&set(C[f])=={w}):continue
        if not ({e for e in G if set(e)<=union}=={pq(a,c),pq(b,f),pq(p,q)}):continue
        if not ({e for e in M if set(e)<=union}=={pq(a,f),pq(b,c),pq(p,f),pq(b,q)}):continue
        if not ({e for e in E if set(e)<={x,y,z,w}}=={pq(x,y),pq(z,w)}):continue
        if not (sum(len(set(C[i])&{x,y,z,w}) for i in union)==8):continue
        # pivots B,F with A and P on opposite sides of BF.
        if not ((b<a<f)!=(b<p<f)):continue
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


from itertools import permutations

def pair(i,j):
    return tuple(sorted((i,j)))

def wing(C,E,G,M):
    for p,b,q,f,c,s in permutations(range(7),6):
        if any(pair(i,j) not in G for i,j in [(p,q),(b,f),(c,s)]):continue
        if any(pair(i,j) not in M for i,j in [(p,f),(b,q),(c,f),(b,s)]):continue
        if any(pair(i,j) in G+M for i,j in [(p,b),(q,f),(b,c),(s,f),(p,c),(s,q),(c,q),(s,p)]):continue
        i,j=pair(b,f)
        if (i<p<j)==(i<c<j):continue
        for x in C[b]&C[p]:
            for y in C[q]&C[f]:
                if pair(x,y) not in E:continue
                for w in C[b]&C[c]:
                    if len({x,y,w})==3:return (p,b,q,f,c,s,x,y,w)

def instances(C,E,G,M):
    for p,b,q,f in permutations(range(7),4):
        if pair(p,q) not in G or pair(b,f) not in G:continue
        if pair(p,b) in G+M or pair(q,f) in G+M:continue
        if pair(b,q) in G or pair(p,f) in G:continue
        k=int(pair(b,q) in M)+int(pair(p,f) in M)
        for x in C[b]&C[p]:
            for y in C[q]&C[f]:
                if pair(x,y) in E:yield k,(p,b,q,f,x,y)

def extra(C,E,G,M,T):
    for p,b,q,f,x,y in T:
        for u,v in permutations(set(range(7))-{p,b,q,f},2):
            if pair(u,v) not in G or pair(u,q) not in M:continue
            low=[(p,u),(q,v),(p,v),(b,u),(f,u)]
            if any(pair(*a) in G+M for a in low):continue
            l,r=pair(p,q)
            if (l<b<r)==(l<u<r):continue
            for z in C[p]&C[u]:
                for w in C[q]:
                    if pair(z,w) not in E or len({x,y,z,w})!=4:continue
                    low=[(q,x),(p,y),(q,z),(u,y),(f,z),(u,x),(b,z),
                         (p,w),(b,w),(u,w),(f,w)]
                    if any(t in C[h] for h,t in low):continue
                    return p,b,q,f,u,v,x,y,z,w


from itertools import product
from functools import lru_cache

def cone(n,t,C,E,G,M,A):
    Rset=set(sum(E,()))
    U=set(range(n))-set(sum(C,()))
    assert len(U)==t
    N=[{sum(e)-i for e in G if i in e} for i in range(7)]
    P=[(i,*sorted(N[i])) for i in range(7) if len(N[i])==2]
    O=[(i,a,b) for i,a,b in P if set(C[a])&set(C[b])]
    assert U<=Rset and t<=1
    if not O:return 'residual',None
    assert all(pq(a,b) not in G+M for i,a,b in O)
    assert any(not set(d)&set(e) and all(pq(i,j) not in G for i in d for j in e)
               for d,e in combinations(G,2))
    F=tuple(i for i,a,b in P if (i,a,b) not in O)
    # Each tuple in single gives one possible exemption and a charging map.
    single=[]
    for i,a,b in O:
        for f in product(*N):
            if all(f[x] not in N[y] or f[y] not in N[x] or (x,y)==(a,b)
                   for x,y in combinations(range(7),2)):
                single.append((i,a,b,f))
                break
    witness=next(((i,a,b,j,sum(e)-j) for i,a,b in O for j in set(C[a])&set(C[b])
                  for e in E if j in e and sum(e)-j not in C[a]+C[b]),None)
    adj=next((w for w in single if any((C[x][1]-C[x][0])%n==1 for x in w[1:3])),None)
    if adj and (2 in A or witness):
        return 'one cone',(adj,witness)
    if 2 in A or witness:
        cap=best(G,M,F,True)
        assert cap<=7
        return 'multi cone',(F,cap,witness)
    assert adj
    cap=best(G,M,F,False)
    assert cap<=7
    return 'tight flank',(adj,F,cap)

@lru_cache(None)
def best(G,M,F,full):
    N=[{sum(e)-i for e in G if i in e} for i in range(7)]
    sides=[(i,j) for i,j in combinations(range(7),2) if (i,j) not in G+M]
    if full:
        sides=[(i,j) for i,j in sides if all(pq(i,v) in G+M for v in N[j])
                    and all(pq(j,v) in G+M for v in N[i])]
    def visit(A,k):
        mixed=0
        for i in range(7):
            w=max(sum(i in e and v not in N[sum(e)-i] for e in A) for v in N[i])
            if w>1:return 0
            if not w and i not in F:mixed+=1
        return max([len(A)+mixed]+[visit(A+[sides[j]],j+1) for j in range(k,len(sides))])
    return visit([],0)


totals=Counter();remain=Counter()
f=16
raw=outer(4)
O={4:sorted(set(outercanon(*q) for q in raw))}
assert len(raw)==420 and len(O[4])==37
print({r:len(v) for r,v in O.items()},flush=True)
for n in range(8,27-f):run(n,f,O,list(combinations(range(n),2)))

print('totals',sum(totals.values()),sorted(totals.items()))
print('left by t and marks',sorted(remain.items()))

assert sum(totals.values())==5095
assert remain=={(0,()):3,(0,(2,)):46,(0,(1,)):2,(1,(1,)):8,(1,(2,)):4}
data=Path(sys.argv[1]).read_text()
assert sha256(data.encode()).hexdigest()=='edb3fc02772cae7608055fa0444effa10820a9d1349fd146499d54721d50a535'
T=Counter();L=Counter()
for line in data.splitlines():
    if ' | ' not in line:continue
    b,t,body=line.split(' | ')[0].split(' ',2)
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    C=tuple(map(set,C))
    W=[v for k,v in instances(C,E,G,M) if k==2]
    A=extra(C,E,G,M,W)
    T[int(b),bool(A)]+=1
    if '--ledger' in sys.argv:print(line,A)
    if not A:
        L[int(t),bool(W)]+=1
        if '--residual' in sys.argv:print(line)
print('five-pair extra full',sorted(T.items()))
print('five-pair residual by unsupported, full',sorted(L.items()))
assert sum(T.values())==290 and sum(L.values())==178 and L[0,False]==2

