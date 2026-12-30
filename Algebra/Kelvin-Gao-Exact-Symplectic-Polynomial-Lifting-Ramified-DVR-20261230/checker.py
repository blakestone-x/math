#!/usr/bin/env python3
"""Exact elementary diagnostics for divided symplectic lifting (unramified primes).
No dependence on numerical arithmetic or external packages."""
import itertools, math, random, json
rng=random.Random(261247084)
d=4;n=2; zero=(0,)*d
def add(*polys):
    z={}
    for P in polys:
        for a,c in P.items():z[a]=z.get(a,0)+c
    return {a:c for a,c in z.items() if c}
def scale(P,c):return {a:v*c for a,v in P.items() if v*c}
def mul(P,Q):
    R={}
    for a,c in P.items():
        for b,v in Q.items():
            e=tuple(x+y for x,y in zip(a,b));R[e]=R.get(e,0)+c*v
    return {a:c for a,c in R.items() if c}
def deriv(P,j):
    R={}
    for a,c in P.items():
        if a[j]:
            b=list(a);b[j]-=1;R[tuple(b)]=c*a[j]
    return R
def mod(P,M):return {a:c%M for a,c in P.items() if c%M}
def divcoeffs(F):
    # Compute pullback 2-form directly, then divide by gcd exactly.
    R={}
    for j in range(d):
      for l in range(j+1,d):
        P=add(*[add(mul(deriv(F[i],j),deriv(F[n+i],l)),
                    scale(mul(deriv(F[i],l),deriv(F[n+i],j)),-1)) for i in range(n)])
        if l==n+j and j<n:P=add(P,{zero:-1})
        for a,c in P.items():
            b=list(a);b[j]+=1;b[l]+=1;b=tuple(b);g=math.gcd(*b)
            assert c%g==0
            if c:R.setdefault(b,{})[(j,l)]=c//g
    return R
def val(c,p):
    if not c:return math.inf
    v=0
    while c%p==0:v+=1;c//=p
    return v
def valuation(R,p):return min((val(c,p) for c in R.values()),default=math.inf)
def last(F,p,r):
    vals=[]
    for a,R in divcoeffs(F).items():
        q=valuation(R,p)
        if q<r:vals.append(q+val(math.gcd(*a),p))
    return min(vals,default=math.inf)
def identity():
    return [{tuple(int(i==j) for j in range(d)):1} for i in range(d)]
def lift(F,p,r,m):
    base=[mod(P,p) for P in F]
    jac=[[deriv(P,j) for j in range(d)] for P in base]
    A=[P.copy() for P in F]
    for s in range(r,m):
        W=[{} for _ in range(d)]
        for a,C in divcoeffs(A).items():
            g=math.gcd(*a)
            if s>=m-val(g,p):continue
            assert all(c%(p**s)==0 for c in C.values())
            beta=[x//g for x in a];j=next(j for j,b in enumerate(beta) if b%p)
            inv=pow(beta[j]%p,-1,p)
            for (k,l),c in C.items():
                v=-(c//(p**s))*inv
                if k==j:t=l
                elif l==j:t=k;v=-v
                else:continue
                b=list(a);b[t]-=1;b=tuple(b)
                W[t][b]=(W[t].get(b,0)+v)%p
        U=[]
        for i in range(d):
            U.append(mod(add(*[add(mul(jac[i][j],W[j+n]),scale(mul(jac[i][j+n],W[j]),-1)) for j in range(n)]),p))
        A=[mod(add(P,scale(Q,p**s)),p**(s+1)) for P,Q in zip(A,U)]
    return A
def symp(F,p,m):
    return all(c*math.gcd(*a)%p**m==0 for a,R in divcoeffs(F).items() for c in R.values())
def monomials(deg):
    return [a for a in itertools.product(range(deg+1),repeat=d) if sum(a)<=deg]
def hamiltonian(p):
    exps=rng.sample(monomials(4),6)
    H={a:rng.randrange(1,p) for a in exps}
    # U = Ω grad H makes W=grad H at identity.
    return [deriv(H,i+n) if i<n else scale(deriv(H,i-n),-1) for i in range(d)]
count={"fixtures":0,"finite_obstructions":0,"lifts":0,"nontrivial_corrections":0,"degree_checks":0,"sharp_shears":0,"distinct_from_volume":0}
for p in [2,3,5]:
 for r in [1,2]:
  for rep in range(24):
    # For r=1 choose a single symplectic shear with arbitrary closed f_i(y).
    # For r=2 identity plus p Hamiltonian/closed-form direction is symplectic mod p².
    F=identity()
    if r==1:
        H={(0,0,a,b):rng.randrange(p) for a in range(4) for b in range(4-a)}
        F[0]=add(F[0],deriv(H,2))
        F[1]=add(F[1],deriv(H,3))
        if rep%3==0:F[0]=add(F[0],{(0,p,p-1,0):1})
    else:
        U=hamiltonian(p)
        F=[add(P,scale(Q,p)) for P,Q in zip(F,U)]
        if rep%3==0:F[0]=add(F[0],{(0,p,p-1,0):p})
    F=[mod(P,p**r) for P in F]
    assert symp(F,p,r)
    D=[max(map(sum,P)) for P in F];D0=max(D[i]+D[n+i] for i in range(n));H=D0-2
    M=last(F,p,r);assert M>=r
    count["fixtures"]+=1;count["finite_obstructions"]+=M!=math.inf
    m=min(M,r+2)
    for t in range(r+1,m+1):
        A=lift(F,p,r,t)
        assert symp(A,p,t)
        assert all(mod(P,p**r)==Q for P,Q in zip(A,F))
        count["lifts"]+=1;count["nontrivial_corrections"]+=any(P!=Q for P,Q in zip(A,F))
        for i,P in enumerate(A):
            assert max(map(sum,P))<=D[i]+H*((2*t-3) if r==1 else (t-r))
            count["degree_checks"]+=1
    if M!=math.inf:
        assert any(valuation(R,p)<r and valuation(R,p)+val(math.gcd(*a),p)==M for a,R in divcoeffs(F).items())
 for r in [1,2,3]:
    for h in [1,2,3]:
        L=p**h;F=identity();F[0]=add(F[0],{(0,L,L-1,0):p**(r-1)})
        assert symp(F,p,r+h-1) and last(F,p,r)==r+h-1
        assert not symp(F,p,r+h)
        # Shear independent of x1, all other coordinates identity, so determinant 1.
        assert deriv(F[0],0)=={zero:1}
        count["sharp_shears"]+=1;count["distinct_from_volume"]+=1
print(json.dumps(count,sort_keys=True))
