from fractions import Fraction as Q

def pt(x):
    return (Q(x), Q(x))

def add(a, b):
    return a[0]+b[0], a[1]+b[1]

def sub(a, b):
    return a[0]-b[1], a[1]-b[0]

def mul(a, b):
    vals = [x*y for x in a for y in b]
    return min(vals), max(vals)

def div(a, b):
    assert b[0] > 0
    return mul(a, (1/b[1], 1/b[0]))

def log_interval(R, K):
    y = (R-1)/(R+1)
    assert 0 < y < 1
    y2 = y*y
    p = y
    lower = Q(0)
    for j in range(K):
        lower += 2*p/(2*j+1)
        p *= y2
    upper = lower + 2*p/((2*K+1)*(1-y2))
    return lower, upper

m = 2**27
q = Q(2**32)
r = Q(1025,1024)
a = log_interval(Q(2), 16)
delta = log_interval(r, 4)
x = mul(pt(32), a)

def L(a, x, e_a, e_x):
    b1 = div(a, pt(e_a-1))
    b2 = div(x, pt(e_x-1))
    d1 = add(a, b1)
    d2 = add(x, b2)
    S = add(b1, mul(pt(m), b2))
    U = div(add(mul(b1,d1),mul(pt(m),mul(b2,d2))),S)
    return sub(S,U)

old = L(a,x,Q(2),q)
new = L(add(a,delta),add(x,delta),2*r,q*r)
D = sub(new,old)
assert D[0] > Q(1,10000)
assert D[1] < Q(1,4000)
print("Exact finite counterexample PASS")
