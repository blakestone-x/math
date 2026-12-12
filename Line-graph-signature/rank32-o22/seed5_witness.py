"""Deterministic witness search restricted to seed 5's twelve fixed residual masks."""
import hashlib,json,random,resource,sys,time
from pathlib import Path
resource.setrlimit(resource.RLIMIT_CPU,(25,25))
resource.setrlimit(resource.RLIMIT_AS,(140_000_000,140_000_000))
start=time.monotonic(); path=Path(sys.argv[1]); raw=path.read_bytes()
assert hashlib.sha256(raw).hexdigest()=="62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f"
line=next(x for x in raw.decode().splitlines() if x.startswith("seed 5 "))
e=[tuple(map(int,s.split("-"))) for s in line.split(" : ")[1].split()]
assert len(e)==33 and sorted(e)==e
ms="06708e02d 06708e207 0670aa039 0670aa213 13508e02d 13508e207 1350aa039 1350aa213 15608e02d 15608e207 1560aa039 1560aa213".split()
for mask in ms:
 t=time.monotonic(); U=int(mask,16); g=[]; k=22
 for j,(a,b) in enumerate(e):
  if U>>j&1:g.append((a,b))
  else:g.extend([(a,k),(b,k)]);k+=1
 assert len(g)==53 and k==42
 nb=[set() for _ in range(42)]
 for a,b in g:nb[a].add(b);nb[b].add(a)
 rng=random.Random(1337+U);order=g.copy()
 for trial in range(4096):
  if time.monotonic()-t>2 or time.monotonic()-start>23:raise RuntimeError(("pilot cap",mask))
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
 print(json.dumps({"seed":5,"unmarked_hex":mask,"pairs":sorted(chosen),"trial":trial+1},separators=(",",":")),flush=True)
