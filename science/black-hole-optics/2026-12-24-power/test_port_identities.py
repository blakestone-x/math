"""Exact algebraic checks. No analytic or numerical error estimates follow."""
import sympy as s
x,h,E=s.symbols("x h E",real=True)
u,w,V=[s.Function(name)(x) for name in ("u","w","V")]
du=lambda a:s.diff(a,x)
F=h**2*du(u)**2+(E-V)*u**2
vir=w*F+h**2*du(w)*u*du(u)-h**2*du(du(w))*u**2/2
res=du(vir)-2*du(w)*h**2*du(u)**2+(w*du(V)+h**2*du(du(du(w)))/2)*u**2
assert s.expand(res.subs(du(du(u)),(V-E)*u/h**2))==0
# Complex case follows by adding two real identities
print("exact virial identity")
a,b,r,t=s.symbols("a b r t",real=True)
R=r+s.I*t
v=1+R
d=s.I*b*x*(R-1)-a*v
assert s.simplify(s.im(s.conjugate(v)*d)+b*x*(1-r*r-t*t))==0
assert s.simplify((s.I*b*x*v+d+a*v)/(s.I*b*x*v-d-a*v)-R)==0
print("incoming normalization and signed flux")
z,y,Y=s.symbols("z y Y")
def disk(z):return (s.I*b+z+a)/(s.I*b-z-a)
def bar(z):return (-s.I*b+z+a)/(-s.I*b-z-a)
# Y represents conjugate y
assert s.cancel((disk(z)-disk(y))/(1-disk(z)*bar(Y))*(z-Y)/(z-y)
                * (s.I*b-y-a)/(-s.I*b-Y-a)) in [1,-1]
print("disk invariant up to unit modulus")
p=s.Function("p")(x)
B=p**(-s.Rational(1,2))
assert s.simplify(du(du(B))/B-3*(du(p)/p)**2/4+du(du(p))/(2*p))==0
print("WKB amplitude residual")
m,c,r=s.symbols("m c r",positive=True)
f=1-2*m/r
U=c**2*f/r**2
Dx=lambda g:c*f*g.diff(r)
assert s.simplify((Dx(Dx(U))+2*U**2).subs(r,3*m))==0
assert s.simplify((Dx(Dx(r))/r-s.Rational(2,3)*U).subs(r,3*m))==0
print("Schwarzschild peak curvature and scalar geometric term")
