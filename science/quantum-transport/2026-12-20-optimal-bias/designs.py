"""Enclose designs from approximate endpoints, using integer intervals."""
from frontier import I, S, iv, log

if not __debug__:
    raise RuntimeError('Use Python with assertions enabled')

# r, W, approximate hot offsets at the two ends.
data = """
.5 1.15 1.1790527911542572 5.239500065786091
.5 1.17 1.3274598014401584 3.5673445151282803
.5 1.19 1.5446421320356059 2.7882245394878913
.5 1.20 1.7389180577777523 2.4040969573704440
.8 1.15 1.1935649508248927 5.8756670924403650
.8 1.17 1.4027790182347157 3.9973567358159640
.8 1.19 1.7291717595524572 3.0348061914029520
.8 1.20 2.1812477067578477 2.3642336800853885
"""


def decay(x):
    # Bound exp(x) by positive Taylor terms plus < 1/S in the tail.
    assert 0 <= x.l <= x.h <= 12*S
    a = iv(1)
    for n in range(100,0,-1):
        a = 1+(x/n)*a
    return 1/(a+I(0,1))


def midpoint(x):
    return iv((x.l+x.h)//2)/S


def show(x):
    scale = 10**10
    lower,upper = x.l*scale//S,-(-x.h*scale//S)
    assert 0 < lower <= upper <= lower+4
    def fmt(u):
        return f'{u//scale}.{u%scale:010d}'
    return '['+fmt(lower)+','+fmt(upper)+']'


def certify(r,w,a,b):
    v = (1-r)*w
    def edge(x):
        y = (x-v)/r
        p,q = decay(x),decay(y)
        f,h = p/(1+p),q/(1+q)
        g,k = f*(1-f),h*(1-h)
        phi = f-h
        return (phi,log(1+p)-r*log(1+q)-v*f,-g+k/r,-phi+v*g,f)
    p,q = edge(a),edge(b)
    u,z = p[0]-q[0],p[1]-q[1]
    d = midpoint(p[3]*q[2]-p[2]*q[3])
    assert d.l==d.h and d.l
    def scale(x):
        return x/d if d.l>0 else (-x)/(-d)
    # Krawczyk preconditioner. Round entries to exact grid values.
    M = [[midpoint(scale(s)) for s in row] for row in
         [[-q[3],q[2]],[-p[3],p[2]]]]
    assert (M[0][0]*M[1][1]-M[0][1]*M[1][0]).l>0 or (
             M[0][0]*M[1][1]-M[0][1]*M[1][0]).h<0
    rad = 10**9  # 10^-11
    h = I(-rad,rad)
    x,y = a+h,b+h
    assert w.h<x.l and x.h<y.l
    P,Q = edge(x),edge(y)
    for i,(s,t) in enumerate(M):
        e1 = (1-i)-s*P[2]-t*P[3]
        e2 = i+s*Q[2]+t*Q[3]
        k = -s*u-t*z + e1*h+e2*h
        assert -rad<k.l<=k.h<rad
    # Evaluate P/(TH-TC)^2 via stationarity, with h_Planck=k_B=1.
    return show(x),show(y),show(w*w*(P[4]-Q[4]))


if __name__=='__main__':
    from math import factorial
    assert 2*S*12**101<factorial(101)
    base = iv("1.15")
    u = decay(base)
    assert log(1+u).h < (base*u/(1+u)).l
    print("r  W     lower hot offset          upper hot offset          power / Delta^2")
    for line in data.strip().splitlines():
        row = line.split()
        print(*row[:2], *certify(*map(iv,row)))
