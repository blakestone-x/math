"""Construct the full second coefficient and check the first/half-gap reductions."""
import sympy as S
# a_j and b_j for j=1,2,3 respectively.
a,b,c,d,e,g,f,p,q,m=S.symbols('a b c d e g f p q m')
def falling(m,i):
    return S.prod(m-j for j in range(i))

def E(i,j,D=1):
    h=S.Poly(D*falling(m,i)*falling(m,j),m)
    x=[h.eval(t) for t in range(h.degree()+1)]
    out=0
    for t in range(h.degree()+1):
        if x[0]:
            assert t>=max(i,j)
            out+=x[0]*f**t*a**(t-i)*b**(t-j)/S.factorial(t)
        x=[x[n+1]-x[n] for n in range(len(x)-1)]
    return out

D=lambda shift: (2*m+shift)*(2*m+shift-1)/2
D2=lambda shift:(D(shift)**2+(2*m+shift)*(2*m+shift-1)*(4*m+2*shift-1)/6)/2
al,ar=-a/2-c,-b/2-d
bl,br=-2*(c+e),-2*(d+g)
cl,cr=a/3+2*c+e,b/3+2*d+g

P1=S.expand(E(0,0,D(0))+al*E(2,0)+ar*E(0,2)+c*d*p)
P2=E(0,0,D2(0))+al*E(2,0,D(0))+ar*E(0,2,D(0))
P2+=cl*E(3,0)+cr*E(0,3)+al**2*E(4,0)/2+ar**2*E(0,4)/2+al*ar*E(2,2)
P2+=p*(c*d*(E(0,0,D(3))+al*E(2,0)+ar*E(0,2))+bl*d*E(1,0)+c*br*E(0,1))
P2+=e*g*q+c*c*d*d*p*p/2
P2=S.expand(P2)

lead=a*b*f
# Normalize the leading exponential with exact mean a*b/(1−x).
J1=S.expand(P1-lead)
J2=S.expand(P2-lead*P1-lead+lead**2/2)
K=2*a*a*b*b-((a+2*c)*b*b+(b+2*d)*a*a)/2
assert S.expand(J1-K*f*f-c*d*p)==0
at_half={a:S.Rational(1,2),b:S.Rational(1,2), c:0,d:0,e:0,g:0}
assert J1.subs(at_half)==0
assert J2.subs(at_half)==f*f/16
assert S.expand(J2.coeff(q)-e*g)==0
L2=(11*a*a*b*b+6*(al*b*b+ar*a*a)+2*al*ar)*f*f
L2+=(S.Rational(28,3)*a**3*b**3+8*(al*a*b**3+ar*a**3*b)
     +4*al*ar*a*b+cl*b**3+cr*a**3)*f**3
L2+=3*c*d*p+(6*a*b*c*d+a*c*br+b*d*bl)*f*p+e*g*q
assert S.expand(J2-J1**2/2-L2)==0
if __name__=='__main__':
    print('PASS first-order formula, half-gap second order, and compact log-PGF table')
    for powers,coef in S.Poly(L2,f,p,q).terms():
        print(powers,S.factor(coef))
