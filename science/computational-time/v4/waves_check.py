"""Forward controls and deterministic bounds for waves.md. Python 3 with NumPy, SciPy."""
import math
import numpy as np
from scipy.integrate import quad

def ball_checks():
    # Angular inverse-moment identities (sphere and ball), independently integrated.
    for d,k in [(3,2),(2,3)]:
        D=d+1
        m=d-1
        assert m*k==D
        shell=2*math.pi**(m/2)/math.gamma(m/2)
        I=quad(lambda r:shell*r**(m-1)/(1+r*r/2)**m,0,np.inf)[0]
        J=quad(lambda r:shell*r**(m-1)/(m+1)/(1+r*r/2)**(m+1),0,np.inf)[0]
        const=I**k/J
        target=12*math.pi if d==3 else 8*math.pi**2
        assert abs(const/target-1)<1e-11
        for c in (.02,.28,.7,.94):
            def val(power,weight):
                return quad(lambda t:math.sin(t)**weight/(1+c*math.cos(t))**power,0,math.pi,epsrel=1e-12)[0]/quad(lambda t:math.sin(t)**weight,0,math.pi)[0]
            boundary=val(m,d-2)
            body=val(D,d)
            assert abs(boundary**k/body-1)<1e-11
            assert abs(body*(1-c*c)**(D/2)-1)<1e-11
        print('D',D,'stages',k,'critical constant',format(const,'.10f'),'angular integrals passed')

def affine_bound(d,k,p):
    # Affine surface area and volume on sum |x_i|^p <= 1 from Dirichlet integrals.
    alpha=(p+d-1)/(p*(d+1))
    omega=p*(2/p)**d*(p-1)**((d-1)/(d+1))*math.gamma(alpha)**d/math.gamma(d*alpha)
    volume=(2*math.gamma(1+1/p))**d/math.gamma(1+d/p)
    return (12*math.pi if d==3 else 8*math.pi**2)*volume/omega**k

def shape_checks():
    for d,k in [(2,3),(3,2)]:
        bounds=[affine_bound(d,k,p) for p in (2,4,10)]
        assert abs(bounds[0]-1)<1e-12 and 1.5<bounds[1]<bounds[2]
        print('D',d+1,'stages',k,'M bounds for p=2,4,10',*(format(x,'.8f') for x in bounds))
    # In the spherical examples the radial second moment of the random sum is
    # E sum T_i^2=(a+1)/(D+1), whereas the uniform ball has (D-1)/(D+1).
    for D in range(2,14):
        for k in range(2,12):
            equal=abs((D/k+1)/(D+1)-(D-1)/(D+1))<1e-13
            assert equal==((D,k) in {(4,2),(3,3)})
    print('120 exact-parameter second-moment controls checked')

def simulations():
    rng=np.random.default_rng(241219)
    n=200000
    for d,k in [(3,2),(2,3),(2,2),(4,2),(3,3)]:
        D=d+1
        z=rng.normal(size=(n,k,d))
        z/=np.linalg.norm(z,axis=2,keepdims=True)
        weights=rng.dirichlet(np.full(k,D/k),size=n)
        radius=np.linalg.norm(np.einsum('ijk,ij->ik',z,weights),axis=1)
        r2=radius**2
        target=(D/k+1)/(D+1)
        mean=float(r2.mean())
        se=float(r2.std()/np.sqrt(n))
        assert abs(mean-target)<6*se
        # In the two critical cases radius**d must be uniform on [0,1].
        x=np.sort(radius**d)
        gaps=x-np.arange(1,n+1)/n
        ks=max(-gaps.min(),gaps.max()+1/n)
        if (D,k) in {(4,2),(3,3)}:
            assert ks<.007
        else:
            assert ks>.02
        print(f'D {D} stages {k} N {n} mean squared radius {mean:.7f} predicted {target:.7f} uniform target {d/(d+2):.7f} KS {ks:.7f}')
    # For the six-dimensional counterexample, trace-tilting makes R and Q
    # the rank-two Wishart draws UU^T, with N(0,1/2) entries. The Laplace
    # transform of R+Q at S is det(I+S)^(-2) under this tilt.
    r=rng.normal(0,math.sqrt(.5),size=(n,2,3,2))
    x=r@r.swapaxes(-1,-2)
    assert np.max(np.abs(np.linalg.det(x[:256])))<1e-11
    y=x.sum(axis=1)
    assert np.min(np.linalg.eigvalsh(y[:256]))>0
    for s in [np.diag([.05,.25,.5]),np.array([[.4,.2,.1],[.2,.4,0],[.1,0,.2]])]:
        obs=np.exp(-np.einsum('ijk,kj->i',y,s))
        ref=np.linalg.det(np.eye(3)+s)**(-2)
        assert abs(obs.mean()-ref)<6*obs.std()/np.sqrt(n)
        print(f'D 6 matrix example N {n} observed tilted transform {obs.mean():.7f} predicted {ref:.7f}')
    print('All signal controls passed. Numerical samples do not verify the inverse theorem.')

if __name__=='__main__':
    ball_checks()
    shape_checks()
    simulations()
