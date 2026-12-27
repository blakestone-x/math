"""Exact symbolic checks of six-piece rearrangements and the stated tolerances."""
import sympy as s

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

t = s.symbols("t")
a, b, c, d, e, r = s.symbols("a b c d e r", positive=True)

def zero(f):
    assert s.cancel(f) == 0, s.factor(f)

def transfer(word):
    m = s.eye(2)
    for p in word:
        m = s.Matrix([[1, t/p], [p*t, 1]]) * m
    return m

def pair(r,d):
    e = d+r+1
    a = d*e/r
    return (a,1,r,d,e,a*r), (a,e,d,1,r,a*r)

P,Q = pair(r,d)
m,n = transfer(P),transfer(Q)
D = t**2*(r+1)*(t**2-1)*(2*d+r+1)*(d*(d+r+1)+r*t**2)/(d*r*(d+r+1))
E = t**3*(d+1)*(d+r)*(r**2-1)*(2*d+r+1)*(t**2-1)/r**2
for entry in m-n-s.Matrix([[D,0],[E,-D]]):
    zero(entry)
print("Two-parameter six-piece matrix identity passed.")

def steady(word):
    w = tuple(map(s.sympify, word))
    A = [sum(w[:i]) for i in range(len(w))]
    J = s.cancel((s.Rational(len(w),2)+sum(x/p for x,p in zip(A,w)))/sum(1/p for p in w))
    slopes = [s.cancel((J-x)/p) for x,p in zip(A,w)]
    zero(sum(slopes)-s.Rational(len(w),2))
    return J,slopes

P,Q = pair(r,s.Integer(1))
jp,bp = steady(P)
jq,bq = steady(Q)
zero(bp[2]-(r+3)/(3*r+1))
zero(bq[2]-(-r*r+3*r+2)/(3*r+1))
def third_peak(slopes):
    return s.cancel(sum(slopes[:2])-1+slopes[2]**2/2)
pn = 12*r**4+89*r**3+120*r**2+61*r+22
qn = r**5+8*r**4+69*r**3+130*r**2+80*r+16
zero(pn-qn-(r-1)*(r+1)*(r+3)*(7*r-r**2-2))
zero(third_peak(bp)*qn-third_peak(bq)*pn)
print("One-parameter peak expressions passed.")

for value, ratio in [(2,s.Rational(191,176)),(3,s.Rational(233,209))]:
    results = []
    for word in pair(s.Integer(value),s.Integer(1)):
        J,slopes = steady(word)
        temps = []
        start = s.Integer(0)
        for slope in slopes:
            z = min(1,max(0,slope))
            temps.append(start+slope*z-s.Rational(1,2)*z*z)
            start += slope-s.Rational(1,2)
        assert start == 0
        length = sum(word)
        result = (max(temps)/length**2,J/length)
        results.append(result)
        print("r =",value,"labels",word,"peak",result[0],"left share",result[1])
    assert results[0][0]/results[1][0] == ratio
    if value == 3:
        assert results == [(s.Rational('0.016776'),s.Rational('.268')),
                           (s.Rational('0.015048'),s.Rational('.412'))]

m,n = transfer((a,b,c,d)),transfer((a,c,b,d))
cross = (s.trace(m)-2*(1-t*t)**2)*n[0,1]-(s.trace(n)-2*(1-t*t)**2)*m[0,1]
found = t**5*(1-t*t)*(a-d)*(b-c)*(b+c)**2*(a*b*c+a*b*d+a*c*d+b*c*d)/(a*b*c*d)**2
zero(cross-found)
m,n = transfer((a,b,c,d,e)),transfer((a,d,c,b,e))
zero(s.expand(m[0,1]).coeff(t,5)-b*d/(a*c*e))
zero(m[0,1]-n[0,1]+t**3*(a-e)*(b+c)*(b-d)*(c+d)/(a*b*c*d*e))
print("Four- and five-piece obstructions passed.")

# exp(-x) >= 1-x, sinh(y) <= y/(1-y^2), sqrt(2)<1.415, R_0 <= 1+d_0.
q = s.Rational
assert q(233,209)*q(98,100) > q(1092,1000)
assert q(191,176)*q(98,100) > q(1063,1000)
y = q(3,800)
du = 2*q(1415,1000)*y/(1-y*y)
assert 2*du*(1+du)**3 < q(22,1000)
print("Finite-tolerance bounds passed.")
