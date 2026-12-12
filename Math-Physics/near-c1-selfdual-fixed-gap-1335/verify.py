"""Algebra and constants for the scalar second-difference construction."""
from fractions import Fraction as Q
import sympy as S

x,b,v,w,E,J,d,n,r=S.symbols("x b v w E J d n r",positive=True)
a=r/(1+r)
pi=S.pi
C=8*pi**2*a
N=2*C*E
check=lambda z:S.simplify(z)==0
q1=S.sqrt(8*pi**2*(E+J))/d
q2=S.sqrt(8*pi**2*(E-J))/d
assert check(((q1+q2)**2+(q1-q2)**2)/2-N/(a*d**2))
assert check(S.diff(S.cos(w*S.sqrt(b)),b,2) -
             (w*S.sin(w*S.sqrt(b))/(4*b**S.Rational(3,2))-w**2*S.cos(w*S.sqrt(b))/(4*b)))
assert check(S.diff(S.sqrt(b)*S.sin(v*S.sqrt(b)),b,2) -
             (-S.sin(v*S.sqrt(b))/(4*b**S.Rational(3,2))+
              v*S.cos(v*S.sqrt(b))/(4*b)-v**2*S.sin(v*S.sqrt(b))/(4*S.sqrt(b))))
assert check(S.diff(S.cos(w*S.sqrt(b*x))/2,x)+w*S.sqrt(b)*S.sin(w*S.sqrt(b*x))/(4*S.sqrt(x)))
w0=4*pi*S.sqrt(2)
assert check(w0**2-4*C/a)
assert check(4*a**2*(w0**2/(8*(1-a))+w0**3*S.sqrt(x)/(16*S.sqrt(1-a)))/C -
             (2*a/(1-a)+2*S.sqrt(a*C*x/(1-a))))
assert check((E/n**2)/E-1/n**2)
assert check(1/(4*(E/n**2)*E)-n**2/(4*E**2))
print("PASS: product frequencies, scalar derivatives, scaling and reciprocal pairing.")

a0=Q(1,8000)
assert 4*a0/(1-a0)<Q(1,100)
assert 4*a0/(1-a0)<Q(1,40)**2
assert Q(1,20)-Q(8,10000)>Q(1,25)
assert Q(1,40)**2 < 4*Q(48,100)*Q(1,25)
assert Q(1,4)>Q(2,100)*3
assert 2-2*a0+2*a0==2
assert sum(m*n==0 and m*m+n*n==4 for m in range(-2,3) for n in range(-2,3))==4
assert sum(m*n==0 and m*m+n*n==1 for m in range(-2,3) for n in range(-2,3))==4
assert Q(1,2)+2*a0==Q(50025,100000)
print("PASS: derivative and mode margins, unit-circle counts and gap at c=1.003.")
