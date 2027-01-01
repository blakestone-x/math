import numpy as np
from scipy.sparse import coo_matrix, diags
from scipy.sparse.linalg import spsolve

def canon(a,b,n):
    x,y=a
    f=(y-x)%n
    z=x if f<=n//2 else y
    r=min(f,n-f)
    bb=tuple(sorted((v-z)%n for v in b))
    return ((0,r),bb)

def moves(a,n):
    occ={q:a.count(q) for q in set(a)}
    out={}
    for q,num in occ.items():
        for e in [-1,1]:
            r=(q+e)%n
            b=list(a); b.remove(q); b.append(r); b=tuple(sorted(b))
            out[b]=out.get(b,0)+np.sqrt(num*(occ.get(r,0)+1))
    return out

def quotient(n,gamma=1.0):
    assert n%2
    B=[(x,y) for x in range(n) for y in range(x,n)]
    orbs=[((0,r),b) for r in range(n//2+1) for b in B]
    idx={o:k for k,o in enumerate(orbs)}
    mv={a:moves(a,n) for a in B}
    row=[]; col=[]; data=[]; damp=[]
    for k,(a,b) in enumerate(orbs):
        for aa,h in mv[a].items():
            row.append(k);col.append(idx[canon(aa,b,n)]);data.append(-1j*h)
        for bb,h in mv[b].items():
            row.append(k);col.append(idx[canon(a,bb,n)]);data.append(1j*h)
        damp.append(gamma/2*sum((a.count(x)-b.count(x))**2 for x in set(a+b)))
    A=coo_matrix((data,(row,col)),shape=(len(orbs),len(orbs))).tocsr()
    assert (A+A.getH()).nnz==0
    return orbs,idx,A,np.array(damp)

print("pair quotient: odd ring, orbit count, z, collision Laplace, minimum offdiag dephasing")
for n in [9,17,25]:
    O,I,A,G=quotient(n)
    root=I[((0,0),(0,0))]
    q=np.zeros(len(O));q[root]=1
    assert np.min(G[G>0])==1
    for z in [.5,.2,.1]:
        u=spsolve(diags(z+G)-A,q)
        assert abs(u[root].imag)<1e-10 and u[root].real>0
        print(n,len(O),"%.2f %.10f %.0f"%(z,u[root].real,np.min(G[G>0])))

n=101
T=np.roll(np.eye(n),-1,axis=0) # (T f)_x=f_{x+1}
H=T+T.T
P=lambda X: np.diag(np.diag(X))
comm=lambda X:1j*(H@X-X@H)
gamma=1.7
print("characteristic corrector: k, |residual|/k^3, leading symbol error")
for j in [1,2,3,4]:
    k=2*np.pi*j/n
    D=np.diag(np.exp(1j*k*np.arange(n)))
    AD=comm(D); A2D=comm(AD)
    O=D+AD/gamma+(A2D-P(A2D))/gamma**2
    m=-4*(1-np.cos(k))/gamma
    residual=comm(O)-gamma*(O-P(O))-m*O
    check=np.max(np.abs(P(A2D)+4*(1-np.cos(k))*D))
    assert check<1e-11
    print("%.8f %.10f %.3e"%(k,np.linalg.norm(residual,2)/k**3,check))
rng=np.random.default_rng(20270101)
psi=rng.normal(size=n)+1j*rng.normal(size=n);psi/=np.linalg.norm(psi)
V=1j*(T-T.T)
v=(np.conj(psi)*np.roll(psi,-1)).real
qv=4*gamma*np.sum((v-np.roll(v,1))**2)
direct=0
for x in range(n):
    Q=np.zeros((n,n));Q[x,x]=1
    direct+=gamma*abs(np.vdot(psi,(Q@V-V@Q)@psi))**2
assert abs(direct-qv)<1e-12
print("centre martingale qv direct %.12f occupation expansion %.12f"%(direct,qv))
