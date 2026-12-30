import sympy as q
d,S,O,H,R=q.symbols('d S O H R')
F=S+O-d;G=d+O-S;L=d+S-O;T=F*G+F*L+G*L
C=2*G-R;A0=T-H;D=A0*A0-4*H*L*L;B0=C*A0+2*(R*F-2*H)*L
third=H*(4*d-R)-R*T+S*R*R
assert q.expand(B0*B0-C*C*D-8*L*(H-G*F)*third)==0
assert q.expand(C+2*L-(4*d-R))==0
assert q.expand((B0+C*A0).subs(H,0)-4*G*(T-R*S))==0
print('Abstract Heron discriminant and b=0 sign identities PASS')
x,y,a,c=q.symbols('x y a c');s=2*x/(1+x*x);v=(1-x*x)/(1+x*x);r=2*y/(1+y*y);u=(1-y*y)/(1+y*y);b2=1-a*a-c*c
d0=(1-v*u)/2;S0=(1-s*a-v*c)/2;O0=(1-u*c)/2;H0=r*r*b2/4
U=s*(c-u)-(v-u)*a;V=s*(c-u)-(v+u)*a
sub={d:d0,S:S0,O:O0,H:H0,R:r*r}
assert q.cancel((H-G*F).subs(sub)+U*V/4)==0
assert q.cancel(third.subs(sub)+r*r*U*U/4)==0
assert q.cancel((4*d-R).subs(sub)-(s*s+(v-u)**2))==0
print('Sphere constraints U,V factor identities PASS')
# Lateral gradient: symbolic radical Aplus,Aminus; derivative numerator reduction
Ap,Am,h,b,r=q.symbols('Ap Am h b r', nonzero=True)
# O+=O-h (vertex q+), O-=O+h
# Aplus^2-Aminus^2=-4hL, h=rb/2
expr=-b*((G-h)*Am+(G+h)*Ap)+r*((F+h)*Ap-(F-h)*Am)
reduced=q.factor(expr*(Ap+Am))
reduced=reduced.subs(b,2*h/r)
# directly replace Ap-Am by -4hL/(Ap+Am) before expansion
expr2=-2*h/r*(G*(Ap+Am)+h*(Ap-Am))+r*(F*(Ap-Am)+h*(Ap+Am))
expr3=q.factor(expr2.subs(Ap-Am,-4*h*L/(Ap+Am))*(Ap+Am)*r/h)
target=-(2*G-r*r)*(Ap+Am)**2-4*(r*r*F-2*h*h)*L
assert q.expand(expr3-target)==0
print('Exact lateral derivative rationalization PASS')
