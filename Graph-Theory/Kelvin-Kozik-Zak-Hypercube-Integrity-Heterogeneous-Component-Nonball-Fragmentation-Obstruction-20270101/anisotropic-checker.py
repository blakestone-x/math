"""Exact rational diagnostics for the normalized complete-factor group likelihood."""
from fractions import Fraction as F
from itertools import product
from collections import deque
from random import Random
rng=Random(123142)
local=0
for q in range(2,21):
  for d in range(q):
    w=F(d,q)
    for rho in (F(1,5),F(1,2),F(4,5)):
      for a in (F(1),F(3,2),F(7)):
        p=[rho*(z==0)+(1-rho)/q for z in range(q)]
        zvals=[]
        for z in range(q):
          zvals.append(a/q*sum((rho*(z==u)+(1-rho)/q)/p[z]-1 for u in range(1,d+1)))
        assert all(zvals[z]==(a*rho/(1-rho) if 1<=z<=d else -a*rho*w/(rho+(1-rho)/q) if z==0 else 0) for z in range(q))
        assert sum(p[z]*zvals[z] for z in range(q))==0
        var=sum(p[z]*zvals[z]**2 for z in range(q))
        assert var==a*a*rho*rho*(w/(1-rho)+w*w/(rho+(1-rho)/q))
        assert var<=a*a*rho*w/(1-rho)
        local+=1
orient=like=pointwise=0
for qs in [(2,3),(3,4),(2,2,3)]:
  n=len(qs); V=list(product(*(range(q) for q in qs))); N=len(V); ix={x:i for i,x in enumerate(V)}
  rhos=[F(j+1,j+3) for j in range(n)]; rates=[F(j+1,j+2) for j in range(n)]
  nbr=[]
  for x in V:
    row=[]
    for j,q in enumerate(qs):
      for u in range(q):
        if u!=x[j]:
          y=list(x); y[j]=u; row.append((ix[tuple(y)],j,u))
    nbr.append(row)
  kernels=[[[rho*(u==z)+(1-rho)/q for z in range(q)] for u in range(q)] for q,rho in zip(qs,rhos)]
  P=[]
  for x in V:
    row=[]
    for y in V:
      prob=F(1)
      for j in range(n): prob*=kernels[j][x[j]][y[j]]
      row.append(prob)
    P.append(row)
  for _ in range(50):
    S={x for x in range(N) if rng.randrange(2)}
    labels=[-1]*N; comps=[]
    for x in range(N):
      if x in S or labels[x]>=0:continue
      i=len(comps); C=[]; Q=deque([x]);labels[x]=i
      while Q:
        v=Q.popleft();C.append(v)
        for y,j,u in nbr[v]:
          if y not in S and labels[y]<0:labels[y]=i;Q.append(y)
      comps.append(C)
    for sel in [set(range(len(comps))),set(range(0,len(comps),2))]:
      T={i:[sum(P[x][y] for y in comps[i]) for x in range(N)] for i in sel}
      full=sum(rates[j]/qs[j]*((labels[x]==i)-(labels[y]==i))*(T[i][x]-T[i][y])
               for i in sel for x in range(N) for y,j,u in nbr[x])
      oriented=F(0)
      for x in S:
        groups={i:[] for i in sel}
        for y,j,u in nbr[x]:
          i=labels[y]
          if i not in sel:continue
          groups[i].append((j,u));oriented+=rates[j]/qs[j]*(T[i][y]-T[i][x])
          for z in range(N):
            W=kernels[j][u][V[z][j]]/kernels[j][V[x][j]][V[z][j]]-1
            assert P[x][z]*W==P[y][z]-P[x][z];like+=1
        for z in range(N):
          score={i:sum((rates[j]/qs[j]*(kernels[j][u][V[z][j]]/kernels[j][V[x][j]][V[z][j]]-1) for j,u in group),F(0)) for i,group in groups.items()}
          assert score.get(labels[z],F(0))<=max([F(0)]+list(score.values()));pointwise+=1
      assert full==2*oriented;orient+=1
print(f"PASS local exact variance cases={local} orientation identities={orient} likelihood identities={like} pointwise max comparisons={pointwise}")
