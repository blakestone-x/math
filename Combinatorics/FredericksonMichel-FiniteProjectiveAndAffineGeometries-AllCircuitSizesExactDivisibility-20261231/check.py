#!/usr/bin/env python3
"""Exact deterministic all 12 lower-circuit-size exceptional certificates."""
from field import *
def passes(n,q,k):
    Q=q**n
    if Q>(4*q*q*k*k)**2:return True
    A=Q-2-k*k*q**(k-2)
    if A>0 and A*A>k**4*Q:return True
    B=Q-2-k*q**(k-2)
    if B>0 and B*B>4*k**4*Q:return True
    return False
expected={(n,q,k) for n in range(3,28) for q in range(2,2*n)
          if primepower(q) is not None for k in range(3,n+1)
          if (q**n-1)%((q-1)*k)==0 and not passes(n,q,k)}
assert len(expected)==12
assert 2**(28-4)>(4*29**2)**2 and 2*29**4>30**4
assert (3*6**3-8)**2>16*3**4*6**3 # n=3,q>=6 pair lemma
data=json.loads(Path(__file__).with_name('certificates.json').read_text())
assert {(r['n'],r['q'],r['k']) for r in data}==expected and len(data)==len(expected)
for v in data:
    n,q,k,p,s=(v[z] for z in ('n','q','k','p','s'))
    P,beta,root,C=v['polynomial'],v['beta'],v['root'],v['circuit']
    assert primepower(q)==(p,s) and p**s==q
    d=n*s;F=Field(p,d,P);Q=F.Q
    assert Q==q**n and F.irreducible()
    assert (Q-1)%((q-1)*k)==0
    assert 0<beta<Q and F.power(beta,q-1)==1
    assert len({F.power(beta,j) for j in range(q-1)})==q-1
    subbasis=[F.power(beta,j) for j in range(s)]
    assert rank([F.coords(b) for b in subbasis],p)==s
    assert all(F.power(b,q)==b for b in subbasis)
    assert 0<root<Q and F.power(root,k)==1
    assert len({F.power(root,j) for j in range(k)})==k
    assert len(C)==k and len(set(C))==k and all(0<c<Q for c in C)
    z=0
    for c in C:z=F.add(z,c)
    assert z==0
    assert rank([F.coords(F.mul(c,b)) for c in C[:-1] for b in subbasis],p)==(k-1)*s
    assert [F.power(c,(Q-1)//k) for c in C]==[F.power(root,j) for j in range(k)]
    print(f'PASS PG({n-1},{q}), circuit size={k}, rank={k-1}, prime rank={(k-1)*s}')
print('PASS all 12 exceptional lower circuit sizes')
