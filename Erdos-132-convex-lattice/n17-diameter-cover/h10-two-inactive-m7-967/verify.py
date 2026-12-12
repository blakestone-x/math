from pathlib import Path
import itertools as it
import json
from support import allU,hcheck,candidates
H=Path(__file__).resolve().parent
a=json.loads((H/'type7.json').read_text())
D=allU()
assert len(D)==10 and [i for i,U in enumerate(D) if len(U)==7]==[7,8,9]
masks={}; shapes={}; pools={}
for t in (4,7,8,9):
 U=D[t]
 ed,profiles,counts,hulls=hcheck(U,c4=False)
 assert len(hulls)=={4:22,7:208,8:22,9:0}[t]
 masks[t]=set(hulls)
 pools[t]=candidates(U)
 shapes[t]=set(U)
 if t==7:
  assert counts==a['supportCounts'] and masks[t]==set(a['hullMasks'])
  assert [tuple(e) for e in a['pool']]==pools[t]
  refl=lambda edge: tuple(sorted(-i%10 for i in edge))
  assert {refl(e) for e in U}==set(U)
  f=[pools[t].index(refl(e)) for e in pools[t]]
  g=lambda m:sum((m>>i&1)<<j for i,j in enumerate(f))
  assert {g(m) for m in masks[t]}==masks[t]
  masks[t]={min(m,g(m)) for m in masks[t]}
  assert sorted(masks[t])==a['reps'] and len(masks[t])==108
 print('support',t,profiles,counts,len(hulls))
E=list(it.combinations(range(10),2))
def word(w,t,m):
 z=dict(zip(E,map(int,w)))
 assert len(w)==45 and {e for e,r in z.items() if r==8}==shapes[t]
 assert {e for e,r in z.items() if r==7}=={e for i,e in enumerate(pools[t]) if m>>i&1}
Z={}
R=a['rankLedger'];assert set(map(int,R))==masks[7]
for m,A in R.items():
 m=int(m);v=A['cells'];W=A['words']
 assert {r['c'] for r in v}=={0,1} and all(r['complete'] for r in v)
 assert sum(r['leaves'] for r in v)>=len(W) and bool(sum(r['leaves'] for r in v))==bool(W)
 for w in W:word(w,7,m);Z[w]=(7,m)
assert set(Z)==set(a['words'])
assert sum(c['visits'] for z in R.values() for c in z['cells'])==636974
assert sum(c['leaves'] for z in R.values() for c in z['cells'])==12
assert max(c['visits'] for z in R.values() for c in z['cells'])==25041
Bs={};vis={4:0,8:0}
for line in (H/'rank-4-8.out').read_text().splitlines():
 if not line.strip():continue
 start,typ,m,exitcode,rest=line.split(' ',4);t,m=int(typ),int(m)
 assert start=='B' and exitcode=='0' and (t,m) not in Bs
 vst=[];found=[]
 for v in rest.strip().strip(';').split(';'):
  if v.startswith('ASSIGN '):
   _,mm,ph,w=v.split();assert int(mm)==m
   word(w,t,m); Z[w]=(t,m);found.append((int(ph),w))
  else:
   mm,C=v.split(' ',1);assert int(mm)==m
   d=json.loads(C);vst.append(d);vis[t]+=d['visits']
 assert {d['c'] for d in vst}=={0,1} and all(d['complete'] for d in vst)
 assert all(d['leaves']==sum(c==d['c'] for c,_ in found) for d in vst)
 Bs[t,m]=True
assert set(Bs)=={(t,m) for t in (4,8) for m in masks[t]}
assert vis=={4:275411,8:278607}
assert set(Z)==set(json.loads((H/'sign-words.json').read_text()))
assert len(Z)==7
print('All 304 rank chambers complete; seven distinct words covered by Gram input.')
