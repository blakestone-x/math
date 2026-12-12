from pathlib import Path
import json
from itertools import product
from support import allU,hcheck,candidates,canonical
H=Path(__file__).resolve().parent
J=json.loads((H/'receipt.json').read_text())
D=allU()
assert [i for i,u in enumerate(D) if len(u)==6]==[3,4,5,6]
assert {int(k):tuple(map(tuple,v)) for k,v in J['diameterTypes'].items()}=={k:D[k] for k in [3,4,5,6]}
C={};R={};totals={}
for t in [3,5,6]:
 U=D[t];E=candidates(U);V=J['maskCensus'][str(t)];L=J['ledger'][str(t)]
 ed,p,c,h=hcheck(U,c4=False)
 M=set(h)
 assert M==set(V['ms'])
 maps=set()
 for s,o in product((1,-1),(0,5)):
  def f(e):return tuple(sorted((s*v+o)%10 for v in e))
  if {f(e) for e in U}!=set(U):continue
  bits=tuple(E.index(f(e)) for e in E)
  maps.add(bits)
 assert maps=={tuple(q) for q in V['maps']}
 def orbit(m):return {sum(((m>>i)&1)<<j for i,j in enumerate(bb)) for bb in maps}
 assert all(orbit(m)<=M for m in M)
 reps={min(orbit(m)) for m in M}
 assert reps==set(V['reps'])==set(map(int,L))
 expected={3:208,5:53,6:54}[t]
 assert len(reps)==expected
 totals[t]=[]
 for key,row in L.items():
  assert set(row)=={'cells','words'} and not row['words']
  cells=row['cells']
  assert len(cells)==2 and {c['c'] for c in cells}=={0,1}
  assert all(c['complete'] and c['leaves']==0 and 0<c['visits']<=36031 for c in cells)
  totals[t]+=cells
 assert J['summary'][str(t)]=={'cells':2*expected,'visits':sum(c['visits'] for c in totals[t]),'max':max(c['visits'] for c in totals[t]),'leaves':0}
 print(t,'raw d masks',len(M),'orbit representatives',len(reps),'completed empty chambers',len(totals[t]),'visits',sum(c['visits'] for c in totals[t]))
assert sum(map(len,totals.values()))==630
