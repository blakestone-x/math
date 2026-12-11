#!/usr/bin/env python3
"""A250582 exact certificate. Python3 standard library only."""
from itertools import product
q=[1,-8,20,5,-113,184,13,-366,407,-49,-244,210,-59,-7,7,-1]
forbidden={(0,1,0,0),(1,0,0,0),(1,0,1,0),(1,0,1,1),(1,1,0,0),(1,1,1,0)}
assert forbidden=={p for p in product(range(2),repeat=4) if max(p[:2])>max(p[2:]) or min(p[0],p[2])>min(p[1],p[3])}
def graph(width):
 rows=list(product(range(2),repeat=width))
 # Explicit mask encoding, rather than relying on itertools order.
 rows=sorted(rows,key=lambda r:sum(x<<j for j,x in enumerate(r)))
 edges=[];independent=[]
 for a,A in enumerate(rows):
  for b,B in enumerate(rows):
   if all(max(A[j],A[j+1])<=max(B[j],B[j+1]) and min(A[j],B[j])<=min(A[j+1],B[j+1]) for j in range(width-1)):edges.append((a,b))
   if all((A[j],A[j+1],B[j],B[j+1]) not in forbidden for j in range(width-1)):independent.append((a,b))
 assert edges==independent
 return edges
def act(v,edges):
 z=[0]*len(v)
 for a,b in edges:z[b]+=v[a]
 return z
E=graph(8)
assert len(E)==1428
print('PASS two transition constructions: 256 states,65536 pairs,1428 edges')
V=[[1]*256]
for n in range(275):V.append(act(V[-1],E))
a=list(map(sum,V))
source=[1428,4009,9346,20510,44104,94623,203560,441215,963419,2122436,4711190,10539254,23725417,53732313,122262118,279395064,640562123,1472887183,3394038277,7835913688,18116152652,41934181304,97151672669,225248699646]
assert a[1:25]==source
print('PASS all24 canonical terms')
w=[sum(q[j]*V[20-j][i] for j in range(16)) for i in range(256)]
sparse={85:-1,170:-1,234:1,245:1,251:-1,252:-1,254:1,255:1}
assert w==[sparse.get(i,0) for i in range(256)]
assert act(w,E)==w and sum(w)==0
print('PASS w20 sparse coordinates',sorted(sparse.items()))
print('PASS M*w=w and sum(w)=0: inductive all-index certificate')
res=[sum(q[j]*a[n-j] for j in range(16)) for n in range(15,276)]
assert res[:5]==[115,53,-60,-10,5]
assert res[5:]==[0]*256
print('PASS onset residuals n15..19',res[:5])
print('PASS independent Cayley-Hamilton window: n20..275,256 exact zeros')
p=[sum(q[j]*a[n-j] for j in range(min(n,15)+1)) for n in range(20)]
assert p==[256,-620,-2295,7114,4134,-27271,11784,37632,-38590,-9042,25142,-6090,-2475,-400,620,115,53,-60,-10,5]
print('GF NUMERATOR',p)
checked=0
for width in range(1,5):
 edges=graph(width);v=[1]*(1<<width)
 for h in range(1,5):
  if h>1:v=act(v,edges)
  count=0
  for bits in product(range(2),repeat=h*width):
   grid=[bits[i*width:(i+1)*width] for i in range(h)]
   # Check the original full monotonicity rather than only adjacent tests.
   ok=all(max(grid[i][j],grid[i][j-1])<=max(grid[k][j],grid[k][j-1]) for j in range(1,width) for i in range(h) for k in range(i+1,h))
   ok=ok and all(min(grid[i][j],grid[i-1][j])<=min(grid[i][k],grid[i-1][k]) for i in range(1,h) for j in range(width) for k in range(j+1,width))
   count+=ok
  assert count==sum(v),(h,width,count,sum(v))
  checked+=1
print('PASS literal full-monotonicity enumeration on',checked,'grid dimensions through4x4')
print('ALL CHECKS PASSED')
