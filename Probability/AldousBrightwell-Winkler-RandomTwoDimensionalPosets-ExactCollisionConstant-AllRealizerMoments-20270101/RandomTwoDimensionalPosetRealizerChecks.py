from itertools import permutations
from math import factorial
from fractions import Fraction
def direct_R(pi):
 n=len(pi); rank=[0]*n
 for i,x in enumerate(pi):rank[x]=i
 comp={(i,j) for i in range(n) for j in range(i+1,n) if rank[i]<rank[j]}
 count=0
 for tau in permutations(range(n)):
  pos=[0]*n
  for i,x in enumerate(tau):pos[x]=i
  if any(pos[i]>pos[j] for i,j in comp):continue
  indeg=[0]*n
  for i in range(n):
   for j in range(i+1,n):
    if (i,j) in comp or pos[i]>pos[j]:indeg[j]+=1
    else:indeg[i]+=1
  if len(set(indeg))==n:count+=1
 return count
def is_simple(pi):
 n=len(pi)
 return not any(max(pi[i:j])-min(pi[i:j])==j-i-1 for i in range(n) for j in range(i+2,n+1) if j-i<n)
def decomp_R(pi):
 n=len(pi)
 if n<=1:return 1
 cuts=[0]+[i for i in range(1,n) if max(pi[:i])<min(pi[i:])]+[n]
 if len(cuts)>2:
  return product(decomp_R(pi[a:b]) for a,b in zip(cuts,cuts[1:]))
 cuts=[0]+[i for i in range(1,n) if min(pi[:i])>max(pi[i:])]+[n]
 if len(cuts)>2:
  return factorial(len(cuts)-1)*product(decomp_R(pi[a:b]) for a,b in zip(cuts,cuts[1:]))
 # maximal proper intervals are disjoint at prime root.
 ints=[(i,j) for i in range(n) for j in range(i+1,n+1) if j-i<n and max(pi[i:j])-min(pi[i:j])==j-i-1]
 maximal=[(i,j) for i,j in ints if not any((u,v)!=(i,j) and u<=i and j<=v for u,v in ints)]
 maximal.sort()
 assert len(maximal)>=4 and maximal[0][0]==0 and maximal[-1][1]==n
 assert all(b==c for (a,b),(c,d) in zip(maximal,maximal[1:]))
 return 2*product(decomp_R(pi[a:b]) for a,b in maximal)
def product(xs):
 r=1
 for x in xs:r*=x
 return r
# Normalize recursive blocks to consecutive ranks; actual min/max interval
# tests are translation invariant because every child is a common interval.
total=0
for n in range(1,7):
 counts=[]
 for pi in permutations(range(n)):
  r=direct_R(pi)
  assert r==decomp_R(pi),(n,pi,r,decomp_R(pi))
  counts.append(r)
 total+=len(counts)
 print(n, len(counts), sum(counts), sum(r*r for r in counts), Fraction(sum(counts),factorial(n)))
print('PASS',total,'permutations')
