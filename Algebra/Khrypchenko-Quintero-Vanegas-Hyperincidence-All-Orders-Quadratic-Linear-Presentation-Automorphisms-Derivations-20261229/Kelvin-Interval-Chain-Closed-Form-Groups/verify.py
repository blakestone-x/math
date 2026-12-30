from itertools import product, combinations_with_replacement
from collections import Counter
from math import comb
import sympy as S

def e(a,b,j,d):return (a,)*j+(b,)*(d-j)
def g(a,b,j,d):
 z={e(a,b,j,d):1}
 if j>1:z[e(a,b,j-1,d)]=-1
 return z
def mult(A,B,d):
 z=Counter()
 for x,c in A.items():
  for y,h in B.items():
   if x[-1]!=y[0]:continue
   for s in range(1,d):z[x[:s]+y[s:]]+=c*h
   for s in range(1,d-1):z[x[:s]+(y[0],)+y[s+1:]]-=c*h
 return {a:b for a,b in z.items() if b}
paths=nonzero=zero=matrices=0
for d in range(2,7):
 for l in range(1,5):
  basis=[(0,*t,l) for t in combinations_with_replacement(range(l+1),d-2)]
  cols=[]
  for labels in product(range(1,d),repeat=l):
   z={(0,)*d:1}
   for i,j in enumerate(labels):z=mult(z,g(i,i+1,j,d),d)
   seq=[j for j in labels if j>1]
   good=all(a<b for a,b in zip(seq,seq[1:]))
   assert bool(z)==good
   paths+=1
   if good:
    nonzero+=1;cols.append([z.get(t,0) for t in basis])
   else:zero+=1
  assert len(cols)==len(basis)==comb(l+d-2,d-2)
  assert abs(S.Matrix(cols).det())==1
  matrices+=1

# Exhaustive GL_m(F2) pair test against triangular stabilizer conditions.
def invertible(rows,m):
 x=list(rows)
 for c in range(m):
  j=next((i for i in range(c,m) if x[i]>>c&1),None)
  if j is None:return False
  x[c],x[j]=x[j],x[c]
  for i in range(c+1,m):
   if x[i]>>c&1:x[i]^=x[c]
 return True
def left(A,m):
 return all(not(A[a]>>i&1) for i in range(1,m) for a in range(i))
def right(B,m):
 return all(not(B[b]>>j&1) for j in range(1,m) for b in range(m) if b==0 or b>j)
def preserves(A,B,m):
 for i in range(1,m):
  for j in range(1,i+1):
   for a in range(m):
    for b in range(m):
     if a==0 or b==0 or a<b:
      if (A[a]>>i&1) and (B[b]>>j&1):return False
 return True
pairs=accepted=0
for m in (2,3):
 G=[A for A in product(range(1<<m),repeat=m) if invertible(A,m)]
 for A in G:
  for B in G:
   x=preserves(A,B,m)
   assert x==(left(A,m) and right(B,m))
   pairs+=1;accepted+=x
print(dict(path_words=paths,nonzero=nonzero,zero=zero,unimodular_changes=matrices,GL_pairs=pairs,accepted_pairs=accepted))
