#!/usr/bin/env python3
import sympy as s,itertools,collections
t,q=s.symbols('t q')
c=(1-t*t)/(1+t*t); d=2*t/(1+t*t)
H=[2+q*q+(2*v*c-2*u)*q-2*u*v*c for u,v in itertools.product((-1,1),repeat=2)]
V=[2+q*q+2*v*c*q-2*u*d for u,v in itertools.product((-1,1),repeat=2)]
A=[s.Integer(2),4*c*c,4*d*d]+H+V
charts={}
for i,j in itertools.product(range(4),repeat=2):
 h=s.cancel(H[i]-V[j]); l=s.Poly(h,q)
 Q=s.cancel(-l.nth(0)/l.nth(1))
 charts.setdefault(Q,[]).append((i,j))
assert len(charts) == 12
print("linear equalities", 16, "distinct charts", len(charts))
generic_count = collections.Counter()
all_factors = colliding_factors = 0
potential = set()
quartic = s.Poly((1-t)**4-12*t*t,t,domain=s.QQ)
cached={}
for Q,ij in charts.items():
 B=list(dict.fromkeys(s.cancel(a.subs(q,Q)) for a in A))
 D=[tuple(s.Poly(g,t,domain=s.QQ) for g in s.fraction(b)) for b in B]
 records=collections.defaultdict(list)
 for i,j in itertools.combinations(range(len(B)),2):
  a,b=D[i]; u,v=D[j]
  m=(a*v-b*u).monic()
  F=cached.get(m)
  if F is None: F=cached[m]=[p.monic() for p,e in m.factor_list()[1]]
  for p in F: records[p].append((i,j))
 ans=[]
 den=s.Poly(s.denom(Q),t,domain=s.QQ)
 for p,P in records.items():
  if len(P)<len(B)-7 or not den.rem(p): continue
  U=list(range(len(B)))
  def root(i):
   while i!=U[i]: i=U[i]
   return i
  for i,j in P: U[root(i)]=root(j)
  k=len({root(i) for i in range(len(B))})
  if k<=7:ans.append((p,k))
 generic_count[len(B)] += 1
 all_factors += len(records)
 colliding_factors += len(ans)
 potential.update(p.as_expr() for p,k in ans)
 if any(p == quartic for p,k in ans):
  assert Q in {s.cancel(i*c+j*d) for i,j in itertools.product((-1,1),repeat=2)}
 print(ij, 'generic',len(B),'factor rows',len(records),
       'palettes',sorted((str(p.as_expr()),k) for p,k in ans))
expected = {t, t-1, t+1, t*t+1, t*t+2*t-1, t*t-2*t-1,
            s.expand((1-t)**4-12*t*t), s.expand((1+t)**4-12*t*t)}
assert potential == expected
assert generic_count == {9:4,10:8}
assert (all_factors,colliding_factors) == (372,68)
print("generic palette counts",sorted(generic_count.items()))
print("chart-factor occurrences",all_factors,"at most seven values",colliding_factors,
      "distinct projected polynomials",len(potential))
