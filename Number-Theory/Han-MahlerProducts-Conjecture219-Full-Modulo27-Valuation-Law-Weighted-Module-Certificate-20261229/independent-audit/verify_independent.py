import numpy as np
from scipy.sparse import coo_matrix
from collections import defaultdict,deque
from itertools import product
from math import prod
import sympy as sp

# Independent tuple-exponent polynomial implementation, no bit-packed indices.
def add(A,B,m,sign=1):
 C=defaultdict(int,A)
 for e,v in B.items(): C[e]=(C[e]+sign*v)%m
 return {e:v%m for e,v in C.items() if v%m}
def mul(A,B,m):
 C=defaultdict(int)
 for e,v in A.items():
  for f,w in B.items(): C[tuple(a+b for a,b in zip(e,f))]+=v*w
 return {e:v%m for e,v in C.items() if v%m}
def power(A,k,m):
 C={tuple(0 for _ in next(iter(A))):1}
 for _ in range(k): C=mul(C,A,m)
 return C
def shift(A,s):return {tuple(a+b for a,b in zip(e,s)):v for e,v in A.items()}

rho=[1,-1,0,0,1,3,2]
tr={(b,t):[] for b in range(3) for t in range(-4,1)}
for b,t in tr:
 for j,c in enumerate(rho):
  if c and (b+t-j)%3==0:
   u=(b+t-j)//3
   assert -4<=u<=0
   tr[b,t].append((u,c))

