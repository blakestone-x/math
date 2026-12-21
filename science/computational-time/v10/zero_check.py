"""One-dimensional two-energy boundary check with 70-digit transfer matrices.

On [0,1] put gamma=1+h^3*P((x-x0)/h), with P extended by zero,
and q=(sqrt(gamma))''/sqrt(gamma). Then q is C^1 and compactly supported.
The exact polynomial has four vanishing moments. We check the h^7
boundary scale (m=1, d=1), the diagonal plane-wave response and the
coefficient of k^2 at zero. This is a finite numerical diagnostic only.
"""
from fractions import Fraction
import mpmath as mp

# P=(d/ds)^4[(1-s^2)^8]/672 on [-1,1]. Even powers only.
P = (1, -30, 175, -420, 495, -286, 65)


def moment(power):
    return Fraction(2, power+1) if power % 2 == 0 else Fraction(0)


def poly_checks():
    for j in range(4):
        assert sum(c*moment(2*i+j) for i,c in enumerate(P)) == 0
        # Vanishing jets through order 3 at both ends by evenness.
        value=0
        for i,c in enumerate(P):
            for r in range(j):
                c *= 2*i-r
            value+=c
        assert value == 0
    return sum(a*b*moment(2*(i+j)) for i,a in enumerate(P) for j,b in enumerate(P))


def outside(k, length):
    # Transfer of (v, gamma*v_x) where gamma is identically one.
    if not k:
        return mp.matrix([[1,length],[0,1]])
    s,c = mp.sin(k*length),mp.cos(k*length)
    return mp.matrix([[c,s/k],[-k*s,c]])


def layer(k, h, terms):
    # Transform u=sqrt(gamma)*v. Solve (gamma v_s)' + (kh)^2 gamma v=0
    # in the scaled coordinate s. Use even and odd Taylor solutions at s=0.
    # The majorant for |h^3 P| in |s|<=5/4 is strictly below 1.
    b = [1+h**3] + [h**3*c for c in P[1:]]
    root=(k*h)**2
    # One sequence holds the alternating nonzero terms of both columns.
    a=[mp.mpf(1),mp.mpf(1)]
    for n in range(2,terms+1):
        # gamma_j*a_(n-j) contributes (n-1)(n-j) from the derivative term.
        t=sum((n-1)*(n-2*i)*b[i]*a[n-2*i]
              for i in range(1,min(len(b),(n+1)//2)))
        t+=root*sum(b[i]*a[n-2-2*i] for i in range(min(len(b),n//2)))
        a.append(-t/(n*(n-1)*b[0]))
    e,o = mp.fsum(a[::2]),mp.fsum(a[1::2])
    de = mp.fsum(i*a[i] for i in range(2,len(a),2))/h
    do = mp.fsum(i*a[i] for i in range(1,len(a),2))/h
    # gamma=1 on the two faces. At either endpoint the physical flux is v_s/h.
    return mp.matrix([[e,o],[de,do]]) * mp.matrix([[e,-o],[-de,do]])**-1


def dn(transfer):
    a,b,c,d=list(transfer)
    assert abs(a*d-b*c-1)<mp.mpf('1e-54') and b>0
    return mp.matrix([[a,-1],[-1,d]]) / b


def data(k, h, terms):
    x=mp.mpf('0.43')
    T=outside(k,1-x-h)*layer(k,h,terms)*outside(k,x-h)
    B=dn(T)-dn(outside(k,1))
    # Real symmetric matrix. Same diagonal response for either sign of k.
    F=B[0,0]+B[1,1]+2*mp.cos(k)*B[0,1]
    return F,max(abs(entry) for entry in B)


def run():
    mp.mp.dps=70
    L=poly_checks()
    L=mp.mpf(L.numerator)/L.denominator
    ks=(mp.mpf(0),mp.mpf('1e-5'),mp.mpf(1),mp.mpf(2))
    print('One-dimensional compact layer. Integral of P^2 =',mp.nstr(L,10))
    print('h  |q(center)|/h  beta/h^7  [F(1)-F(2)]/(3h^7)  max_entry/h^7')
    records=[]
    for j in range(5,10):
        h=mp.mpf(2)**(-j)
        assert h**3*sum(abs(c)*mp.mpf('1.25')**(2*i) for i,c in enumerate(P))<1
        err=h**3*sum(abs(c) for c in P)
        # Weighted Rayleigh quotient after conjugation by sqrt(gamma).
        assert (1-err)*mp.pi**2/(1+err)>ks[-1]**2
        # P'(0)=0, P''(0)=-60.
        q0=30*h/(1+h**3)
        vals=[data(k,h,320) for k in ks]
        coarse=[data(k,h,256) for k in ks]
        assert max(abs(a-b) for x,y in zip(vals,coarse) for a,b in zip(x,y))<h**7*mp.mpf('1e-16')
        F=[x[0] for x in vals]
        # A^-1 q=1-sqrt(gamma). The first k^2 coefficient in F(0)-F(k)
        # is beta=integral gamma - 1/(integral gamma^{-1}) by integrating
        # -(gamma v')'=-gamma'/2 with zero traces. Here integral gamma=1.
        inv=1+h*mp.quad(lambda s: 1/(1+h**3*mp.polyval(P[::-1],s*s))-1,[-1,1])
        beta=1-1/inv
        assert abs(F[0])<h**7*mp.mpf('1e-22')
        assert abs(vals[0][1]/beta-1)<mp.mpf('1e-17')
        slopes=[(F[0]-F[i])/ks[i]**2 for i in range(1,len(ks))]
        assert beta<slopes[0]<slopes[1]<slopes[2]
        assert slopes[0]/beta-1<mp.mpf('1e-9')
        spread=F[2]-F[3]
        peak=max(x[1] for x in vals[2:])
        assert spread>3*beta
        records.append((spread,peak))
        print(*(mp.nstr(x,8) for x in (h,q0/h,beta/h**7,spread/(3*h**7),peak/h**7)))
    powers=[mp.log(a/b,2) for a,b in zip(records[-2],records[-1])]
    print('Last local powers, response difference and full matrix:',*(mp.nstr(p,8) for p in powers))
    assert all(abs(p-7)<mp.mpf('.03') for p in powers)
    print('Diagnostics only. No validated numerical enclosures.')


if __name__=='__main__':
    run()
