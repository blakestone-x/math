#!/usr/bin/env python3
"""Exact, dependency-free checks over several finite fields (not a proof dependency)."""
from itertools import product
from random import Random
from math import gcd
class Field:
    def __init__(self,p,poly):
        self.p=p; self.poly=poly;self.m=len(poly)-1;self.size=p**self.m
    def digs(self,x):
        a=[]
        for _ in range(self.m): a.append(x%self.p);x//=self.p
        return a
    def enc(self,a):return sum((x%self.p)*self.p**i for i,x in enumerate(a))
    def add(self,a,b):return self.enc([x+y for x,y in zip(self.digs(a),self.digs(b))])
    def neg(self,a):return self.enc([-x for x in self.digs(a)])
    def mul(self,a,b):
        if not a or not b:return 0
        c=[0]*(2*self.m-1)
        for i,x in enumerate(self.digs(a)):
            for j,y in enumerate(self.digs(b)):c[i+j]=(c[i+j]+x*y)%self.p
        for i in range(len(c)-1,self.m-1,-1):
            z=c[i]
            if z:
                for j,x in enumerate(self.poly[:-1]):c[i-self.m+j]=(c[i-self.m+j]-z*x)%self.p
        return self.enc(c[:self.m])
    def pow(self,a,e):
        r=1
        while e:
            if e&1:r=self.mul(r,a)
            a=self.mul(a,a);e//=2
        return r
    def inv(self,a):
        assert a
        x=self.pow(a,self.size-2);assert self.mul(a,x)==1
        return x
    def dot(self,a,b):
        r=0
        for x,y in zip(a,b):r=self.add(r,self.mul(x,y))
        return r
    def trace(self,x,n):
        z=0
        for _ in range(n):z=self.add(z,x);x=self.pow(x,self.p)
        assert z<self.p
        return z
    def rank(self,rows):
        rows=[list(r) for r in rows];d=0
        if not rows:return 0
        for j in range(len(rows[0])):
            t=next((t for t in range(d,len(rows)) if rows[t][j]),None)
            if t is None:continue
            rows[d],rows[t]=rows[t],rows[d];iv=self.inv(rows[d][j]);rows[d]=[self.mul(iv,x) for x in rows[d]]
            for i in range(d+1,len(rows)):
                if rows[i][j]:
                    v=rows[i][j];rows[i]=[self.add(x,self.neg(self.mul(v,y))) for x,y in zip(rows[i],rows[d])]
            d+=1
            if d==len(rows):break
        return d

def irreducible(p,m):
    # Exhaustive divide by every monic polynomial of degree ≤m//2.
    for a in product(range(p),repeat=m):
        if not a[0]:continue
        poly=list(a)+[1];ok=True
        for d in range(1,m//2+1):
            for v in product(range(p),repeat=d):
                if not v[0]:continue
                r=poly[:]
                for i in range(m,d-1,-1):
                    z=r[i]
                    if z:
                        for j in range(d+1):r[i-d+j]=(r[i-d+j]-z*(v[j] if j<d else 1))%p
                if not any(r[:d]):ok=False;break
            if not ok:break
        if ok:return poly
    raise RuntimeError("no irreducible")

def basis_and_dual(F,n):
    K=[x for x in range(F.size) if F.pow(x,F.p**n)==x]
    assert len(K)==F.p**n
    b=[];sp={0}
    for x in K:
        if x not in sp:
            b.append(x);sp={F.add(y,F.mul(a,x)) for y in sp for a in range(F.p)}
    assert len(b)==n
    signatures={tuple(F.trace(F.mul(x,y),n) for x in b):y for y in K}
    h=[signatures[tuple(int(i==j) for j in range(n))] for i in range(n)]
    return b,h
def rows(F,g,T):
    n=len(g);k=len(T)
    return [[F.add(g[i][j],F.dot(T[i],[g[k+u][j] for u in range(n-k)])) for j in range(n)] for i in range(k)]
def predicted(F,n,k,T,R,s):
    adj=[[] for _ in range(n)];pins=set()
    for r in R:
        for i,t in enumerate(T):
            nz=[u for u,x in enumerate(t) if x]
            a=(i+r)%n
            if not nz:pins.add(a);continue
            assert len(nz)==1
            u=nz[0];b=(k+u+r)%n;eta=F.pow(t[u],F.p**((s*r)%F.m))
            gamma=F.neg(F.inv(eta))
            adj[a].append((b,gamma));adj[b].append((a,F.inv(gamma)))
    vals={};count=0
    for a in range(n):
        if a in vals:continue
        vals[a]=1;queue=[a];valid=True
        for x in queue:
            if x in pins:valid=False
            for y,g in adj[x]:
                z=F.mul(vals[x],g)
                if y in vals:
                    if vals[y]!=z:valid=False
                else:vals[y]=z;queue.append(y)
        if valid:count+=1
    return n-count
def main():
    rng=Random(191113059);total_dual=total_graph=0
    for p,m,n in [(2,6,3),(2,8,4),(3,4,4),(3,6,3),(3,6,6)]:
        F=Field(p,irreducible(p,m));g,h=basis_and_dual(F,n)
        for rep in range(24):
            s=rng.choice([i for i in range(1,m) if gcd(i,m)==1]);k=rng.randrange(1,n)
            G=[[F.pow(x,p**((s*j)%m)) for x in g] for j in range(n)]
            H=[[F.pow(x,p**((s*j)%m)) for x in h] for j in range(n)]
            assert [[F.dot(x,y) for y in H] for x in G]==[[int(i==j) for j in range(n)] for i in range(n)]
            T=[[rng.randrange(F.size) for _ in range(n-k)] for _ in range(k)]
            C=rows(F,G,T)
            U=[[F.neg(T[i][u]) for i in range(k)] for u in range(n-k)]
            D=rows(F,H[k:]+H[:k],U)
            assert F.rank(C)==k and F.rank(D)==n-k
            assert all(F.dot(c,d)==0 for c in C for d in D)
            total_dual+=1
            T=[[0]*(n-k) for _ in range(k)]
            ell=rng.randrange(0,min(k,n-k)+1)
            for i,u in zip(rng.sample(range(k),ell),rng.sample(range(n-k),ell)):T[i][u]=rng.randrange(1,F.size)
            R=sorted(rng.sample(range(m),rng.randrange(1,m+1)))
            C=rows(F,G,T);U=[[F.neg(T[i][u]) for i in range(k)] for u in range(n-k)]
            D=rows(F,H[k:]+H[:k],U)
            A=[ [F.pow(x,p**((s*r)%m)) for x in c] for r in R for c in C]
            B=[ [F.pow(x,p**((s*r)%m)) for x in d] for r in R for d in D]
            assert F.rank(A)==predicted(F,n,k,T,R,s)
            assert F.rank(B)==predicted(F,n,n-k,U,R,s)
            total_graph+=2
        print(f"p={p}, m={m}, n={n}: exact checks passed")
    print(f"dense dual cases={total_dual}; arbitrary-shift gain rank cases={total_graph}; all passed")
if __name__=="__main__":main()
