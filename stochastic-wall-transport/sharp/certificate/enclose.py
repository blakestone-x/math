"""Directed rational bounds for the logarithmic finite part. Python >= 3.8."""
from fractions import Fraction as F
from math import ceil, isqrt

# For x > 1, log x = 2 atanh((x-1)/(x+1)).
def log_bracket(x, m=100):
    t=F(x-1,x+1)
    assert 0<t<1
    a=sum(2*t**(2*i+1)/(2*i+1) for i in range(m))
    return a, a+2*t**(2*m+1)/((2*m+1)*(1-t*t))

def energy(k):
    A=F(6*k*(k-1),(2*k-3)*(2*k-1)*(2*k+1))
    B=F(2,(2*k-1)*(2*k+1)*(2*k+3))
    D=F(6,(k+1)*(k+2)*(2*k+1)*(2*k+3)*(2*k+5))
    return k*(k-1)*(A/(k+2)**2+2*B+D*(k+2)**2)/2

# Integral of the outer rational difference. z in [0,1/2].
Q=10**18
def outer(N):
    total=0
    for j in range(N//2):
        l=F(j*(N-j),N*N)
        u=F((j+1)*(N-j-1),N*N)
        # l <= y=z(1-z) <= u
        num=12+30*u-15*l*l-96*l*l*(2+l)**3
        if num>=0:
            den=8*(1-3*u*u+2*l**3+12*l**3*(2+l)**3)
        else:
            den=8*(1-3*l*l+2*u**3+12*u**3*(2+u)**3)
        assert den>0
        total+=ceil(Q*num/den)
    return F(total,Q*N)

# H'(x) >= 0. Upper bound exp(-2j/N) by iteration with upward rounding.
def inner(N):
    h=F(9,16)
    p=N*N-2*N+2
    E=Q
    total=0
    for j in range(10*N):
        x=F(j,N)
        H=max(0,1-(1+2*x+2*x*x)*F(E,Q))
        total+=ceil(Q*(1/(h+x*H)-1/(h+x+F(1,N))))
        E=(p*E+N*N-1)//(N*N)
    # On [10, infinity), H>=1/2, integrand <=2(3+2x)exp(-2x)
    assert 221*E*2<=Q
    return F(total,Q*N)+24*F(E,Q)

l2,u2=log_bracket(2)
P=14
G=F(sum(ceil(Q*energy(k)) for k in range(2,2**P+1)),Q)-P*l2
O=outer(2**14)+6*energy(2)
I=inner(2**14)+2*log_bracket(3)[1]-7*l2
upper=(G+O+I-9*l2)/4
# On [1/6, 1/2] the numerator decreases and is negative, y increases.
def central(N):
    total=0
    for j in range(N):
        z=F(N+2*j,6*N)
        r=z+F(1,3*N)
        y=z*(1-z)
        w=r*(1-r)
        num=isqrt((5-19*w)*Q*Q//4)-Q
        assert num<0
        total+=num//y
    return F(total,3*N*Q)
lower=-3*u2-log_bracket(F(6,5))[1]/2+central(2**14)/2
for name,q in zip(['G','O','I','upper','lower'],[G,O,I,upper,lower]):
    print(name, q*10**10//1,'in units of 1e-10, rounded DOWN')
assert lower>F(-2583,1000)
assert upper<F(-24,10)
