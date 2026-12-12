"""Compare hard-coded affine exclusions with the committed exact index."""
import json,re,sys
from pathlib import Path
import sympy as S
t=S.symbols('t')
E=json.loads(Path('symmetric-affine-exception-index.json').read_text())
F={1:set(),2:set()}
for s in set(E['rank'])|set(E['pair_above_one'])|set(E['pair_below_one']):
 p=S.Poly(s,t,domain=S.ZZ)
 if p.degree() not in F:continue
 q=tuple(map(int,p.primitive()[1].all_coeffs()[::-1]));F[p.degree()].add(q)
 if p.degree()==2:
  assert p.is_irreducible
  if s in E['rank']: assert p.count_roots(0,S.oo)==E['rank'][s]
  else:
   assert p.count_roots(1,14)<=E['pair_above_one'].get(s,0)
   assert p.count_roots(S.Rational(1,43),1)<=E['pair_below_one'].get(s,0)
assert tuple(map(len,F.values()))==(28,210)
def literal(name,delimit,start):
 source=Path(name).read_text().split(start,1)[1].split(';',1)[0]
 regs={"square":r'\[(-?\d+)n,(-?\d+)n\]',"curly2":r'\{(-?\d+),(-?\d+)\}',"curly4":r'\{(-?\d+),(-?\d+),(-?\d+),0\}'}
 return set(tuple(map(int,x)) for x in re.findall(regs[delimit],source))
exp={(-a,b) for a,b in F[1]}
assert literal('verify_symmetric_low_degree_two_sum_projection.js','square','const rationalExceptions=')==exp|{(0,1),(-1,1),(-2,1)}
assert literal('verify_symmetric_rational_three_sum_projection.cpp','curly2','const set<pair<ll,ll>> exceptions=')==exp
assert literal('verify_symmetric_quadratic_three_sum_projection.cpp','curly4','const set<P> qExc=')==F[2]
print(json.dumps({'exact_linear_exclusions':len(F[1]),'exact_quadratic_exclusions':len(F[2]),'missing_side_roots':0}))
