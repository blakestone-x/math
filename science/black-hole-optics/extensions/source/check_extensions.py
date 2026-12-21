"""Independent diagnostics for smooth matter and finite observations.
Requires numpy and scipy. No observational inputs.
Run with python check_extensions.py with normal assertion settings.
"""
import math
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import roots_legendre


def flatstep(t):
    # Smooth cutoff with flat endpoints and a symmetry point at 1/2.
    a = np.maximum(t, 1e-100)
    b = np.maximum(1-t, 1e-100)
    return 1 / (1 + np.exp(np.clip(1/a-1/b, -700, 700))) * (t > 0) * (t < 1) + (t >= 1)


def reservoir(order, mu, smoothing=0.002):
    # Momentum ball v^2 <= exp(2y)-1. Split at the angular cutoff L=4.
    x, w = roots_legendre(order)
    x = (x+1)/2
    w = w/2
    def rhs(r, state):
        m, y = state
        assert r > 2*m
        vmax2 = math.expm1(2*y)
        rho = pr = 0.
        if vmax2 > 4/r**2:
            v = 2/r + (math.sqrt(vmax2)-2/r)*x
            cosmax = np.sqrt(np.maximum(0.,1-4/(r*v)**2))
            cos = cosmax[:,None]*x[None,:]
            L = (r*v[:,None])**2*(1-cos**2)
            gamma = np.sqrt(1+v*v)
            gap = 1 - (1+v*v)*math.exp(-2*y)
            # Integrate 4 pi v^2 dv dcos over the allowed half-ball.
            weights = (4*np.pi*(math.sqrt(vmax2)-2/r)*v*v*w*cosmax*
                       gap*flatstep(gap/smoothing))
            mass = weights[:,None]*w[None,:]*flatstep(L-4)
            rho = np.sum(mass*gamma[:,None])
            pr = np.sum(mass*cos**2*(v*v/gamma)[:,None])
        return 4*math.pi*r*r*rho, -(m+4*math.pi*r**3*pr)/(r*(r-2*m))
    sol=solve_ivp(rhs,(1.,6.),[mu,math.log(2.)],method="DOP853",
                  rtol=1e-9,atol=1e-12,max_step=0.025)
    assert sol.success
    m,y = sol.y[:,-1]
    assert y < 0 and 0 < m < 3 and np.min(sol.t-2*sol.y[0])>0
    assert 12*4*mu < m
    return np.array([m,y,np.min(1-2*sol.y[0]/sol.t)])


def local_moments(delta, order=192):
    # Equation for the narrow populations on Schwarzschild mass one.
    # Parameterize each column by sigma=(e-U(c,L))/delta^2 and polar angle.
    # Solve h=U(r,l(c))-U(c,l(c)) for c near r via Newton in a regular chart.
    r = 10.
    N2 = 1 - 2/r
    x,w=roots_legendre(order)
    theta=(x+1)*math.pi
    wr=w*math.pi
    out=[]
    for low in (1,3):
        s=low+(x+1)/2
        window=np.exp(1-1/(1-x*x))
        y = np.sqrt(s[:,None])*np.cos(theta)[None,:]
        v = np.sqrt(s[:,None]/N2)*np.sin(theta)[None,:]
        # D = ((r-2)*c-4*r)/(r^3*c*(c-3)) by direct factorization.
        def D(c): return ((r-2)*c-4*r)/(r**3*c*(c-3))
        def dlog(c): return (r-2)/((r-2)*c-4*r)-1/c-1/(c-3)
        c=np.full_like(y,r)
        for _ in range(7):
            c -= ((c-r)*np.sqrt(D(c))-delta*y)/(np.sqrt(D(c))*(1+(c-r)*dlog(c)/2))
        assert np.max(np.abs((c-r)*np.sqrt(D(c))-delta*y)) < 1e-13
        jac = 1/(2*np.sqrt(N2*D(c))*(1+(c-r)*dlog(c)/2))
        ell=c*c/(c-3)
        elp=c*(c-6)/(c-3)**2
        gamma=np.sqrt(1+delta**2*v*v+ell/r**2)
        if delta:
            check=N2*(1+ell/r**2)-(1-2/c)*(1+ell/c**2)
            assert np.max(np.abs(check-D(c)*(r-c)**2))<1e-13
        measure=np.pi/r**2*elp*jac*(w*window/2)[:,None]*wr[None,:]
        out.append([np.sum(measure*gamma),np.sum(measure*v*v/gamma)])
    return np.asarray(out).T


def transfer_derivative(count):
    # Test linear independence numerically in one case containing
    # repeated k and repeated ell. Return the singular spectrum of the
    # row-normalized differential sampled at collocation points.
    a=2+math.sqrt(2)/16
    z=np.linspace(22.,2.,count)
    rows=[np.ones_like(z)]
    for k,ell in [(0.8,0),(0.8,1),(1.6,0),(1.6,1)]:
        A=a*(a+1)+16*ell*(ell+1)
        def ode(s,y):
            U=A/s**2-k*k
            return y[2],y[3],U*y[0],U*y[1]
        res=solve_ivp(ode,(22.,2.),[1,0,0,-1],t_eval=z,method="DOP853",
                      rtol=5e-13,atol=1e-14)
        assert res.success
        u,v,uz,vz=res.y
        rows += [2*u*uz+2*a/z*u*u,uz*v+u*vz+2*a/z*u*v,2*v*vz+2*a/z*v*v]
    matrix=np.array(rows)
    matrix/=np.linalg.norm(matrix,axis=1)[:,None]
    return np.linalg.svd(matrix,compute_uv=False)


if __name__=="__main__":
    print("Reservoir shell. mu=0.0001, B0=6, d=4, sigma=0.002")
    print("order, exterior mass m1, y(6), minimum sampled f")
    vals=[]
    for n in (24,48,96):
        vals.append(reservoir(n,1e-4))
        print(n,*["%.9g"%a for a in vals[-1]])
    assert np.max(abs(vals[-2][:2]-vals[-1][:2]))<1e-4
    base=local_moments(0.)
    assert np.linalg.det(base)>0
    print("Local two-moment map. Limit for constant profiles at r=10")
    print(base)
    print("width, maximum matrix error, determinant")
    for d in (.002,.001,.0005,.00025):
        mat=local_moments(d)
        print(d,"%.9g"%np.max(abs(mat-base)),"%.9g"%np.linalg.det(mat))
    assert np.max(abs(mat-base))/np.max(abs(base))<1e-3
    print("Transfer derivative. 4 modes plus area, row-normalized")
    for n in (400,1600,6400):
        sig=transfer_derivative(n)
        print(n,"samples, largest and smallest singular values",sig[0],sig[-1])
        assert len(sig)==13 and sig[-1]>1e-9
    print("PASS. These diagnostics are numerical checks of local ingredients only.")
