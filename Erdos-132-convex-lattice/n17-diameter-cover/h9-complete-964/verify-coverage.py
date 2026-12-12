from pathlib import Path
from itertools import combinations
import json
H=Path(__file__).resolve().parent
def perm(e,f,U,k):
 if len(set(e+f))<4:return True
 a,b=e;c,d=f
 if (a<c<b)!=(a<d<b):return True
 a,b,c,d=sorted(e+f)
 return sum(p in U for p in [(a,c),(b,d)])>=k
def check(t,j):
 a=j['precheck'];U={tuple(e) for e in a['U']};P=[tuple(e) for e in a['pool']]
 E=list(combinations(range(9),2))
 assert a['type']==t and len(U)==7
 assert P==[e for e in E if e not in U and all(perm(e,f,U,2) for f in U)]
 def checked(m):
  R=[e for i,e in enumerate(P) if m>>i&1]
  return all(perm(x,y,U,1) for x,y in combinations(R,2))
 M={m for m in range(1<<len(P)) if 4<=m.bit_count()<=8 and checked(m)}
 assert len(M)==({7:64,8:163,9:64}[t])
 assert len(a['records'])==len(M) and {m for m,_,_,_ in a['records']}==M
 for m,n,l,c in a['records']:
  if c:assert l==0 and n<=a['budget']
 K={m for m,_,_,c in a['records'] if not c}
 assert K==set(a['kept'])
 refl_center={7:3,8:2,9:6}[t]
 def refl(e):return tuple(sorted((refl_center-v)%9 for v in e))
 assert {refl(e) for e in U}==U
 ix=[P.index(refl(e)) for e in P]
 def mir(m):return sum((1<<x) for a,x in enumerate(ix) if m>>a&1)
 K={min(m,mir(m)) for m in K if mir(m) in K}
 assert len(K)==({7:17,8:25,9:20}[t])
 S={int(m):v for m,v in j['allCompletedHulls'].items()}
 assert set(S)==K
 projection={};words={};leaves=0
 for m,z in S.items():
  assert sorted(b['c'] for b in z['cells'])==[0,1] and all(b['complete'] for b in z['cells'])
  w=z['words'];q=sum(b['leaves'] for b in z['cells'])
  assert (q==len(w) if t in (7,8) else q>=len(w)) and bool(q)==bool(w)
  leaves+=q
  for s in w:
   assert len(s)==36 and set(s)<=set('12345678')
   assert {e for e,k in zip(E,s) if k=='8'}==U
   assert {e for e,k in zip(E,s) if k=='7'}=={p for i,p in enumerate(P) if m>>i&1}
   assert words.setdefault(s,m)==m
   projection.setdefault(m,set()).add('.'.join(str(i) for i,k in enumerate(s) if k=='6'))
 assert {int(m):set(v) for m,v in j['projections'].items() if v}==projection
 if t==9:
  expected={(k,m) for m in projection for k in (5,6) if 10-k<=m.bit_count()<=13-k}
  assert len(expected)==13
 else:
  m={7:95,8:237}[t]
  expected={(k,m) for k in (5,6) if 10-k<=m.bit_count()<=13-k}
  assert len(expected)==2
 rows=j['rows']
 assert len(rows)==len(expected) and {(r['k'],r['dm']) for r in rows}==expected
 assert all(r['counts'][-1]==r['terminal']['pass']==0 for r in rows)
 print(t,len(K),len(projection),leaves,len(words),len(expected),[sum(r['counts'][i] for r in rows) for i in range(6)])
 return words
A=json.loads((H/'type78.json').read_text())
w7,w8=check(7,A['7']),check(8,A['8'])
check(9,json.loads((H/'type9.json').read_text()))
assert not set(w7)&set(w8)
expected=set(w7)|set(w8)
assert len(expected)==90
Z=[v for p in H.glob('gram-ledger-*.json') for v in json.loads(p.read_text())]
assert len(Z)==90 and {z[1] for z in Z}==expected
HARD={z[1] for z in Z if z[-1]=='mixed terminal separately verified'}
assert HARD=={'248876422678874347887135682347124132','257886522578875256887246781457346142'}
assert w7['248876422678874347887135682347124132']==95
assert w8['257886522578875256887246781457346142']==237
print('Every hull word is covered by a Gram certificate or a completed mixed replay.')
