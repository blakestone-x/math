"""Directed rational certificate for a degree-five-envelope upper construction."""
from fractions import Fraction as F
from math import factorial,comb
if not __debug__: raise RuntimeError("enable assertions")
N=131072
Q=10**30

def ceil_grid(x):
    return F(-((-x.numerator*Q)//x.denominator),Q)

# e^(1/N), rounded outward.  The addition 2*term/N is 18 times the
# ninth Taylor term and safely dominates the remaining tail.
step=F(1); term=step
for j in range(1,9):
    term/=N*j; step+=term
elo=int(step*Q)
ehi=int((step+2*term/N)*Q)+1
L=[Q];U=[Q]
for _ in range(2*N):
    L.append(L[-1]*elo//Q)
    U.append(-(-U[-1]*ehi//Q))

def log_bounds(x):
    y=(x-1)/(x+1)
    lo=sum(2*y**j/j for j in range(1,128,2))
    return lo,lo+2*y**129/(129*(1-y*y))

log2lo,log2hi=log_bounds(F(2))
log169lo,_=log_bounds(F(16,9))

# Main (nonexponential) part of d_k.  Every omitted exponential coefficient
# is negative.  Round the retained term upward on a fixed grid.
def main(k):
    co={1:F(1),2:F(9,4),3:F(-3855,32),4:F(17169,8),5:F(54513,8),
        6:F(-12438495,8),7:F(938256525,16),8:F(-11661236685,8),
        9:F(53461495395,2),10:F(-369848472525),11:F(3840753048300),
        12:F(-29144301313050),13:F(152885090565900),
        14:F(-496093855257000),15:F(750967762545000)}
    return sum(c/F(k**j) for j,c in co.items())

def exp_coefficient(k):
    co={1:F(-281961,16),2:F(-6437313,16),3:F(-233326845,32),
        4:F(-841773573,8),5:F(-2497301307,2),6:F(-24864443325,2),
        7:F(-1676607535305,16),8:F(-5984798410395,8),
        9:F(-8987720922495,2),10:F(-22398675593175),
        11:F(-90509032908000),12:F(-285728519364750),
        13:F(-662632905141900),14:F(-1005841669833000),
        15:F(-750967762545000)}
    return sum(c/F(k**j) for j,c in co.items())

E=-log2lo*17
for k in range(5,N+1):
    value=main(k)
    if k<=50:
        # exp_coefficient is negative.  A lower bound on exp(-2k) gives
        # an upper bound on this contribution.
        value+=exp_coefficient(k)*F(Q**k,U[-1]**k)
    E+=ceil_grid(value)
# Positive terms in the tail beyond N; negative terms may be dropped.
positive={2:F(9,4),4:F(17169,8),5:F(54513,8),7:F(938256525,16),
          9:F(53461495395,2),11:F(3840753048300),
          13:F(152885090565900),15:F(750967762545000)}
for j,c in positive.items(): E+=c/F((j-1)*N**(j-1))

def poly(t):
    return 1+F(11,4)*t-16*t*t+136*t**3-321*t**4+330*t**5

# Exact positivity of P' by Bernstein controls on eight subintervals.
derivative_power=[F(11,4),F(-32),F(408),F(-1284),F(1650)]
for cell in range(8):
    # coefficients of P'((cell+t)/8) in ascending powers of t
    power=[sum(derivative_power[q]*comb(q,j)*F(cell,8)**(q-j)*F(1,8)**j
               for q in range(j,5)) for j in range(5)]
    bernstein=[sum(power[q]*F(comb(j,q),comb(4,q)) for q in range(j+1))
               for j in range(5)]
    assert min(bernstein)>0

def Sm(x):
    # m=5, x=exp(-2r).  All coefficients represent a positive tail sum.
    return x**5*((5-4*x)**2+x)/(1-x)**3

def Fm_lower(min_index,max_index):
    """Lower bound 4 t^3 S_5(t) for t in the indexed interval."""
    t=F(max_index,N)
    emax=F(U[max_index],Q)
    sinh_upper=(emax-F(Q,U[max_index]))/2
    ratio=(t/sinh_upper)**3
    exponential=F(Q**7,U[max_index]**7)
    x_upper=F(Q,L[2*min_index])
    bracket=((5-4*x_upper)**2+x_upper)/2
    return ratio*exponential*bracket

# A integral.  The first cell follows from
# V >= (1-r)^4 exp(-3r^2-7r), hence 1/V-1 <= 14r here.
A=F(14,N)
for j in range(1,N//2):
    l,r=F(j,N),F(j+1,N)
    same=(1-r)**4*poly(l)**2*Fm_lower(j,j+1)
    other=l**3*(1-r)*poly(1-r)**2*Fm_lower(N-j-1,N-j)
    center=4*l**3*(1-r)**4*6
    V=same+other+center
    c=1/V-1
    A+=ceil_grid(c/(j if c>=0 else j+1))

# I_(9/16): left sum to eight, followed by comparison with 1/(9/16+t).
I=-3*log2lo-F(18,265)+F(82*Q**8,L[-1]**8)
for j in range(8*N):
    t=F(j,N); whole,rem=divmod(j,N)
    G=(1+2*t+2*t*t)*Q**(whole+1)/(L[-1]**whole*L[2*rem])
    den=F(9,16)+t*(1-G)
    assert den>0
    I+=ceil_grid(1/den)/N

center=F(6*247,250*36)
upper=(E+center+A+I-log2lo-2*log169lo)/4-3*log2lo
print("components",*[float(x) for x in (E,center,A,I)])
print("certified upper diagnostic",float(upper))
assert upper<F(-2445,1000)
