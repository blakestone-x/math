from fractions import Fraction as F
from itertools import combinations
from math import comb
import sympy as s
import random

def test(m,seed):
 r=random.Random(seed);n=10+m;d=2*m
 vals={(i,j):r.randrange(1,8) if j-i==m else r.randrange(-6,7) for i in range(1,40) for j in range(i,i+m+1)}
 t=lambda i,j:vals.get((min(i,j),max(i,j)),0)
 def L(k):return s.Matrix(m,m,lambda i,j:t(k+1+i,k+m+1+j))
 L0,L1=L(n),L(n+1);Id=s.eye(m);Z=s.zeros(m);J=Z.row_join(Id).col_join((-Id).row_join(Z));
 Om=lambda L:Z.row_join(L).col_join((-L.T).row_join(Z))
 Fm=s.zeros(d)
 for i in range(d-1):Fm[i+1,i]=1
 q=t(n+m+1,n+d+1)
 for i in range(d):Fm[i,d-1]=-s.Rational(t(n+m+1,n+i+1),q)
 assert Fm*Om(L1)*Fm.T==Om(L0)
 G=s.diag(Id,L1)*Fm.T*s.diag(Id,L0).inv()
 assert G.T*J*G==J
 I=list(combinations(range(d),m));I2=list(combinations(range(d),m-2)) if m>=2 else []
 W=s.Matrix([[G.extract(i,j).det() for j in I] for i in I]);
 if m>=2:
  # Lefschetz injection and contraction transpose with ordered wedge signs:
  Lf=s.zeros(len(I),len(I2));
  for j,Jj in enumerate(I2):
   for k in range(m):
    if k in Jj or k+m in Jj:continue
    q=(k,k+m)+Jj;sign=(-1)**sum(q[a]>q[b] for a in range(len(q)) for b in range(a+1,len(q)))
    Lf[I.index(tuple(sorted(q))),j]+=sign
  C=Lf.T; K=s.Matrix.hstack(*C.nullspace());assert Lf.rank()==len(I2);assert K.shape[1]==comb(2*m,m)-comb(2*m,m-2)
  M=K.row_join(Lf);assert M.det()!=0
  Pr=K*s.eye(K.shape[1]).row_join(s.zeros(K.shape[1],len(I2)))*M.inv()
  assert Pr*W==W*Pr
  ell=s.zeros(1,len(I));ell[0,I.index(tuple(range(m)))]=1
  assert ell*Pr==ell
 else:assert W.shape==(2,2)
 print('PASS rational symmetric width',m,'dimension',len(I),flush=True)
for m in [1,2,3]:test(m,1338+m)
