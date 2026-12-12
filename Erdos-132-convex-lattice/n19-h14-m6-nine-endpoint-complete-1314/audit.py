"""Independent full type/JS census and six-way partition check. Logs accepted only with complete summaries."""
from pathlib import Path
from collections import Counter
import hashlib,json,re,sys
from generate import solve
P=Path(__file__).resolve().parent
def key(U):return min(tuple(sorted(tuple(sorted(((k+s*a)%14,(k+s*b)%14))) for a,b in U)) for s in (-1,1) for k in range(14))
R=solve(6); J=json.loads((P/'masks.json').read_bytes()); assert len(R)==9409 and len(J)==3446
C={key(r['U']):(r['count'],r['off']) for r in J}
A={i:C[key(U)] for i,U in enumerate(R) if len(set(sum(U,())))==9};assert len(A)==len(C)==3446
S=[list(map(int,(P/f'new0907-{s}.ids').read_text().split(','))) for s in range(6)]
allids=sum(S,[]);assert len(allids)==len(set(allids))==len(A) and set(allids)==set(A)
if '--partition' in sys.argv:
 for s,ids in enumerate(S):print(s,len(ids),sum(A[i][0] for i in ids),sum(A[i][0]==0 for i in ids))
 print('TOTAL',len(A),sum(n for n,_ in A.values()),sum(n==0 for n,_ in A.values()));sys.exit()
def fields(p,s):
 m=re.fullmatch(p,s);assert m,s
 return tuple(map(int,m.groups()))
report={};tot=[0]*12
for s,ids in enumerate(S):
 assert not (P/f'new0907-{s}-errors.txt').read_bytes()
 lines=iter((P/f'new0907-{s}.txt').read_text().splitlines())
 seen=set();cs=0
 for _ in ids:
  line=next(lines)
  z=re.fullmatch(r'PASS u(\d+): zero masks \(before grouped propagation\)',line)
  if z:
   i=int(z[1]);assert A[i][0]==0;row=(0,)*12
  else:
   i,cut,keep,off,joint=fields(r'ANALYTIC u(\d+): (\d+) masked by spoke caps; (\d+) retained; cap (\d+)->(\d+)',line)
   assert 0<=joint<=off
   raw,v,rows,terms,c9=fields(fr'PASS u{i}: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',next(lines))
   assert (raw,off)==A[i] and cut+keep==raw and c9<=terms<=rows and raw>0
   first=terms-c9;parts=list(range(512,first,512))+([first] if first else [])
   for end in parts:assert next(lines)==f'CHECKPOINT u{i} {end}/{first} terminals'
   n,nodes,retry,nodes2=fields(fr'PASS u{i} forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',next(lines))
   assert n==first and retry<=n and bool(retry)==bool(nodes2)
   cs+=c9;row=(raw,cut,keep,v,rows,terms,c9,first,nodes,retry,nodes2,len(parts))
  assert i in ids and i not in seen;seen.add(i);report[i]=(s,)+row;tot=[x+y for x,y in zip(tot,row)]
 assert seen==set(ids)
 end=list(lines);assert len(end)==2 and re.fullmatch(fr'PASS {cs} individual exclusions; exact witness ledger SHA-256: [0-9a-f]{{64}}',end[0]) and end[1]==f'PASS all {len(ids)} diameter types in h14-m6-active9'
print('type shard raw cut kept grouped rows terminal C9 first visits retries revisits fresh_chunks')
for i,row in sorted(report.items()):print(i,*row)
print('TOTAL',*tot)
