from itertools import combinations
from collections import Counter
H=range(9)
edges=list(combinations(H,2))
idx={p:i for i,p in enumerate(edges)}
mask=lambda v: sum(1<<i for i in v)
def pair(i,j): return min(i,j),max(i,j)
def bits(x):
 while x:
  k=x&-x; x-=k; yield k.bit_length()-1
def alt(e,f):
 a,b=edges[e];c,d=edges[f]
 if len({a,b,c,d})<4 or (a<c<b)!=(a<d<b): return 0
 u,v,w,x=sorted((a,b,c,d))
 return (1<<idx[u,w])|(1<<idx[v,x])
D=[[alt(e,f) for f in range(36)] for e in range(36)]
compat=[mask(f for f in range(36) if not D[e][f]) for e in range(36)]
def subsets(todo,ok,nmin,nmax):
 def gen(todo,cur,k):
  if k>=nmin: yield cur
  if k==nmax: return
  while todo:
   bit=todo&-todo;todo^=bit
   yield from gen(todo&ok[bit.bit_length()-1],cur|bit,k+1)
 yield from gen(todo,0,0)
groups=[[idx[pair((k+s*a)%9,(k+s*b)%9)] for a,b in edges] for k in H for s in (-1,1)]
def act(x,p):return mask(p[k] for k in bits(x))
counts=Counter()
for G in subsets((1<<36)-1,compat,4,9):
 d=[set() for _ in H]
 for k in bits(G):
  a,b=edges[k];d[a].add(b);d[b].add(a)
 A={i for i in H if d[i]}
 if len(A)<8:continue
 orbit=[act(G,p) for p in groups]
 if G!=min(orbit):continue
 autos=[p for p,g in zip(groups,orbit) if G==g]
 B=sorted({j for i in A for j in (min(d[i],key=lambda u:(u-i)%9),max(d[i],key=lambda u:(u-i)%9))})
 g=[edges[k] for k in bits(G) if set(edges[k])<=set(B)]
 induced=False
 for e,f in combinations(g,2):
  Q=set(e+f)
  if len(Q)==4 and sum(set(p)<=Q for p in g)==2:induced=True
 cand=mask(e for e in range(36) if not G>>e&1 and all(D[e][f]&G==D[e][f] for f in bits(G)))
 ck=[mask(f for f in bits(cand) if not D[e][f] or D[e][f]&G) for e in range(36)]
 for M in subsets(cand,ck,6,7):
  if M!=min(act(M,p) for p in autos):continue
  assert len(B)>=5
  if not induced:assert len(B)==5 and all(len(d[i]&set(B))==2 for i in B)
  m=M.bit_count();counts['initial',m]+=1
  if m==6:continue
  flank={pair(*list(d[i]&set(B))) for i in B if len(d[i]&set(B))==2}
  for p in range(len(B)):
   C=(B+B)[p:p+4]
   if any(pair(i,j) in flank and not M>>idx[pair(i,j)]&1 for i,j in zip(C,C[1:])):continue
   counts['chain',len(A)]+=1
   outside=[edges[k] for k in bits(G|M) if not set(edges[k])&set(C)]
   if not outside or set.intersection(*map(set,outside)):continue
   Q=sorted(A);i=Q.index(C[0]);w=(Q+Q)[i:i+8]
   assert len(A)==8 and w[:4]==C and all(G>>idx[pair(w[j],w[j+4])]&1 for j in range(4))
   counts['cover passes',8]+=1
   counts['extra diameter pairs',G.bit_count()-4]+=1
print(sorted(counts.items()))
