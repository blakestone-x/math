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

# Above: batch 1199, including the shared anchors A(x) and few layers.
# Below: shared supports. eps denotes 1/epsilon.
from fractions import Fraction as F
from math import comb

L = (18*J).check(6*(K+2))
eps = (2**11*J**2).check(64*L*J)
qm = (432*J**2).check(24*L*J)
B.check(2*(K+1)**2+2,3)
size = (64*J**15).check(42*J**15+2*J**12+2*J**9)
P = (2**18*J**17).check(8+size*4*J**2*630)
E = (2**9*J**3).check(64*J**2*(4*J+1))
Dp = (2**40*J**22).check(2*P*E*eps+2)
Q = (2**74*J**42).check(qm,24*P*Dp*J*eps)
(2**50140*J**26220).check(A(Q))
(2**51000*J**27000).check(A(Q),8*J*P*Dp*eps,8*J*L,
                         2**47000*J**25000,2*J**2+3)
print('mixed band: n >= 2^51000 J^27000 suffices')

# Additional power-law estimates; inherited band checks above suffice for §1.
size = (64*J**15).check(42*J**15+4*J**9+2*J**12)
P = (2**18*J**17).check(64+630*size*(4*J**2+2*J))
eta_inv = (2**17*J**3).check(2**12*L*J**2)
T = (2**9*J**3).check(1+2*2*8*J*2*J*(4*J+1))
rho_inv = (2**167*J**89).check((P*eta_inv)**4*T**3)
c_inv = (2**171*J**90).check(12*J*rho_inv)
(2**109310*J**55500).check(A(c_inv))
(2**110000*J**56000).check(A(c_inv),4*J*rho_inv,2**51000*J**27000)
B.check(5)
checks = [
    2*F(22,7)/64 < F(1,10), 2*F(22,7)/630 < F(1,100),
    F(9,10)**2 < 1-F(1,100),
    F(9,10)-F(1,200)>F(1,100),
    (F(9,10)-F(1,100))/F(22,7)>F(1,4),
    18*(54*C0+4)<2**37, 37*3==111,
    110000+111*56000==6326000, 3*56000==168000,
    54*C0+4>1000, 1000**3-1>12*64*(36+36**2),
    comb(9,2)==36, F(8*9,2**12)<F(1,8),
    F(1,8)+F(1,12)+F(1,6)==F(3,8)<F(3,2)
]
if not all(checks):
    raise ArithmeticError(checks)
print('power band: n >= 2^110000 J^56000 suffices')
print('deep nonexceptional lengths per site <=', 8*(36+36**2))
print('mean upper < 3/8; lower > 3/2 (units alpha*n)')
print('n >= 2^6326000 K^168000 suffices')
