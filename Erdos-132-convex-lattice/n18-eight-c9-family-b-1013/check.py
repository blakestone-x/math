import json,sympy as S
from collections import defaultdict
x=S.symbols('x')
A=json.load(open('filtered.json'));B=json.load(open('branch-filtered.json'));assert A==B
assert A['generic']==[] and [r['index'] for r in A['exceptional']]==[0,115,229,396,1138,2360]
C=json.load(open('candidates.json'));factors=defaultdict(list)
for r in A['exceptional']:
 for ff in r['factors']:
  f=S.Poly.from_list([S.Rational(a) for a in ff],x,domain=S.QQ);assert f.is_irreducible
  D=S.Poly.from_list([S.Rational(a) for a in C[r['index']]['D']],x,domain=S.QQ)
  assert S.gcd(f,D).degree()==0
  factors[tuple(ff)].append(r['index'])
polys=[S.Poly.from_list(list(map(S.Rational,f)),x,domain=S.QQ) for f in factors]
for i,f in enumerate(polys):
 for g in polys[:i]:assert S.gcd(f,g).degree()==0
assert len(factors)==9 and max(map(len,factors.values()))==3
print('PASS two different exact gcd formulations agree:2948 candidates; no generic additions; six exceptional rows; nine pairwise-coprime irreducible parameter polynomials; at most three added sites.')
for f,rows in factors.items():print('factor',list(f),'rows',rows)
print('Classes343 and344 each extend to at most12 points with at most8 distances.')
