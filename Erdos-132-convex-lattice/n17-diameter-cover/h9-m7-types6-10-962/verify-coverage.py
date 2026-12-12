from pathlib import Path
from itertools import combinations
import json
H=Path(__file__).resolve().parent
def permitted(e,f,U):
 if len(set(e+f))<4:return True
 a,b=e;c,d=f
 if (a<c<b)!=(a<d<b):return True
 a,b,c,d=sorted(e+f)
 return (a,c) in U and (b,d) in U
def check(t):
 j=json.loads((H/f'type{t}.json').read_text())
 coarse=j['precheck']; assert t==coarse['type']
 U={tuple(e) for e in coarse['U']}
 P=[tuple(e) for e in coarse['pool']]
 E=list(combinations(range(9),2))
 assert P==[e for e in E if e not in U and all(permitted(e,f,U) for f in U)]
 M={m for m in range(1<<len(P)) if 4<=m.bit_count()<=7}
 for m in M:
  R=[e for i,e in enumerate(P) if m>>i&1]
  for x,y in combinations(R,2):
   if len(set(x+y))==4 and not permitted(x,y,U):
    a,b,c,d=sorted(x+y)
    assert (a,c) in U or (b,d) in U, 'otherwise this mask needs separate justification'
 assert len(M)==64
 V=coarse['records']; assert len(V)==len(M) and {r[0] for r in V}==M
 K={m for m,n,l,complete in V if not complete}
 assert K==set(coarse['kept'])
 for m,n,l,complete in V:
  if complete:assert l==0 and n<=coarse['budget']
 if t==10:
  def refl(e):return tuple(sorted((1-v)%9 for v in e))
  assert {refl(e) for e in U}==U
  ix=[P.index(refl(e)) for e in P]
  def mir(m):return sum((1<<x) for a,x in enumerate(ix) if m>>a&1)
  K={min(m,mir(m)) for m in K if mir(m) in K}
  assert len(K)==22
 else:assert len(K)==18
 A={int(m):v for m,v in j['allCompletedHulls'].items()}
 assert set(A)==K
 projections={}
 u=set()
 leaves=0
 for m,T in A.items():
  assert sorted(a['c'] for a in T['cells'])==[0,1] and all(a['complete'] for a in T['cells'])
  ws=T['words']; raw=sum(a['leaves'] for a in T['cells']); assert (raw==len(ws) if t==6 else raw>=len(ws)) and (bool(raw)==bool(ws)) 
  leaves+=raw
  v=set()
  for w in ws:
   assert len(w)==36 and set(w)<=set('12345678')
   assert {e for e,k in zip(E,w) if k=='8'}==U
   assert {e for e,k in zip(E,w) if k=='7'}=={p for i,p in enumerate(P) if m>>i&1}
   v.add('.'.join(str(i) for i,k in enumerate(w) if k=='6'))
  if v:projections[m]=v
  u.update(ws)
 assert {int(m):set(v) for m,v in j['projections'].items() if v}==projections
 pending={(k,m) for m in projections for k in (5,6) if 10-k<=m.bit_count()<=13-k}
 assert {(r['k'],r['dm']) for r in j['rows']}==pending
 assert len(j['rows'])==len(pending)==({6:15,10:13}[t])
 assert all(v['counts'][-1]==v['terminal']['pass']==0 for v in j['rows'])
 print(t,len(K),sum(bool(v['words']) for v in A.values()),leaves,len(u),len(pending),[sum(v['counts'][i] for v in j['rows']) for i in range(6)])
for t in [6,10]:check(t)
