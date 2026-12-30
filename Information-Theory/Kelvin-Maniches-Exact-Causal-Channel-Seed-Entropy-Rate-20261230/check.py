from itertools import product
from math import log2,log,sqrt
from fractions import Fraction

def test(W,T):
  m,n=len(W),len(W[0]); D=sum(W[0]); assert all(sum(w)==D for w in W)
  paths=list(product(range(m),repeat=T)); ys=list(product(range(n),repeat=T)); R={}
  for x in paths:
    for y in ys:
      p=1
      for a,b in zip(x,y): p*=W[a][b]
      R[x,y]=p
  initial=R.copy(); weights=[]; accum={k:0 for k in R}; steps=0
  def back(x,y):
    if len(x)==T:return R[x,y],{}
    out={}; mins=[]
    for a in range(m):
      z=[back(x+(a,),y+(b,)) for b in range(n)]
      b=max(range(n),key=lambda j:z[j][0]); mins.append(z[b][0]); out[x+(a,)]=b; out.update(z[b][1])
    return min(mins),out
  while sum(R[paths[0],y] for y in ys)>0:
    mass=sum(R[paths[0],y] for y in ys); v,s=back((),()); assert v>0 and v*n**T>=mass
    before=sum(z>0 for z in R.values());
    for x in paths:
      y=tuple(s[x[:k]] for k in range(1,T+1)); R[x,y]-=v; accum[x,y]+=v; assert R[x,y]>=0
    assert sum(z>0 for z in R.values())<before
    assert all(sum(R[x,y] for y in ys)==mass-v for x in paths)
    if m==n==2 and T<=2:
      prefixes=[x[:k] for k in range(1,T+1) for x in product(range(m),repeat=k)]
      prefixes=list(dict.fromkeys(prefixes)); zmax=0
      # compare on residual before subtracting current tree
      for labels in product(range(n),repeat=len(prefixes)):
        ss=dict(zip(prefixes,labels)); vals=[]
        for x in paths:
          y=tuple(ss[x[:k]] for k in range(1,T+1)); vals.append(R[x,y]+(v if all(ss[x[:k]]==s[x[:k]] for k in range(1,T+1)) else 0))
        zmax=max(zmax,min(vals))
      assert zmax==v
    weights.append(v);steps+=1
  assert accum==initial and all(v==0 for v in R.values()) and sum(weights)==D**T
  H=sum(p/D**T*log2(D**T/p) for p in weights); h=max(-sum(p/D*log2(p/D) for p in w if p) for w in W); L=max(log2(D/p) for w in W for p in w if p)
  assert T*h-1e-10<=H<=T*h+L*sqrt(T*(1+log(2))/2)+1+log2(2.718281828459045)+1e-10
  assert H<=T*log2(n)+log2(2.718281828459045)+1e-10
  return steps,len(initial),H

fixtures=[([[1,3],[2,2]],t) for t in range(1,7)] + [([[0,4],[2,2]],t) for t in range(1,5)]+[([[1,2,3],[3,3,0]],t) for t in range(1,4)]+[([[1,3],[3,1],[2,2]],t) for t in range(1,4)]+[([[0,1],[1,0]],t) for t in range(1,5)]+[([[1,9],[2,8]],t) for t in range(1,5)]
for W,T in fixtures:
 print(W,T,*test(W,T))
print('PASS',len(fixtures))
