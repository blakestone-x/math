#!/usr/bin/env python3
"""Exact finite-field incidence diagnostic for the explicit conic witness.
No floating point; exhaustive projective directions over F_31.
This is an illustrative check, not the proof of genericity over C.
"""
from itertools import product
P=31
def cross(a,b):
    return [(a[1]*b[2]-a[2]*b[1])%P,(a[2]*b[0]-a[0]*b[2])%P,(a[0]*b[1]-a[1]*b[0])%P]
def rref(M,n):
    M=[list(row) for row in M]; piv=[]
    for j in range(n):
        i=next((i for i in range(len(piv),len(M)) if M[i][j]%P),None)
        if i is None: continue
        k=len(piv); M[k],M[i]=M[i],M[k]
        M[k]=[(x*pow(M[k][j]%P,-1,P))%P for x in M[k]]
        for i in range(len(M)):
            if i!=k and M[i][j]:
                h=M[i][j]; M[i]=[(a-h*b)%P for a,b in zip(M[i],M[k])]
        piv.append(j)
        if len(piv)==len(M): break
    return M,piv
def rank(M,n): return len(rref(M,n)[1])
def null(M,n):
    R,piv=rref(M,n); basis=[]
    for j in range(n):
        if j in piv: continue
        v=[0]*n; v[j]=1
        for i,k in enumerate(piv): v[k]=(-R[i][j])%P
        basis.append(v)
    return basis
def unit(n,i): return [int(j==i) for j in range(n)]
E=[unit(3,i) for i in range(3)]
def canonical(v):
    p=next(x for x in v if x%P)
    return tuple((x*pow(p%P,-1,P))%P for x in v)
def mv(M,v): return [sum(a*b for a,b in zip(row,v))%P for row in M]
def witness(ds):
    n=sum(ds); a=[]; off=0
    for d in ds:
        a.extend(unit(n,j) for j in range(off,off+d))
        a.append([P-1 if off<=j<off+d else 0 for j in range(n)])
        off+=d
    c=[[1,t,t**3%P] for t in range(1,len(a)+1)]
    return a,c
def flatten(a,b,c,n):
    T=[[0]*(3*n) for _ in range(3*n)]
    for av,bv,cv in zip(a,b,c):
        for i in range(n):
            if not av[i]: continue
            for j in range(n):
                if not bv[j]: continue
                for u in range(3):
                    for v,x in enumerate(cross(cv,E[u])):
                        T[3*i+v][3*j+u]=(T[3*i+v][3*j+u]+av[i]*bv[j]*x)%P
    return T
def check(ds):
    n=sum(ds); a,c=witness(ds); r=len(a)
    K=flatten(a,a,c,n); assert rank(K,3*n)==2*r
    U=null(K,3*n); assert len(U)==3*n-2*r
    # Each f in U is stored by its n columns (each of length 3).
    def Q(cv):
        rows=[]
        for f in U:
            cols=[cross(cv,f[3*j:3*j+3]) for j in range(n)]
            rows.extend(map(list,zip(*cols)))
        return rows
    target={canonical(cv):canonical(bv) for cv,bv in zip(c,a)}
    hits={}
    points=[[1,x,y] for x,y in product(range(P),repeat=2)]+[[0,1,y] for y in range(P)]+[[0,0,1]]
    for cv in points:
        rows=Q(cv); ker=null(rows,n)
        if not ker: continue
        assert len(ker)==1
        bv=canonical(ker[0]); assert target.get(tuple(cv))==bv
        hits[tuple(cv)]=bv
        cp=next(i for i,x in enumerate(cv) if x)
        bp=next(i for i,x in enumerate(bv) if x)
        cols=[]
        for i in range(3):
            if i==cp: continue
            col=[]
            for f in U:
                fb=[sum(f[3*j+u]*bv[j] for j in range(n))%P for u in range(3)]
                col.extend(cross(E[i],fb))
            cols.append(col)
        for j in range(n):
            if j!=bp: cols.append([row[j] for row in rows])
        assert rank(list(map(list,zip(*cols))),n+1)==n+1
    assert hits==target
    print(ds,'n',n,'r',r,'rank',2*r,'all projective directions',len(points),'hits',len(hits),'tangent rank',n+1)
for ds in [(5,),(5,5),(5,6)]:
    check(ds)
print('ALL EXACT INCIDENCE CHECKS PASS')
