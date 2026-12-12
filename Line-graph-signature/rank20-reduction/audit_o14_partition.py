from pathlib import Path
from itertools import combinations
from hashlib import sha256
ids=set()
plan={}
for line in Path('o14-census.txt').read_text().splitlines():
 if line.startswith('SEED '):
  _,i,g,*pairs=line.split()
  i,g=int(i),int(g)
  plan[i]=(g,tuple(tuple(map(int,x.split('-'))) for x in pairs))
assert len(plan)==84 and sum(g==4 for g,_ in plan.values())==75
for j in ('nosquare','0','1','2','3','4','5','6'):
 data=Path(f'seeds-{j}.txt').read_bytes()
 for line in data.splitlines():
  id,*p=map(int,line.split())
  assert id not in ids;ids.add(id);g,e=plan[id]
  assert e==tuple(zip(p[::2],p[1::2])) and ((j=='nosquare')==(g==5))
  adj=[set() for _ in range(14)]
  for u,v in e:adj[u].add(v);adj[v].add(u)
  assert all(len(row)==3 for row in adj) and all(not adj[u]&adj[v] for u,v in e)
  eq=any(len(adj[u]&adj[v])>=2 for u in range(14) for v in range(u+1,14))
  assert (g==4)==eq
  for k in (1,2,3):
   for gone in combinations(e,k):
    ban=set(gone);reach={0};stack=[0]
    while stack:
     u=stack.pop()
     for v in adj[u]-reach:
      if tuple(sorted((u,v))) not in ban:reach.add(v);stack.append(v)
    assert len(reach)==14 or (k==3 and len(reach) in (1,13)),(id,gone)
 assert (Path(f'endpoints-{j}.bin').stat().st_size)==len(data.splitlines())*293930*4
 print(j,len(data.splitlines()),sha256(data).hexdigest())
assert ids==set(plan)
print('All 84 catalogued residual seeds occur exactly once; checked all literal 1-, 2-, and nontrivial 3-cut exclusions.')
