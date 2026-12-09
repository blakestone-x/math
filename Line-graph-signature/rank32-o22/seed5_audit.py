from itertools import combinations
from math import comb
from pathlib import Path
import sys,re,time,resource,hashlib,json
resource.setrlimit(resource.RLIMIT_CPU,(80,80))
resource.setrlimit(resource.RLIMIT_AS,(500*1024**2,500*1024**2))
p=Path(sys.argv[1]);blob=p.read_bytes()
assert hashlib.sha256(blob).hexdigest()=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f'
rows=[json.loads(l) for l in Path(sys.argv[2]).read_text().splitlines()]
assert len(rows)==12 and all(r['seed']==5 for r in rows)
for row in blob.decode().splitlines()[6:7]:
 t=time.monotonic(); edges=[tuple(map(int,s.split('-'))) for s in row.split(' : ')[1].split()]; masks=[(1<<a)|(1<<b) for a,b in edges]
 nb=[sum(1<<(b if v==a else a) for a,b in edges if v==a or v==b) for v in range(22)]
 splits=[];bad=0
 for vs in combinations(range(22),6):
  S=sum(1<<v for v in vs)
  if not all((S&nb[v]).bit_count()==2 for v in vs):continue
  reach=1<<vs[0]
  for _ in range(6):reach |= S & sum(1<<v for v in vs if nb[v]&reach)
  if reach!=S:continue
  outside=[nb[v]&~S for v in vs]; ex=((1<<22)-1)^S
  reach=outside[0]
  for _ in range(16):reach |= ex & sum(1<<v for v in range(22) if nb[v]&reach)
  if any(i.bit_count()!=1 for i in outside) or len(set(outside))!=6 or reach!=ex:bad+=1;continue
  mask=sum(1<<e for e,m in enumerate(masks) if m&S==m)
  splits.append((mask>>16,mask&65535))
 # split right masks by cardinality. Decouple left and right, then intersect bit sets for each cycle.
 cnt=0; expected=[]
 for k in range(14):
  right=[v for v in range(65536) if v.bit_count()==k]
  L=13-k
  w=(len(right)+7)//8; uni=(1<<len(right))-1
  parts=[]
  for ml,mr in splits:
   q=mr.bit_count(); bv=[bytearray(w) for _ in range(q+1)]
   for i,v in enumerate(right):bv[(mr&v).bit_count()][i>>3]|=1<<(i&7)
   b=[int.from_bytes(v,'little') for v in bv]
   allowed=[sum(b[max(0,3-z):max(0,6-z)]) for z in range(ml.bit_count()+1)]
   parts.append((ml,allowed))
  parts.sort(key=lambda x:min(x[1]).bit_count())
  for pos in combinations(range(17),L):
   left=sum(1<<j for j in pos); possible=uni
   for ml,allow in parts:
    possible &= allow[(ml&left).bit_count()]
    if not possible:break
   cnt+=possible.bit_count()
   while possible:
    bit=possible&-possible;pos=bit.bit_length()-1;expected.append((left<<16)|right[pos]);possible-=bit
 assert len(splits)==16 and bad==0 and cnt==12 and len(set(expected))==cnt and len(expected)==cnt
 assert [r['unmarked_hex'] for r in rows]==[f'{m:09x}' for m in sorted(expected)]
 for U,r in zip(sorted(expected),rows):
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
  print(f"5 {U:09x} {len(pairs)} {len(vertices)} {edges_induced} {cc} {len(forced)}")
