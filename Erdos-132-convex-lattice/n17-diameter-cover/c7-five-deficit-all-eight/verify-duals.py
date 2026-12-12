"""Exact dual certification of a virtual-angle contraction polytope filter."""
from fractions import Fraction as Q
from itertools import permutations
from pathlib import Path
import json

def zero(): return [0]*8
def plus(x,y): return [a+b for a,b in zip(x,y)]
def neg(x): return [-a for a in x]
def scale(k,x): return [k*a for a in x]
def sub(x,y): return plus(x,neg(y))
def v(i):
 a=zero();a[i]=1;return a
# Affine forms: last coordinate is constant; epsilon handled later.
A=scale(3,v(7));B=scale(5,v(7)); Z=zero()
def build(w,s,k):
 gap, chars=s.split(':')
 order=[0,1,2,3,4,6]
 if gap!='none':order.insert(int(gap),5)
 labels=[v(i) for i in order]
 rnk={i:j for j,i in enumerate(order)}
 # k counts the real levels lying below A, allowing equality either side.
 key=lambda a: k-.5 if a==A else -2 if a==Z else len(order)+2 if a==B else rnk[a.index(1)]
 rows={}
 def req(g,strict=False):
  t=tuple(g);rows[t]=max(rows.get(t,0),int(strict))
 for lhs,rhs in zip([Z]+labels,labels+[B]):req(sub(rhs,lhs),True)
 if k: req(sub(A,labels[k-1]))
 if k<len(order):req(sub(labels[k],A))
 wt=[w.count(str(i)) for i in range(5)]+[0,0,-15]
 req(wt);req(neg(wt))
 pairs=sorted({tuple(sorted((int(a),int(b)))) for a,b in zip(w,w[1:]+w[0])})
 spell={str(i):v(i) for i in range(5)}|{"X":v(5),"H":v(6)}
 observed=[(v(i),v(j),spell[t]) for (i,j),t in zip(pairs,chars)]
 for a,b,t in observed:
  req(sub(plus(a,t),B),True)
  req(sub(plus(b,t),B),True)
  req(sub(scale(2,B),plus(plus(a,b),t)),True)
  if a==b==t: req(sub(a,A));req(sub(A,a))
 observed +=[(Z,Z,B),(A,A,A),(B,B,Z)]
 for (a,b,t),(c,d,u) in permutations(observed,2):
  g=sub(u,t)
  for x,y in ((a,c),(b,d)):
   if key(y)>key(x):g=plus(g,sub(y,x))
  req(g)
 # q*x >= h, x includes epsilon last; Q*x and h integers.
 mat=[];rhs=[]
 for g,delta in rows.items():
  mat.append(tuple(-x for x in g[:7])+(delta,))
  rhs.append(g[7])
 return mat,rhs

def main():
 here=Path(__file__).resolve().parent
 data={tuple(a) for a in json.loads((here/'profiles.json').read_text())}
 cases=set()
 for w,s,k,source in json.loads((here/'compact-duals.json').read_text()):
  assert (w,s) in data and 0<=k<=7 and (w,s,k) not in cases
  cases.add((w,s,k))
  M,b=build(w,s,k)
  ray=[(i,Q(n,d)) for i,n,d in source]
  assert all(0<=i<len(b) and x>0 for i,x in ray)
  cols=[sum(x*M[i][j] for i,x in ray) for j in range(8)]
  h=sum(x*b[i] for i,x in ray)
  assert cols[:7]==[0]*7 and ((cols[-1]==1 and h<=0) or (cols[-1]==0 and h<0))
 rejected={(w,s) for w,s,k in cases}
 assert len(data)==167 and len(rejected)==5 and len(cases)==40
 print('exact chart certificates:',len(cases))
 print('profiles after contraction:',len(data)-len(rejected))
 for w,s in sorted(rejected):print(w,s)
if __name__=="__main__":main()
