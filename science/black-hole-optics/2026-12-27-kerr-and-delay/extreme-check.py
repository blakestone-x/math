#!/usr/bin/env python3
"""Independent algebra/numeric spot checks of extreme-reflection.md, not formal proof."""
import sympy as s
import mpmath as m
r,b,x,u,a = s.symbols('r b x u a', real=True)
Delta = (r-1)**2-b*b
Sigma = r*r + a*a*x*x
A=(r*r+a*a)**2-a*a*Delta*(1-x*x)
Om=2*a*r/A
# theta derivative d/dtheta=-sin(theta)d/dx
assert s.simplify(-s.diff(Om,x)-4*a**3*r*Delta*x/A**2)==0
# arbitrary sign ext K_upsilon, K_theta regular through u=0 after cancellation
assert s.simplify(s.diff(Om,r)-(2*a/A-2*a*r*s.diff(A,r)/A**2))==0
assert s.simplify(Delta.subs(r,1+b*s.cosh(u))-b*b*s.sinh(u)**2)==0
print('exact signed-lapse cancellation and Delta identity: PASS')
m.mp.dps=65
sinh=m.sinh; cosh=m.cosh

def terms(b,u,x):
    a=m.sqrt(1-b*b); r=1+b*cosh(u); D=b*b*sinh(u)**2
    S=r*r+a*a*x*x; A=(r*r+a*a)**2-a*a*D*(1-x*x)
    Ar=4*r*(r*r+a*a)-2*a*a*(r-1)*(1-x*x)
    theta=b*sinh(u)*Ar/(2*m.sqrt(S)*A)
    Krphi=(A*(1-x*x)/S)*m.sqrt(A/S)*(2*a/A-2*a*r*Ar/A**2)/2
    Ktphi=(A*(1-x*x)/S)*m.sqrt(A/S)*b*sinh(u)*4*a**3*r*m.sqrt(1-x*x)*x/(2*A**2)
    return theta,Krphi,Ktphi
for j in [1,3,6,12]:
    b=m.mpf(10)**(-j)
    for u in map(m.mpf,['.2','.001','.00000001']):
        for x in map(m.mpf,['-1','-.8','0','.8','1']):
            Tp, K1p,K2p=terms(b,u,x); Tn,K1n,K2n=terms(b,-u,x)
            assert Tp>0 and Tn < 0
            assert abs(Tp+Tn)<m.mpf('1e-60')
            assert abs(K1p-K1n)<m.mpf('1e-60')
            assert abs(K2p+K2n)<m.mpf('1e-60')
            assert m.mpf('.2') < Tp/(b*u) < 3
print('reflected expansion, K parity, uniform b*u margin: PASS')

def gate_and_flux(b,u0,rD=m.mpf(5)):
    a=m.sqrt(1-b*b); r=1+b*cosh(u0); d=b*b*sinh(u0)**2
    ud=m.acosh((rD-1)/b)
    def q(u):
        R=1+b*cosh(u); D=b*b*sinh(u)**2
        return m.sqrt((R*R+a*a)**2-a*a*D)/sinh(u)
    bg=m.quad(q,[u0,min(m.mpf('0.2'),ud),min(m.mpf(1),ud),ud]) if u0 < .2 else m.quad(q,[u0,ud])
    def flux(x):
        S=r*r+a*a*x*x; A=(r*r+a*a)**2-a*a*d*(1-x*x)
        Ar=4*r*(r*r+a*a)-2*a*a*(r-1)*(1-x*x)
        return 2*(r-1)+d*(2*r/S-Ar/A)
    F=m.pi*m.quad(flux,[-1,1]); n=m.sqrt(d/(r*r+a*a))
    return bg, F/n, F/(4*m.pi*(r-1))
for exponent in [m.mpf('.25'),m.mpf('1'),m.mpf('2')]:
    print('u_R=b^'+str(exponent)+'; expected bL/log(1/b)→'+str(2*exponent))
    for j in [3,6,12]:
        b=m.mpf(10)**(-j); ur=b**exponent
        bg,cost,Fnorm=gate_and_flux(b,ur)
        ratio=bg/m.log(1/b); cr=cost/m.coth(ur)/(4*m.pi*m.sqrt(2))
        print('  b=1e-%d: gate ratio %s; normalized cost %s; normalized flux %s'%(j,m.nstr(ratio,12),m.nstr(cr,12),m.nstr(Fnorm,12)))
        assert abs(Fnorm-1)<5*b*cosh(ur)
        assert abs(cr-1)<10*b*cosh(ur)
print('numerical near-extremal gate and flux scaling: PASS')
