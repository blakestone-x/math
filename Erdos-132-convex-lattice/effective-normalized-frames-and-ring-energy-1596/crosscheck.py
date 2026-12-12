"""Independent directed rational and monomial checks; no geometric claims.
Syntax (a,b): coefficient 2^a times K^(b/4), for integer K >= 1.
"""
from fractions import Fraction as R
from collections import namedtuple
from math import prod

# Unmatched count and circle overlap.
assert 4**4*2*12**3 < 32**4
assert R(127,128)**2 > R(15,8)*R(33,64)
assert R(3,4)-R(1,128)-R(1,512)>R(1,2)+R(1,128)
e,d=R(1,32),R(1,512)
assert max(512**3*81/(e**2*d**3),5120/(e**2*d),10/d) < 2**72 < 2**96
assert R(15,8)-max(R(7,4),R(5,3))>=R(1,8)
assert 2**17 <= 2**32
u=48*R(2**17,2**32)+32*R(1,2**12)
assert u < R(1,64) and 4*u < R(1,8)
print("one ordered target pair:",u,"; four:",4*u)
# Translation + diagonal + circle costs, L <= 4m/3, and anchor parameters.
assert 3+2+6<16
assert 16*R(1,2**9)==R(1,32)
assert 2*R(1,8)**2 == R(1,16)-R(1,32)
assert 12*(4*10+1)<=2**9
assert 168==96+6*12 and 12==9+3 and 168>=18+4*9 and 6>=4 and 18>=1+4*2

# Geometric input bookkeeping: graph and grid constants, class counts,
# conflict extraction, sum of contributions in the final average.
assert R(19,128)+R(800,55**2)<R(1,2)
assert 16*56<=900 and 6400*56<900**2 and 2**5<R(12,5)**4
assert 16*900*R(12,5)==34560 and R(17280*16,9)==30720 and 2*30720<2**16
assert 64+630*(8192+8)<2**25
assert 630*((8192+8)+(8192+4)+12*(4+2))<2**25
assert 1+640<=2**10
assert 80*8<2**12
N=81*36*3
C=16*81*36
assert 2*16*N==6*C
assert 65537*(6*C+1)<2**35
assert 2**104>4*64*(36+36**2)*65537
assert R(1)+R(1,4)+R(1,8)==R(11,8)<R(3,2)

# Independently compute ceilings for coefficients before multiplying powers.
class B(namedtuple("B","a b")):
    __slots__=()
    def __mul__(x,y): return B(x.a+y.a,x.b+y.b)
    def __pow__(x,n): return B(x.a*n,x.b*n)
    def inside(x,y): return x.a<=y.a and x.b<=y.b
    def __str__(x): return f"2^{x.a} K^({R(x.b,4)})"
def ceil2(n): return B((n-1).bit_length(),0)
K=B(0,4); L=B(17,1); J=B(105,4)
sparse=lambda q,b=B(0,0): B(168,0)*b**6*q**18
circle=lambda q: B(96,0)*q**6
rhoInv=ceil2(2**12*2**25*2**10)*L*J**11
q1=ceil2(12)*J*rhoInv
q2=ceil2(2*(32*N**2+1)*(2**14+1))*J**11
q3=ceil2(24)*K*J*L
q4=ceil2(max(2*(4*N+1),8))*J**2
top=B(24072,882)
for q,cost,cap in ((q1,sparse(q1),top),(q2,sparse(q2),B(21822,792)),
                   (q3,sparse(q3,K**2),B(2454,210)),(q4,circle(q4),B(1458,48))):
    print("q <=",q,": size <=",cost,"; envelope",cap)
    assert cost.inside(cap) and cap.inside(top)
assert sparse(q1)==top
others=[ceil2(128)*K,ceil2(4)*J*rhoInv,ceil2(8)*K*J*L,
        ceil2(11)*K**2,ceil2(5)*J**2,ceil2(256*N*N)*J**2]
assert all(x.inside(top) for x in others)
assert (ceil2(256*N*N)*J**2).inside(B(245,8))

# Direct two-rare transfer; keep exact constants.
J=10**4; h=R(1,10**4*J); q=10**49; n=10**933
assert 10*J**2<q and 12*J/h<q
assert max(2**96*(10*J**2)**6,2**168*q**18, 128,2*J**2+3,4*J/h)<n
lower=(J-1)*(R(1,3)-h-8*J*h)
assert 128*J**2<2396**3
bd=R(144,10)
good=4800*(R(2,3)+h)+R(2400*J*288,n)
bad=R(72*16*J**2*(8192*J**9+4*J**6),q)
print("K=1: lower",lower,"; boundary < 15, good < 3210, bad < 95")
assert bd<15 and good<3210 and bad<R(95) and 15+3210+95==3320<lower
print("PASS: independent arithmetic, not a formal proof.")
