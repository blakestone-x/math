import numpy as np
from itertools import product
from scipy.sparse import coo_matrix,diags
from scipy.sparse.linalg import spsolve

# Exact finite Galerkin checks, not a numerical proof of quenched scaling.
def env_modes(n,M):
    m=list(product(range(-M,M+1),repeat=n));return m,{a:i for i,a in enumerate(m)}
def append_shift(row,col,data,i,j,a): row.append(i);col.append(j);data.append(a)
def one(n,M):
    ms,mi=env_modes(n,M);nm=len(ms);d=n*nm
    r=[];c=[];x=[]; rp=[];cp=[];xp=[]
    U={};V={}
    for e in (-1,1):
        rows=[];cols=[];rowsV=[];colsV=[]
        for q in range(n):
            for k,m in enumerate(ms):
                dest=(q+e)%n
                shifted=tuple(np.roll(m,e))
                rows.append(dest*nm+mi[shifted]);cols.append(q*nm+k)
                rowsV.append(dest*nm+k);colsV.append(q*nm+k)
        U[e]=coo_matrix((np.ones(d),(rows,cols)),shape=(d,d)).tocsr()
        V[e]=coo_matrix((np.ones(d),(rowsV,colsV)),shape=(d,d)).tocsr()
    for q in range(n):
        for k,m in enumerate(ms):
            col=q*nm+k
            for z,c0 in [(0,1),(q,-1)]:
                for e in (-1,1):
                    mm=list(m);mm[z]+=e; mm=tuple(mm)
                    if mm in mi: append_shift(r,c,x,q*nm+mi[mm],col,1j*c0*.5)
    pot=coo_matrix((x,(r,c)),shape=(d,d)).tocsr()
    B=diags([2*np.pi**2*sum(t*t for t in m) for _ in range(n) for m in ms])
    f0=np.zeros(d,complex);root=mi[(0,)*n];f0[root]=1
    def L(k): return -B+1j*sum(np.exp(1j*k*e)*U[e]-V[e] for e in (-1,1))+pot
    L0=L(0);A=L0+B
    assert (A+A.getH()).nnz==0
    assert np.linalg.norm(L0@f0)<1e-12
    L1=-sum(e*U[e] for e in (-1,1)); L2=-1j*sum(U[e] for e in (-1,1))
    idx=np.array([i for i in range(d) if i!=root])
    def inv(rhs):
        out=np.zeros(d,complex)
        out[idx]=spsolve(L0[idx,:][:,idx],-rhs[idx]);return out
    f1=inv(L1@f0);h=L1@f1+.5*L2@f0
    b=h[root];f2=inv(h-b*f0)
    print("one-copy n=%d modes=%d b=%.10f imag=%.3g"%(n,nm,b.real,b.imag))
    for k in [.04,.02,.01]:
        f=f0+k*f1+k*k*f2
        print("k %.3f residual/k^3 %.10f"%(k,np.linalg.norm(L(k)@f-k*k*b*f)/k**3))

def representative(a,b,n):
    a=tuple(sorted(a));x,y=a;diff=(y-x)%n
    z=x if diff<=n//2 else y
    return ((0,min(diff,n-diff)),tuple(sorted((q-z)%n for q in b))),z
def moves(a,n):
    out={}
    for x in set(a):
        for e in (-1,1):
            y=(x+e)%n;b=list(a);b.remove(x);b.append(y);b=tuple(sorted(b))
            out[b]=out.get(b,0)+np.sqrt(a.count(x)*(1+a.count(y)))
    return out
def two(n,M):
    ms,mi=env_modes(n,M);nm=len(ms);Bocc=[(x,y) for x in range(n) for y in range(x,n)]
    O=[((0,r),b) for r in range(n//2+1) for b in Bocc];I={o:k for k,o in enumerate(O)}
    mv={a:moves(a,n) for a in Bocc};rows=[];cols=[];val=[]
    for i,(a,b) in enumerate(O):
        for c,sgn in [(0,-1j),(1,1j)]:
            for other,h in mv[(a,b)[c]].items():
                pair=(other,b) if c==0 else (a,other)
                rep,z=representative(*pair,n);j=I[rep]
                for m in ms:
                    shift=tuple(np.roll(m,z))
                    rows.append(i*nm+mi[shift]);cols.append(j*nm+mi[m]);val.append(sgn*h)
        for z in set(a+b):
            cz=a.count(z)-b.count(z)
            for m in ms:
                for e in (-1,1):
                    mm=list(m);mm[z]+=e;mm=tuple(mm)
                    if mm in mi:
                        rows.append(i*nm+mi[mm]);cols.append(i*nm+mi[m]);val.append(-.5j*cz)
    D=len(O)*nm
    A=coo_matrix((val,(rows,cols)),shape=(D,D)).tocsr()
    assert (A+A.getH()).nnz==0
    B=diags([2*np.pi**2*sum(t*t for t in m) for _ in O for m in ms]).tocsr()
    pe=np.array([i*nm+mi[(0,)*n] for i in range(len(O))]);qe=np.array([j for j in range(D) if j%nm!=mi[(0,)*n]])
    pd=np.array([i for i,(a,b) in enumerate(O) if a==b]);qd=np.array([i for i,(a,b) in enumerate(O) if a!=b]);root=I[((0,0),(0,0))]
    for z0 in [.5,.1]:
        K=z0*diags(np.ones(len(qe)))+B[qe,:][:,qe]-A[qe,:][:,qe]
        U=A[qe,:][:,pe].toarray()
        sig=U.conj().T@spsolve(K,U);re=(sig+sig.conj().T)/2
        gap=np.linalg.eigvalsh(re[np.ix_(qd,qd)]).min()
        S=z0*np.eye(len(pe))-A[pe,:][:,pe].toarray()+sig
        compare=S[np.ix_(pd,pd)]-S[np.ix_(pd,qd)]@np.linalg.solve(S[np.ix_(qd,qd)],S[np.ix_(qd,pd)])
        eta=np.zeros(D);eta[root*nm+mi[(0,)*n]]=1
        full=spsolve(z0*diags(np.ones(D))+B-A,eta)[root*nm+mi[(0,)*n]]
        eta2=np.zeros(len(pd));eta2[np.where(pd==root)[0][0]]=1
        small=np.linalg.solve(compare,eta2)[np.where(pd==root)[0][0]]
        assert abs(full-small)<1e-11 and gap>0
        print("two-copy n=%d dim=%d z=%.1f gap=%.9f direct=%.10f nested=%.10f"%(n,D,z0,gap,full.real,small.real))
for n in [3,5]: one(n,1)
two(3,1)
