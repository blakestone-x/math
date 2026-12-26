"""Pure rational certificates for the three transition bases in the fair law."""
from fractions import Fraction as F
from math import prod

# Positive interval arithmetic, outward rounded after each transcendental series.
Q = 10**32
def enclose(x, y):
    assert 0 <= x <= y
    return F(int(x*Q), Q), F(-((-y*Q)//1), Q)

def log2_range(x):
    # x in [1,2], atanh series with a geometric majorant
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    assert isinstance(z, F)
    s = sum(2*z**(2*k+1)/(2*k+1) for k in range(40))
    return enclose(s, s + 2*z**81/(81*(1-z*z)))

l, h = log2_range(F(2))

def log_range(x):
    k = 0
    while x >= 2:
        x /= 2
        k += 1
    a, b = log2_range(x)
    return a+k*l, b+k*h

def exp_range(x):
    assert 0 <= x <= 3 and isinstance(x, F)
    s = term = F(1)
    for k in range(1,61):
        term *= x/k
        s += term
    return enclose(s,s + term*x/61/(1-x/62))

def cap_function(t):
    # ln(3+2^t) - t * ln2 * 2^t/(3+2^t) - 2t*ln2/(1+t)
    a, b = exp_range(t*l)[0], exp_range(t*h)[1]
    return (log_range(3+a)[0]-t*h*b/(3+b)-2*t*h/(1+t),
            log_range(3+b)[1]-t*l*a/(3+a)-2*t*l/(1+t))

def as_decimal(i, digits):
    return f"{i//10**digits}.{i%10**digits:0{digits}d}"

def print_box(label, a, b, digits):
    i, j = int(a*10**digits), int(b*10**digits)+1
    assert i+1 == j and i < a*10**digits and b*10**digits < j
    print(as_decimal(i,digits),"<",label,"<",as_decimal(j,digits))

t0, t1 = F('2.59309447754808'), F('2.59309447754809')
assert cap_function(t0)[0] > 0 > cap_function(t1)[1]
print("cap equation signs certified at", t0, "(+) and", t1, "(-)")
u, v = exp_range(t0*l)[0], exp_range(t1*h)[1]
a, b = log_range(3+u)[0]/t1, log_range(3+v)[1]/t0
print_box("B_list", 8/exp_range(b)[1],8/exp_range(a)[0],12)
for label, power in [('B_hist',F(13,5)), ('B_star',F(11,4))]:
    print_box(label,exp_range(l*power)[0],exp_range(h*power)[1],14)

for den, weights, sign in [(64,[28]+[9]*3+[3]*3,-1),(27,[9]+[4]*3+[2]*3,1)]:
    assert sum(weights)==den
    assert sign*(den**den-6**den*prod(i**i for i in weights))>0
    print("p =", "1/4" if den==64 else "1/3", "B_star", "<" if sign<0 else ">", "6 (integer comparison)")
