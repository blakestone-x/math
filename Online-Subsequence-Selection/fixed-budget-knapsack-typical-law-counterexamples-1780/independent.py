"""Independent rational certificate: peak matching via a Gamma recurrence
and alternating initial-value ODE series, no special-function library.
Run with python3 -IB independent.py. Candidate decimals only seed tests."""

from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("enable assertions")

# For f(x)=Gamma(x)^2/Gamma(x+1/2)^2 the recurrence is
# f(x)=D(x) f(x+1), D(x)=(1+1/(2x))^2. Moreover x f(x)->1 by
# Jensen for sqrt(X) at Gamma(x) and Gamma(x+1/2):
# 1/x <= f(x) <= (x+1/2)/x^2.
# Seek P_-/x^M and P_+/x^M bracketing f on x>=32. Compute sixteen
# formal coefficients and append ±100/x^17, then prove the signs
# of the recurrence defects as shifted polynomials. The signs propagate
# from infinity because the ratio to f tends to one.

def gamma_comparison(sign):
    a = [F(0),F(1)]
    for n in range(2,17):
        v = F(0)
        for k in range(1,n):
            q = n+1-k
            def coeff(j):
                return (-1)**j*comb(k+j-1,j)
            v += a[k]*(coeff(q)+coeff(q-1)+F(coeff(q-2),4))
        a.append(v/(n-1))
    a.append(F(100*sign))
    M = len(a)-1
    p = list(reversed(a))
    # 4(x+1)^M*P(x) - (2x+1)^2*x^(M-2)*P(x+1)
    raw = [F(0)]*(2*M+1)
    for j,c in enumerate(p):
        for i in range(M+1):
            raw[i+j] += c*4*comb(M,i)
        for i in range(j+1):
            for d,w in enumerate((1,4,4)):
                raw[i+d+M-2] -= w*c*comb(j,i)
    shifted = [sum(raw[j]*comb(j,i)*32**(j-i)
                   for j in range(i,2*M+1)) for i in range(2*M+1)]
    assert all(sign*c >= 0 for c in shifted) and sign*shifted[0] > 0
    return tuple(a)

low, high = gamma_comparison(-1), gamma_comparison(1)

def initial_squared(v):
    e = v-1
    x = (1-e)/2
    assert x>0 and e!=0
    ratio = e**2/2
    for _ in range(40):
        ratio *= (1+1/(2*x))**2
        x += 1
    return tuple(ratio*sum(c/x**j for j,c in enumerate(poly))
                 for poly in (low,high))

def derivative_bounds(v,t,k):
    # y''+t y'+v y=0, basis series starting with t^k (k=0,1).
    # Derivative series alternating, shrinking by
    # (m+v)t^2/(m(m+1)) < 1 from every nonzero term.
    assert 0 < v < 2 and 0 < abs(t) < F(1,2)
    c = F(1)
    total = F(0)
    for m in range(k,55,2):
        last = total
        if m:
            total += m*c*t**(m-1)
        c *= -(m+v)/((m+1)*(m+2))
    return sorted((last,total))

def test(v,t,sign):
    assert t*(v-1) > 0
    a,b = derivative_bounds(v,t,0)
    c,d = derivative_bounds(v,t,1)
    assert c>0 and t*a<0 and t*b<0
    x,y = sorted((abs(a),abs(b)))
    lo,hi = initial_squared(v)
    assert 0 < lo < hi
    # The two derivative components have opposite signs, and the sign
    # of the second is sign(t). Compare their magnitudes by squaring.
    if sign*t>0:
        assert lo > (y/c)**2
    else:
        assert hi < (x/d)**2

data = [(1, "1.381931626717590907195192", ".432203685196939743297477"),
        (2, "1.215076267848925695862438", ".253651791590944739205782"),
        (8, "1.059949996181130420048936", ".073798853650616165845064"),
        (32,"1.015458370628790296319307", ".019283086233344728601245"),
        (128,"1.003895714537274879962608", ".004876730224829017103345")]
eps = F(1,10**21)
for j,center,w in data:
    r = 1+F(1,j)
    t = F(w)
    for sign in (-1,1):
        v = F(center)+sign*eps
        assert 1<v<r
        test(v,t,sign)
        test(v/r,-t,sign)
        # At the lower endpoint both peaks are to the left of t,-t;
        # at the upper endpoint both are to the right.
    print(r,center,"abs error < 1e-21")
    if j == 1:
        ratio = F(7,270)*(F(3,2)-F(center))
        assert F(".0030610318999143098134") < ratio-F(7,270)*eps
        assert ratio+F(7,270)*eps < F(".0030610318999143098135")
print("PASS")
