"""Exact planar obstruction, with rational collapsed moment vectors. Reads the same JSON as gram.py."""
import itertools,json,sys,random
from fractions import Fraction
from pathlib import Path
from collections import Counter
# Declares rank_and_count's cubic-matrix setup without consuming standard input.
source=Path(__file__).with_name('gram.py').read_text().split('o=json.load(sys.stdin)')[0]
source=source.replace('def rank_and_count(row):','def rank_and_count(row,defect):')
st=source.index(' for trial in range(1,501):')
en=source.index('  for pi,sign in perms:',st)
source=source[:st]+''' seq=[(r,t) for r in C for t in C];rng.shuffle(seq)
 for trial,(R,T) in enumerate(seq,1):
  v=[0]*len(M)
'''+source[en:]
source=source.replace('if len(piv)==len(M):return len(piv),trial','if len(piv)+defect==len(M):return len(piv),trial').replace('return len(piv),500','return len(piv),len(seq)')
exec(source)
def rank_le2(G):
 piv={}
 for v in G:
  for i in range(len(v)):
   if not v[i]:continue
   if i not in piv:
    a=v[i];piv[i]=[Fraction(x,a) for x in v]
    if len(piv)>2:return False
    break
   a=v[i];p=piv[i];v=[x-a*y for x,y in zip(v,p)]
 return True
def binary(row):
 edges=dict(zip(E,row));z=[]
 for b in itertools.product(range(2),repeat=8):
  if not any(b):continue
  def d(i,j):return 0 if i==j else b[edges[tuple(sorted((i,j)))]-1]
  W=[i for i in range(V) if i!=O]
  A=[[d(O,i)+d(O,j)-d(i,j) for j in W] for i in W]
  if rank_le2(A):z.append(b)
 return z
def dim(z):
 piv={}
 for b in z:
  w=[b[i-1]*b[j-1]*b[k-1] for i,j,k in M]
  for j in range(len(w)):
   if w[j]%P==0:continue
   x=w[j]%P
   if j not in piv:
    c=pow(x,-1,P);piv[j]=[c*t%P for t in w];break
   w=[(u-x*v)%P for u,v in zip(w,piv[j])]
 return len(piv)
def one(l):
 z=binary(l);r=dim(z);s,n=rank_and_count(l,r)
 return dict(degenerate=z,dimension=r,rank=s,minorRows=n,closed=s+r==120)
o=json.load(sys.stdin);assert all(v[0] for v in o['chambers']);print(json.dumps([one(l) for l in o['labels']]))
