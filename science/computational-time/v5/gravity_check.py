"""Exact rational check and synthetic tests of a finite interval-count curvature stencil."""
import itertools as it
import numpy as np
import sympy as sy

eta=np.diag([-1,1,1,1]); ginv=eta.diagonal()
pairs=list(it.combinations(range(4),2))
A=np.zeros((6,4,4),int)
for z,(i,j) in zip(A,pairs):z[i,j]=1;z[j,i]=-1
ans=[]
for i,j in it.combinations_with_replacement(range(6),2):
    if (i,j)==(2,3): continue
    temp=np.zeros((6,6),int);temp[i,j]=temp[j,i]=1
    temp[2,3]=temp[3,2]=temp[1,4]-temp[0,5]
    ans.append(temp)
R=np.einsum('sij,iab,jcd->sabcd',np.array(ans),A,A)
Ric=np.einsum('sabad,a->sbd',R,ginv)
Sc=np.einsum('saa,a->s',Ric,ginv)
C=Sc[:,None,None]*eta+6*Ric
def kernel(v,clock=False):
    a=np.einsum('ia,jb,ic,jd,sabcd->ijs',v,v,v,v,R,optimize=True)
    if clock:return a
    d=v[:,None,:]-v[None,:,:]
    G=np.einsum('...a,ab,...b->...',d,eta,d)
    b=G[:,:,None]*np.einsum('...a,sab,...b->...s',d,C,d)
    return 120*a-b
witness=np.array([[0,0,0,0],[10,-6,0,6],[20,-9,-7,11],[30,-2,-7,16],[40,4,-11,10],[50,1,-18,15],[60,8,-14,11],[70,12,-10,17],[80,5,-5,20],[90,-1,-5,14],[100,5,1,11]])
def testminor(V,clock=False):
    H=sy.Matrix(np.column_stack((np.ones(len(V),int),V))).T
    W=sy.Matrix.hstack(*H.nullspace())
    L=[]
    for T in kernel(V,clock).transpose(2,0,1):
        M=W.T*sy.Matrix(T)*W
        L.append([M[i,j] for i,j in it.combinations_with_replacement(range(M.rows),2) if (i,j)!=(4,5)])
    val=sy.Matrix(L).T.det(method='domain-ge')
    residue=int(sy.numer(val)) * pow(int(sy.denom(val)),-1,1009)%1009
    assert H[:,:5].det()==-9680 and residue==(878 if clock else 599)
    print('clock' if clock else 'volume','det H frame', H[:,:5].det(), 'det modulo 1009',residue)
    print('min nearest squared',-np.einsum('ia,ab,ib->i',np.diff(V,axis=0),eta,np.diff(V,axis=0)).max())

def from_counts(D,clock=False):
    # D is the scaled matrix sqrt(V/(pi/24))/h^2.
    raw=(D-D[:,[0]]-D[[0],:])/2
    H=raw[1:5,1:5]
    t=-H[0]/np.sqrt(-H[0,0])
    u=np.linalg.cholesky(H[1:,1:]+np.outer(t[1:],t[1:]))
    frame=np.column_stack((t,np.vstack((np.zeros((1,3)),u))))
    sites=raw[:,1:5]@np.linalg.inv(eta@frame.T)
    W=np.linalg.qr(np.c_[np.ones(11),sites],mode='complete')[0][:,5:]
    A=np.einsum('ia,ijs,jb->abs',W,kernel(sites,clock),W).reshape(-1,20)/(3 if clock else 360)
    return np.linalg.lstsq(A,(W.T@D@W).ravel(),rcond=None)[0],sites,np.linalg.cond(A)
def vol(T,d,n=48):
    # 1+1 flat Lorentz plane times unit 2-sphere.
    assert 0<d<T<np.pi/2
    xs,ws=np.polynomial.legendre.leggauss(n)
    t=(xs[:,None]+1)*np.pi/4; phi=(xs[None,:]+1)*np.pi/2
    U=np.sqrt(d*d+(T*T-d*d)*np.sin(t)**2)
    V=d*np.cos(phi)
    r=(U+V)/2;s=(U-V)/2
    # 2 * sqrt((sin((U +/- d)/2)) * sin((d +/- V)/2))
    den=2*np.sqrt(np.sin((U+d)/2)*np.sin((U-d)/2)*np.sin((d+V)/2)*np.sin((d-V)/2))
    jac=(T*T-d*d)*np.sin(t)*np.cos(t)/U*d*np.sin(phi)
    z=np.sqrt((T*T-U*U)*(T*T-V*V))/(2*T)
    area=T*z-r*r*np.arcsinh(z/r)-s*s*np.arcsinh(z/s)
    return np.sum(np.outer(ws,ws)*(np.pi*np.pi/8)*jac*np.sin(r)*np.sin(s)*area/den)
