"""Exact symbolic checks for the ordered-fan Regge slice. Requires SymPy."""
import sympy as s
x,y,a,b,h,w,v=s.symbols('x y a b h w v')
A,B=s.symbols('A B')
def check(q): assert s.cancel(q)==0,q

# Recover five ratios in the ordered gauge with last puncture sent to infinity.
L=s.Symbol('L')
z=[None,0,x*y,y,1,L]
def gap(i,j):return z[i if i else 5]-z[j if j else 5]
def u(i,j):
    f=gap(i-1,j)*gap(i,j-1)/(gap(i,j)*gap(i-1,j-1))
    return s.cancel(s.limit(f,L,s.oo))
ratios=[u(*ij) for ij in [(1,3),(1,4),(2,4),(3,5),(2,5)]]
for r,t in zip(ratios,[x,y,(1-x)/(1-x*y),(1-y)/(1-x*y),1-x*y]):
    check(r-t)
exps=[v,w,a,b,a+b+h]
measure=s.Matrix([z[2],z[3]]).jacobian([x,y]).det()/(z[2]*(z[3]-z[2])*(1-z[3]))
check(measure-1/(x*y*(1-x)*(1-y)))
# Check the logarithmic derivative of the regular factor away from x^v y^w/(xy).
for t in (x,y):
    left=sum(e*r.diff(t)/r for e,r in zip(exps[2:],ratios[2:]))+1/(1-t)
    right=sum(e*r.diff(t)/r for e,r in zip((a-1,b-1,h),(1-x,1-y,1-x*y)))
    check(left-right)
    if t==x: check(left.subs(x,0)-(1-a-h*y))
# Test log P with a polynomial whose endpoint values and first derivatives vanish.
d=y*(1-y)
g=A*d**2+B*d**3*(1-2*y)
logP=sum(g.subs(y,u) for u in ratios)
check(logP.subs(x,0)-g-g.subs(y,1-y))
check(logP.diff(x).subs(x,0)-d*g.diff(y).subs(y,1-y))
print("PASS: ordered ratios, measure, spectator powers and first pole coefficient.")

# Subtract the reflected equations, treating E and endpoint derivatives as indeterminates.
E,g1,g2=s.symbols('E g1 g2')
eq=E*d*g2+(E-1)*(1-a-h*y)
ref=E*d*g1+(E-1)*(1-a-h*(1-y))
check(ref-eq-(d*E*(g1-g2)-h*(1-2*y)*(E-1)))
check(d.diff(y)-(1-2*y))
# First level string beta combination and the spectator example.
check((1-a-h*w/(w+b)).subs({a:s.Rational(1,2),b:s.Rational(1,2),h:1})-(1-2*w)/(4*w+2))
print("PASS: reflected ODE and Beta recurrence specialization.")

# Direct Taylor coefficients of the Mellin weight at y=0 should match
# the residues obtained from the two shifted coefficient series.
c=s.Integer(1)
weight=(1-y)**(b-1)*(1-a-h*y)
for k in range(13):
    expected=(1-a)*c
    if k: expected-=h*old
    direct=s.diff(weight,y,k).subs(y,0)/s.factorial(k)
    check(direct-expected)
    old=c
    c*=1-b/s.Integer(k+1)
print("PASS: 13 exact Mellin pole identities in symbolic spectators.")
