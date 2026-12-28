"""Independent numerical stress/gate checks for the all-subextremal path.
Uses exact angular curvature expressions from rotating_checks.py.
Finite samples, not a certified global spin/δ threshold.
"""
import mpmath as mp
import rotating_checks as rc
d=mp.mpf
mp.mp.dps=65
pi=mp.pi

def kfields(M,a,r,t):
    rp=M+mp.sqrt(M*M-a*a); rm=a*a/rp
    S=r*r+a*a*mp.cos(t)**2
    D=(r-rp)*(r-rm)
    A=(r*r+a*a)**2-a*a*D*mp.sin(t)**2
    C=S/(r*(r-rm));G=A/S*mp.sin(t)**2
    nt=mp.sqrt(S*r*(r-rm)/A)
    Ar=4*r*(r*r+a*a)-2*a*a*(r-M)*mp.sin(t)**2
    br=-2*M*a/A+2*M*a*r*Ar/(A*A)
    L=G*br/(2*nt)
    N=G*(-4*M*a**3*r*r*(r-rm)*mp.sin(t)*mp.cos(t)/(A*A))/(2*nt)
    return C,S,G,L,N,mp.sqrt(A)

def fields_all(a,r,t,cut=True):
    rh,rm=rc.params(a); btarget=a/rh
    r1=rh/5;r2=rh/3;eps=(rh-rm)/100
    if r>=rh-eps:return kfields(1,a,r,t)[:5]
    b=btarget*rc.smooth((r-r1)/(r2-r1))
    C,E,G,L,N,P=kfields((1+b*b)/2,b,1,t)
    E*=r*r;G*=r*r;N*=r;P*=r*r
    if r<=rh-2*eps:return C,E,G,L,N
    Ck,Ek,Gk,Lk,Nk,Pk=kfields(1,a,r,t)
    chi=rc.smooth((r-(rh-2*eps))/eps)
    C=(1-chi)*C+chi*Ck; E=(1-chi)*E+chi*Ek
    L=(1-chi)*L+chi*Lk; N=(1-chi)*N+chi*Nk
    P=(1-chi)*P+chi*Pk; G=P*P*mp.sin(t)**2/E
    return C,E,G,L,N
rc.fields=fields_all

for a in map(d,['.6','.9','.99','.999']):
    rh,rm=rc.params(a);eps=(rh-rm)/100;r1=rh/5;r2=rh/3
    delta=d('1e-16');s0=delta/(rh+delta);eta=s0/2
    minE0=d(100);minE=d(100);ratio=d(0);minH=d(100)
    for r in [r1,(r1+r2)/2,r2,(r2+rh)/2,rh-2*eps,rh-d('1.5')*eps,rh-eps,rh]:
        for t in [d('.04'),pi/2]:
            E0,E1,E2,jc,H=rc.coeff(a,r,t)
            e=(E0+eta*E1)/(16*pi);j=abs(jc)*mp.sqrt(eta)
            assert E0>0 and e>j and H>0
            minE0=min(E0,minE0);minE=min(e,minE);ratio=max(ratio,j/e);minH=min(H,minH)
    # smooth floor derivative exact at midpoint(s); tail mass D=s0 int_x^1 (1-p(y))
    eratio=d(100)
    for x in [d('.01'),d('.5'),d('.99')]:
        r=rh/(1-x*s0);FKp=rh/r**2
        D=s0*mp.quad(lambda y:1-rc.smooth(y),[x,(1+x)/2,1])
        Dp=-(1-rc.smooth(x))*FKp
        for t in [d('.04'),pi/2]:
            E0,E1,E2,jc,H=rc.coeff(a,r,t)
            e=(E1*D+E2*Dp)/(16*pi)
            assert e>0 and abs(jc)<d('1e-49') and H>0
            eratio=min(eratio,e/(-Dp))
    print('a/M',rc.fmt(a),'delta',rc.fmt(delta),'min E0',rc.fmt(minE0),'min e',rc.fmt(minE),'max |j|/e',rc.fmt(ratio),'min H0',rc.fmt(minH),'min collar e/(-Dp)',rc.fmt(eratio),'PASS')
print('PASS 64 path/patch and 24 collar samples, finite numeric falsification only.')