def curved(h,n,clock=False):
    P=witness/100
    dis=np.linalg.norm(P[:,2:],axis=1)*h
    S=np.c_[np.cos(dis),P[:,2:]*h*(np.sinc(dis/np.pi))[:,None]]
    Z=np.zeros((11,11))
    for i,j in it.combinations(range(11),2):
        a=P[i]-P[j]
        T=h*np.sqrt(a[0]**2-a[1]**2)
        d=2*np.arcsin(np.linalg.norm(S[i]-S[j])/2)
        Z[i,j]=Z[j,i]=((T**2-d**2) if clock else np.sqrt(vol(T,d,n)*24/np.pi))/h**2
    fit,sites,cond=from_counts(Z,clock)
    # Convert our target tensor to orthonormal estimator coordinates.
    P0=P[1:5]; K=-((P[:,None]-P[None,:])**2*ginv).sum(-1)
    _,y0,_=from_counts(K)
    J=np.linalg.solve(y0[1:5],P0)
    target=np.einsum('ia,jb,kc,ld,abcd->ijkl',J,J,J,J,R[-1],optimize=True)
    est=np.einsum('s,sijkl->ijkl',fit/h**2,R)
    rel=np.linalg.norm(est-target)/np.linalg.norm(target)
    scal=Sc@(fit/h**2)
    print('clock' if clock else 'volume','h',h,'quadrature',n,'rel error',rel,'scalar',scal,'cond',cond)
    return rel,scal

def poisson_control():
    # Flat witness, all 55 counts and 21 residual coordinates.
    # Poisson atom means by inclusion-exclusion, no asymptotic Gaussian input.
    rng=np.random.default_rng(65084)
    m=1e11
    kappa=np.pi/24
    ij=list(it.combinations(range(11),2))
    i,j=np.array(ij).T
    A=np.array([[a<=x and y<=b for x,y in ij] for a,b in ij],float)
    a,b=np.triu_indices(6)
    v=witness/100
    flat=-(((v[i]-v[j])**2)*ginv).sum(-1)
    atoms=np.linalg.solve(A,kappa*flat**2)
    assert atoms.min()>0.
    draws=rng.poisson(m*atoms,size=(1500,len(atoms)))
    Y=draws@A.T
    totals=[]
    for counts in Y:
        D=np.zeros((11,11))
        data=np.sqrt(counts/(m*kappa))
        D[i,j]=D[j,i]=data
        G=(D-D[:,[0]]-D[[0],:])/2
        C=-np.linalg.solve(G[1:5,1:5],G[1:5,5:])
        W=np.vstack((-1-C.sum(axis=0),C,np.eye(6)))
        Proj=W[i[:,None],a]*W[j[:,None],b]+W[j[:,None],a]*W[i[:,None],b]
        z=Proj.T@data
        # Delta-method covariance, plugged-in empirical region frequencies.
        J=Proj.T@(A/(2*kappa*data[:,None]))
        covariance=(J*(draws[len(totals)]/m))@J.T
        totals.append(m*z@np.linalg.solve(covariance,z))
    scores=np.array(totals)
    assert abs(scores.mean()-21)<1.1 and abs(scores.var()-42)<8
    print('Poisson flat check m=1e11 trials=1500 mean %.4f variance %.4f (asymptotic 21, 42)'%
          (scores.mean(),scores.var()))

if __name__=='__main__':
    testminor(witness)
    testminor(witness,True)
    poisson_control()
    assert np.max(np.abs(R+R.transpose(0,1,4,2,3)+R.transpose(0,1,3,4,2)))==0
    assert np.linalg.matrix_rank(Ric.reshape(20,16))==10
    assert np.linalg.matrix_rank(R.reshape(20,256))==20
    last=1.
    for h in (.7,.35,.175,.0875):
        err48,sc48=curved(h,48)
        err,sc=curved(h,128)
        assert abs(err-err48)<2e-6 and abs(sc-sc48)<2e-6
        assert err<last*.3 and abs(sc-2)<last*.3
        last=err
    for h in (.7,.35,.175,.0875):
        err,sc=curved(h,0,clock=True)
        assert err<.2*h**2 and abs(sc-2)<.2*h**2
    print('Exact stencil rank certificate and product spacetime tests passed.')
