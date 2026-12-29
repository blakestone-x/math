def run(n):
 from itertools import permutations,combinations
 from collections import Counter
 E=list(combinations(range(n),2)); m=len(E); full=(1<<m)-1
 P=list(permutations(range(n)))
 def code(p):
  q={v:i for i,v in enumerate(p)};return sum(1<<k for k,(a,b) in enumerate(E) if q[a]>q[b])
 Q={code(p):p for p in P};trips=[sum(1<<E.index(e) for e in combinations(t,2)) for t in combinations(range(n),3)]
 good=[g for g in range(1,full+1) if all((g&t).bit_count()!=2 for t in trips)]
 bybit={1<<k:[g for g in good if g>>k&1] for k in range(m)}
 counts=Counter(); sizes=Counter();store=[]
 def rec(rem,groups):
  if rem:
   for g in bybit[rem&-rem]:
    if g&rem==g:rec(rem^g,groups+[g])
   return
  counts['partitions']+=1
  T={x for x in Q if all(x&g in [0,g] for g in groups)}
  if full not in T:raise Exception()
  reach={0};stack=[0]
  while stack:
   x=stack.pop()
   for g in groups:
    y=x^g
    if y in T and y not in reach:reach.add(y);stack.append(y)
  if full not in reach:return
  counts['reachable']+=1;sizes[(len(groups),len(reach))]+=1
  store.append((groups,reach))
 rec(full,[])
 print(counts,sorted(sizes.items()),flush=True)
 
 def part(cuts):
  b=[];a=0
  for k in range(1,n):
   if cuts>>(k-1)&1:b.append(list(range(a,k)));a=k
  b.append(list(range(a,n)));return b
 from functools import lru_cache
 allstats=Counter()
 for groups,reach in store:
  base=sorted(set(min(x,x^full) for x in reach));idx={x:i for i,x in enumerate(base)}
  def var(x):return 1<<idx[min(x,x^full)] if x in reach else 0
  clauses={(1,0)}
  for x in sorted(reach):
   neighbors=[g for g in groups if x^g in reach]
   for y in sorted(reach):
    if x==y:continue
    pos=0
    for g in neighbors:
     if (x^y)&g==g:pos|=var(x^g)
    neg=var(x)|var(y)
    if not pos&neg:clauses.add((pos,neg))
  # no need subsumption, exact raw clauses
  allstats['baseClauses']+=len(clauses)
  for cuts in range(1,(1<<(n-1))-1):
   blocks=part(cuts);B={i:j for j,b in enumerate(blocks) for i in b}
   internal=sum(1<<k for k,(i,j) in enumerate(E) if B[i]==B[j])
   if any(internal&g not in [0,g] for g in groups):continue
   allstats['partitionTypes']+=1
   C=set(clauses)
   for x in reach:
    if x&~internal==0:
     y=x^internal; a,b=var(x),var(y)
     if a!=b:C.add((b,a))
   C=tuple(sorted(C))
   # stable sort by block sets all cross signs zero, keeps internal signs;
   # composition witness in identity-refined partition.
   cases={(var(x),var(x&internal)) for x in reach}
   cases={(a,b) for a,b in cases if a!=b}
   @lru_cache(None)
   def solve(T,F):
    allstats['nodes']+=1
    while True:
     if T&F:return False
     rem=[];unitT=unitF=0
     for a,b in C:
      if a&T or b&F:continue
      a&=~F;b&=~T
      if not a|b:return False
      if (a|b).bit_count()==1:unitT|=a;unitF|=b
      else:rem.append((a,b))
     if not unitT|unitF:break
     T|=unitT;F|=unitF
    if not rem:return True
    d=min(rem,key=lambda c:(c[0]|c[1]).bit_count());bit=(d[0]|d[1])&-(d[0]|d[1])
    return solve(T,F|bit) or solve(T|bit,F)
   for a,b in cases:
    allstats['witnesses']+=1
    if solve(1|a,b):
     print('SAT',groups,cuts,a,b,flush=True);raise SystemExit
  allstats['reachablePartitionChecks']+=1
 print('UNSAT ALL',allstats,flush=True)
 return counts,allstats

if __name__=='__main__':
 expected={2:(1,1,0,0,1),3:(2,2,8,2,8),4:(13,10,268,25,429),5:(758,315,29952,1195,86910)}
 for n,want in expected.items():
  C,S=run(n)
  assert (C['partitions'],C['reachable'],S['witnesses'],S['partitionTypes'],S['baseClauses'])==want
  assert S['nodes']==S['witnesses']
 print('All exact assertions passed')

 # Replay the known upper construction W(6,3), independently of the lower search.
 from itertools import permutations,combinations
 U={p for p in permutations(range(6)) if p.index(5) in (2,3)}
 assert len(U)==240 and all(p[::-1] in U for p in U)
 E=list(combinations(range(6),2)); edges=set(); pairs=0
 for p in U:
  neighbors=[]
  for k in range(5):
   q=list(p); q[k],q[k+1]=q[k+1],q[k]; q=tuple(q)
   if q in U:
    e=tuple(sorted((p[k],p[k+1])));edges.add(e);neighbors.append(e)
  for q in U:
   if p==q:continue
   assert any((p.index(i)<p.index(j))!=(q.index(i)<q.index(j)) for i,j in neighbors)
   pairs+=1
 assert pairs==57360 and edges==set(E)
 B={0:0,1:1,2:1,3:1,5:1,4:2}
 def stable(p):return tuple(sorted(p,key=lambda i:B[i]))
 F={p for p in U if stable(p)==p}
 assert len(F)==12 and all(stable(p[::-1]) in U for p in F)
 assert (0,4,5,1,2,3) in U and stable((0,4,5,1,2,3)) not in U
 print('Known W(6,3) upper replay: 240 words, 57360 directed T3 pairs, 15 classes, 12 refinement reversals')

