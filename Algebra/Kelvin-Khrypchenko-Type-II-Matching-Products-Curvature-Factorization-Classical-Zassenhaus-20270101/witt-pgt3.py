# Exact finite-field rank diagnostics for the additive-index generalized Witt algebra.
from itertools import combinations
from collections import Counter
class Field:
 def __init__(self,p,degree,mod):
  self.p=p;self.d=degree;self.q=p**degree;self.mod=mod
  self.ds=[[(x//p**i)%p for i in range(degree)] for x in range(self.q)]
  self.add=[[self.pack([(a+b)%p for a,b in zip(x,y)]) for y in self.ds] for x in self.ds]
  self.neg=[self.pack([(-a)%p for a in x]) for x in self.ds]
  self.mul=[[self.mul_raw(x,y) for y in self.ds] for x in self.ds]
  self.inv=[None]+[next(y for y in range(1,self.q) if self.mul[x][y]==1) for x in range(1,self.q)]
 def pack(self,x):return sum(v*self.p**i for i,v in enumerate(x))
 def mul_raw(self,x,y):
  z=[0]*(2*self.d-1)
  for i,a in enumerate(x):
   for j,b in enumerate(y):z[i+j]+=a*b
  for k in range(len(z)-1,self.d-1,-1):
   for i,a in enumerate(self.mod):z[k-self.d+i]-=a*z[k]
  return self.pack([a%self.p for a in z[:self.d]])
def check(p,d,mod):
 F=Field(p,d,mod);q=F.q;A,N,M=F.add,F.neg,F.mul
 sub=lambda a,b:A[a][N[b]]
 pairs=list(combinations(range(q),2));cols={ab:i for i,ab in enumerate(pairs)}
 counts=Counter()
 for t in range(q):
  piv={}
  def rank_add(r):
   r={k:v for k,v in r.items() if v}
   while r:
    k=min(r);v=r[k]
    if k not in piv:
     piv[k]={i:M[x][F.inv[v]] for i,x in r.items()};return
    for j,x in piv[k].items():
     z=sub(r.get(j,0),M[v][x])
     if z:r[j]=z
     elif j in r:del r[j]
  for a,b,c in combinations(range(q),3):
   r={};s={}
   def ins(row,x,y,v):
    if x==y:return
    if x>y:x,y=y,x;v=N[v]
    k=cols[x,y];row[k]=A[row.get(k,0)][v]
   for x,y,z in [(a,b,c),(b,c,a),(c,a,b)]:
    ins(r,A[x][y],z,sub(y,x))
    ins(s,x,y,sub(z,A[A[x][y]][t]))
   rank_add(r);rank_add(s)
  counts[len(pairs)-len(piv)]+=1
 assert counts=={1:q},counts
 print('GF',q,'homogeneous matching dimensions',dict(counts),'total',q,'PASS')
for p,d,m in [(5,1,[0]),(7,1,[0]),(11,1,[0]),(13,1,[0]),(17,1,[0]),(5,2,[2,0]),(7,2,[1,0])]:check(p,d,m)
