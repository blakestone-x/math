import sys,json
# SciPy proposes witnesses only; every accepted status below is checked over Q.
from fractions import Fraction as F
from collections import Counter
from scipy.optimize import linprog
C=Counter()
out=[]
for line in sys.stdin:
 W,O,P,R=json.loads(line);C['rank']+=1
 A=[[-a for a in r[:-1]]+[1] for r in R]; B=[r[-1] for r in R]
 d=len(A[0])-1
 sol=linprog([0]*d+[-1],A_ub=A,b_ub=B,bounds=[(None,None)]*(d+1),method='highs')
 assert sol.success,(W,O,P,sol.message)
 if sol.x[-1]>1e-8:
  v=[F(float(x)).limit_denominator(10**8) for x in sol.x[:-1]]
  if not all(sum(a*x for a,x in zip(r,v))+r[-1]>0 for r in R):
   C['unverified feasible']+=1
  else:C['affine feasible']+=1
  out.append((W,O,P))
 else:
  w=[F(-float(x)).limit_denominator(10**8) for x in sol.ineqlin.marginals]
  if not any(w) or min(w)<0 or any(sum(r[i]*x for r,x in zip(R,w)) for i in range(d)) or sum(r[-1]*x for r,x in zip(R,w))>0:
   C['unverified infeasible']+=1
   out.append((W,O,P))
  else:C['affine infeasible']+=1
assert C==Counter({'rank':4236,'affine infeasible':3898,'affine feasible':338}),C
words=len(set(tuple(t[0]) for t in out))
placements=len(set((tuple(t[0]),tuple(t[1])) for t in out))
assert (words,placements)==(23,32)
if '--json' in sys.argv:
 print(json.dumps(out,separators=(',',':')))
else:
 print("rationally verified: 4236 ranks, 3898 impossible, 338 feasible; 23 words, 32 placements")
