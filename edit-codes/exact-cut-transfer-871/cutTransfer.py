"""Exact unit-edit transfer across a common positional cut, with worked checks."""
from functools import lru_cache
from itertools import product, permutations, combinations
from pathlib import Path
import sys,collections
@lru_cache(None)
def ed(x,y):
 p=list(range(len(y)+1))
 for i,a in enumerate(x,1):
  r=[i]
  for j,b in enumerate(y,1):r.append(min(r[-1]+1,p[j]+1,p[j-1]+(a!=b)))
  p=r
 return p[-1]
def cut(x,y,c):
 for X,Y in [(x,y),(y,x)]:
  l,r=X[:c],X[c:];L,R=Y[:c],Y[c:];h=sum(i!=j for i,j in zip(l,L));k=sum(i!=j for i,j in zip(r,R))
  for i in range(c+1):
   s=l[c-i:];a=h-ed(l[:c-i],L)
   for j in range(len(R)+1):
    t=R[:j];b=k-ed(r,R[j:]);yield (a+b-ed(s,t),a+b-max(i,j),i,j,0 if X==x else 1,a,b,s,t)
def maxone(x,y):
 return max(sum(X[z]==Y[z+1] for z in range(i,j))-sum(X[z]==Y[z] for z in range(i,j+1))for X,Y in [(x,y),(y,x)]for i in range(len(X))for j in range(i,len(X)))
def trial(alphabet,n):
 W=[''.join(a)for a in product(alphabet,repeat=n)];count=0
 for w in W:
  for v in W:
   h=sum(x!=y for x,y in zip(w,v));d=ed(w,v)
   for c in range(n+1):
    assert h-max(z[0] for z in cut(w,v,c))==d;count+=1
 print('cut equalities',alphabet,n,count)
def audit_arrays(files):
 ns=collections.Counter(); examples={}
 for f in files:
  for l in Path(f).read_text().splitlines():
   if not l.startswith('CODE '):continue
   w=l.split()[1:]
   bound=[0]*5
   for x,y in combinations(w,2):
    assert ed(x[:6],y[:6])==sum(a!=b for a,b in zip(x[:6],y[:6]));assert ed(x[6:],y[6:])==sum(a!=b for a,b in zip(x[6:],y[6:]));assert maxone(x,y)<=1
    z=list(cut(x,y,6)); assert 10-max(t[0]for t in z)==ed(x,y)
    flags=[max(t[1] for t in z if t[2]==t[3]==1),max(t[0] for t in z if t[2]==t[3]==1),max(t[1] for t in z),max(t[0] for t in z if t[2]==t[3]),max(t[0]for t in z)]
    for i,flag in enumerate(flags):
     bound[i]=max(bound[i],flag)
     if flag>0 and i not in examples:examples[i]=(x,y,ed(x,y),next(t for t in z if (t[1] if i in (0,2) else t[0])==flag and (i not in (0,1)or t[2]==t[3]==1)and(i!=3 or t[2]==t[3])))
   ns[tuple(int(j>0) for j in bound)]+=1
 print('array shortfalls at (unphased11, phased11, unphasedall, phaseddiag, exact)',sorted(ns.items()))
 for k,v in sorted(examples.items()):print('strict example',k,*v)
if __name__=='__main__':
 if len(sys.argv)>1:audit_arrays(sys.argv[1:])
 else:trial('01',5);trial('012',3)
