"""Verify every geometric assertion of the nine-piece certificate exactly."""
import json,itertools
from math import gcd
from pathlib import Path
d=json.loads(Path(__file__).with_name('certificate.json').read_text())
N=d['n'];P=d['axial_vertices'];assert N==504 and len(P)==9
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def area(p):return sum(det(a,b) for a,b in zip(p,p[1:]+p[:1]))
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def sl(p):
 e=[sub(b,a) for a,b in zip(p,p[1:]+p[:1])]
 idx={(1,0):0,(0,1):1,(-1,1):2,(-1,0):3,(0,-1):4,(1,-1):5};v=[0]*6
 for x,y in e:
  g=gcd(abs(x),abs(y));assert g>0 and (x//g,y//g) in idx
  j=idx[x//g,y//g];assert v[j]==0;v[j]=g
 w=tuple(v);u=w[::-1];return min(*(w[i:]+w[:i] for i in range(6)),*(u[i:]+u[:i] for i in range(6)))
def sep(p,q):
 for w in (p,q):
  for a,b in zip(w,w[1:]+w[:1]):
   u=sub(b,a);xs=[det(u,v) for v in p];ys=[det(u,v) for v in q]
   if max(xs)<=min(ys) or max(ys)<=min(xs):return True
 return False
A=[]
for i,p in enumerate(P):
 assert all(isinstance(x,int) and isinstance(y,int) and max(abs(x),abs(y),abs(x+y))<=N for x,y in p)
 for j,(a,b) in enumerate(zip(p,p[1:]+p[:1])):
  for k,c in enumerate(p):
   if k not in (j,(j+1)%len(p)):assert det(sub(b,a),sub(c,a))>0
 assert 9*area(p)==6*N*N
 A.append(sl(p));print(i+1,'area',area(p),'shape',A[-1])
assert len(set(A))==9
assert len({tuple(sorted(x for x in a if x)) for a in A})==9
assert all(sep(p,q) for p,q in itertools.combinations(P,2))
assert sum(map(area,P))==6*N*N
print('PASS',N,len(P),area(P[0]),36)
