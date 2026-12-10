import sympy as s
from itertools import combinations
from functools import lru_cache
z=s.Symbol('z');C=[2,z];U=[1,z]
for k in range(2,12):
 C.append(s.expand(z*C[-1]-C[-2])); U.append(s.expand(z*U[-1]-U[-2]))
@lru_cache(None)
def facts(t):return [s.Poly(f,z).monic().as_expr() for f,e in s.factor_list(t)[1]]
@lru_cache(None)
def has(f):return s.Poly(f,z).count_roots(s.Rational(11,6),2)>0
assert s.Rational(11,6)**2 < 2+s.sqrt(2)
for i in range(1,5):
 for j in range(1,5):
  if i==j:continue
  q,v=U[i-1],U[j-1]
  labels=list(map(s.expand,[q*q*(2-C[2*k]) for k in range(1,6)]+[v*v*(2-C[2*k]) for k in range(1,5)]+[q*q+v*v+q*v*C[2*k+1] for k in range(5)]))
  unique=list(dict.fromkeys(labels))
  cand=set()
  for a,b in combinations(unique[:9],2):cand.update(facts(s.expand(a-b)))
  sols=[]; sturm=0; smallest=99
  for f in sorted(cand,key=str):
   if not has(f) or f==z-2:continue
   sturm+=1; residues=[s.rem(a,f,z) for a in labels]; smallest=min(smallest,len(set(residues)))
   if len(set(residues))<=8:sols.append((str(f),len(set(residues)),residues[:9].count(residues[9]),residues[10] in residues[:9]))
  assert len(unique)>=9 and not sols
  print(i,j,len(unique),len(cand),sturm,smallest if sturm else '-',len(sols),flush=True)