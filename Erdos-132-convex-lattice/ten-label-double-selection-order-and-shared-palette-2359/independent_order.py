"""Independent outward dyadic derivative check; Python 3, no dependencies."""
from math import isqrt
from itertools import product

S = 1 << 72


class I:
    def __init__(self, a, b):
        assert a <= b
        self.a, self.b = a, b

    def __neg__(self):
        return I(-self.b, -self.a)

    def __add__(self, other):
        o = box(other)
        return I(self.a + o.a, self.b + o.b)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        o = box(other)
        v = [a*b for a in (self.a, self.b) for b in (o.a, o.b)]
        return I(min(v)//S, -((-max(v))//S))

    __rmul__ = __mul__

    def __truediv__(self, other):
        o = box(other)
        assert o.a > 0
        values = [(a*S, b) for a in (self.a, self.b) for b in (o.a, o.b)]
        return I(min(a//b for a,b in values), max(-((-a)//b) for a,b in values))

    def sq(self):
        a, b = self.a, self.b
        bottom = 0 if a <= 0 <= b else min(a*a, b*b)//S
        return I(bottom, -((-max(a*a, b*b))//S))

    def sqrt(self):
        assert self.a > 0
        return I(isqrt(self.a*S), 1+isqrt(self.b*S-1))


def box(a):
    return a if isinstance(a, I) else I(a*S, a*S)


def eval_pair(x,y,z,dx,dy,dz):
    # Differentiate by hand, using M^2 on the first H-coordinate.
    i, j = (x-z*y)/2, (y-z*x)/2
    di, dj = (dx-dz*y-z*dy)/2, (dy-dz*x-z*dx)/2
    f, g, h = (1-x.sq()/4).sqrt(), (1-i.sq()).sqrt(), (1-j.sq()).sqrt()
    df, dg, dh = -x*dx/(4*f), -i*di/g, -j*dj/h
    r = (x/2+i)/(f+g)
    dr = (dx/2+di-r*(df+dg))/(f+g)
    M2, dM2 = (1+r.sq())/4, r*dr/2
    M = M2.sqrt()
    dM = dM2/(2*M)
    u = j-y*z.sq()*M2/2
    du = dj-(dy*z.sq()*M2+2*y*z*dz*M2+y*z.sq()*dM2)/2
    v = h-z*(f+x*r/2)/2
    dv = dh-(dz*(f+x*r/2)+z*(df+(dx*r+x*dr)/2))/2
    H = (u.sq()+v.sq()).sqrt()
    dH = (u*du+v*dv)/H
    return M,dM,H,dH


def grid():
    # A uniform grid, independently of the submitted adaptive partition.
    lo = [S, S, S]
    count = [0, 0]
    n = 16
    axis = [I(i*S//n,(i+1)*S//n) for i in range(n)]
    zero, one = box(0), box(1)
    for x,y,z in product(axis, repeat=3):
        M,dM,H,dH = eval_pair(x,y,z,zero,zero,one)
        lo[0] = min(lo[0], (M+z*dM-dH).a)
        count[0] += 1
        if x.a <= y.b:
            M,dM,H,dH = eval_pair(x,y,z,zero,one,zero)
            T,dT,K,dK = eval_pair(y,x,z,one,zero,zero)
            lo[1] = min(lo[1], (M+y*dM-x*dT).a)
            lo[2] = min(lo[2], (H+y*dH-x*dK).a)
            count[1] += 1
    assert min(lo) > 0
    print("order boxes (z, y):", *count)
    print("certified lower margins per 10^6 (negative z, positive yM, positive yH):",
          *(v*10**6//S for v in lo))


if __name__ == "__main__":
    grid()
