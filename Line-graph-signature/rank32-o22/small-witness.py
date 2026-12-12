"""Deterministic witness search restricted to the 467 fixed small-seed residual masks, explicitly excluding seed 5."""
import hashlib,json,random,resource,sys,time
from pathlib import Path
resource.setrlimit(resource.RLIMIT_CPU,(75,75))
resource.setrlimit(resource.RLIMIT_AS,(140_000_000,140_000_000))
start=time.monotonic(); path=Path(sys.argv[1]); raw=path.read_bytes()
assert hashlib.sha256(raw).hexdigest()=="62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f"
lines=[x for x in raw.decode().splitlines() if x.startswith("seed ")]
archive=[json.loads(l) for l in Path(sys.argv[2]).read_text().splitlines()]
scope=[(r["id"],h) for r in archive if r["id"]!=5 and r["count"] is not None and 0<r["count"]<=32 for h in r["small"]]
rawscope="".join(f"{i} {h}\n" for i,h in scope).encode()
assert len(scope)==467 and len(set(scope))==467 and len(set(i for i,h in scope))==48 and scope==sorted(scope)
print("ordered input SHA256",hashlib.sha256(rawscope).hexdigest(),file=sys.stderr)
for seed,mask in scope:
 line=lines[seed];assert line.split()[1]==str(seed)
 e=[tuple(map(int,s.split("-"))) for s in line.split(" : ")[1].split()]
 assert len(e)==33 and sorted(e)==e
 t=time.monotonic(); U=int(mask,16); g=[]; k=22
 for j,(a,b) in enumerate(e):
  if U>>j&1:g.append((a,b))
  else:g.extend([(a,k),(b,k)]);k+=1
 assert len(g)==53 and k==42
 nb=[set() for _ in range(42)]
 for a,b in g:nb[a].add(b);nb[b].add(a)
 rng=random.Random(1337+U);order=g.copy()
 for trial in range(4096):
  if time.monotonic()-t>2 or time.monotonic()-start>70:raise RuntimeError(("pilot cap",mask))
  rng.shuffle(order); chosen=[];live=set();parent=list(range(k))
  def root(x):
   while parent[x]!=x:x=parent[x]
   return x
  for a,b in order:
   if a in live or b in live:continue
   # Adding an adjacent pair creates a cycle iff two contacts see the same old forest component.
   contacts=[root(x) for v in (a,b) for x in nb[v]&live]
   if len(contacts)!=len(set(contacts)):continue
   for x in [b]+contacts:parent[x]=a
   chosen.append([a,b]);live.update((a,b))
   if len(chosen)==15:break
  if len(chosen)==15:break
 else:raise RuntimeError(("trial cap",mask))
 print(json.dumps({"seed":seed,"unmarked_hex":mask,"pairs":sorted(chosen),"trial":trial+1},separators=(",",":")),flush=True)
