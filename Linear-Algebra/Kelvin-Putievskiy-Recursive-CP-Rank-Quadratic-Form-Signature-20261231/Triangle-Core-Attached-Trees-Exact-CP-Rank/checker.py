"""Exact rational constructive verification, not an independent CP-rank oracle."""
import random
from collections import defaultdict
from itertools import product
from sympy import Matrix, Rational, zeros, diag
rng=random.Random(20261231)
def randmat(n,m):
    return Matrix(n,m,lambda i,j:rng.randint(-2,2))
def vec(n): return randmat(n,1)
def dot(x,y): return (x.T*y)[0]
def contains(M,a): return M.row_join(a).rank()==M.rank()
def solve(M,a):
    s,params=M.gauss_jordan_solve(a)
    return s.subs({p:0 for p in params})
def rank1(M):
    L,R=M.rank_decomposition()
    return [(L[:,k],R[k,:].T) for k in range(L.cols)]
def addterm(out,vs,coef=1):
    fibers=[[(i,x) for i,x in enumerate(v) if x] for v in vs]
    for inds in product(*fibers):
        key=tuple(i for i,x in inds); val=coef
        for i,x in inds: val*=x
        out[key]+=val
def anchor(n): return Matrix([1]+[0]*n)
def addpair(out,ds,i,j,P):
    for k in range(P.rows):
        for l in range(P.cols):
            key=[0]*len(ds); key[i]=k+1; key[j]=l+1
            out[tuple(key)]+=P[k,l]
def addsingle(out,ds,i,a):
    for k,x in enumerate(a):
        key=[0]*len(ds); key[i]=k+1; out[tuple(key)]+=x

def run(q,D,case):
    ds=[q]*3+[rng.randint(1,3) for _ in range(D-3)]
    J=diag(*[rng.choice([-3,-2,-1,1,2,3]) for _ in range(q)])
    # Force an actual isotropic direction in some instances.
    if q>=2 and case%5==0: J=diag(1,-1,*([1]*(q-2)))
    parent={i:rng.randrange(i) for i in range(3,D)}
    if case%5==0 and q>=2: parent[3]=0
    A={}
    def put(i,j,M): A[i,j]=M; A[j,i]=M.T
    for i,j in [(0,1),(0,2),(1,2)]: put(i,j,J)
    for i,p in parent.items():
        M=randmat(ds[p],ds[i])
        if i==3 and q>=2 and case%5==0:
            M=zeros(ds[p],ds[i]); M[0,0]=M[1,0]=1
        if not M.rank(): M[0,0]=1
        put(p,i,M)
    a=[vec(n) for n in ds]
    c=Rational(rng.randint(-3,3))
    target=defaultdict(int); target[(0,)*D]=c
    for i in range(D): addsingle(target,ds,i,a[i])
    for i,j in [(0,1),(0,2),(1,2)]+[(p,i) for i,p in parent.items()]:
        addpair(target,ds,i,j,A[i,j])
    children={i:[j for j in parent if parent[j]==i] for i in range(D)}
    x={i:zeros(ds[i],1) for i in parent}
    d=0; b=sum(A[p,i].rank() for i,p in parent.items())
    for i,p in parent.items():
        W=Matrix.hstack(A[i,p],*[A[i,j] for j in children[i]])
        good=contains(W,a[i])
        d+=not good
        if good:
            coefficients=solve(W,a[i])
            at=ds[p]
            for j in children[i]:
                x[j]=-coefficients[at:at+ds[j],0]; at+=ds[j]
    # Root child is free. Select a nonzero direction on attached edge.
    i=3; p=parent[i]
    col=next(j for j in range(ds[i]) if A[p,i][:,j]!=zeros(ds[p],1))
    u=A[p,i][:,col]; w=J.inv()*u/2
    def core(xx):
        aa=[a[k]+sum((A[k,j]*xx[j] for j in children[k]),zeros(ds[k],1)) for k in range(3)]
        cc=c+sum(dot(a[j],xx[j]) for j in parent)
        cc+=sum(dot(xx[parent[j]],A[parent[j],j]*xx[j]) for j in parent if parent[j]>=3)
        ts=[J.inv()*(aa[k]-aa[(k+1)%3]-aa[(k+2)%3])/2 for k in range(3)]
        gamma=cc-sum(dot(ts[k],J*ts[l]) for k,l in [(0,1),(0,2),(1,2)])
        return ts,gamma
    def at(s):
        xx=x.copy(); xx[i]=x[i].copy(); xx[i][col]+=s; return xx
    g0=core(at(0))[1]; gp=core(at(1))[1]; gm=core(at(-1))[1]
    qa=dot(w,J*w); qb=(gp-gm)/2
    assert qa==(gp+gm)/2-g0
    isotropic=not qa
    if isotropic:
        s=0; wp=next(Matrix.eye(q)[:,j] for j in range(q) if dot(Matrix.eye(q)[:,j],J*w))
        z=wp+(g0-dot(wp,J*wp))/(2*dot(wp,J*w))*w
    else:
        h=next(Rational(k) for k in range(6) if 2*qa*k-qb and g0+qa*k*k-qb*k)
        s=(g0-qa*h*h)/(2*qa*h-qb)
        v=(g0+qa*h*h-qb*h)/(2*qa*h-qb)
        z=v*w
    x=at(s); ts,gamma=core(x)
    assert z!=zeros(q,1) and dot(z,J*z)==gamma
    # Fill zero coordinates using exact rational weighted rotations.
    for j in range(q):
        if not z[j]:
            k=next(k for k in range(q) if z[k])
            aa,bb=J[k,k],J[j,j]
            h=next(Rational(h) for h in range(1,6) if aa+bb*h*h and aa-bb*h*h)
            u=z[k]
            z[k]=u*(aa-bb*h*h)/(aa+bb*h*h)
            z[j]=2*aa*u*h/(aa+bb*h*h)
    assert all(z) and dot(z,J*z)==gamma
    actual=defaultdict(int); terms=0
    # Reverse leaf reconstruction: every correction represented by rank(P) factors.
    for i,p in parent.items():
        ap=a[i]+sum((A[i,j]*x[j] for j in children[i]),zeros(ds[i],1))
        P=ap.T.col_join(A[p,i])
        R=(-x[i].T*P.T).col_join(P.T)
        for l,r in rank1(R):
            vs=[anchor(n) for n in ds]; vs[i]=l; vs[p]=r
            addterm(actual,vs); terms+=1
    for j in range(q):
        for sign in (1,-1):
            vs=[anchor(n) for n in ds]
            for k in range(3):
                vs[k]=Matrix([sign*z[j]-ts[k][j]]+[int(l==j) for l in range(q)])
            addterm(actual,vs,sign*J[j,j]/(2*z[j])); terms+=1
    assert terms==b+d+2*q,(terms,b,d,q)
    assert {k:v for k,v in actual.items() if v}=={k:v for k,v in target.items() if v}
    return terms,len(actual),d,int(isotropic),int(not gamma)
if __name__=='__main__':
    totals=[0]*5
    for t in range(54):
        vals=run(1+t%3,4+t%4,t)
        totals=[a+b for a,b in zip(totals,vals)]
    print('exact rational examples=54 terms=%d coefficient_records=%d tree_defects=%d isotropic_attachment=%d zero_gamma=%d PASS'%tuple(totals))
