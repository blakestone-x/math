"""Independent reproducible numerical/symbolic diagnostics. No theorem relies on these."""
import numpy as np
import sympy as S
from math import factorial
rng=np.random.default_rng(1905)
z,t,xi=S.symbols('z t xi',real=True)
pol=z*z*(z-xi)
heat=lambda p,x,t: S.expand(sum((-t/2)**k/factorial(k)*S.diff(p,x,2*k) for k in range(S.degree(p,x)//2+1)))
cubic=S.expand(heat(pol,z,S.Integer(1)))
assert S.expand(cubic-(z**3-xi*z*z-3*z+xi))==0
print('Exact cubic:',cubic,'discriminant:',S.factor(S.discriminant(cubic,z)))
def heat_poly(p,t):
    p=np.poly1d(p)
    q=np.poly1d([0.])
    for k in range(p.order//2+1):
        q += (-t/2)**k/factorial(k)*np.polyder(p,2*k)
    return q
def roots(a,t):
    out=heat_poly(np.poly(a),t).r
    assert max(abs(out.imag))<1e-7,max(abs(out.imag))
    return np.sort(out.real)
checks=0
for d in range(2,11):
 for k in range(60):
    g=rng.uniform(0,0.6,d-1)
    g[rng.random(d-1)<0.3]=0
    a=np.r_[0,np.cumsum(g)];a-=a.mean()
    h=np.r_[0,np.cumsum(g+rng.uniform(0,0.4,d-1))];h-=h.mean()
    tau=rng.uniform(.2,2)
    y=roots(a,tau); yy=roots(h,tau); he=roots(np.zeros(d),tau)
    assert np.all(np.diff(y)>=np.diff(he)-1e-7),(a,tau,y,he)
    assert np.all(np.diff(yy)>=np.diff(y)-1e-7),(a,h,tau)
    checks+=2
print(checks,'all-index numerical heat-order inequalities replayed')
# Exact high-precision condition-number proxy using reciprocal minimum derivative;
# fixed nodes {-1,0,1}, c near zero with choice of positive convex weights.
for power in [0,0.5,1,2]:
 values=[]
 for k in [3,5,7]:
    sig=S.Rational(1,2**k)
    # c=0.25 * sigma^power; for half power use k even substitute square.
    if power==.5:sig=S.Rational(1,2**(2*k))
    c=S.Rational(1,4)*sig**S.Rational(str(power))
    Q=(z+1)*z*(z-1)
    p=heat((z-c)*Q*Q,z,sig**2)
    rr=sorted([S.re(x).evalf(35) for x in S.nroots(p,n=35,maxsteps=3000)])
    deriv=S.diff(p,z)
    proxy=max(1/abs(deriv.subs(z,x).evalf(30))**2 for x in rr)
    norm=proxy*(sig*(sig+c))**2
    values.append(float(norm))
 print('c=σ^'+str(power)+'/4: normalized projection lower-bound proxy',values)
print('PASS')
