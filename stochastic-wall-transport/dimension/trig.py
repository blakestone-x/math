"""Independent rational brackets for the clamped eigenvalues, t = 1,...,69.
Float bisection only proposes points. Integer signs prove each bracket.
"""
import math
from fractions import Fraction as Q
if not __debug__:
    raise RuntimeError("Enable assertions")

R = 32
scale = 10**10
den = 4*scale
unit = den**(R+1)*math.factorial(2*R+1)
even = [unit//(den**j*math.factorial(2*j)) for j in range(R+1)]
odd = [2*unit//(den**(j+1)*math.factorial(2*j+1)) for j in range(R+1)]

def terms(x, sign):
    # cos(sqrt(x)/2), sqrt(x) sin(sqrt(x)/2), or their hyperbolic versions
    # where x is given in units 1/scale. Outputs are multiples of 1/unit.
    assert 0 < x < 176*scale
    c = s = 0
    for j in range(R-1,-1,-1):
        c = c*(x*sign)+even[j]
        s = s*(x*sign)+odd[j]
    # Each term after the first omitted shrinks by at least a factor of two.
    dc = 2*even[R]*x**R
    ds = 2*odd[R]*x**(R+1)
    return (c-dc,c+dc),(s*x-ds,s*x+ds)

def bracket(x,t):
    c,s = terms(x,-1)
    h,v = terms(x+2*t*scale,1)
    vals = [a*b for a in c for b in v]
    more = [a*b for a in s for b in h]
    return min(vals)+min(more), max(vals)+max(more)

def eig(t):
    a,b = 10.,36.
    for _ in range(45):
        x = (a+b)/2
        u,v = math.sqrt(x),math.sqrt(x+2*t)
        if u*math.tan(u/2)+v*math.tanh(v/2)<0:
            a = x
        else:
            b = x
    left,right = int(a*scale)-2,int(b*scale)+2
    assert 10*scale < left < right < 36*scale
    assert bracket(left,t)[0]>0 and bracket(right,t)[1]<0
    return tuple((Q(x,scale)+t)**2/t for x in (left,right))

L = {t:eig(t) for t in range(1,70)}
for dims,win,B,k,excluded in [
    ("2,3",25,Q(1,6),Q(5),{21,22,23,24}),
    ("4",22,Q(1,8),Q('4.69'),{23}),
    ("5+",23,Q(1,20),Q('4.79'),set())]:
    assert k*k<=win
    nextval,idx = min((p[0],t) for t,p in L.items() if t!=win and t not in excluded)
    a,b = L[win]
    assert b*(1+B*B/(8*k))**2 < nextval < 70
    print(dims, "winner",win, "lambda in units of 1e-8", int(10**8*a),math.ceil(10**8*b),
          "competitors at least",int(10**8*nextval), "B <=",B)
