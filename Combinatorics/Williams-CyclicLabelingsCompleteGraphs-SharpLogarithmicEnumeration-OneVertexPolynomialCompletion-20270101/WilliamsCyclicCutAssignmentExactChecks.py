from itertools import product, permutations, combinations
from bisect import bisect_right
from collections import defaultdict

def greedy(m, cuts):
 marks=list(range(m))
 assignment=[]
 for i in range(m):
  r=len(marks)
  counts=[0]*r
  for j in range(i+1,m):
   k=bisect_right(marks,cuts[i,j])-1
   counts[k%r]+=1
  D=[0]
  for c in counts[:-1]:D.append(D[-1]+1-c)
  # D_j are prefix sums for j=0,...,r-1.
  s=max(range(r),key=lambda j:(-D[j],j))
  assignment.append(marks.pop(s))
 return tuple(assignment)

def valid(m, cuts, p):
 return all((p[i]-cuts[i,j]-1)%m<(p[j]-cuts[i,j]-1)%m
               for i,j in cuts)

total=0
for m in range(1,5):
 pairs=list(combinations(range(m),2)); pp=list(permutations(range(m)))
 yes=0
 for cv in product(range(m),repeat=len(pairs)):
  cuts=dict(zip(pairs,cv))
  sols=[p for p in pp if valid(m,cuts,p)]
  assert len(sols)<=1
  p=greedy(m,cuts)
  assert (sols==[p]) if valid(m,cuts,p) else not sols
  total+=1
  yes+=bool(sols)
 print('marks',m,'cut systems',m**len(pairs),'feasible',yes)
print('PASS',total,'arbitrary cut systems')

# Independent exact prior count recurrence, reproduced for comparison.
def count(n):
 edges=list(combinations(range(n),2)); idx={e:i for i,e in enumerate(edges)}
 m=len(edges); forbid=[[] for _ in edges]
 for a,b,c in combinations(range(n),3):
  t=[idx[a,b],idx[b,c],idx[a,c]]
  for j in range(3):
   forbid[t[j]].append((1<<t[(j+1)%3],1<<t[(j+2)%3]))
 dp={0:1}
 for k in range(m):
  dn=defaultdict(int)
  for S,v in dp.items():
   unseen=((1<<m)-1)^S
   while unseen:
    bit=unseen&-unseen;unseen-=bit;e=bit.bit_length()-1
    if any((S&a) and not(S&b) for a,b in forbid[e]):continue
    dn[S|bit]+=v
  dp=dn
 return dp.get((1<<m)-1,0)
for n in range(2,8):print('n',n,count(n))
