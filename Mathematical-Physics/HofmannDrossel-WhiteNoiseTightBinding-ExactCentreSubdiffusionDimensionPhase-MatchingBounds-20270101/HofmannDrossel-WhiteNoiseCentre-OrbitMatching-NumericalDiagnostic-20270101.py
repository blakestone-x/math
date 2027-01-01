# Independent exact orbit occupation-factor check for the centre martingale.
import numpy as np
from scipy.sparse import coo_matrix,diags
from scipy.sparse.linalg import spsolve

def ca(a,b,n):
    a=tuple(sorted(q%n for q in a));b=tuple(sorted(q%n for q in b))
    x,y=a;q=x if (y-x)%n<=n//2 else y
    return ((0,min((y-x)%n,(x-y)%n)),tuple(sorted((z-q)%n for z in b)))

def moves(a,n):
    o={}
    for q in set(a):
        for e in [-1,1]:
            r=(q+e)%n;b=list(a);b.remove(q);b.append(r);b=tuple(sorted(b))
            o[b]=o.get(b,0)+np.sqrt(a.count(q)*(1+a.count(r)))
    return o

rng=np.random.default_rng(20270101)
n=21
psi=rng.normal(size=n)+1j*rng.normal(size=n);psi/=np.linalg.norm(psi)
a=(np.conj(psi)*np.roll(psi,-1)).real
def coeff(x,y):
    x%=n;y%=n
    return np.sqrt(2-(x==y))*psi[x]*psi[y]
p=sum(abs(coeff(x,x+1))**2 for x in range(n))
q1=sum(coeff(x+1,x+1)*np.conj(coeff(x,x)) for x in range(n))
q2=sum(coeff(x,x+1)*np.conj(coeff(x,x-1)) for x in range(n))
q3=sum(coeff(x+1,x-1)*np.conj(coeff(x,x)) for x in range(n))
direct=np.sum((a-np.roll(a,1))**2)
orbit=.5*p+np.real(q1-.5*q2-q3/np.sqrt(2))
assert abs(direct-orbit)<1e-12
print("centre QV/(4 gamma J^2): direct %.12f orbit %.12f"%(direct,orbit))
print("pair resolvent lower comparison (finite ring, not an infinite theorem):")
for n in [9,17,25]:
    B=[(i,j) for i in range(n) for j in range(i,n)]
    O=[((0,r),b) for r in range(n//2+1) for b in B];I={o:k for k,o in enumerate(O)}
    mv={a:moves(a,n) for a in B};r=[];c=[];x=[];G=[]
    for k,(a,b) in enumerate(O):
        for aa,h in mv[a].items(): r.append(k);c.append(I[ca(aa,b,n)]);x.append(-1j*h)
        for bb,h in mv[b].items(): r.append(k);c.append(I[ca(a,bb,n)]);x.append(1j*h)
        G.append(.5*sum((a.count(q)-b.count(q))**2 for q in set(a+b)))
    A=coo_matrix((x,(r,c)),shape=(len(O),len(O))).tocsr()
    assert (A+A.getH()).nnz==0
    q=np.zeros(len(O));q[I[((0,0),(0,0))]]=1
    for z in [.2,.1,.05]:
        u=spsolve(diags(np.array(G)+z)-A,q)
        p=u[I[ca((0,1),(0,1),n)]]
        q1=u[I[ca((1,1),(0,0),n)]]
        q2=u[I[ca((0,1),(0,-1),n)]]
        q3=u[I[ca((1,-1),(0,0),n)]]
        off=np.real(q1-.5*q2-q3/np.sqrt(2))
        total=.5*p.real+off
        assert total>=0
        print(n,"%.2f diag=%.9f off=%.9f total=%.9f"%(z,.5*p.real,off,total))
