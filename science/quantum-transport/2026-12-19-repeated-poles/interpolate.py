"""Exact polynomial and independent quadrature for a small repeated-pole step."""
import sympy as s
from mpmath import mp

mp.dps=55
W=12
widths=[s.Rational(17,12),s.Rational(27,10),s.Integer(5),s.Integer(9)]
R=widths[0]
# Use M=2, a=R/4. A nearest width in log gives a factor <= (1/3)^2 on [R,W].
assert all(s.sqrt(W**2+b*b).is_Rational for b in widths)
assert all(v<=2*u for u,v in zip(widths,widths[1:]+[W]))
y,z,t=s.symbols('y z t')
D=s.expand((y+R**2/2)**2*s.prod((y+w*w)**2 for w in widths))
N=s.expand((y-R**2)**2*s.prod((y-w*w)**2 for w in widths))
K,rem=s.div(D*N.subs(y,-z)-N*D.subs(y,-z), y+z, y)
assert rem==0 and s.degree(K,y)==s.degree(D,y)-1
print("Divided polynomial degrees",s.degree(K,y),s.degree(K,z))

# Average z^i/N(-z), z=W^2 sin^2(theta). Differentiate the inverse moment.
def moment(i):
    F=z**i/N.subs(y,-z)
    check=ans=0
    for w in widths:
        m=4 if w==R else 2
        G=s.cancel(F*(z+w*w)**m)
        base=1/s.sqrt(t*(W**2+t))
        for j in range(1,m+1):
            a=G.diff(z,m-j).subs(z,-w*w)/s.factorial(m-j)
            check+=a/(z+w*w)**j
            ans+=a*base.diff(t,j-1).subs(t,w*w)*(-1)**(j-1)/s.factorial(j-1)
    assert s.cancel(check-F)==0 and ans.is_Rational
    return ans

coef=[moment(i) for i in range(s.degree(K,z)+1)]
P=s.Poly(sum(a*s.expand(K).coeff(z,i) for i,a in enumerate(coef)),y)
assert P.degree()==9 and P.domain==s.QQ
print("Exact partial fractions",len(coef),"rational moments")

def poly(x):
    return x*W*P.eval(x*x)/D.subs(y,x*x)

def direct(x):
    val=mp.mpf(x)
    A=mp.mpf(N.subs(y,x*x)/D.subs(y,x*x))
    def integrand(th):
        u=(W*mp.sin(th))**2
        factor=((u-mp.mpf(R)**2/2)/(u+mp.mpf(R)**2))**2
        for w in widths:
            w=mp.mpf(w)
            factor*=((u-w*w)/(u+w*w))**2
        return (1-A*factor)/(val*val+u)
    return 2*val*W/mp.pi*mp.quad(integrand,[0,mp.pi/8,mp.pi/2])

for x in widths+[s.Rational(1,64),s.Rational(3,4),s.Integer(6),s.Integer(30)]:
    assert abs(mp.mpf(poly(x))-direct(x)) < mp.mpf('1e-47')
print("8 quadrature comparisons below 1e-47")
# Verify compensation bound globally using polynomial real roots.
n=10
U=y*W**2*P.as_expr()**2 * sum(s.binomial(2*j,j)/4**j*y**j*(y+W**2)**(n-j) for j in range(n+1))**2
V=D**2*(y+W**2)**(2*n)
assert V.subs(y,0)>U.subs(y,0)==0
assert not s.polys.polytools.intervals(s.Poly(V-U,y),inf=0)
print("Squared compensated step below 1 for all finite real x, using exact root count")
