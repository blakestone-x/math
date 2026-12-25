from itertools import permutations, product
from collections import defaultdict
from random import Random
from fractions import Fraction
rng=Random(22603)
patterns=cases=perms=0
def cmul(z,w): return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]
def cconj(z):return z[0],-z[1]
def cabs2(z):return z[0]**2+z[1]**2
def pat(i,j,k,l):
    a=[i,j,k,l];v=[];seen={}
    for x in a:
        if x not in seen:seen[x]=len(seen)
        v.append(seen[x])
    return tuple(v)
for n in range(2,7):
 for _ in range(6):
    A=[[0]*n for i in range(n)]
    for i in range(n):
     for j in range(i+1,n):A[i][j]=A[j][i]=rng.randrange(-3,4)
    r=[sum(row) for row in A];tot=sum(r)
    B=[[n*n*A[i][j]-n*(r[i]+r[j])+tot for j in range(n)] for i in range(n)]
    assert all(sum(row)==0 for row in B)
    C=[[B[i][j] if i!=j else 0 for j in range(n)] for i in range(n)]
    norm=sum(C[i][j]**2 for i,j in product(range(n),repeat=2));rs=sum(sum(row)**2 for row in C)
    totC=sum(map(sum,C));actual=defaultdict(int);rep={}
    for i,j,k,l in product(range(n),repeat=4):
     if i==j or k==l:continue
     p=pat(i,j,k,l); actual[p]+=C[i][j]*C[k][l]; rep.setdefault(p,(i,j,k,l))
    for p,x in actual.items():
      if len(set(p))==2: assert x==norm
      elif len(set(p))==3:assert x==rs-norm
      else:assert x==totC**2-2*norm-4*(rs-norm)
      patterns+=1
    u=[(rng.randrange(-2,3),rng.randrange(-2,3)) for i in range(n)]
    v=[(rng.randrange(-2,3),rng.randrange(-2,3)) for i in range(n)]
    sums=defaultdict(lambda:[0,0]);direct=0;count=0
    for pi in permutations(range(n)):
      count+=1;x=y=0
      for i,j in product(range(n),repeat=2):
        if i==j:continue
        a,b=cmul(u[pi[i]],v[pi[j]]);x+=C[i][j]*a;y+=C[i][j]*b
      direct+=x*x+y*y
      for p,(i,j,k,l) in rep.items():
        z=cmul(cmul(u[pi[i]],v[pi[j]]), cconj(cmul(u[pi[k]],v[pi[l]])))
        sums[p][0]+=z[0];sums[p][1]+=z[1]
    got=sum(actual[p]*sums[p][0] for p in actual)
    assert got==direct
    assert sum(actual[p]*sums[p][1] for p in actual)==0
    cases+=1;perms+=count
print('Exact row-centered signed overlap pattern identities:',patterns,'cases',cases,'permutations',perms)
