"""Exact symbolic modulated plane-wave cutoff identities."""
import sympy as s
x,mu,L=s.symbols('x mu L',real=True,positive=True)
checks=0
for k in range(2,8):
    h=x**k*(1-x)**k
    I=s.integrate(h*h,(x,0,1));p=s.diff(h,x);pp=s.diff(p,x)
    a=s.integrate(p*p,(x,0,1))/I
    g=s.integrate(pp*pp,(x,0,1))/I
    # l-scaled normalized modulation exp(i sqrt(mu) y) h(y/l).
    first=s.integrate(mu*h*h+p*p/L**2,(x,0,1))/I
    second=s.integrate((pp/L**2-mu*h)**2+4*mu*p*p/L**2,(x,0,1))/I
    assert s.expand(first-mu-a/L**2)==0
    assert s.expand(second-mu**2-6*mu*a/L**2-g/L**4)==0
    if k==2: assert (a,g)==(12,504)
    checks+=1
print('Exact modulated-cutoff identities:',2*checks)
