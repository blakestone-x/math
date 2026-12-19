"""Symbolic audit of second-kind period reduction and final algebra."""
import sympy as s

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def check(v):
    if s.simplify(v) != 0:
        raise AssertionError(s.factor(v))


def fibers():
    u, B, w = s.symbols('u B w')
    y2 = B**2*u**2 + w/4*(u**2-1)**2
    # Coefficients relative to omega = du/(i y).
    eta = y2/u**2-B**2
    exact = y2/u**2 - s.diff(y2,u)/(2*u)
    check(eta-exact-w*(u**2-1)/2)
    # Verify the path-ODE telescoping relation for the first kind.
    # With D=y/u, d_t=i u d_u and st*ct=(u^2-u^-2)/(4i).
    d2 = y2/u**2
    S = (u**2-u**(-2))/(4*s.I)
    D3_deriv = s.I*u*(s.diff(S,u)*d2-S*s.diff(d2,u)/2)
    check(w*D3_deriv-d2**2+B**2*(B**2-w))
    L = B**2+w*(u**2-1)/2
    check(w*S-s.I*d2+s.I*L)
    check(d2+u*s.diff(d2,u)/2-L)
    print("PASS differential regularization and independent path ODE")


def reduction():
    k,w,K,E,Y,Y1,Y2=s.symbols('k w K E Y Y1 Y2')
    def Kp(z):
        return (E-(1-z)*K)/(2*z*(1-z))
    def Ep(z):
        return (E-K)/(2*z)
    check(Kp(k)-Ep(k)-K/2-k*Kp(k))
    check(-Ep(1-k)-K/2+k*Kp(1-k))
    # Simulate theta on three jets of the first-kind equation.
    b=s.Rational
    Y3=w*(b(3,2)*Y2+b(11,16)*Y1+b(3,32)*Y)/(1-w)
    def theta(expr):
        return w*expr.diff(w)+Y1*expr.diff(Y)+Y2*expr.diff(Y1)+Y3*expr.diff(Y2)
    J=(1-w)*Y2-w*Y1/2-b(3,16)*w*Y
    G=w*Y+b(16,3)*J
    check(theta(J)/w+b(3,32)*Y)
    check(theta(G)/w-Y/2-Y1)
    f,h,F,H,r=s.symbols('f h F H r')
    p,q=w/(2*(1-w)),3*w/(64*(1-w))
    jets={Y:2*(h**2-r**2*f**2),
          Y1:4*(h*H-r**2*f*F),
          Y2:4*(H**2+h*(p*H+q*h)-r**2*(F**2+f*(p*F+q*f)))}
    check((4*J.subs(jets)-16*(1-w)*(H**2-r**2*F**2)).subs(h,r*f))
    sq=s.sqrt(1-w)
    check(16*(1-w)*((r*F-s.pi/(8*sq*f))**2-r**2*F**2)
          -s.pi**2/(4*f**2)+4*s.pi*r*sq*F/f)
    print("PASS period derivative, J, G, symmetric-square and Wronskian reduction")


def final():
    m,E,Ec,K,r=s.symbols('m E Ec K r')
    w=16*m**2*(1-m)/(2-m)**4
    sq=(4-4*m-m**2)/(2-m)**2
    check(1-w-sq**2)
    d=sq*w/w.diff(m)
    check(d-m*(1-m)/(2-m))
    logfp = -1/(2*(2-m))+(E-(1-m)*K)/(2*m*(1-m)*K)
    halfpi=K*Ec+r*K*E-r*K**2
    R_over_pi= halfpi/((2-m)*K**2)-4*r*d*logfp
    rhs=r*((2-3*m)+(2-m)*(Ec/(r*K)-E/K))/(2-m)**2
    check(R_over_pi-rhs)
    # Independent small-q coefficient check by four-squares convolution.
    mmax=200
    counts=[0]*(2*mmax+1)
    counts[0]=1
    for k in range(4):
        row=counts.copy()
        for j in range(1,int((2*mmax)**.5)+1):
            for i in range(j*j,len(row)):
                row[i]+=2*counts[i-j*j]
        counts=row
    for j in range(1,mmax+1):
        assert counts[2*j]==24*sum(d for d in range(1,j+1,2) if j%d==0)
    print("PASS change of variables, Legendre substitution, first 200 even theta coefficients")


if __name__=='__main__':
    fibers()
    reduction()
    final()