class RRep:
 def __init__(self,Q,inputs,modulus,bounds):
  self.mod=modulus;self.b=bounds;self.nd=len(bounds)-1;self.N=5*prod(x+1 for x in bounds)
  M=1 if modulus==3 else 3
  self.Qpow=power(Q,2*M,modulus);self.trans={}
  self.init=[]
  for terms in inputs:
   w=np.zeros(self.N,dtype=np.int64)
   for P,mahler in terms:
    U=mul(P,power(Q,M-1,modulus),modulus)
    for e,c in U.items():
     assert all(a<=b for a,b in zip(e,bounds))
     for t,v in mahler:w[self.index(e,t)]+=c*v
   self.init.append(w%modulus)
  self.finishidx=self.index((0,)*len(bounds),0)
 def index(self,e,t):
  v=0
  for a,b in zip(e,self.b):
   assert 0<=a<=b
   v=v*(b+1)+a
  return 5*v+t+4
 def matrix(self,d):
  if d in self.trans:return self.trans[d]
  rr=[];cc=[];ss=[]
  # Filter Qpow by visible residues, then accumulate ordinary sparse matrix.
  groups=defaultdict(list)
  for e,c in self.Qpow.items():groups[tuple(a%3 for a in e[:-1])].append((e,c))
  for I in product(*(range(b+1) for b in self.b)):
   for J,c in groups[tuple((a-b)%3 for a,b in zip(d,I))]:
    K=tuple((a+b)//3 for a,b in zip(I,J)); h=(I[-1]+J[-1])%3
    assert all(a<=b for a,b in zip(K,self.b))
    for t in range(-4,1):
     i=self.index(I,t)
     for u,s in tr[h,t]:
      rr.append(i);cc.append(self.index(K,u));ss.append(c*s)
  # Signed rho and positive polynomials; int64 exact.
  T=coo_matrix((np.array(ss,dtype=np.int64),(rr,cc)),shape=(self.N,self.N)).tocsr()
  self.trans[d]=T;return T
 def step(self,w,d):return np.asarray(w@self.matrix(d))%self.mod
 def output(self,w):
  for _ in range(2):w=self.step(w,(0,)*self.nd)
  return int(w[self.finishidx])

def closure(seeds, alphabet, step, output, accept,mod):
 # Independent closure: retain both a torsion and a unit pivot at every index
 # and NEVER replace/reinsert rows or schedule an annihilator. This is a
 # deliberately weaker membership reducer but sufficient for span invariance.
 piv=defaultdict(dict); queue=deque();counts=defaultdict(int)
 def insert(w,s):
  w=w.copy()%mod
  for i in np.flatnonzero(w): # dynamic updates can add later entries: use loop below instead.
   break
  else:return
  i=int(i)
  while i<len(w):
   a=int(w[i])
   if a:
    v=1 if a%3 else 3
    B=piv[s].get((i,1))
    if B is not None:
     w=(w-a*B)%mod
    elif v==3 and (i,3) in piv[s]:
     w=(w-(a//3)*piv[s][i,3])%mod
    else:
     factor=pow(a,-1,mod) if v==1 else (1 if a==3 else 2)
     w=w*factor%mod
     piv[s][i,v]=w;counts[s]+=1;queue.append((w,s))
     if accept(s):assert output(w,s)==0,(s,i,output(w,s))
     return
   i+=1
 for w,s in seeds:insert(w,s)
 while queue:
  w,s=queue.popleft()
  for a in alphabet:
   v,t=step(w,s,a);insert(v,t)
 return dict(counts)

def scalar(mod):
 M=1 if mod==3 else 3
 t={(0,0):1,(0,2):1,(0,3):-1}
 Q=add({(0,0):1,(2,0):1},shift(t,(1,0)),mod,-1)
 P=add({(0,0):-2},shift(t,(1,0)),mod)
 A=RRep(Q,[[(P,[(-2,1)])]],mod,(2*M,3*M))
 N=A.N
 def trans(w,d):
  u=np.zeros(2*N,dtype=np.int64)
  for c in range(2):
   a=(2*d+c)%3;b=(2*d+c)//3
   u[b*N:(b+1)*N]+=A.step(w[c*N:(c+1)*N],(a,))
  return u%mod
 def out(w):
  for _ in range(2):w=trans(w,0)
  return int(-w[A.finishidx]%mod)
 start=np.r_[A.init[0],np.zeros(N,dtype=np.int64)]
 if mod==3:
  for d in range(3):
   seed=np.r_[trans(start,d),1]
   print("scalar3,d=",d,closure([(seed,0)],range(3),lambda w,s,a:(np.r_[trans(w[:-1],a),w[-1]],0),lambda w,s:(out(w[:-1])+d*w[-1])%3,lambda s:True,3),flush=True)
 else:
  # zero comparator initially after first zero; states A/B/latched +3/+6
  tab=np.array([[1,2,3],[1,3,2],[2,2,2],[3,3,3]])
  def step(w,s,d):
   y=np.zeros(4,dtype=np.int64)
   for i in range(4):y[tab[i,d]]+=w[-4+i]
   return np.r_[trans(w[:-4],d),y%9],0
  def output(w,s):return (out(w[:-4])-3*w[-2]-6*w[-1])%9
  seed=np.r_[trans(start,0),1,0,0,0]
  print('scalar9',closure([(seed,0)],range(3),step,output,lambda s:True,9),flush=True)

def cross():
 z=sp.Symbol('z');K=lambda a:sp.Poly(a,z,modulus=3)
 digs=[K(a) for a in [z*z+z+1,-z-1,-z-1,-z,z+1,-z,-z-1,-z-1,-z*z-z-1]]
 qs=[K(1)];prev=K(0)
 for j in range(16):
  a=digs[0 if j==0 else 1+(j-1)%8]
  q=a*qs[-1]+prev;prev=qs[-1];qs.append(q)
 def basis(l,i):
  return qs[8*l] if i==0 else K(z)*qs[8*l] if i==1 else qs[8*l+i-1]
 t={(0,0,0):1,(0,0,2):1,(0,0,3):-1};mod=9
 QY=add({(0,0,0):1,(2,0,0):1},shift(t,(1,0,0)),9,-1)
 QZ=add({(0,0,0):1,(0,2,0):1},shift(t,(0,1,0)),9,-1)
 Q=mul(QY,QZ,9)
 AP=add({(0,0,0):-2},shift(t,(0,1,0)),9)
 combos=[[(0,1)],[(2,1),(3,-1)],[(4,1),(5,-1)],[(6,1),(4,1)],[(8,1),(7,1)]]
 inputs=[]
 for c in combos:
  terms=[]
  for e in range(3):
   pols=[]
   for l in range(2):
    D=defaultdict(int)
    for i,a in c:
     # Each basis individually lifted to coefficients in 0,1,2, before signed sum.
     for (j,),v in basis(l,i).terms():
      if j%3==e:D[(0,0,(j-e)//3)]+=a*(int(v)%3)
    pols.append({x:v%9 for x,v in D.items() if v%9})
   P0,P1=pols
   P=add(P0,shift(add(P1,mul(t,P0,9),9,-1),(1,0,0)),9)
   P=mul(P,AP,9)
   terms.append((P,tr[e,-1]))
  inputs.append(terms)
 b=20
 A=RRep(Q,inputs,9,(6,6,b))
 seeds=[]
 for x in A.init:
  for l in range(3):seeds.append((A.step(x,(l,0)),0 if l==0 else 1))
 def step(w,s,a):
  l,k=a
  return A.step(w,a),-1 if l<k else 1 if l>k else s
 print('cross N',A.N,flush=True)
 print('cross',closure(seeds,list(product(range(3),repeat=2)),step,lambda w,s:A.output(w),lambda s:s==-1,9),flush=True)

if __name__=='__main__':
 scalar(3);scalar(9);cross();print('INDEPENDENT MODULE CLOSURE PASSED')
