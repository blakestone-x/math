"""Algebraic audit of radial.tex. Use independent jets and both velocity coordinates."""
import sympy as S
r,w,L,alpha,beta,H,A,phi,b,db=S.symbols('r w L alpha beta H A phi b db')
s=alpha+beta
gamma=S.sqrt(1+w**2+L/r**2)
y=w**2/gamma**2
z=L/(r**2*gamma**2)
q=y+z
dalpha=H-alpha**2+(1+alpha)*beta
def dr(expr):
    return (S.diff(expr,r)
            + S.diff(expr,A)*A*(alpha-beta)/r
            + S.diff(expr,alpha)*dalpha/r
            + S.diff(expr,phi)*b*phi/r
            + S.diff(expr,b)*db/r)
def D(expr):
    return A*(w/gamma*dr(expr)+(L/(r**3*gamma)-alpha*gamma/r)*S.diff(expr,w))
u=r*w*phi
D1=A*phi*gamma*(q-alpha+b*y)
D2=s*(1+q)+H+alpha*(1-3*q-alpha)-3*b*(q-alpha)+(b*(beta+2-2*alpha-b)-db)*y
assert S.cancel(D(u)-D1)==0
assert S.cancel(-r*r*D(D(u))/(A*A*u)-D2)==0
G=alpha*(S.Rational(2,5)-7*alpha)+3*(S.Rational(1,5)+alpha)*z+(S.Rational(4,25)-16*alpha/5-2*alpha**2)*y
lhs=(D2-s*(1+q)-s*b*y).subs({b:-S.Rational(1,5)-2*alpha,db:-2*dalpha})
assert S.cancel(lhs-H*(1+2*y)-2*(1+alpha)*s*y-G)==0
assert S.cancel(S.diff(w*gamma*z,w)-L/(r*r*gamma)*(1-y))==0
N,lam,avg,rho,p=S.symbols('N lam avg rho p')
scale={s:4*S.pi*r*lam**2*r*(rho+p),A:N/lam}
j=r*phi*avg*(rho+p)/N
assert S.cancel(A*phi*s*avg-4*S.pi*r*N**2*lam*j).subs(scale)==0 or S.cancel((A*phi*s*avg-4*S.pi*r*N**2*lam*j).subs(scale))==0
assert S.cancel((A**2*phi**2*s*avg**2-4*S.pi*N**3*r*phi*avg*j).subs(scale))==0
print('All differential, multiplier, integration by parts and normalization identities verified.')
