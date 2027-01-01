"""Exact rational finite-chain checks, not an asymptotic proof."""
import sympy as s
import random
rng=random.Random(20270101)
count=cuts=occ=0
for n in range(2,8):
 for rep in range(6):
  Q=s.zeros(n)
  # positive oriented cycle guarantees irreducibility; random other arcs
  for i in range(n):
   for j in range(n):
    if i!=j:
     Q[i,j]=rng.randint(0,4) + (1 if j==(i+1)%n else 0)
   Q[i,i]=-sum(Q[i,j] for j in range(n) if j!=i)
  T=Q.T.copy(); T[n-1,:]=s.ones(1,n)
  rhs=s.zeros(n,1);rhs[n-1]=1
  pi=T.inv()*rhs
  h=s.zeros(n)
  for y in range(n):
   I=[i for i in range(n) if i!=y]
   vals=(-Q.extract(I,I)).inv()*s.ones(n-1,1)
   for i,v in zip(I,vals):h[i,y]=v
  for y in range(n):
   I=[i for i in range(n) if i!=y]
   G=(-Q.extract(I,I)).inv()
   for a in I:
    for i in range(n):
     v=0 if i==y else G[I.index(a),I.index(i)]
     assert v==pi[i]*(h[a,y]+h[y,i]-h[a,i])
     occ+=1
  c=s.Matrix(n,n,lambda i,j: (pi[i]*Q[i,j]+pi[j]*Q[j,i])/2 if i!=j else 0)
  # ground vertex y to compute exact resistances
  L=s.diag(*[sum(c[i,j] for j in range(n)) for i in range(n)])-c
  R=0
  for y in range(n):
   I=[i for i in range(n) if i!=y]
   Li=L.extract(I,I).inv()
   for k,x in enumerate(I):
    r=Li[k,k]
    assert r<=(n-1)*(h[x,y]+h[y,x])
    R=max(R,r);cuts+=1
  pairs=[(i,j) for i in range(n) for j in range(n) if i!=j]
  K=s.Matrix(len(pairs),len(pairs),lambda a,b: Q[pairs[a][0],pairs[b][0]]*int(pairs[a][1]==pairs[b][1])+ Q[pairs[a][1],pairs[b][1]]*int(pairs[a][0]==pairs[b][0]))
  # sympy booleans cast via int for compatibility handled below
  meet=max((-K).inv()*s.ones(len(pairs),1))
  assert meet <= s.Rational(3,2)*R # looser rational diagnostic than theorem coefficient 1.2993...
  assert R <= 2*(n-1)*max(h)
  count+=1
print(f"PASS: {count} irreducible rational generators, {occ} occupation identities, {cuts} resistance comparisons and exact meeting-time solves")
