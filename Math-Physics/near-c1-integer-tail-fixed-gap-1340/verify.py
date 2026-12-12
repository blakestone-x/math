"""Finite checks of formulas used in the integer-tail theorem. Requires SymPy."""
from fractions import Fraction as F
import sympy as S

z,t,a,H,q,N=S.symbols("z t a H q N",positive=True)
assert S.simplify(S.diff(S.cos(S.sqrt(z)),z)+S.integrate(S.cos(t*S.sqrt(z)),(t,0,1))/2)==0
# Coefficient bounds for the second source derivative.
E,J,e,s,d=S.symbols("E J e s d",positive=True)
v=4*S.pi**2/d**2
assert S.expand((v*(E+J))**2+2*v**2*(E+J)*(E-J)+(v*(E-J))**2-(2*v*E)**2)==0
for sign in (1,-1):
    assert S.diff(v*(E+sign*J)*(e+sign*s),e)==v*(E+sign*J)
assert S.simplify(S.diff((S.sqrt(a*(E-1))),E).subs(E,1+z**2/a)-a/(2*z))==0
# Compare the tail Jacobian polynomial to 100*(1+z)^5/a^3, coefficient by coefficient for 0<a<=1.
poly=S.Poly(S.expand((2*(2*E+1)*(2+E)*2*z/a*a**3).subs(E,1+z**2/a)),a,z)
assert min(poly.coeffs())>=0
assert min(S.Poly(100*(1+z)**5-poly.as_expr().subs(a,1),z).all_coeffs())>=0
print("PASS: cosine recursion, second derivative factors and cutoff integral scaling.")

# Constant-density segment and circle atoms. Test exact splitting at cutoff,
# interior integer boundaries and repeated zero-width centroid packets.
def packetize(parts):
    pieces=[]
    u=F(0)
    for x,y,mass in parts:
        x,y,mass=map(F,(x,y,mass))
        assert mass>0 and y>=x
        rate=(y-x)/mass
        while mass:
            k=int(u)
            if k==len(pieces):pieces.append([])
            take=min(mass,k+1-u)
            pieces[k].append((x,x+take*rate,take))
            u+=take
            mass-=take
            x+=take*rate
    assert int(u)==u
    count=0
    for packet in pieces:
        assert sum(m for x,y,m in packet)==1
        center=sum(m*(x+y)/2 for x,y,m in packet)
        variance=sum(m*(x*x+x*y+y*y)/3 for x,y,m in packet)-center**2
        width=packet[-1][1]-packet[0][0]
        assert packet[0][0]<=center<=packet[-1][1]
        assert sum(m*((x+y)/2-center) for x,y,m in packet)==0
        assert 0<=variance<=width**2
        count+=width==0
    assert count>=1
    assert sum(m*(x+y)/2 for p in pieces for x,y,m in p)==sum(F(m)*(F(x)+F(y))/2 for x,y,m in parts)
    return len(pieces),count

n=zcount=0
for k in range(1,80):
    h=F(k,80)
    cnt,zeros=packetize([(10,10,2+h),(10,11,5-h),(11,11,3+h),(11,13,6-h)])
    assert cnt==16
    n+=cnt
    zcount+=zeros
print("PASS:",n,"unit packets including",zcount,"zero-width packets; centroid moments exact.")
