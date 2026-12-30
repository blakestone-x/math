#!/usr/bin/env python3
"""Exact finite-field diagnostics for the cyclic quotient rank correction."""
import random, json, math
rng=random.Random(40061230)
def trim(a,p):
    a=[x%p for x in a]
    while a and a[-1]==0:a.pop()
    return a
def rem(a,b,p):
    a=trim(a,p); b=trim(b,p)
    while a and len(a)>=len(b):
        k=len(a)-len(b); c=a[-1]*pow(b[-1],-1,p)%p
        for i,x in enumerate(b):a[i+k]=(a[i+k]-c*x)%p
        a=trim(a,p)
    return a
def gcd(a,b,p):
    while b:a,b=b,rem(a,b,p)
    return a
def rank(a,p):
    a=[row[:] for row in a]; r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]%p),None)
        if k is None:continue
        a[k],a[r]=a[r],a[k]
        iv=pow(a[r][j]%p,-1,p)
        a[r]=[(iv*x)%p for x in a[r]]
        for k in range(r+1,len(a)):
            c=a[k][j]%p
            if c:a[k]=[(x-c*y)%p for x,y in zip(a[k],a[r])]
        r+=1
        if r==len(a):break
    return r
def mult(a,b,p):
    g=len(a); c=[0]*g
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[(i+j)%g]=(c[(i+j)%g]+x*y)%p
    return c
def fold(a,g,p):
    b=[0]*g
    for i,x in enumerate(a):b[i%g]=(b[i%g]+x)%p
    return b
def add(a,b,p):
    return [(x+y)%p for x,y in zip(a,b)]
def expand(M,g):
    return [[M[i//g][j//g][(j%g-i%g)%g] for j in range(len(M[0])*g)] for i in range(len(M)*g)]
counts={"fixtures":0,"nonreduced":0,"rank_checks":0,"strict_deficit":0,"zigzag_gcd_checks":0}
for p in [2,3,5,7]:
  for g in range(1,13):
    f=[-1]+[0]*(g-1)+[1]
    for _ in range(25):
      a,b=rng.randrange(1,5),rng.randrange(1,5); r=rng.randrange(min(a,b)+1)
      ds=[]
      for i in range(r):
        d=[rng.randrange(p) for _ in range(rng.randrange(1,17))]
        if not trim(d,p):d=[1]
        ds.append(trim(d,p))
      exact=g*r-sum(len(gcd(f,d,p))-1 for d in ds)
      M=[[[0]*g for j in range(b)] for i in range(a)]
      for i,d in enumerate(ds):M[i][i]=fold(d,g,p)
      assert rank(expand(M,g),p)==exact
      for step in range(8):
        if a>1:
          i,j=rng.sample(range(a),2); c=[rng.randrange(p) for k in range(g)]
          M[i]=[add(x,mult(c,y,p),p) for x,y in zip(M[i],M[j])]
        if b>1:
          i,j=rng.sample(range(b),2); c=[rng.randrange(p) for k in range(g)]
          for row in M:row[i]=add(row[i],mult(row[j],c,p),p)
      assert rank(expand(M,g),p)==exact
      counts["fixtures"]+=1; counts["rank_checks"]+=2
      counts["nonreduced"]+=g%p==0;counts["strict_deficit"]+=exact<g*r
    for m in range(1,31):
      d=[-1]+[0]*(m-1)+[1]
      a=fold(d,g,p)
      assert rank(expand([[a]],g),p)==g-math.gcd(g,m)
      counts["zigzag_gcd_checks"]+=1
print(json.dumps(counts,sort_keys=True))
