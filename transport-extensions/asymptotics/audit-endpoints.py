"""Independent directed-rational verification. Python 3, no external modules."""
from fractions import Fraction as Q
from math import factorial
N = 16384
scale = 10**22

def up(x):
    return Q(-((-x.numerator * scale) // x.denominator), scale)

# Different exponential tables: evaluate on [0,16] by Taylor at step 1/N
# with geometric remainder at most twice first omitted term.
step = sum(Q(1, factorial(k)*N**k) for k in range(7))
bottom = int(step*scale)
top = int((step + Q(2, factorial(7)*N**7))*scale) + 1
L, U = [scale], [scale]
for _ in range(16*N):
    L.append(L[-1]*bottom//scale)
    U.append(-(-U[-1]*top//scale))
log2 = sum(2*Q(1,3)**j/j for j in range(1,58,2))
log2up = log2 + 3*Q(1,3)**59/59
z=Q(7,8)
lo = -sum(z**k/(2*k-1) for k in range(1,151))-8*z**151/301-3*log2up/2

# Retain the first eight exponential terms. Bound d_k by 1/k for k>N.
E = -14*log2
for k in range(1,N+1):
    pos = k**4-6*k**3+24*k**2-54*k+54
    neg = k**4+6*k**3+24*k**2+54*k+54
    delta = Q(neg*scale,U[2*k*N]) if k<=8 else Q(0)
    E += up((pos-delta)/k**5)

# Uniform mesh. For S reflected use the positive-coefficient power series
# in x=exp(-2r); evaluate at the left endpoint via a lower bound on x.
A = Q(6,N)
for j in range(1,N//2):
    a,b = Q(j,N),Q(j+1,N)
    x = Q(scale,U[2*(N-j)])
    refl = x*(1+x)/(1-x)**3
    sinh_upper = (Q(U[j+1],scale) - Q(scale,U[j+1]))/2
    cosh_lower = 1+a*a/2+a**4/24
    Vlo = (1-b)**4*(cosh_lower*(b/sinh_upper)**3+4*a**3*(refl+36))
    c = 1/Vlo-1
    A += up(max(c/j,c/(j+1)))

# Integrate to 8 as in the original certificate; bound log(9/8)
# by the first two atanh terms. Integral of G equals 81.5 exp(-16).
I = -3*log2-2*(Q(1,17)+Q(1,3*17**3))+Q(163*scale,2*L[-1])
for j in range(8*N):
    t = Q(j,N)
    g = (1+2*t+2*t**2)*Q(scale,L[2*j])
    denom = 1+t*(1-g)
    assert denom>0
    I += up(1/(N*denom))
hi = (E+Q(247,250)+A+I-13*log2)/4
print('E, A, I, lower, upper', *map(float,[E,A,I,lo,hi]))
assert lo>Q(-2629965,1000000) and hi<Q(-22595,10000)
