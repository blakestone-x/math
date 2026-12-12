"""Independent positive-witness audit. Scope is the numeric-order MITM stream, not producer archive."""
import sys,hashlib,json,resource
from pathlib import Path
resource.setrlimit(resource.RLIMIT_CPU,(12,12));resource.setrlimit(resource.RLIMIT_AS,(160_000_000,160_000_000))
p=Path(sys.argv[1]);blob=p.read_bytes()
assert hashlib.sha256(blob).hexdigest()=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f'
lines=[x for x in blob.decode().splitlines() if x.startswith("seed ")];assert len(lines)==385
def check():
 rows=[json.loads(l) for l in Path(sys.argv[2]).read_text().splitlines()]
 raw=Path(sys.argv[3]).read_bytes()
 assert hashlib.sha256(raw).hexdigest()=='88e1dabcd483fa2d08eb73c5a2d7786587e99bf9f62c09f43f12738208a4ceac'
 scope=[]; geo={}
 for line in raw.decode().splitlines():
  i,r,b,c,g,sm=line.split()
  if 0<int(c)<=64:
   i=int(i); ms=sm.split(','); geo[i]=[int(h,16) for h in g.split(',')]
   assert len(ms)==int(c) and int(b)==0 and len(geo[i])==int(r)
   scope.extend((i,h) for h in ms)
 assert len(scope)==227 and len(geo)==23 and sorted(set(scope))==scope
 assert hashlib.sha256(''.join(f'{i} {h}\n' for i,h in scope).encode()).hexdigest()=='e60f035da31209b97e7af968da88881aced847c6dd0b342d1ca86c16f794c647'
 assert [(r["seed"],r["unmarked_hex"]) for r in rows]==scope
 for r,(seed,h) in zip(rows,scope):
  U=int(h,16)
  line=lines[seed];assert line.startswith(f"seed {seed} ")
  edges=[tuple(map(int,s.split('-'))) for s in line.split(' : ')[1].split()]
  assert len(edges)==33 and edges==sorted(edges)
  assert U.bit_count()==11 and U>>33==0 and all(3<=(U&ring).bit_count()<=5 for ring in geo[seed])
  marked=[i for i in range(33) if not (1<<i)&U]
  # Reconstruct independently: the unit id is its zero-based rank in sorted marked seed-link indices plus 22.
  adj={v:set() for v in range(44)}
  for i,(a,b) in enumerate(edges):
   path=[a,b] if i not in marked else [a,22+marked.index(i),b]
   for x,y in zip(path,path[1:]):adj[x].add(y);adj[y].add(x)
  assert sum(map(len,adj.values()))==110
  assert len(adj)==44 and all(len(adj[v])==(3 if v<22 else 2) for v in adj)
  pairs=r['pairs']; assert len(pairs)==16 and all(len(pair)==2 and pair[1] in adj[pair[0]] for pair in pairs)
  vertices={v for pair in pairs for v in pair};assert len(vertices)==32
  selected={v:adj[v]&vertices for v in vertices}
  remaining=vertices.copy(); cc=0
  while remaining:
   cc+=1; stack=[remaining.pop()]
   while stack:
    new=selected[stack.pop()]&remaining;remaining-=new;stack.extend(new)
  edges_induced=sum(map(len,selected.values()))//2
  assert edges_induced+cc==32, 'nonforest'
  induced={v:set(neigh) for v,neigh in selected.items()}
  forced=set()
  while induced:
   v=next(v for v in induced if len(induced[v])==1)
   w=next(iter(induced[v]));forced.add(tuple(sorted((v,w))))
   for x in set(induced[v])|set(induced[w]):
    if x!=v and x!=w:induced[x].discard(w);induced[x].discard(v)
   del induced[v],induced[w]
  assert len(forced)==16 and forced=={tuple(sorted(pair)) for pair in pairs}
  print(f"{seed} {U:09x} {len(pairs)} {len(vertices)} {edges_induced} {cc} {len(forced)}")
check()
