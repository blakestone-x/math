"""Independent local identities for clustered switching. Requires SymPy."""
import sympy as s

if not __debug__:
    raise RuntimeError("Assertions required")


def zero(A):
    if isinstance(A,s.MatrixBase):
        for x in A:
            zero(x)
        return
    assert s.cancel(s.expand(A))==0


def phase_count():
    # Symmetric dual potentials give the determinant lower bound without
    # enumerating 24 permutations. Check the affine inequalities at the knots.
    t=s.symbols('t',real=True)
    q=s.Rational(1,4)
    a=(1-2*t)/4
    b=(1-t)/4
    weights=s.Matrix([[2*a,b,b,2*b],[b,a,2*b,2*b],[b,2*b,a,2*b],[2*b,2*b,2*b,0]])
    merged=0
    for l,r,P in [(0,q,b-a/2),(q,2*q,a)]:
        d=[P,a/2,a/2,s.S.Zero]
        for x in (l,r):
            assert all((weights[i,j]-d[i]-d[j]).subs(t,x)>=0
                       for i in range(4) for j in range(4))
        witness=[1,0,2,3] if l==0 else [0,1,2,3]
        zero(2*sum(d)-sum(weights[i,j] for i,j in enumerate(witness)))
        merged+=s.integrate(2*sum(d),(t,l,r))
    single=s.integrate(2*a,(t,0,2*q))
    lower=2*(2*single+2*merged)
    # Independently count leading angular winding from the active entries.
    slow=2*a
    fast=2*b
    outer=s.integrate(4*slow,(t,0,2*q))
    inner=s.integrate(2*fast+slow,(t,0,q))+s.integrate(4*slow,(t,q,2*q))
    upper=(2*outer+4*inner)/2
    assert lower==upper==s.Rational(11,8)
    print("Coefficient in units of 1/pi^2",lower)


def localized_negative():
    z=s.symbols('z')
    q=s.Rational(2,3)
    m=5
    # A rational boundary example. P_- is computed by Laurent coefficients.
    phi=((1-q)/(1-q*z))**m
    f=z+z**(-2)+2*z**(-7)
    split=s.expand(s.cancel(f/phi))
    neg=sum(t for t in s.Add.make_args(split) if t.as_powers_dict()[z]<0)
    K=phi*neg
    B=((z-q)/(1-q*z))**m
    assert s.denom(s.cancel(f-K)).subs(z,0)!=0
    reflected=s.cancel(B*K.subs(z,1/z))
    zero(reflected-(1-q)**m*z**m*neg.subs(z,1/z)/(1-q*z)**m)
    assert s.denom(reflected).subs(z,0)!=0
    print("Localized projection and reflected pole cancellation verified")


def symmetry_update():
    i=s.I
    x=s.symbols('x:6',real=True)
    # The correction is checked as an exact identity for a generic complex
    # symmetric two-by-two matrix and arbitrary skew split of its defect.
    A=s.Matrix([[x[0]+i*x[1],x[2]+i*x[3]],[x[2]+i*x[3],x[4]+i*x[5]]])
    H=s.expand(A.H*A-s.eye(2))
    y=s.symbols('y:4',real=True)
    U=H/2+s.Matrix([[i*y[0],y[1]+i*y[2]],[-y[1]+i*y[2],i*y[3]]])
    zero(H-U-U.H)
    zero(H.T*A-A*H)
    B=A*U+U.T*A
    zero(B-B.T)
    # This verifies cancellation of every linear term in the Hermitian defect.
    zero(H-(A.H*B+B.H*A)/2+(H*U+U.H*H+H*H)/2)
    print("Symmetric analytic defect correction verified")


def returns():
    X=s.symbols("X",real=True)
    j=s.I
    d=X*X+j*s.sqrt(2)*X-1
    H=s.Matrix([[X**2+j/s.sqrt(2),1/s.sqrt(2)],[-1/s.sqrt(2),X**2-j/s.sqrt(2)]])
    zero(H*H.H-(1+X**4)*s.eye(2))
    zero((H*H.T)[0,1]+j)
    zero(d*s.conjugate(d)-1-X**4)
    zero(H.det()-d*s.conjugate(d))
    p,r,ma,mb,u,v,w=s.symbols("p r ma mb u v w",real=True)
    F=s.Matrix([ma-u+w,mb-v-w,p*u+(p-r)*w,r*v/2-(p-r)*w])
    zero(p*F[0]+r*F[1]+F[2]+2*F[3]-p*ma-r*mb)
    # Ideal main intervals start at p and -p. The free offset is r.
    F=F.subs({ma:s.S.Half,mb:s.S.Half-p-r})
    state={r:-p,u:s.Rational(1,3),v:s.Rational(2,3),w:-s.Rational(1,6)}
    zero(F.subs(state))
    jac=s.factor(F.jacobian([r,u,v,w]).subs(state).det())
    print("Balanced root Jacobian determinant",jac)
    assert all(float(jac.subs(p,x))!=0 for x in (1,2))
    # Performance expansion from its exact algebraic remainder.
    a,b=s.symbols('a b')
    val=s.Rational(8,9)*(s.Rational(3,2)+a)**3/(1+b)**2
    rem=s.cancel((val-3-6*(a-b))*(1+b)**2)
    assert min(sum(m) for m in rem.as_poly(a,b).monoms())==2
    print("Exact normalized remainder after multiplying by (1+b)^2",rem)


if __name__=="__main__":
    phase_count()
    localized_negative()
    symmetry_update()
    returns()
