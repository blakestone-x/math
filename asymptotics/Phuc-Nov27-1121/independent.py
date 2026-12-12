"""Separate Puiseux inverse derivation and Gaussian polynomial moment check."""
from sympy import *
from pathlib import Path
from verify import G,targets,reduce_at,x,y,d

# Compute published corrections, then independently invert x as a function of y.
corrections={}
for line in Path("replay.txt").read_text().splitlines():
    if line.startswith("A"):
        key,expr=line[1:].split(" ",1)
        assert set(expr)<=set("0123456789d +-*/^()")
        corrections[key]=sympify(expr.replace("^","**"),locals={"d":d})
assert corrections.keys()==targets.keys()

for key,g in G.items():
    b=int(key!='200757')
    f=cancel(y-g).as_numer_denom()[0]
    f=expand(f/f.diff(y).subs({x:0,y:b}))
    _,dd,_=targets[key]
    m=cancel(dd.subs(d,1/x)).as_numer_denom()[0]
    red=lambda v:reduce_at(v,m)
    assert red(Poly(f,y).LC())!=0
    s=subresultants(f,f.diff(y),y)[-2]
    Y=red(-s.coeff(y,0)/s.coeff(y,1))
    def D(i,j):return red(f.diff(x,i).diff(y,j).subs(y,Y))
    fx=D(1,0)
    A=red(-D(0,2)/(2*fx))
    B=red(-(D(1,1)*A+D(0,3)/6)/fx)
    C=red(-(D(2,0)*A*A/2+D(1,1)*B+D(1,2)*A/2+D(0,4)/24)/fx)
    # x = rho + A*q^2+B*q^3+C*q^4; invert the square root by Lagrange.
    V=red(-x/A)
    relative=red(Rational(3,8)+Rational(3,2)*V*(C/(2*A)-5*B*B/(8*A*A)))
    assert red(corrections[key].subs(d,1/x)-relative)==0
print('PASS independently inverted x(y), rederived 24 corrections, nonzero leading coefficient at each double root')

# At the positive moving pole use explicit quartic and quadratic polynomials
# and integrate each monomial via the independent Gaussian moments.
p,q=symbols('p q')
_,DD,_=targets['246455']
M=DD.subs(d,x)
red=lambda e:reduce_at(e,M)
e=red((x+1/x-5)/2)
t=red((1-1/x)/(1+e))
z=[t,red(e*t)]
a=[red(v/(1+v)**2) for v in z]
aa=[red(a[i]*(1-z[i])/(1+z[i])) for i in range(2)]
b=[red(A/12-A*A/2) for A in a]
L=red(2+sum(2*z0/(1+z0) for z0 in z)+8*t*t/(1-2*t*t))
L2=red(sum(2*A for A in a)+16*t*t/(1-2*t*t)**2)
v2=Poly(red(a[0]/L)*p*p+red(a[1]/L)*q*q,p,q).as_expr()
v4=-red(L2/(2*L))*v2**2+v2*sum(red(A/L)*q0**2 for A,q0 in zip(aa,[p,q]))-sum(red(B/L)*q0**4 for B,q0 in zip(b,[p,q]))
H2=red(4*t*t/(1-2*t*t)-L2/L)*v2+sum(red(A/L)*q0**2 for A,q0 in zip(aa,[p,q]))
V=[red(L/(4*A)) for A in a]
expected=0
for ij,c in Poly(H2-2*v4,p,q).terms():
    m=red(c)
    for j,h in enumerate(ij):
        m=0 if h%2 else red(m*factorial2(h-1)*V[j]**(h//2))
    expected=red(expected+m)
assert red(expected-corrections['246455'].subs(d,x))==0
print('PASS independently integrated A246455 quartic correction over the two Gaussian coordinates')
