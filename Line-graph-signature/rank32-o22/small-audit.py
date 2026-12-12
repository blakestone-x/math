"""Independent positive-witness audit. Scope is the numeric-order MITM stream, not producer archive."""
import sys,hashlib,json,resource
from pathlib import Path
resource.setrlimit(resource.RLIMIT_CPU,(35,35));resource.setrlimit(resource.RLIMIT_AS,(160_000_000,160_000_000))
p=Path(sys.argv[1]);blob=p.read_bytes()
assert hashlib.sha256(blob).hexdigest()=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f'
lines=[x for x in blob.decode().splitlines() if x.startswith("seed ")];assert len(lines)==385
def check():
 rows=[json.loads(l) for l in Path(sys.argv[2]).read_text().splitlines()]
 scope=[(int(i),h) for i,h in (l.split() for l in Path(sys.argv[3]).read_text().splitlines())]
 assert len(scope)==467 and 5 not in {i for i,h in scope} and len({i for i,h in scope})==48
 assert sorted(scope)==scope and len(set(scope))==len(scope)
 assert [(r["seed"],r["unmarked_hex"]) for r in rows]==scope
 for r,(seed,h) in zip(rows,scope):
  U=int(h,16)
  line=lines[seed];assert line.startswith(f"seed {seed} ")
  edges=[tuple(map(int,s.split('-'))) for s in line.split(' : ')[1].split()]
  assert len(edges)==33 and edges==sorted(edges)
  assert U.bit_count()==13
  marked=[i for i in range(33) if not (1<<i)&U]
  # Reconstruct independently: the unit id is its zero-based rank in sorted marked seed-link indices plus 22.
  adj={v:set() for v in range(42)}
  for i,(a,b) in enumerate(edges):
   path=[a,b] if i not in marked else [a,22+marked.index(i),b]
   for x,y in zip(path,path[1:]):adj[x].add(y);adj[y].add(x)
  assert sum(map(len,adj.values()))==106
  pairs=r['pairs']; assert len(pairs)==15 and all(len(pair)==2 and pair[1] in adj[pair[0]] for pair in pairs)
  vertices={v for pair in pairs for v in pair};assert len(vertices)==30
  selected={v:adj[v]&vertices for v in vertices}
  remaining=vertices.copy(); cc=0
  while remaining:
   cc+=1; stack=[remaining.pop()]
   while stack:
    new=selected[stack.pop()]&remaining;remaining-=new;stack.extend(new)
  edges_induced=sum(map(len,selected.values()))//2
  assert edges_induced+cc==30, 'nonforest'
  induced={v:set(neigh) for v,neigh in selected.items()}
  forced=set()
  while induced:
   v=next(v for v in induced if len(induced[v])==1)
   w=next(iter(induced[v]));forced.add(tuple(sorted((v,w))))
   for x in set(induced[v])|set(induced[w]):
    if x!=v and x!=w:induced[x].discard(w);induced[x].discard(v)
   del induced[v],induced[w]
  assert len(forced)==15 and forced=={tuple(sorted(pair)) for pair in pairs}
  print(f"{seed} {U:09x} {len(pairs)} {len(vertices)} {edges_induced} {cc} {len(forced)}")
check()
