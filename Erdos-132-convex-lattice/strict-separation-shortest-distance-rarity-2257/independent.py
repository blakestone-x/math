from itertools import combinations
# Exhaust exact subsets of a clustered integer grid, working in squared ranks
points=[(X+x,Y+y) for X,Y in [(0,0),(36,0),(12,24),(23,6)] for x,y in [(0,0),(1,0),(0,1),(1,1)]]
N=len(points)
def d2(i,j):return sum((a-b)**2 for a,b in zip(points[i],points[j]))
def strict(x,y,m):
    # sqrt(x)>sqrt(y)+sqrt(m)
    return x>y+m and (x-y-m)**2>4*y*m
counts=[0,0,0]
for n in range(4,10):
 for item in combinations(range(N),n):
    ranks={}
    for i,j in combinations(item,2):
        r=d2(i,j)
        ranks.setdefault(r,[]).append((i,j))
    if len(ranks)<3:continue
    D,U,d=sorted(ranks,reverse=True)[:3];m=min(ranks)
    if not strict(D,U,m) or not strict(U,d,m):continue
    g={i:set() for i in item}
    for i,j in ranks[D]:g[i].add(j);g[j].add(i)
    L=sum(max(0,sum(len(g[y])==1 for y in g[x])-1) for x in item)
    lam=len(ranks[U])-n
    if D<=2*U:assert len(ranks[m])+2*lam+L<=n
    else:assert sum(bool(g[i]) for i in item)-L<=6
    if lam>0: assert len(ranks[m])<=n-2
    counts[(D>=2*U)+(D>2*U)]+=1
print("D <, =, > sqrt2 strict-scale sets", counts)
# The algebraic inequalities are checked including nonpositive lambdas.
k=0
for a in range(2,19):
 for L in range(a-1):
  for q in range(a//2+1):
   for v in range(a-2*q+1):
    for i in range(a+3):
     lam=v+q-L-i
     assert L-v+3*i+2*lam+L<=a+i
     k+=1
print("all-sign ledger checks",k)
points=[(0,0),(10,0),(0,10),(10,10),(5,5),(6,5)]
ranks={}
for i,j in combinations(range(6),2):
    ranks.setdefault(d2(i,j),[]).append((i,j))
D,U,d=sorted(ranks,reverse=True)[:3];m=min(ranks)
assert D==2*U and strict(D,U,m) and strict(U,d,m) and len(ranks[m])==1
assert len(ranks[m])+2*(len(ranks[U])-6)<=6 # L=0
print("square endpoint guard D²=2U² passes")