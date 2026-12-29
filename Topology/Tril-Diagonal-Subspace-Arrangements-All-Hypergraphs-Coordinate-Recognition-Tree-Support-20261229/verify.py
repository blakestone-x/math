#!/usr/bin/env python3
"""Exact finite-field exhaustive basis coverage against tree supports."""
from itertools import combinations,product
from collections import Counter

def rank(mat,p):
 A=[list(x) for x in mat];i=0
 if not A:return 0
 for j in range(len(A[0])):
  k=next((k for k in range(i,len(A)) if A[k][j]%p),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];u=pow(A[i][j]%p,-1,p);A[i]=[(v*u)%p for v in A[i]]
  for k in range(i+1,len(A)):
   c=A[k][j]%p
   if c:A[k]=[(v-c*w)%p for v,w in zip(A[k],A[i])]
  i+=1
  if i==len(A):break
 return i

def trees(m):
 if m==1:yield [];return
 for code in product(range(m),repeat=m-2):
  deg=[1]*m
  for x in code:deg[x]+=1
  E=[]
  for x in code:
   y=next(i for i in range(m) if deg[i]==1)
   E.append((x,y));deg[x]-=1;deg[y]-=1
  E.append(tuple(i for i in range(m) if deg[i]==1));yield E

def covers(S,H):
 mask=0
 for j,I in enumerate(H):
  if sum(s&I==s for s in S)==I.bit_count()-1:mask|=1<<j
 return mask

def main(m,p):
 H=[I for I in range(1<<m) if I.bit_count()>=2];T=[]
 for E in trees(m):
  S=[(1<<i)|(1<<j) for i,j in E];T.append(covers(S,H))
 V=[]
 for v in product(range(p),repeat=m-1):
  if not any(v):continue
  if next(x for x in v if x)!=1:continue # projective normalization
  w=v+((-sum(v))%p,);V.append((v,sum((1<<j) for j,x in enumerate(w) if x)))
 B=set();count=0
 for vs in combinations(V,m-1):
  X=[x for x,s in vs]
  if rank(X,p)!=m-1:continue
  S=[s for x,s in vs];M=covers(S,H);B.add(M);count+=1
  assert any(M&~t==0 for t in T),(m,p,X,M)
 assert set(T)<=B
 print(f'p={p}, m={m}: {count} projective bases, {len(T)} labelled trees, {len(H)} possible hyperedges, all masks covered',flush=True)
 return count
if __name__=='__main__':
 total=sum(main(m,p) for p,ms in [(2,[2,3,4,5]),(3,[2,3,4])] for m in ms)
 print(f'{total} projective bases tested; simultaneous criterion holds for every hyperedge family in all seven field/size cases')
