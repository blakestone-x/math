from collections import Counter
from itertools import combinations_with_replacement

def ideals(shape):
 if not shape:yield ();return
 a,*rest=shape
 for x in ideals(tuple(rest)):
  for i in range(x[0] if x else 0,a+1):yield (i,)+x

def recurrence(shape,x,suppress=False):
 g=[v+1 if v<w and (i==0 or x[i-1]>v) and not(suppress and i==0) else 0 for i,(v,w) in enumerate(zip(x,shape))]
 m=0
 for i in range(len(g)-1,-1,-1):m=max(m,g[i]);g[i]=m
 return tuple(g)
def wt(x):return sum(a>b for a,b in zip(x,x[1:]+(0,)))

def literal(shape):
 cells=[(i,j) for i,row in enumerate(shape) for j in range(row)]
 pos={c:1<<i for i,c in enumerate(cells)}
 preds=[sum(pos[z] for z in ((i-1,j),(i,j-1)) if z in pos) for i,j in cells]
 succs=[sum(pos[z] for z in ((i+1,j),(i,j+1)) if z in pos) for i,j in cells]
 down=[sum(1<<k for k,(u,v) in enumerate(cells) if u<=i and v<=j) for i,j in cells]
 encode=lambda x:sum(pos[(i,j)] for i,r in enumerate(x) for j in range(r))
 def row(x):
  y=0
  for k,b in enumerate(down):
   if not(x>>k&1) and x&preds[k]==preds[k]:y|=b
  return y
 def weight(x):return sum((x>>k&1) and not x&su for k,su in enumerate(succs))
 return encode,row,weight
def cycles(perm):
 seen=set()
 for x in perm:
  if x in seen:continue
  cy=[];y=x
  while y not in seen:seen.add(y);cy.append(y);y=perm[y]
  assert y==x
  yield cy

def audit(shape):
 a,*tail=shape;k=len(shape);tail=tuple(tail);S=list(ideals(tail));Q={x:recurrence(tail,x) for x in S};D={x:recurrence(tail,x,True) for x in S}
 assert set(Q.values())==set(S)
 cycindex={};cycdata=[]
 for cy in cycles(Q):
  pre=[[0]*k]
  for x in cy:
   p=pre[-1].copy();p[wt(x)]+=1;pre.append(p)
  idx=len(cycdata);cycdata.append((cy,pre))
  for j,x in enumerate(cy):cycindex[x]=(idx,j)
 def jump(x,d):
  idx,j=cycindex[x];cy,_=cycdata[idx];return cy[(j+d)%len(cy)]
 def hist(x,d):
  idx,j=cycindex[x];cy,pre=cycdata[idx];l=len(cy);q,r=divmod(d,l);H=[q*z for z in pre[-1]]
  end=j+r
  if end<=l:return [v+b-a for v,a,b in zip(H,pre[j],pre[end])]
  return [v+b-a+c for v,a,b,c in zip(H,pre[j],pre[-1],pre[end-l])]
 F={};Hs={};enc,row,w=literal(shape)
 xs=list(ideals(shape)); full={enc(x):row(enc(x)) for x in xs}; assert len(full)==len(xs); assert set(full.values())==set(full)
 section={enc((a,)+x):x for x in S}
 for x in S:
  u=Q[x];u1=u[0] if u else 0
  H=[0]*(k+1);H[wt(x)+(a>(x[0] if x else 0))]+=1
  if u1==a:v=u;d=1
  else:
   d=a-u1-1;v=jump(D[u],d);H[wt(u)]+=1
   for j,c in enumerate(hist(D[u],d)):H[j+1]+=c
   d+=2
  F[x]=v;Hs[x]=H
  cur=enc((a,)+x);hh=[0]*(k+1)
  for j in range(d):
   if j:assert cur not in section
   hh[w(cur)]+=1;cur=full[cur]
  assert cur==enc((a,)+v) and H==hh
 assert set(F.values())==set(S)
 def summarize(hs):
  out=[0]*(k+1)
  for h in hs:
   for j,c in enumerate(h):out[j]+=c
  return tuple(out)
 predicted=[];actual=[];e=jump((0,)*len(tail),a-1);ep=None;ea=None
 for cy in cycles(F):
  h=summarize(Hs[x] for x in cy);predicted.append(h)
  if e in cy:ep=h
 for cy in cycles(full):
  h=Counter(w(x) for x in cy);hh=tuple(h[j] for j in range(k+1));actual.append(hh)
  if 0 in cy:ea=hh
 assert Counter(predicted)==Counter(actual) and ep==ea
 cur=0
 for j in range(a):assert cur not in section;cur=full[cur]
 assert section[cur]==e
 assert sum(sum(h) for h in Hs.values())==len(full)
 return len(full),len(S),len(actual)
counts=[0,0,0,0]
for k in range(1,7):
 for rev in combinations_with_replacement(range(1,7),k):
  shape=rev[::-1];n,s,o=audit(shape);counts[0]+=1;counts[1]+=n;counts[2]+=s;counts[3]+=o
print('shapes,states,section,orbits',*counts,'PASS')
