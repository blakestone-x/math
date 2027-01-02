from itertools import combinations,permutations,product
from math import gcd,lcm,factorial

def cycles(n):
 for k in range(1,n+1):
  for V in combinations(range(n),k):
   for P in permutations(V[1:]):
    Q=(V[0],)+P
    yield Q, sum(1<<(Q[i]*n+Q[(i+1)%k]) for i in range(k))
def sig(n,mask,cyc):
 comps=list(range(n))
 def merge(a,b):
  x,y=comps[a],comps[b]
  comps[:]=[x if c==y else c for c in comps]
 C=[Q for Q,W in cyc if mask&W==W]
 for Q in C:
  for v in Q[1:]:merge(Q[0],v)
 per={}
 for Q in C:
  c=comps[Q[0]];per[c]=gcd(per.get(c,0),len(Q))
 return lcm(*per.values())
for n in [2,3,4]:
 C=list(cycles(n));L=[1<<(i*n+i) for i in range(n)];D=sum(L)
 table=[sig(n,M,C) for M in range(1<<(n*n))]
 count=0;cases=0
 for M,s in enumerate(table):
  if s!=2:continue
  count+=1;B=M&D;P=B
  while True:
   assert table[M^P]==2,(n,M,P);cases+=1
   if P==0:break
   P=(P-1)&B
 print(f'n={n}: {len(table)} supports, {count} cyclicity-2 supports, {cases} loop-deletion cases PASS')
for n in [3,4]:
 pairs=list(combinations(range(n),2));arc=[e for p in pairs for e in (p,p[::-1])];idx={e:i for i,e in enumerate(arc)}
 tri=set()
 for Q,W in cycles(n):
  if len(Q)==3:tri.add(frozenset(idx[(Q[i],Q[(i+1)%3])] for i in range(3)))
 hit=0;tested=0
 for perm in permutations(range(len(pairs))):
  for flip in product([0,1],repeat=len(pairs)):
   f=[2*perm[i]+(j^flip[i]) for i in range(len(pairs)) for j in (0,1)]
   inv=[0]*len(f)
   for i,v in enumerate(f):inv[v]=i
   good=True
   for D0 in tri:
    S=frozenset(inv[i] for i in D0)
    if S not in tri:
     E=[arc[i] for i in S];witness=False
     for i in S:
      a,b=arc[i];M=sum(1<<(c*n+d) for c,d in E)+(1<<(b*n+a))
      if sig(n,M,list(cycles(n)))==2:
       # Only a single directed cycle, the added two-cycle.
       present=[Q for Q,W in cycles(n) if M&W==W]
       if len(present)==1 and len(present[0])==2:witness=True;break
     assert witness,(n,perm,flip,D0)
     good=False;break
   tested+=1
   if good:hit+=1
 assert hit==2*factorial(n)
 print(f'n={n}: {tested} pair permutations/orientations, {hit} triangle preservers; all forbidden preimage witness cases PASS')
n=5; C=list(cycles(n));M=sum(1<<(a*n+b) for a,b in [(0,1),(1,2),(2,0),(0,0),(3,4),(4,3)])
assert sig(n,M,C)==2 and sig(n,M^1,C)==6
print('n=5 critical support loop deletion 2 -> 6 explicit PASS')

