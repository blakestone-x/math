"""Exact redundant algebra checks, SymPy. The proof does not rely on this script."""
import sympy as S

A,T,a,t,x,g,y,z = S.symbols('A T a t x gamma y z', real=True)
rt = S.sqrt(3)
p,q = rt/2,S.Rational(1,2)
D,L = rt*(1-x),rt*x
i = S.I

def zero(expr):
    r = S.factor(S.expand(expr))
    assert r == 0, r

def square(expr):
    return S.expand(expr * S.conjugate(expr))

# Endpoint contribution to (1) at one outer vertex, with real tangential T.
zero((p*A-q*T)*(q*A+p*T)-(p*A+q*T)*(-q*A+p*T)-p*(A**2-T**2))
print("endpoint signs: pass")

for k in range(4):
    h = k*S.pi/6
    s,c = S.sin(h),S.cos(h)
    v = s*s
    phase = c-i*s
    lag = phase**2
    # Real A,T,a,t suffice here: after taking B=iT,b=it each edge
    # sum/difference has real coefficients times a common unit phase.
    U0,U1 = lag*(p*A-q*i*T),p*A+q*i*T
    V0,V1 = lag*(p*a+q*i*t),p*a-q*i*t
    zero(U0+U1-phase*(rt*c*A-s*T))
    zero(U0-U1+i*phase*(rt*s*A+c*T))
    zero(V0+V1-phase*(rt*c*a+s*t))
    zero(V0-V1+i*phase*(rt*s*a-c*t))
    raw = rt*((-q*(square(U0)+square(U1))-
               U0*S.conjugate(U1)-U1*S.conjugate(U0))/p
              +p*(A**2-T**2)+square(V0-V1)/L+(T-t)**2/D)
    H = S.Matrix([[6*v-3,2*rt*c*s],[2*rt*c*s,-1-2*v]])
    zero(H.det()-(3-12*v))
    w = S.Matrix([A,T])
    base_o = (w.T*H*w)[0]
    zero(raw-base_o-(rt*s*a-c*t)**2/x-(T-t)**2/(1-x))
    Po,Pi,Ps = rt*(U0+U1),L*(V0+V1)/2,i*D*(T+t)/2
    Co,Ci,Cs = rt*g,L**3/12,D**3/12
    if k == 0:
        zero(raw+rt*(square(Po)/Co+square(Pi)/Ci)-
             ((9/g-3)*A**2+9*a**2/x+(t-x*T)**2/(x*(1-x))))
        print("k=0: (6), (7), inertia pass")
        continue
    R = rt*c*A-s*(2-x)*T-x*rt*c*a/2-s*(1-x/2)*t
    C = g+x**3/4+v*(1-x)**3
    zero(Po-Pi+(1-lag)*Ps-rt*phase*R)
    zero(Co+Ci+square(1-lag)*Cs-rt*C)
    shift = S.expand(R.subs({a:(y+c*(T-z))/(rt*s),t:T-z},simultaneous=True))
    f = S.Matrix([rt*c,-3*s-x*(1-4*v)/(2*s)])
    f0 = (f.T*w)[0]
    fy,fz = -x*c/(2*s),s+x*(1-2*v)/(2*s)
    zero(shift-f0-fy*y-fz*z)
    K = S.expand(C+3*x*fy**2+3*(1-x)*fz**2)
    # At y*=-3*x*fy*f0/K, z*=-3*(1-x)*fz*f0/K the residual is C*f0/K.
    zero(K*f0-3*x*fy**2*f0-3*(1-x)*fz**2*f0-C*f0)
    zero(9*x*fy**2+9*(1-x)*fz**2+3*C-3*K)
    M = H + 3*f*f.T/K
    Kdet = K*H.det()+3*(f.T*H.adjugate()*f)[0]
    if k == 1:
        zero(K-g-1-3*x**3/2)
        zero(Kdet)
        zero(K*(w.T*M*w)[0]-3*(7-2*g-3*x**3)*(A-T)**2/4)
    elif k == 2:
        zero(Kdet-3*(9-2*g+x**3-6*x**2))
    else:
        zero(Kdet-9*(10-2*g+3*x**3-9*x**2)/2)
    print("k=%d: (6), (8)-(11), inertia pass; K det M =" % k,S.factor(Kdet))
print("all identities hold symbolically in x and gamma")
