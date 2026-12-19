"""Certificate for the accelerated reflected grid. Standard-library Python 3.9+."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import factorial, lcm
if not __debug__: raise RuntimeError("Enable assertions")
getcontext().prec=96
S=10**70
P=31415926535897932384626433832795028841971693993751058209749445923078164
edits=[248638593,358089555,440986045,510513898,571605529,626745453,
       677394789,724499469,768713626,810511993,850252125,888211650]
logs=[178701724, 411307684, 549386266, 658829966, 752431791, 835571249,
      911116233, 980804208, 1045807913, 1106970846, 1164911689, 1220096605,
      1272887499, 1323572534, 1372385894, 1419521114, 1465140401, 1509381341,
      1552361856, 1594183936, 1634936507, 1674697663, 1713536427, 1751514168,
      1788685733, 1825100383, 1860802556, 1895832506, 1930226833, 1964018931,
      1997239367, 2029916210, 2062075301, 2093740498, 2124933881, 2155675932,
      2185985693, 2215880903, 2245378120, 2274492829, 2303239535, 2331631849,
      2359682564, 2387403722, 2414806670, 2441902123, 2468700206, 2495210498,
      2500000000]
def pi_check():
    def part(x):
        y=sum(F((-1)**k,(2*k+1)*x**(2*k+1)) for k in range(64))
        return y,y+F(1,129*x**129)
    l,h=part(5)
    r,s=part(239)
    assert P<S*(16*l-4*s)<S*(16*h-4*r)<P+1
pi_check()
def ex(t):
    # Return floor(S*exp(t)), proved by rounding to neighboring decimals.
    x=t.exp()
    a,b=int(x.next_minus()*S),int(x.next_plus()*S)
    assert a==b
    return a
def grid():
    from math import isqrt
    v=[]
    for i in range(1,501):
        if i<=len(edits):
            z=edits[i-1]*(S//10**8)
        else:
            z=isqrt((P*P*2*i)//3)
            if z>=52*S:
                assert z>52*S and v[-1]+25<52*S
                break
        assert not v or z>v[-1]+25
        v.append(z)
    else:raise AssertionError
    # V_i lies in [v_i/S, (v_i+25)/S].
    assert 2*S<v[0]<3*S
    assert max(b-a for a,b in zip(v,v[1:]))+25<2*S
    lo=[ex(D(t)/S) for t in v]
    assert all(ex(D(t+25)/S)+1-l<10**26 for t,l in zip(v,lo))
    return lo
def atan_small(a,b):
    """Enclose S*atan(a/b) for a/b<=1/2 by alternating polynomial."""
    assert 0<=2*a<=b
    t=value=S*a//b
    for k in range(1,20):
        t=t*a*a//(b*b)
        q=t//(2*k+1)
        value+=(-q if k%2 else q)
    # The first omitted term has positive sign. Flooring errors below 1000.
    return value-1000,value+1000+S//(41*2**41)+1
def atan_up(a,b):
    reverse=a>b
    if reverse:a,b=b,a
    if 2*a<=b:l,h=atan_small(a,b)
    else:
        s,t=atan_small(b-a,b+a)
        l,h=P//4-t,(P+4)//4-s
    return (P+2)//2-l if reverse else h
def phase(lo):
    total=F()
    for j,r in enumerate(logs):
        y=ex(D(r)/10**8)+1
        # Upper phase including the omitted quantiles >52.
        bound=sum(atan_up(y,b) for b in lo)+19*y*S//ex(D(52))+1
        assert 4*bound<(4*j+1)*P, j
        if j<len(logs)-1:total+=F(S,y-1)
    # Count all roots at log heights >=25 using 1+r^2 as a majorant.
    total+=F((1+25**2+50+2)*S,ex(D(25)))
    assert total<F("0.19031073")
    return total
def weights(n):
    coeffs=[]
    for j in range(n+1):
        co=[F(1)]
        for i in range(n+1):
            if i!=j:co=[(b-i*a)/(j-i) for a,b in zip(co+[F(0)],[F(0)]+co)]
        coeffs.append(sum(v*F(n**k,k+1) for k,v in enumerate(co)))
    assert sum(abs(c) for c in coeffs)<10**12
    den=lcm(*(v.denominator for v in coeffs))
    return [int(v*den) for v in coeffs],den
def f(num,den,lo):
    if num==0:x=S
    else:
        t=D(num)/den
        x=ex(t.next_minus())
        assert ex(t.next_plus())==x
    a=S
    for b in lo:
        a=a*(x-b)//(x+b)
    # S^2 times the integrand, floored.
    return x*x*a*a//(a*a+S*S)
def integral(lo):
    # 40-node Newton-Cotes on panels of width 1/8.
    n=39
    w,den=weights(n)
    prev=0
    accum=0
    for i in range(-16*8,32*8):
        for j,c in enumerate(w):
            if j or i==-16*8:prev=f(i*n+j,8*n,lo)
            accum+=c*prev
    quadrature=F(accum,8*den*S*S)
    # Tail, interpolation and fixed-point arithmetic errors.
    left=F(S,2*ex(D(32)))
    right=F(4*(ex(D(4))+1),ex(D(32)))
    interpolation=F(48*10**31*factorial(n),n**(n+1)*8**(n+1))
    arithmetic=F(48*10**12,10**24)
    bound=quadrature+left+right+interpolation+arithmetic
    assert bound<F("2.580038")
    return bound
def main():
    a=grid()
    A=phase(a)
    I=integral(a)
    K=24*A*A*I
    assert K<F("2.24267")
    print("Truncated grid length",len(a))
    print("A upper, rounded for display",float(A))
    print("I upper, rounded for display",float(I))
    print("24 A^2 I upper, rounded for display",float(K))
    print("Certified below 2.24267")
if __name__=="__main__":main()
