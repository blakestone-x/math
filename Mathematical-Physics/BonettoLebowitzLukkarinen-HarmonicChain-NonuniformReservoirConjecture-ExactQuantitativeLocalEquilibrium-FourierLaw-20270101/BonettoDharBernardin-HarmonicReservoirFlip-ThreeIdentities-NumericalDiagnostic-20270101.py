import numpy as np
from scipy.linalg import eigh, solve_continuous_lyapunov

rng = np.random.default_rng(20270101)

def phi_chain(n, a, b, m, periodic=False):
    phi=np.diag(a.copy())
    if periodic:
        for i in range(n):
            j=(i+1)%n
            phi[i,i]+=b[i]; phi[j,j]+=b[i]
            phi[i,j]-=b[i]; phi[j,i]-=b[i]
    else:
        phi += np.diag(b[:-1]+b[1:])
        for i in range(n-1):
            phi[i,i+1]=phi[i+1,i]=-b[i+1]
    return phi/np.sqrt(m[:,None]*m[None,:])

def network(phi, ell):
    n=len(ell); G=np.block([[np.zeros((n,n)),np.eye(n)],[-phi,-np.diag(ell)]])
    P=np.zeros((n,n))
    for j in range(n):
        Q=np.zeros((2*n,2*n));Q[n+j,n+j]=2*ell[j]
        S=solve_continuous_lyapunov(G,-Q)
        P[:,j]=np.diag(S[n:,n:])
    k=ell[:,None]*P
    assert np.max(np.abs(k-k.T))<1e-10
    assert np.max(np.abs(P.sum(axis=1)-1))<1e-10
    C=np.zeros((n-1,n-1))
    for i in range(n-1):
        for j in range(i+1,n):
            C[i:j,i:j]+=k[i,j]
    return G,P,C

print("nonuniform friction: N, N*gradient, N*profile_error, N^2*current_error")
for n in [8,16,32]:
    a=np.full(n,1.3); b=np.full(n+1,0.7); m=np.ones(n)
    phi=phi_chain(n,a,b,m)
    ell=0.8+0.5*(1+np.sin(0.61*np.arange(n)+0.2)) + 0.3*(np.arange(n)%2)
    G,P,C=network(phi,ell)
    u=np.linalg.solve(C,np.ones(n-1)); resistance=u.sum()
    J=1/resistance
    profile=np.r_[2,2-np.cumsum(u/resistance)]
    r=(ell[:-1]+ell[1:])/2
    target=2-np.r_[0,np.cumsum(r)]/r.sum()
    expected=(0.7**2/2)*np.linalg.inv(phi)[0,0]/r.sum()
    print(n, "%.8f %.8f %.8f"%(n*np.max(np.abs(np.diff(profile))),n*np.max(np.abs(profile-target)),n*n*abs(J-expected)))

n=7
m=rng.uniform(.7,1.8,n); a=rng.uniform(.8,2,n); b=rng.uniform(.6,1.4,n)
phi=phi_chain(n,a,b,m,True)
u,W=eigh(phi)
root=(W*np.sqrt(u))@W.T
invroot=(W/np.sqrt(u))@W.T
ell=rng.uniform(.5,2,n)
H=np.block([[np.zeros((n,n)),root],[-root,np.zeros((n,n))]])
d=2*n
Qs=[]; noise_s=[]; noise_f=[]
for i in range(d):
    for j in range(i,d):
        Q=np.zeros((d,d));Q[i,j]=Q[j,i]=0.5 if i!=j else 1/np.sqrt(2)
        Qs.append(Q)
        if i==j and i>=n:
            noise_s.append(2*ell[i-n]);noise_f.append(0)
        else:
            val=sum(ell[k-n] for k in (i,j) if k>=n)
            noise_s.append(val);noise_f.append(val)
Qs=np.array(Qs); size=len(Qs)
A=np.array([2*np.einsum('kij,ij->k',Qs,H.T@Q+Q@H) for Q in Qs]).T
assert np.max(abs(A+A.T))<1e-10
K_s=np.diag(noise_s); K_f=np.diag(noise_f)
Jcols=[]
for i in range(n):
    j=(i+1)%n
    qp=-b[i]/2*np.outer((invroot[j]/np.sqrt(m[j])-invroot[i]/np.sqrt(m[i])),np.eye(n)[i]/np.sqrt(m[i])+np.eye(n)[j]/np.sqrt(m[j]))
    Q=np.zeros((d,d)); Q[:n,n:]=qp/2; Q[n:,:n]=qp.T/2
    Jcols.append(2*np.einsum('kij,ij->k',Qs,Q))
Jcols=np.array(Jcols).T
J=Jcols.sum(axis=1)
C=Jcols.T@np.linalg.solve(K_s-A,Jcols)
pred=n/np.linalg.solve(C,np.ones(n)).sum()
print("periodic flip exact-cell prediction %.10f"%pred)
for z in [1e-2,1e-3,1e-4,1e-5]:
    got=J@np.linalg.solve(z*np.eye(size)+K_f-A,J)/n
    print("z=%.0e GK=%.10f error=%.3e"%(z,got,abs(got-pred)))

# Exact modal commutator identity and normalized energy/conductivity monotonicity
n=14
m=rng.uniform(.7,1.8,n); a=rng.uniform(.8,2,n); b=rng.uniform(.6,1.4,n+1)
phi=phi_chain(n,a,b,m)
u,W=eigh(phi)
v=rng.normal(size=n); g=v[1:]-v[:-1]; VV=W.T@np.diag(v)@W
print("weak-noise commutator: ell, actual normalized energy, modal energy, kappa_N/ell")
last=-np.inf
for ell in [1.0,.5,.25,.125,.0625]:
    _,P,C=network(phi,np.full(n,ell))
    diff=u[:,None]-u[None,:]; den=diff**2+2*ell**2*(u[:,None]+u[None,:])
    actual=g@C@g/ell
    modal=np.sum(diff**2*VV**2/den)
    assert abs(actual-modal)<1e-9
    kappa=(n-1)/np.linalg.solve(C,np.ones(n-1)).sum()/ell
    assert kappa>last
    last=kappa
    print("%.4f %.10f %.10f %.10f"%(ell,actual,modal,kappa))
