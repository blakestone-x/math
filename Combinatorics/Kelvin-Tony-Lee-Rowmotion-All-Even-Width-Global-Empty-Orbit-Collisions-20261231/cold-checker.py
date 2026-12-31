from collections import Counter
from itertools import product
def shapes(r,b):
 return ((2*b,)*(r-1)+(2*b-1,)+(b,)*r,(2*b,)*r+(b,)*(r-1)+(b-1,))
def formula(r,b):
 e=Counter(range(2*r))
 for j in range(r,2*r):e[j]+=2
 e[r]+=r;e[r+1]+=1
 for j in range(r+2,2*r):e[j]+=2
 for j in range(1,r):e[2*r-2*j+1]+=1
 e[2*r]+=3*b-5*r+3
 return e
def orbit_literal(lam):
 # Antichain rowmotion via explicit cell sets and predecessor closure.
 cells={(i,j) for i,L in enumerate(lam,1) for j in range(1,L+1)}
 preds={v:tuple(w for w in ((v[0]-1,v[1]),(v[0],v[1]-1)) if w in cells) for v in cells}
 A=frozenset();seen=set();E=Counter()
 while A not in seen:
  seen.add(A);E[len(A)]+=1
  I={v for a in A for v in cells if v[0]<=a[0] and v[1]<=a[1]}
  A=frozenset(v for v in cells-I if all(w in I for w in preds[v]))
 assert not A
 return E,len(seen)
def F_rows(lam):
 # Direct antichain counting: after each row, track cardinality and last column.
 # Sentinel max+1 represents the empty antichain.
 L=lam[0];m=len(lam);dp=[[0]*(m+1) for j in range(L+2)];dp[L+1][0]=1
 for rowcap in lam:
  nd=[v[:] for v in dp];running=[0]*(m+1)
  for j in range(L+1,0,-1):
   if j<=rowcap:
    for s in range(m):nd[j][s+1]+=running[s]
   for s in range(m+1):running[s]+=dp[j][s]
  dp=nd
 return tuple(sum(v[s] for v in dp) for s in range(m+1))
pairs=0;states=0;literal_shapes=0;global_pairs=0
for r in range(2,11):
 for b in (3*r,3*r+1,3*r+5):
  pp,qq=shapes(r,b);EF=formula(r,b);F0=F_rows(pp);assert F_rows(qq)==F0 and F0[-1]>0
  global_pairs+=1
  for lam in (pp,qq):
   E,n=orbit_literal(lam);assert E==EF;(states,literal_shapes)=(states+n,literal_shapes+1)
  pairs+=1
# source's b=5 below generic range, verify independently
pp,qq=shapes(2,5);assert F_rows(pp)==F_rows(qq)
for lam in (pp,qq):
 E,n=orbit_literal(lam);assert E==formula(2,5);states+=n;literal_shapes+=1
pairs+=1;global_pairs+=1
# broader global polynomial DP, independent from orbit recurrence
for r in range(11,26):
 for b in (3*r,3*r+2):
  pp,qq=shapes(r,b);F0=F_rows(pp);assert F_rows(qq)==F0 and F0[-1]>0;global_pairs+=1
print(dict(literal_pairs=pairs,literal_shapes=literal_shapes,states=states,global_polynomial_pairs=global_pairs,status="PASS"))

