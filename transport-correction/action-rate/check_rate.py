"""Fresh symbolic and rational probes of the 20th cycle analytic proofs."""
from fractions import Fraction as f
import sympy as s
def z(v): assert s.simplify(v)==0,v
# A, the precise Rayleigh data for the polynomial derivative estimate.
for n in (1,2,6,12,20):
    H=s.Matrix(n+1,n+1,lambda i,j:(1+(-1)**(i+j))*s.Rational(1,i+j+1))
    L=s.Matrix(n+1,n+1,lambda i,j:j*(j+1)*(i==j)-j*(j-1)*(i==j-2))
    assert H*L==L.T*H
    assert L.is_upper
    assert H.det()>0
    assert max(L.diagonal())==n*(n+1)
print('PASS polynomial Rayleigh tests through degree 20 (selected degrees)')
# A (8) weight comparisons for d>=w. Write d=w+h, S=e^(w/10).
# Every row is log(left/right) in coordinates (w,h), for w,h>=0.
for row in [(-f(1,2),-f(1,2)+2*f(1,8)),(f(6,10)-2,-2+2*f(1,8)),(-5,-5+f(1,8))]:
    assert max(row)<0
# A (14) integrated LHS exponent; challenge at and across the jump.
for H in (f(1,2),1,5,50):
    for r in (f(-1),0,f(1,2),1,H-1,H,H+1,H+2):
        assert min(H,max(0,r-1))>=min(H,max(0,r))-1
# Central cuts, new length edges and distance from the final exponential interior.
for T in (f(1,2),1,2):
    a,b=f(1,5),f(4,5)
    assert T-2*a>=f(1,10) and a-f(5,32)==f(27,32)-b>0
for h in (-f(1,24),0,f(1,24)):
    assert f(7,24)<=f(1,3)-h and f(2,3)+h<=f(17,24)
    assert f(1,3)+h>=f(1,4)
    assert f(7,12)+h>f(5,12)
print('PASS weight margins, clipped atom jumps, extreme expansions and compressions')
# A (13) on every piece with two different source arguments x and u=x-d.
l,h0,h1,l1,v0,v1,b0,b1=s.symbols('l h0 h1 l1 v0 v1 b0 b1')
model=l+h1+b1-b0
for pos in (0,1,2):
    zz=l-b0 if pos>0 else (1-b0)-(v0-l)
    zw=(v1-h1)-b1 if pos==2 else (1-b1)-h1
    ref=[v0,1,v1][pos]
    z(model-ref-(zz-zw))
# A Psi exact difference, B variation and Euler coefficient.
a,g,p,v,m,t,d=s.symbols('a g p v m t d',positive=True)
z((a+g)+1/(a+g)-a-1/a-g*(1-a**(-2))-g**2/(a**2*(a+g)))
z(s.diff(-t*(d+p**2*g)+1/(a-t*g),t).subs(t,0)+d+(p**2-a**(-2))*g)
z((p**2-a**(-2))-((a+1)*(v-1+m)/a**2+p**2-1).subs(m,a-v))
# B general cutoff identity with free upper endpoint.
r,alpha,k=s.symbols('r alpha k',positive=True)
w=s.Function('w')(r)
def der(w,n=1):return s.diff(w,r,n)
def e(w):return der(w,2)**2/k**2+2*der(w)**2+k**2*w**2
p=(1-alpha*r)**2
bd=(2*p*der(p)*der(w)**2+2*p*der(p,2)*w*der(w)+der(p)*der(p,2)*w**2)/k**2+2*p*der(p)*w**2
z(e(p*w)-p**2*e(w)+4*alpha**2*p*w**2-der(bd))
z(bd.subs(r,1/alpha))
print('PASS signed trace, Psi cancellation, derivative sign, Euler decomposition and arbitrary alpha cutoff')
# B comparison of naive envelope and integrated energy. k>=2.
naive=s.integrate(k**2*r**2,(r,0,1/k))+s.integrate(1/(k*r),(r,1/k,s.Rational(1,2)))
z(naive-(s.log(k/2)+s.Rational(1,3))/k)
z(s.integrate(k**2*r**2/3,(r,0,1/k))+1/k-s.Rational(10,9)/k)
print('B line 153 envelope integral = (log(k/2)+1/3)/k. Repaired split bound = 10/(9k).')
# B dual maximizer and physical expansion under exact substitution.
u,C,b,w,L,d=s.symbols('u C b w L d',positive=True)
obj=u*(4*s.log(b/u)+C-u/8)
bval=16*w*s.exp(w+1-C/4)
z(s.diff(obj,u).subs({b:bval,u:16*w}))
z(obj.subs({b:bval,u:16*w})-32*w*(w+2))
q=s.symbols('q',positive=True)
wap=2/q+d-d*q/2
z(s.series(wap+s.log(wap*q/2)-2/q-d,q,0,2).removeO())
z(s.series(s.sqrt(wap*(wap+2))/2-1/q-(d+1)/2+(2*d+1)*q/8,q,0,2).removeO())
print('PASS dual optimizer, normalization and asymptotic coefficients')
