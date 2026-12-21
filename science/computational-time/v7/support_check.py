"""Finite sine-kernel checks of the continuum placement calculation.

No graph model is used. The normalized profile is evaluated on a finite
grid as a feasible competitor to a single atom at the midpoint. This
does not certify optimality or an infinite-dimensional convergence rate.
"""
import math
import numpy as np
from scipy.special import beta, betainc
from scipy.integrate import quad


def profile():
    z = beta(0.5, 1.25)
    c = beta(0.75, 1.25) / z
    for t in np.linspace(0., 1.6, 17):
        def integrand(x):
            return np.sqrt(abs(x-t))*(1-x*x)**.25 / z
        value = quad(integrand, -1, 1, points=[t] if t<1 else [],
                     epsabs=1e-11, epsrel=1e-11)[0]
        quadratic = c*(1 + .5*t*t)
        if t <= 1:
            assert abs(value-quadratic)<1e-9
        else:
            assert value < quadratic
    print("Power-law potential: 11 interior/equality and 6 exterior checks passed.")
    return c


def test(a,b,c,N):
    # Use the same constant factor on both J and the expansion coefficients.
    n=np.arange(1, N+1,dtype=float)
    k=n*math.pi/b
    gamma=k*k/2
    s=math.sqrt(2/b)
    entrance=k*s
    lm=entrance*np.exp(-.5*gamma)
    # Threshold multiplication in the Dirichlet sine basis.
    q=a/b
    cut=np.eye(N)-q*(np.sinc(q*(n[:,None]-n))-np.sinc(q*(n[:,None]+n)))
    v=s*np.sin(k*a)
    D=(lm@v)**2/math.sqrt(2*math.pi)
    Kpp=2*((gamma**2*lm)@(cut@lm) - (gamma*lm)@(cut@(gamma*lm)))
    A=-math.e*Kpp/2
    B=math.e**2*D/2
    R=(B*c/A)**(2/3)
    assert A>0 and R>0
    u=np.linspace(-1.,1.,41)
    grid=np.r_[0.,.5+(u[1:]+u[:-1])/4,1.]
    weights=np.diff(betainc(1.25,1.25,grid))
    assert abs(sum(weights)-1)<1e-12 and min(weights)>0
    # Ratio for this discrete profile in the limiting power-law energy.
    variance=weights@(u*u)
    integral=weights@np.sqrt(np.abs(u[:,None]-u))@weights
    limit=(integral/c-variance)*7/6
    ratios=[]
    for mass in [.02,.004,.0008,.00016]:
        r=R*mass**(2/3)
        dt=2*r/(len(u)-1)
        assert r<.5 and gamma[-1]*dt>32
        left=entrance*np.exp(-gamma*(.5-r))
        step=np.exp(-gamma*dt)
        z=left.copy()
        for j,w in enumerate(weights):
            if j:
                z*=step
            z+=math.expm1(-math.e*mass*w)*(cut@z)
        midpoint=lm@lm+math.expm1(-math.e*mass)*(lm@(cut@lm))
        improvement=midpoint-left@z
        assert improvement>0
        ratios.append(improvement/((6/7)*A*R**2*mass**(7/3)))
    return R,limit,np.array(ratios)


def main():
    c=profile()
    print("41-point profile vs midpoint atom. Gains divided by (6/7) A R^2 lambda^(7/3).")
    print("a b R discrete_limit lambda=.02 .004 .0008 .00016")
    for a,b in [(1.,2.),(.65,1.5),(1.3,2.5)]:
        result=test(a,b,c,1088)
        R,limit,values=test(a,b,c,1344)
        assert max(abs(values-result[2]))<1e-5
        assert abs(values[-1]-limit)<.03
        print(a,b,*(f"{x:.5f}" for x in [R,limit,*values]))
    print("Sine truncation comparisons are diagnostics only.")

if __name__=='__main__':
    main()
