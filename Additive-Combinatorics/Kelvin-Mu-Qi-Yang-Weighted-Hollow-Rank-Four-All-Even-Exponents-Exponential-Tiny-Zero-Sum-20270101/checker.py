import numpy as np
from itertools import product
from functools import reduce
from math import gcd
def cone():
 rows=[]
 for i in range(3):
  for sg,sg4 in product([1,-1],repeat=2):
   b=[0]*4;b[i]=sg;b[3]=sg4
   rows.append((tuple(b),False,(1-sg4)//2))
 for signs in product([1,-1],repeat=3):
  rows.append((signs+(0,),signs[0]==-1,(1-signs[1])//2))
 return [(b,tuple([b[0],b[1],(sum(b[:3])+3)//2,f]),light) for b,light,f in rows]
def block(q,m=2):
 n=m*q;rows=[]
 for b,pi,L in cone():
  a=np.array(b,dtype=int)%q;p=np.array(pi,dtype=int)
  g=tuple((a+q*((p-a)*pow(q,-1,m)%m))%n)
  rows.append((g,L))
 shift=np.array(rows[0][0]); H=[];L=[]
 for g,islight in rows:
  y=tuple((np.array(g)-shift)%n)
  (L if islight else H).append(y)
 assert len(H)==16 and len(L)==4 and (0,)*4 in H
 assert len(set(tuple(z%q for z in v) for v in H+L))==20
 assert len(set(tuple(z%2 for z in v) for v in H))==16
 def order(v):return n//reduce(gcd,v,n)
 assert all(order(v)==n for v in H if any(v))
 L=[tuple(m*z%n for z in v) for v in L]
 assert all(order(v)==q for v in L)
 assert len(set(H+L))==20
 return H,L
def check(q,m=2):
 n=m*q; H,L=block(q,m)
 S=[(g,1,n-1) for g in H if any(g)]+[(g,m,q-1) for g in L]
 D=[np.zeros((n,)*4,dtype=bool) for _ in range(n+1)]
 D[0][(0,)*4]=True;trans=0
 for g,w,cap in S:
  for _ in range(cap):
   for j in range(n,w-1,-1):
    D[j]|=np.roll(D[j-w],g,axis=(0,1,2,3));trans+=1
 weights=[j for j in range(1,n+1) if D[j][(0,)*4]]
 print(f'q={q} m={m} n={n} heavy={len(H)-1} light={len(L)} sequence_length={sum(c for _,_,c in S)} transitions={trans} reachable_states={sum(np.count_nonzero(v) for v in D)} zero_weights={weights}',flush=True)
 assert not weights
for q in [3,5,7,9]:check(q)
for q,m in [(3,4),(5,4),(3,8)]:check(q,m)
