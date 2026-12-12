"""Directed integer/rational bounds for the correction. Python 3, no external modules."""
from fractions import Fraction as F
N=8192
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
# The lower endpoint is -x atanh x -3/2 log 2
z=F(7,8)
lower=-sum(z**(j+1)/(2*j+1) for j in range(200))-z**201/(401*(1-z))-F(3,2)*(log2+F(1,3)**64)
# E0 <= sum_{1..N} d_k - log N. Drop the subtracted exponential for k>20.
E=-13*log2
for k in range(1,N+1):
    p=k**4-6*k**3+24*k**2-54*k+54
    q=k**4+6*k**3+24*k**2+54*k+54
    cell=F((p*P-(q*P**(k+1)//U[-1]**k if k<=20 else 0)+k**5-1)//k**5,P)
    assert cell >= (p-(q*F(P,U[-1])**k if k<=20 else F(0)))/k**5
    E+=cell
# A <= 6/N on first cell from V >= (1-r)^4 e^(-3r^2)
A=F(6,N)
for j in range(1,N//2):
    l,r=F(j,N),F(j+1,N)
    u=F(L[j],P)
    v=F(U[j+1],P)
    cosh=(u+1/u)/2
    sinh=(v-1/v)/2
    w=F(U[2*(N-j)],P)
    S=w*(w+1)/(w-1)**3
    assert 1<=u<=v and w>1
    V=(1-r)**4*(cosh*(r/sinh)**3+4*l**3*(S+36))
    c=1/V-1
    A+=F(int(P*c/((j if c>=0 else j+1)))+1,P)
# I0 over [0,8] by left endpoints. Tail <= -log(9/8)+integral_8^infty G(t)dt
I=-3*log2-F(2,17)+F(82*P**8,L[-1]**8)
for j in range(8*N):
    t=F(j,N)
    r,m=divmod(j,N)
    G=(1+2*t+2*t*t)*P**(r+1)/(L[-1]**r*L[2*m])
    assert 1+t*(1-G)>0
    I+=F(int(P/(1+t*(1-G)))+1,P*N)
upper=(E+F(247,250)+A+I-log2)/4-3*log2
print([float(x) for x in [E,A,I,lower,upper]])
assert lower>F(-263,100) and upper<F(-2258,1000)
