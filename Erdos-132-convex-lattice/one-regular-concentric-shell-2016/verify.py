"""Quadratic equality audit, exact coefficients. Python 3.10+, SymPy 1.14.
F=0,1 denote grid and half-grid; polynomial coefficient lists are ascending.
The zero polynomial is () in monic form. No real-root approximation is used.
"""
from sympy import QQ
from itertools import combinations
from collections import Counter


def monic(f):
    if not any(f):return ()
    j=max(i for i,u in enumerate(f) if u)
    return tuple(u/f[j] for u in f[:j])+(f[j]/f[j],)


def diff(f,g):
    return monic(tuple(a-b for a,b in zip(f,g)))


def gcd(f,g):
    while g:
        while len(f)>=len(g):
            f=list(f)
            c=f[-1]
            for j in range(-len(g),0):
                f[j]-=c*g[j]
            f=monic(f)
        f,g=g,f
    return f


def exclude(f,K):
    # Divide out all factors T, T-1 and T+1.
    for v in (K.zero,K.one,-K.one):
        while f and sum((c*v**i for i,c in enumerate(f)),K.zero)==K.zero:
            if len(f)==3:f=(f[1]+v,K.one)
            else:f=(K.one,)
    return f


def source(k,F):
    K=QQ.cyclotomic_field(2*k)
    z=K.unit
    I,O=K.one,K.zero
    def c(i):return z**(i%(2*k))+z**((-i)%(2*k))
    q=k//2
    A=[(I+I-c(2*j),O,O) for j in range(1,q+1)]
    B=[(O,O,u[0]) for u in A]
    X=[(I,-c(j),I) for j in range(F,k+1,2)]
    return K,A,B,X,[(I,O,O),(O,O,I)]


def test(k,F):
    K,A,B,X,C=source(k,F)
    pool=None
    for y in A[:-1]:
        eq=[exclude(diff(y,j),K) for j in X+C]
        if () in eq:continue
        if pool is None:pool=set(eq)
        else:pool={gcd(a,b) for a in pool for b in eq}
        pool={a for a in pool if len(a)>1}
        if not pool:break
    assert pool==set()
    print('No possible common ratio:',k,F)


for k in range(7,22):
    for F in range(2):test(k,F)


def small(k,F):
    K,A,B,X,C=source(k,F)
    polys=list(dict.fromkeys(A+B+X+C))  # identical polynomial ranks count once
    eq=set(exclude(diff(a,b),K) for a,b in combinations(polys,2))
    tests=set()
    for f in eq:
        if len(f)<2:continue
        if len(f)==3:
            # Split if either root could satisfy a different equality alone.
            g=next((g for h in eq if len(g:=gcd(f,h))==2),None)
            if g:
                tests.update([g,(f[1]-g[0],K.one)])
                continue
        tests.add(f)
    tests.add(())  # generic radius
    parts={}
    for f in tests:
        ids={};labels=[]
        for p in polys:
            r=p
            if f:
                row=list(p)
                while len(row)>=len(f):
                    c=row[-1]
                    for j in range(-len(f),0):row[j]-=c*f[j]
                    residue=row.pop()
                    assert not residue
                r=tuple(row)
            labels.append(ids.setdefault(r,len(ids)))
        parts[tuple(labels)]=f
    count=0
    for mask in range(1,1<<k):
        pts=[j for j in range(k) if (mask>>j)&1]
        m=len(pts)
        ca=Counter(A[min(j-i,k+i-j)-1] for i,j in combinations(range(k),2))
        cb=Counter(B[min(j-i,k+i-j)-1] for i,j in combinations(pts,2))
        cx=Counter(X[(min(t,2*k-t)-F)//2] for i in range(k) for j in pts for t in [(2*j+F-2*i)%(2*k)])
        for center in [0,1]:
            cc=ca+cb+cx
            if center:cc+=Counter({C[0]:k,C[1]:m})
            N=k+m+center
            if N<5:continue
            assert sum(cc.values())==N*(N-1)//2
            for labels,f in parts.items():
                summ=Counter()
                for p,l in zip(polys,labels):summ[l]+=cc[p]
                assert sum(summ.values())==N*(N-1)//2
                assert sum(0<s<=N for s in summ.values())>=2,(k,F,mask,center,labels,f,summ)
                count+=1
    print('small:',k,F,len(parts),count)


for k in range(2,7):
    for F in range(2):small(k,F)
