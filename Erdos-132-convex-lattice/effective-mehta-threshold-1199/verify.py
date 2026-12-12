"""Integer envelope audit for the explicit large-n threshold, not a Lean replay.
U(a,b,c) represents an upper bound a J^b q^c for J,q >= 1, q=1/c_density.
Sums take the larger exponents. K <= J. No floating point or huge tower.
"""
from dataclasses import dataclass

@dataclass(frozen=True)
class U:
    a: int
    b: int = 0
    c: int = 0

    def __add__(self, y):
        if isinstance(y, int): y = U(y)
        return U(self.a+y.a, max(self.b,y.b), max(self.c,y.c))
    __radd__ = __add__

    def __mul__(self, y):
        if isinstance(y, int): y = U(y)
        return U(self.a*y.a, self.b+y.b, self.c+y.c)
    __rmul__ = __mul__

    def __pow__(self, n):
        return U(self.a**n, self.b*n, self.c*n)

    def check(self, *terms):
        for t in terms:
            if isinstance(t, int): t = U(t)
            if not (t.a <= self.a and t.b <= self.b and t.c <= self.c):
                raise ArithmeticError((self,t))
        return self

J = U(1,1)
q = U(1,0,1)
K = J
m = (3*q).check(2*q+1)
einv = (16*q**2).check(4*(m+1)*q)
dinv = (128*q**3).check(8*(m+1)**2*q)
hinv = (2**24*q**7).check(16*2*16*dinv*einv**2)
def H(x):
    return 2**80*J*x**21
H(q).check(4*K+4, 2, 81*hinv**3+1, 10*hinv+1, 10*dinv+1,
           4*K+2*m+6, (4*K+2*m+3)*q+1)
print('circle: H <= 2^80 J q^21')

B = 10*J**2
T = (493*J**2*q).check(12*(4*B+1)*q+1)
z = (2**16*J**2*q**2).check(72*T*q)  # upper bound for reciprocal
g = (2**232*J**28*q**28).check(256*z**14, 2*z**5+12*z**4+64*z**8+2*z)
def A(x):
    return 2**5000*J**600*x**610
(2**4952*J**589*q**609).check(H(g*q))
A(q).check(H(g*q),2*K+1,8*q+2,3*q*g+2)
print('anchors: A <= 2^5000 J^600 q^610')

B.check(2*(K+1)**2+2,3,1)
L = (30*J**2).check(6*((K+1)**2+1))
eps = (1080*J**3).check(4*L*(1+8*J))  # reciprocal
qs = (2**15*J**4).check(24*J*eps)
P = (2**15*J**15).check(630*43*J**15)
E = (2**9*J**3).check(64*J**2*(4*J+1))
Dp = (2**37*J**21).check(2*P*E*eps+2)
qd = (2**68*J**40).check(24*P*Dp*J*eps)
# pi/36 < (22/7)/36 < 1/11
if not 22*11 < 7*36: raise ArithmeticError('frame')
M0 = 81*36
C0 = 16*M0**2+1
N = (2**12*J).check(M0*J)
qa = 2*(4*N*J**2+1)
qb = 4*(J+1)
ep = (2**31*J**4).check(2*(32*N**2*J**2+1))
qf = (2**37*J**19).check(ep*(42*J**15+1))
Q = (2**68*J**40).check(qs,qd,qa,qb,qf)
(2**46480*J**25000).check(A(Q))
(2**47000*J**25000).check(A(Q),H(Q),2*J**2+3,2*(K+1)**2+3,
                         8*J*eps+1,8*J*P*Dp*eps+1,5,2,1,256*N**2*J**2+1)
print('band threshold <= 2^47000 J^25000')

checks = [
    4*36 < 200,  # 36/200 + 1/4 < 1/2
    30*(2*C0+3) < 2**34,
    34*3 == 102, 5+102+9 <= 5*24,
    47000+25000*24 < 6**9,
    200*30+1+9 == 6010,
    1+200*30+10 <= 6011,
]
if not all(checks): raise ArithmeticError(checks)
print('M0 =', M0, 'C0 =', C0)
print('K = 1: n >= 2^(6^6010); all K: log_6 log_2 F(K) <= 6011 K^2')

