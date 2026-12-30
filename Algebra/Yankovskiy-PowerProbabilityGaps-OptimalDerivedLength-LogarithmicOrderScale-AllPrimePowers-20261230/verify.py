"""Exact diagnostics of the mixed-characteristic block and outer norm identity."""
from itertools import product
from math import factorial
from random import Random
from collections import defaultdict
def add(a,b,p):return tuple((x+y)%p for x,y in zip(a,b))
def scale(a,j,p):return tuple(j*x%p for x in a)
def rotate(a,j=1):j%=len(a);return a[-j:]+a[:-j] if j else a
def norm(M,a,p,mod):
    out=[]
    for row in M:
        d=defaultdict(int)
        for i in range(p):
            ai=scale(a,i,p)
            for b,c in row.items():d[add(b,ai,p)]=(d[add(b,ai,p)]+c)%mod
        out.append({b:c for b,c in d.items() if c})
    return out
def coeff_lambda(M,p,i):
    return sum(c*prod_except(b,i,p) for b,c in M[i].items())*pow(factorial(p-1),-1,p)%p
def prod_except(b,i,p):
    z=1
    for j,x in enumerate(b):
        if j!=i:z=z*x%p
    return z
def direct_Q(a,p):
    z=1
    for x in a:z=z*x%p
    return z
def block_test(rng):
    count=0
    for p in (2,3,5,7):
        for k in (2,3,4,5):
            mod=p**(k-1);fac=p**(k-2);zero=(0,)*p
            for _ in range(30):
                a=tuple(rng.randrange(p) for i in range(p))
                M=[]
                for i in range(p):
                    d=defaultdict(int)
                    for _ in range(25):
                        b=tuple(rng.randrange(p) for j in range(p));d[b]=(d[b]+rng.randrange(mod))%mod
                    d[zero]=(d[zero]+(a[i]-sum(d.values()))%p)%mod
                    assert sum(d.values())%p==a[i]
                    M.append(d)
                N=norm(M,a,p,mod)
                # p^{k-2} times N modulo p^{k-1}, then normalize.
                P=[{b:(fac*c%mod)//fac for b,c in row.items()} for row in N]
                q=direct_Q(a,p)
                assert all(coeff_lambda(P,p,i)==q for i in range(p))
                b=tuple(rng.randrange(p) for i in range(p))
                conj=[{add(x,b,p):c for x,c in row.items()} for row in P]
                assert all(coeff_lambda(conj,p,i)==q for i in range(p))
                rotated=[{rotate(x):c for x,c in row.items()} for row in rotate(tuple(P))]
                assert all(coeff_lambda(rotated,p,i)==q for i in range(p))
                count+=1
    return count
def outer_test(rng):
    count=0
    for p in (2,3,5):
        for r in (1,2,3):
            A=list(product(range(p),repeat=r));zero=(0,)*r
            for _ in range(12):
                U={b:tuple(rng.randrange(p) for _ in range(p)) for b in A}
                L=sum(sum(x) for x in U.values())%p
                for a in A:
                    for j in range(p):
                        if a==zero and j==0:continue
                        W={}
                        for b in A:
                            row=[0]*p
                            for i in range(p):
                                u=rotate(U[add(b,scale(a,-i,p),p)],i*j)
                                for t in range(p):row[t]=(row[t]+u[t])%p
                            W[b]=tuple(row)
                        v=sum(direct_Q(w,p) for w in W.values())%p
                        assert v==(L if a==zero else 0)
                        count+=1
    return count
if __name__=='__main__':
    rng=Random(78121)
    print('mixed-characteristic block/functional tests:',block_test(rng))
    print('all-outer-tuples orbit norm tests:',outer_test(rng))
