"""A rational enclosure for the staggered two-channel delay construction.

Use ordinary Python 3.9+ with assertions enabled. All certificate decisions
use integers or fractions. Decimals only report results after comparison.
"""
from math import factorial, lcm
from fractions import Fraction as F

if not __debug__: raise RuntimeError("Enable assertions")
# v[j] = pi^2 j^2/4 + edits[j-1] * 10^(-8)    (j = 1,...,20)
edits = [-236962470, -946904748, -2120529296, -3737745327,
         -5769830378, -8175621757, -10897042483, -13853295377,
         -16933379183, -19986664731, -22811622182, -25143874929,
         -26647562272, -26920439343, -25536018259, -22165981180,
         -16838296747, -10326914207, -4381380373, -915182044]
assert sum(edits[::2]) == sum(edits[1::2])
S = 10**42
P = 3141592653589793238462643383279502884197169
def atan_bounds(x):
    series=sum(F((-1)**k,(2*k+1)*x**(2*k+1)) for k in range(40))
    return series,series+F(1,81*x**81)
l,h=atan_bounds(5)
r,s=atan_bounds(239)
assert P<S*(16*l-4*s)<S*(16*h-4*r)<P+1
D=4*S*S
C=F(1)
prev=0
terms=[]
tail=0
for j,d in enumerate(edits,1):
    y=P**2*j**2
    v=y+d*D//10**8
    assert v>prev and v>9*D//100 and v<y
    prev=v
    # Each contribution 1/(y+d)-1/y decreases in y when d<0.
    if j%2:C+=2*(F(D,v)-F(D,y))
    terms.append(((-1)**(j+1)*(v-y)*D*S,y*v))
    Y=F((P+1)**2*j**2,D)
    tail+=(Y**3+(Y+F(d,10**8))**3)/3
assert prev<21**2*P**2
assert 23<C<F('23.262')
assert tail+1<2*10**9

def powers():
    # Positive series and a geometric remainder at z=128.
    a=sum(F(128**i,factorial(i)) for i in range(500))
    b=a+2*F(128**500,factorial(500))
    assert 10**54<a<b<10**56
    assert 128**642*10**100<factorial(643)
    assert 2*128**6<a
powers()
T=10**120
def initial(q,r):
    """S sin(sqrt(2q/r)) / sinh(sqrt(2q/r)) to within 2 units."""
    if q>8192*r:
        return 0
    plus=minus=val=T
    for k in range(1,321):
        val=val*(2*q)//(r*(2*k)*(2*k+1))
        if not val:break
        plus+=val
        minus+=(-val if k&1 else val)
    return (S*minus)//plus

def value(q,r):
    """Return floor(S*E) up to perturbation error, E = sin^2(edge angle)."""
    a,b=S,initial(q,r)
    q2=(q*D)**2
    r2=r*r
    qr=q*r
    for num,den in terms:
        t=(num*qr)//(q2+den*r2)
        a,b=a*S-b*t,a*t+b*S
    return S*(b*b)//(a*a+b*b)

def rule(n):
    # Lagrange weights for integral on [0,n] rescaled by 1/n.
    weights=[]
    for j in range(n+1):
        coeff=[F(1)]
        for i in range(n+1):
            if i!=j:
                coeff=[(b-i*a)/(j-i) for a,b in zip(coeff+[F(0)],[F(0)]+coeff)]
        weights.append(sum(c*F(n**k,k+1) for k,c in enumerate(coeff)))
    assert sum(abs(w) for w in weights)<1000
    den=lcm(*(w.denominator for w in weights))
    return [int(w*den) for w in weights],den
n=19
weights,den=rule(n)
# 32 subpanels on each dyadic doubling. Function integrated is q E(q).
def integrate():
    total=F(0)
    for k in range(-24,24):
        p=2**max(k,0)
        r=2**max(-k,0)*32*n
        row=0
        prev=0
        for i in range(32):
            q=(32+i)*n*p
            for j,w in enumerate(weights):
                if i==0 or j>0:
                    prev=value(q,r)
                row+=q*w*prev
                q+=p
        total+=F(row*n*p,r*r*den*S)
    return total
def main():
    Q=2**24
    small=F(1,2*Q**2)
    large=F((2*10**9)**2,4*Q**4)
    quadrature=F(200*factorial(n)*Q**2,n**(n+1)*8**(n+1))
    arithmetic=F(1000*Q**2,10**36)
    middle=integrate()
    upper=6*C*C*(small+large+quadrature+arithmetic+middle)
    assert upper<F(22466,10000)
    print('peak coefficient upper',float(C))
    print('middle edge integral',float(middle))
    print('error bounds before rescaling')
    for name,s in [('low',small),('high',large),('quadrature',quadrature),('arithmetic',arithmetic)]:
        print(name,float(s))
    print('certified scaled upper below 2.2466, estimate',float(upper))
if __name__=='__main__':main()
