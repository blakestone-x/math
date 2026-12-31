#!/usr/bin/env python3
"""Deterministic independent checker of all nonbinary finite cases.
Integers encode coefficients in base p, low degree first.
Uses only Python's standard library and exact arithmetic.
"""
import json
from pathlib import Path

def isprime(p):
    return p>=2 and all(p%a for a in range(2,p) if a*a<=p)

def primepower(q):
    p=next((p for p in range(2,q+1) if q%p==0 and isprime(p)),None)
    if p is None:return None
    s=0
    while q%p==0:q//=p;s+=1
    return (p,s) if q==1 else None

def trim(f):
    f=list(f)
    while f and f[-1]==0:f.pop()
    return f

def digits(a,p):
    f=[]
    while a:a,r=divmod(a,p);f.append(r)
    return f

def encode(f,p):
    a=0
    for c in f[::-1]:a=p*a+c
    return a

def sub(f,g,p):
    return trim([( (f[i] if i<len(f) else 0)-(g[i] if i<len(g) else 0))%p
                 for i in range(max(len(f),len(g)))])

def rem(f,g,p):
    f=trim(f);g=trim(g)
    assert g
    inv=pow(g[-1],-1,p)
    while len(f)>=len(g):
        j=len(f)-len(g);a=f[-1]*inv%p
        for i,c in enumerate(g):f[i+j]=(f[i+j]-a*c)%p
        f=trim(f)
    return f

def gcd(f,g,p):
    while g:f,g=g,rem(f,g,p)
    return [a*pow(f[-1],-1,p)%p for a in f] if f else []

class Field:
    def __init__(self,p,d,P):
        self.p=p;self.d=d;self.P=digits(P,p);self.Q=p**d
        assert len(self.P)==d+1 and self.P[-1]==1 and self.P[0]
    def coords(self,a):
        f=digits(a,self.p)
        assert len(f)<=self.d
        return f+[0]*(self.d-len(f))
    def add(self,a,b):
        return encode([(x+y)%self.p for x,y in zip(self.coords(a),self.coords(b))],self.p)
    def mul(self,a,b):
        p=self.p
        f=digits(a,p);g=digits(b,p)
        if not f or not g:return 0
        z=[0]*(len(f)+len(g)-1)
        for i,x in enumerate(f):
            for j,y in enumerate(g):z[i+j]=(z[i+j]+x*y)%p
        return encode(rem(z,self.P,p),p)
    def power(self,a,e):
        z=1
        while e:
            if e&1:z=self.mul(z,a)
            a=self.mul(a,a);e>>=1
        return z
    def irreducible(self):
        x=self.p # polynomial X
        for i in range(1,self.d+1):
            x=self.power(x,self.p)
            if i<=self.d//2 and gcd(self.P,sub(digits(x,self.p),[0,1],self.p),self.p)!=[1]:
                return False
        return x==self.p

def rank(rows,p):
    M=[r[:] for r in rows];r=0
    for j in range(len(M[0])):
        i=next((i for i in range(r,len(M)) if M[i][j]),None)
        if i is None:continue
        M[r],M[i]=M[i],M[r]
        inv=pow(M[r][j],-1,p)
        M[r]=[a*inv%p for a in M[r]]
        for i in range(r+1,len(M)):
            a=M[i][j]
            if a:M[i]=[(x-a*y)%p for x,y in zip(M[i],M[r])]
        r+=1
    return r

# Exact finite reduction: n<=3 handled analytically; n>=28 triple lemma.
# For n=4..27, q>=2n union bound handles all sufficiently large fields.
# q=2 separately checked in check.py.
expected={(n,q) for n in range(4,28) for q in range(3,2*n)
          if primepower(q) is not None
          and (q**n-1)%((q-1)*(n+1))==0
          and q**n<=(4*q*q*(n+1)**2)**2}
assert len(expected)==17
# Base threshold n=28 and monotonicity as n increases
assert 2**(28-4)>(4*29**2)**2
assert 2*29**4>30**4
data=json.loads(Path(__file__).with_name('projective-certificates.json').read_text())
assert {(r['n'],r['q']) for r in data}==expected and len(data)==len(expected)
for v in data:
    n,q,p,s=v['n'],v['q'],v['p'],v['s']
    P,beta,root,C=v['polynomial'],v['beta'],v['root'],v['circuit']
    assert primepower(q)==(p,s) and p**s==q
    k=n+1;d=n*s;F=Field(p,d,P);Q=F.Q
    assert Q==q**n and F.irreducible()
    assert (Q-1)%((q-1)*k)==0
    assert 0<beta<Q and F.power(beta,q-1)==1
    assert len({F.power(beta,j) for j in range(q-1)})==q-1
    subbasis=[F.power(beta,j) for j in range(s)]
    assert rank([F.coords(b) for b in subbasis],p)==s
    # An element of order q-1 lies in the unique q-element subfield;
    # its first s powers are independent and hence a subfield basis.
    assert all(F.power(b,q)==b for b in subbasis)
    assert 0<root<Q and F.power(root,k)==1
    assert len({F.power(root,j) for j in range(k)})==k
    assert len(C)==k and len(set(C))==k and all(0<c<Q for c in C)
    z=0
    for c in C:z=F.add(z,c)
    assert z==0
    # Independence of first n over F_q equivalent to these sn
    # products being a basis of F_Q over F_p.
    assert rank([F.coords(F.mul(c,b)) for c in C[:-1] for b in subbasis],p)==d
    assert [F.power(c,(Q-1)//k) for c in C]==[F.power(root,j) for j in range(k)]
    print(f"PASS PG({n-1},{q}) rank={n} prime_field_rank={d} coset_labels={k}")
print("PASS all 17 exceptional nonbinary projective geometries")
