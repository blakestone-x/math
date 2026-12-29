
from itertools import permutations,combinations
from functools import lru_cache
from collections import Counter
n=6;hub=5;E=list(combinations(range(n),2));m=len(E);full=(1<<m)-1;En=[e for e in E if hub not in e]
P=[p for p in permutations(range(n)) if p.index(hub) in [2,3]]
def code(p):
 q={v:i for i,v in enumerate(p)}; return sum(1<<k for k,(a,b) in enumerate(E) if q[a]>q[b])
Q={code(p):p for p in P}; star=sum(1<<k for k,e in enumerate(E) if hub in e)
def wanted(p):
 a,b=(p[:2] if p.index(hub)==2 else p[-2:][::-1]);return En.index(tuple(sorted((a,b)))),a>b
req={x:wanted(p) for x,p in Q.items()}
def canonical(t):
 C=[]
 for p in permutations(range(5)):
  new=0
  for k,(i,j) in enumerate(En):
   a,b=p[i],p[j]; idx=En.index(tuple(sorted((a,b))))
   new|=int(bool(t>>k&1)^(a>b))<<idx
  C.append(new)
 return min(C)
reps=sorted(set(canonical(t) for t in range(1024)))
assert reps==[0,2,4,5,8,9,10,11,12,40,41,76]
print('tournament orbits',len(reps),reps,flush=True)
for t in reps:
 T={x for x,(k,v) in req.items() if bool(t>>k&1)==v}
 base=sorted(set(min(x,x^full) for x in T));idx={x:i for i,x in enumerate(base)}
 def var(x):return 1<<idx[min(x,x^full)]
 clauses=set()
 for pat in {x&star for x in Q}:
  pos=0
  for x in T:
   if x&star==pat:pos|=var(x)
  clauses.add((pos,0))
 for x in T:
  for y in T:
   if x==y:continue
   pos=0
   for k in range(m):
    if ((x^y)>>k&1) and x^(1<<k) in T:pos|=var(x^(1<<k))
   neg=var(x)|var(y)
   if not pos&neg:clauses.add((pos,neg))
 C=tuple(sorted(clauses,key=lambda e:(e[0]|e[1]).bit_count()))
 nodes=0
 @lru_cache(None)
 def solve(A,B):
  global nodes
  nodes+=1
  while True:
   if A&B:return False
   rem=[];u=v=0
   for p,q in C:
    if p&A or q&B:continue
    p&=~B;q&=~A
    if not p|q:return False
    if (p|q).bit_count()==1:u|=p;v|=q
    else:rem.append((p,q))
   if not u|v:break
   A|=u;B|=v
  if not rem:return A,B
  p,q=min(rem,key=lambda e:(e[0]|e[1]).bit_count());b=(p|q)&-(p|q)
  return solve(A,B|b) or solve(A|b,B)
 sol=solve(0,0)
 print(t,len(C),'nodes',nodes,'SAT' if sol else 'UNSAT',flush=True)
 assert not sol, (t,sol)

