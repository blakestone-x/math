#!/usr/bin/env python3
"""Diagnostics for scoped Gaussian homogeneous embedding criteria."""
import random
import sympy as sp
J=sp.Matrix([[0,1],[-1,0]])
Omega=sp.diag(J,J,J)
Y=sp.diag(1,1,1,0,1,0)
K=sp.zeros(6)
K[:2,:2]=J
K[2,4]=1; K[4,2]=-1
K[3,5]=1; K[5,3]=-1
assert K*K==-sp.eye(6)
assert K*Omega+Omega*K.T==sp.zeros(6)
assert K*Y+Y*K.T==sp.zeros(6)
assert Y.rank()==4
print("scalar sign reversal: even-rank paired-radical fixture PASS")
# A phase-space rotation by pi/2 with anisotropic additive noise.
# u=1, traceless Y has vector norm 1/2; branch generator norm=|omega|/2.
assert sp.pi/4<1 and 3*sp.pi/4>1
print("one-mode principal branch passes while next branch fails: PASS")
# Reciprocal resonance: r exp(i theta), r^-1 exp(i theta).
# Opposite moduli and unequal integer branches give exactly zero integral.
s=sp.symbols('s', real=True)
assert sp.integrate(sp.exp(2*sp.pi*sp.I*s),(s,0,1))==0
assert sp.integrate(sp.Integer(1),(s,0,1))==1
print("reciprocal-resonance free-versus-fixed integral identity: PASS")
# Exact integer graph compression, randomized conjugation-compatible constraints.
rng=random.Random(20270101)
checks=0
for pairs in range(1,13):
  d=2*pairs; bar=lambda i:i^1
  for _ in range(40):
    vals=[]
    for j in range(pairs):
      a=rng.choice([0,1,-1,2,1000000,-1000000,1000001,-1000001])
      vals.extend([a,-a])
    M=3
    edges=set()
    zeros=set()
    unequal=set()
    for i in range(d):
      for j in range(i):
        if abs(vals[i]-vals[j])<=M and rng.random()<.4:
          edges.add(tuple(sorted((i,j))))
          edges.add(tuple(sorted((bar(i),bar(j)))))
        if rng.random()<.2:
          if vals[i]==vals[j]:
            zeros.add((i,j)); edges.add(tuple(sorted((i,j))))
            edges.add(tuple(sorted((bar(i),bar(j)))))
          else: unequal.add((i,j))
    adj=[set() for _ in range(d)]
    for i,j in edges: adj[i].add(j); adj[j].add(i)
    comps=[]; seen=set()
    for i in range(d):
      if i in seen: continue
      c={i}; stack=[i]; seen.add(i)
      while stack:
        for j in adj[stack.pop()]:
          if j not in seen: seen.add(j); c.add(j); stack.append(j)
      comps.append(frozenset(c))
    new=vals.copy(); done=set(); number=0
    for comp in comps:
      if comp in done: continue
      conj=frozenset(bar(i) for i in comp)
      done|={comp,conj}
      if comp==conj: continue
      number+=1; i=min(comp)
      shift=(3*d*M+1)*(number+1)-vals[i]
      for j in comp: new[j]+=shift
      for j in conj: new[j]-=shift
    B=d*M+(3*d*M+1)*(d+1)
    assert max(map(abs,new))<=B
    assert all(new[bar(i)]==-new[i] for i in range(d))
    assert all(new[i]-new[j]==vals[i]-vals[j] for i,j in edges)
    assert all(new[i]==new[j] for i,j in zeros)
    assert all(new[i]!=new[j] for i,j in unequal)
    checks+=1
print(f"seeded exact conjugation-compatible bounded graph replacements: {checks} PASS")
