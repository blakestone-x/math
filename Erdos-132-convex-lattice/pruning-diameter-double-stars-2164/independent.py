from fractions import Fraction as F
from itertools import product
def row(t):
 if t==1:return [(0,0,0)]
 if t==2:return [(u,u,u) for u in (0,1)]
 return [(e,f,e+f+k) for e,f,k in product([0,1],[0,1],range(t-2))]
bad=set();N=0;CT=0
for r in range(1,33):
 for s in range(1,r+1):
  u=r+s-2;pr=(r>1)+(s>1)
  top= [(r,s)] if u else []
  below=[t for t in ((r-1,s),(r,s-1)) if min(t)>0 and t!=(1,1)]
  loss=2*pr+len(top)+len(below)
  if loss>2*u:bad.add((r,s,loss))
  assert loss<=2*pr+[0,2,3][pr]
  for (e,f,g),(E,H,G) in product(row(r),row(s)):
   N+=1;ext=2*pr-e-E
   for unit in range(2):
    if unit and (not top or f or H):continue
    delta=ext+len(top)+(len(below) if unit else 0)
    assert max(0,2*u-delta)>=2*(max(g-1,0)+max(G-1,0))
    CT+=1
assert bad=={(2,1,3),(2,2,7),(3,2,7)}
print("exception pairs and bounds",sorted(bad))
print("endpoint/interior profiles",N,"unit-vs-d ledger cases",CT)
def e(t):
 d=t*t
 return ((1-d)/(1+d),2*t/(1+d))
def dist(a,b):return sum((x-y)**2 for x,y in zip(a,b))
T=[F(i,120) for i in range(1,70)]
R=[[dist((1-e(i)[0],e(i)[1]),e(j)) for j in T] for i in T]
for i,j in product(range(len(T)),repeat=2):
 assert 0<R[i][j]<1
 if i:assert R[i-1][j]>R[i][j]
 if j:assert R[i][j-1]>R[i][j]
print("exact normalized cross-spoke entries",len(T)**2)
