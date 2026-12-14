"""Exact scalar guards for the large-displacement two-component reduction."""
from fractions import Fraction as Q
from math import isqrt

PI_HI = Q(22, 7)
PI_LO = Q(314, 100)
D0 = Q('1.0899')
D1 = Q('1.0975')
D2 = Q('1.1422')
CUT = Q('1.114')

assert __debug__, "Run with assertions enabled."

def rt(v):
    """Lower square root, denominator 10^10."""
    assert v >= 0
    return Q(isqrt(v.numerator * 10**20 // v.denominator), 10**10)

def ac(c):
    """Lower bound for acos(c) via the alternating series for atan."""
    u = rt(1 / c**2 - 1)
    assert 0 <= u <= 1 and 0 < c <= 1
    z = sum((-1)**j * u**(2*j + 1) / (2*j + 1) for j in range(16))
    return Q(z * 10**8 // 1, 10**8)

def psi(D): return ac(1/D)
def tau(D): return ac((1+1/D)/2)
def chi(D): return ac((3-D**2)/(2*D))
def zmin(D):
    v = (D**2-Q('1.01')) * 5
    assert 0 < v < 1
    return rt(1-v**2)/D

assert D0**2 - Q('1.01') < rt(D0 - D0**2/4)/5
assert 4*psi(D1)+2*(1+rt(Q(2)))*tau(D1) > PI_HI
assert 4*psi(Q('1.12'))+4*tau(Q('1.12')) > PI_HI
assert 3*Q('1.16')**2 > 4

# Simultaneous guards for a selected seven-window or two blocks of
# at least five and four vertices. Include both endpoints of every bin.
n = 0
for k in range(108990,109750):
    L,U = Q(k,100000), Q(k+1,100000)
    t,b = tau(L),psi(L)
    z = zmin(U)
    a = 2*z
    assert a > t
    assert 4*b+a+4*t > PI_HI
    assert 4*b+a+t*t/a+2*rt(Q(2))*t > PI_HI
    K = (1-1/L**2)/4
    c = (1+1/L)/2
    C = (2/L**2-1)*c - 2*rt((L**2-1)*(1-c*c))/L**2
    assert z*z >= K and z+K/z > C
    n += 1
assert (Q(108990,100000),Q(109750,100000)) == (D0,D1)
print('large-shift shape guards:',n,'closed parameter bins')

assert 2*chi(D0)+2*psi(D0)+4*tau(D0)>PI_HI
assert 4*chi(D0)+2*rt(Q(2))*tau(D0)>PI_HI
assert 2*chi(CUT)+2*psi(CUT)+2*rt(Q(2))*tau(CUT)>PI_HI
D3=Q('1.0945')
extra=Q(3,10)/CUT
assert 2*chi(D3)+2*psi(D3)+2*rt(Q(2))*tau(D3)+extra > PI_HI
assert 2*zmin(D3)>Q('.625') and tau(D0)>Q('.288')
R=PI_HI-2*chi(D0)-2*psi(D0)
assert R<Q('1.147')
assert Q('.625')+2*Q('.288')>R
assert Q('.625')+2*Q('.288')**2/Q('.625')+extra>R
print('cut guards: one occupied jump, 5 plus star, no center omission, u+s <= 2')

def sins(l): return l-l**3/6
def sinup(l): return l-l**3/6+l**5/120

assert 15*(D0-1)/49 + 8*rt(Q(3))/7 > 2
assert sins(Q('.48'))>1/(2*D0) and sinup(Q('.45'))<Q(7,16)
assert (D0-1)/D0>Q('.08')
assert Q('1.12') + 5*Q('.12') < rt(Q(3))
assert Q('1.16')**2-1 < Q('.181')**2+Q('.181')*rt(Q(3))
assert 2-Q('1.16')**2 > Q('.8')**2

for n in (23,24):
    for t,v in ((5,2),(5,3),(6,2),(6,3),(4,4)):
        beta=1+int(v>2)
        s=int(v==3)
        A=t+v
        k=A-4
        imax=k+1-beta
        assert imax<=3 or (imax==4 and t==6)
        assert k+3-beta+s<=7
        assert (n-1-A-beta)//2+s<=7
        assert 2*n-3+7-k<2*(n+1)
        assert n-A-7>=3
print('short-count guards: a unique label through w, including active-pin pairs')

assert 4*psi(D2)+2*rt(Q(2))*tau(D2)+(D2-1)/D2>PI_HI
M=Q('.143')
assert M**2+2*M*rt(1-M**2/4)>D2**2-1
G=Q('1.23')
assert 2*sins(G/2)>1+M
assert 16*M + PI_HI*D2 < 2*PI_LO*(1-G**2/24)
print('star-only guards: D < 1.1422, m < .143, no supported cycle')
