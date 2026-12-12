"""Directed integer/rational bounds for the correction. Python 3, no external modules."""
from fractions import Fraction as F
if not __debug__:raise RuntimeError("enable assertions")
N=32768
P=10**30
# e^(1/N), Taylor through degree eight and ratio bound for the rest
a=F(1)
b=a
for i in range(1,9):
    b/=N*i
    a+=b
lo=int(a*P)
hi=int((a+2*b/N)*P)+1
L=[P]
U=[P]
for j in range(2*N):
    L.append(L[-1]*lo//P)
    U.append(U[-1]*hi//P+1)
log2=sum(2*F(1,3)**(2*j+1)/(2*j+1) for j in range(32))
# Tail bound by integral comparison for positive d_k - 1/k terms
E=-15*log2+F(3,N)+F(405,N**4)+F(1688,N**6)
for k in range(8,N+1):
    p=2*k**6+6*k**5-51*k**4-180*k**3+3240*k*k-13500*k+20250
    E+=F((p*P+2*k**7-1)//(2*k**7),P)
# First cell use V >= (1-r)^4 (1-3r^2-560r^3).
def S8(w):
    return (64*w*w-111*w+49)/(w**7*(w-1)**3)
A=F(6,N)
for j in range(1,N//2):
    l,r=F(j,N),F(j+1,N)
    u=F(L[j],P)
    v=F(U[j+1],P)
    cosh=(u+1/u)/2
    sinh=(v-1/v)/2
    w=F(U[2*(N-j)],P)
    v2=F(U[2*(j+1)],P)
    ratio=S8(v2)*(v2-1)**3/(v2*(v2+1))
    assert 1<=u<=v and w>1
    V=(1-r)**4*(cosh*(r/sinh)**3*(1+3*l)**2*ratio+4*l**3*((4-3*r)**2*S8(w)+34))
    c=1/V-1
    A+=F(int(P*c/((j if c>=0 else j+1)))+1,P)
# I0 over [0,8] by left endpoints. Tail <= -log(137/128)+integral_8^infty G(t)dt
I=-3*log2-F(18,265)+F(82*P**8,L[-1]**8)
for j in range(8*N):
    t=F(j,N)
    r,m=divmod(j,N)
    G=(1+2*t+2*t*t)*P**(r+1)/(L[-1]**r*L[2*m])
    assert F(9,16)+t*(1-G)>0
    I+=F(int(P/(F(9,16)+t*(1-G)))+1,P*N)
log169=sum(2*F(7,25)**(2*j+1)/(2*j+1) for j in range(32))
upper=(E+F(136*247,36000)+A+I-log2-2*log169)/4-3*log2
print([float(x) for x in [E,A,I,upper]])
assert upper<F(-24249,10000)
