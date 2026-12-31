from field import *
import random
rng=random.Random(20261231)
def passes(n,q,k):
    Q=q**n
    if Q>(4*q*q*k*k)**2:return True
    A=Q-2-k*k*q**(k-2)
    if A>0 and A*A>k**4*Q:return True
    B=Q-2-k*q**(k-2)
    if B>0 and B*B>4*k**4*Q:return True
    return False
expected=[(n,q,k) for n in range(3,28) for q in range(2,2*n)
          if primepower(q) is not None for k in range(3,n+1)
          if (q**n-1)%((q-1)*k)==0 and not passes(n,q,k)]
assert len(expected)==12
out=[]
for n,q,k in expected:
    p,s=primepower(q);d=n*s;Q=q**n
    while True:
        P=Q+rng.randrange(1,Q)
        if P%p==0:continue
        F=Field(p,d,P)
        if F.irreducible():break
    def root(order):
        while True:
            z=F.power(rng.randrange(1,Q),(Q-1)//order)
            if len({F.power(z,j) for j in range(order)})==order:return z
    beta=root(q-1)
    subbasis=[F.power(beta,j) for j in range(s)]
    r=root(k); labels=[F.power(r,j) for j in range(k)]
    def coset(a,j):return a and F.power(a,(Q-1)//k)==labels[j]
    def randcos(j):
        while True:
            a=rng.randrange(1,Q)
            if coset(a,j):return a
    def independent(C):
        if not C:return True
        return rank([F.coords(F.mul(c,b)) for c in C for b in subbasis],p)==len(C)*s
    for attempt in range(10000):
        C=[]
        for j in range(k-2):
            for _ in range(10000):
                a=randcos(j)
                if independent(C+[a]):C.append(a);break
            else:raise RuntimeError('independent sampling failed')
        x=0
        for a in C:x=F.add(x,a)
        for _ in range(min(Q,1000)):
            y=randcos(k-2)
            z=F.mul(p-1,F.add(x,y))
            if coset(z,k-1) and independent(C+[y]):
                C.extend([y,z]);break
        if len(C)==k:break
    else:raise RuntimeError(f'no witness {n,q,k}')
    out.append(dict(n=n,q=q,k=k,p=p,s=s,polynomial=P,beta=beta,root=r,circuit=C))
    print('FOUND',n,q,k,attempt,flush=True)
Path('certificates.json').write_text(json.dumps(out,indent=2)+'\n')
