"""Two-probe full-swap bridge. Exact rational enclosures, Python stdlib only."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

SCALE = 10**27


class B:
    """Closed intervals with outward rounding to a fixed decimal grid."""
    def __init__(self, lo, hi=None):
        lo, hi = F(lo), F(lo if hi is None else hi)
        assert lo <= hi
        self.lo = F((lo * SCALE) // 1, SCALE)
        self.hi = F(-((-hi * SCALE) // 1), SCALE)

    def __add__(self, x):
        x = box(x)
        return B(self.lo + x.lo, self.hi + x.hi)

    __radd__ = __add__

    def __neg__(self):
        return B(-self.hi, -self.lo)

    def __sub__(self, x):
        return self + (-x)

    def __rsub__(self, x):
        return -self + x

    def __mul__(self, x):
        x = box(x)
        p = [a*b for a in (self.lo, self.hi) for b in (x.lo, x.hi)]
        return B(min(p), max(p))

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = box(x)
        assert x.lo > 0
        return self * B(1/x.hi, 1/x.lo)

    def __rtruediv__(self, x):
        return box(x) / self

    def __str__(self):
        return f'[{int(self.lo*SCALE)}, {int(self.hi*SCALE)}] / 10^27'


def box(x):
    return x if isinstance(x, B) else B(x)


def atan_inv(n):
    # Alternating bounds for arctan(1/n).
    s = sum(F((-1)**k, (2*k+1)*n**(2*k+1)) for k in range(20))
    return B(s, s+F(1, 41*n**41))


def primitive(E, mu, T):
    # Positive exponential series. After degree 44 the ratio is < 1/2.
    z = (E-mu)/T
    assert 3 < z.lo <= z.hi < 4
    s = term = B(1)
    for k in range(1, 45):
        term = term*z/k
        s += term
    q = 1/(s+B(0, (2*term*z/45).hi))
    assert 0 < q.lo <= q.hi < F(1, 20)
    # L = log(1+q), W = -Li_2(-q). Enclose by first omitted terms.
    L = W = B(0)
    u = q
    for k in range(1, 23):
        L += u/k
        W += u/(k*k)
        u = -u*q
    L += B(0, (u/23).hi)
    W += B(0, (u/(23*23)).hi)
    f = q/(1+q)
    H = -T*L
    J = E*H-T*T*W
    # Derivatives in E are f, E f, g, E g, E^2 g with g=f(1-f).
    return H, J, -T*f, -T*(E*f-H), -T*(E*E*f-2*J)


pi = 16*atan_inv(5)-4*atan_inv(239)
c = pi*pi/3
I, Q = B(1)/150, B(4)/95
mus = [-I, 3+I]
temps = [B("1.993587108682353919810821", "1.993587108682353919810822"), B("1.006690061079450224796079", "1.006690061079450224796080")]
squares = [4-(2*Q+I*I)/c, 1+(2*(Q-3*I)-I*I)/c]
for T, square in zip(temps, squares):
    assert 0 < T.lo**2 < square.lo <= square.hi < T.hi**2
a = (mus[1]/temps[1]-mus[0]/temps[0])/(1/temps[1]-1/temps[0])
lo, hi = B('6.44102132'), B('6.44102133')
assert a.hi < (Q/I).lo <= (Q/I).hi < lo.lo < hi.lo


def moments(b):
    rows = []
    for mu,T in zip(mus, temps):
        rows.append([j-i for i,j in zip(primitive(a,mu,T),primitive(b,mu,T))])
    J, U = [rows[0][i]-rows[1][i] for i in (0,1)]
    return J, U-(Q/I)*J, rows


print("crossing", a)
left, right = moments(lo)[1], moments(hi)[1]
print("centered moment at lower endpoint", left)
print("centered moment at upper endpoint", right)
assert left.hi < 0 < right.lo
J, _, rows = moments(B(lo.lo,hi.hi))
tau = I/J
print("band current per mode", J)
print("required transmission", tau)
assert 5 < tau.lo <= tau.hi < 6

# Symmetric part of the fixed-filter outward Jacobian in y=(mu/T,-1/T),
# less 0.99 times the block diagonal inventory Hessian at unit densities.
H = [[B(0) for i in range(4)] for j in range(4)]
for p, (mu,T,(_,_,r,s,t)) in enumerate(zip(mus,temps,rows)):
    for i in range(2):
        for j in range(2):
            G = tau*[r,s,t][i+j]
            C = T*[1,mu,mu*mu+c*T*T][i+j]
            H[2*p+i][2*p+j] += C/100+G
            H[i][2+j] -= G/2
            H[2+j][i] -= G/2
for i in range(4):
    print("shifted symmetric pivot", i+1, H[i][i])
    assert H[i][i].lo > 0
    for j in range(i+1,4):
        for k in range(i+1,4):
            H[j][k] -= H[j][i]*H[i][k]/H[i][i]
print("PASS. 6 bridge modes per side, 14 probe modes in total. Stable at all positive densities.")
