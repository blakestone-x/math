"""Verify exact nonlifting circuit stats and the twenty-five ratio index."""
import json,re,sys
from pathlib import Path
import sympy as S
index=json.loads(Path("symmetric-nonlifting-final-25-index.json").read_text())
# The checker removes these affine factors only within audit-covered sides.
t=S.symbols('t')
E=json.loads(Path("symmetric-affine-exception-index.json").read_text())
F={1:set(),2:set()}
for s in set(E['rank'])|set(E['pair_above_one'])|set(E['pair_below_one']):
 p=S.Poly(s,t,domain=S.ZZ)
 if p.degree() not in F:continue
 q=tuple(map(int,p.primitive()[1].all_coeffs()[::-1]));F[p.degree()].add(q)
 if p.degree()==2 and s not in E['rank']:
  assert p.count_roots(1,14)<=E['pair_above_one'].get(s,0)
  assert p.count_roots(S.Rational(1,43),1)<=E['pair_below_one'].get(s,0)
assert [len(F[d]) for d in (1,2)]==[28,210]
source=Path("verify_symmetric_nonlifting_final_25.cpp").read_text()
L=source.split("const set<pair<ll,ll>> exceptions=",1)[1].split(';',1)[0]
Q=source.split("const set<P> qExc=",1)[1].split(';',1)[0]
assert {tuple(map(int,x)) for x in re.findall(r'\{(-?\d+),(-?\d+)\}',L)}=={(-a,b) for a,b in F[1]}
assert {tuple(map(int,x)) for x in re.findall(r'\{(-?\d+),(-?\d+),(-?\d+),0\}',Q)}==F[2]
progress={}
roots={}
for line in sys.stdin:
 d=json.loads(line)
 side=d['ord']
 if 'roots' in d:
  key=side,d['r'];assert key not in roots
  roots[key]={tuple(c+[s]) for c,s in d['roots']}
 elif d['j']==70:
  assert side not in progress;progress[side]=d
assert set(progress)=={1,-1}
assert set(roots)=={(s,r) for s in (1,-1) for r in (2,3,4)}
expected={
 1:([10299,205809,200436,7625,4115,4115,25],
    [180817,4998242,4767595,522230,155706,0,0],
    [3387501,93027732,92542633,20076510,2623836,0,0]),
 -1:([10625,247087,240543,0,0,0,0],
     [190016,6528357,6241187,26244,5886,0,0],
     [3634766,133054138,132374562,3507679,341099,0,0])}
for s in (1,-1):
 for r in (2,3,4):
  assert progress[s]['rank'+str(r)]==expected[s][r-2]
 assert not roots[s,3] and not roots[s,4]
 field='above_one' if s==1 else 'below_one'
 rs=sorted(roots[s,2]);assert rs==list(map(tuple,index[field]))
 assert sum(not x[2] for x in rs)=={1:6,-1:0}[s]
 print(json.dumps({'side':s,'ratios':len(rs),'rational':sum(not x[2] for x in rs),'quadratic':sum(bool(x[2]) for x in rs),'ranks':expected[s]}))
