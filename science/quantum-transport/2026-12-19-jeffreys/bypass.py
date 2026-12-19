"""Rational certificate excluding finite-bias advantage for temperatures 2 and 1."""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError('Use assertions.')
S = 10**9
E = 10**18
D = 10**6


def ceil(u, v):
    return -(-u//v)


def make_table(step):
    assert step <= D
    # Alternating partial sums around exp(-step / D).
    x = F(step, D)
    upper = sum((-x)**k/factorial(k) for k in range(22+1))
    lower = upper - x**23/factorial(23)
    ll = int(lower*E)
    hh = (upper*E).__ceil__()
    a, b = E, E
    tab = []
    for j in range(1000):
        tab.append((a, b))
        a = a*ll//E
        b = ceil(b*hh, E)
    return tab


T0, T1, T2 = [make_table(step) for step in (1, 1000, D)]


def elo(x):
    # Argument x/S, return scaled by S.
    y = ceil(x, S//D)
    assert 0 <= y < 10**9
    return T0[y%1000][0]*T1[y//1000%1000][0]*T2[y//D][0]//(E**3//S)


def ehi(x):
    y = x//(S//D)
    assert 0 <= y < 10**9
    return ceil(T0[y%1000][1]*T1[y//1000%1000][1]*T2[y//D][1], E**3//S)


P = F(".4005")
THRESHOLD = F(".399")
A = F(".175")
C = F(".304")
Q = F(".75")
BETA = F("1.10")
AH = F(".39")
AC = 1-AH
A0, H0, K0 = [int(v*S) for v in (A, AH*BETA, AC*BETA)]


def cold_slope(q):
    if q >= 7*S//10:
        return 285*S//1000
    if q >= 6*S//10:
        return 288*S//1000
    return 304*S//1000


def lower_f(x):
    u = elo(x)
    return u*S//(S+u)


def upper_f(x):
    u = ehi(x)
    return ceil(u*S,S+u)


def slope_heat(a, hot):
    # Lower bound on |A_0'(a)| or |A_0'(-a)| using 0 <= x <= 12 and symmetry.
    total = 0
    dx = S//1000
    for x in range(dx, 12*S+1, dx):
        L = (a*(x-dx)).__floor__()
        f = lower_f(x) if hot else upper_f(x-dx)
        if not hot:
            f = S-f
        lo,hi = 0,L+1
        while hi > lo+1:
            t = (lo+hi)//2
            u = elo(t)
            cost = t + ceil((S-f)*(S-u),u)+ceil(f*(S-u),S)
            if cost <= L:
                lo = t
            else:
                hi = t
        j = lower_f(x)-upper_f(x+lo) if hot else lower_f(x-lo)-upper_f(x)
        total += (2*x-dx)*dx*max(0,j)
    return F(total,S**3)


def constants():
    # M=pi^2/3. Machin's formula, alternating bounds.
    pi = 16*sum(F((-1)**k, (2*k+1)*5**(2*k+1)) for k in range(8))-F(4,239)
    pi_hi = pi+F(16,17*5**17)+F(4,3*239**3)
    M = F("3.2898")
    assert pi*pi/3 > M and pi_hi*pi_hi/3 < F("3.3") and C*M >= 1
    assert A*Q < 1 and 1-(A+2*C)*Q > 0
    assert 0 < THRESHOLD < P
    z = 1-P
    assert 4*z*z*(1-Q/(2*M)) > 1+2*z*Q/M
    assert ehi(7*S//10)*2 < S
    u = slope_heat(A*Q, True)
    print('hot',float(A*Q),'heat magnitude above',float(u))
    assert 4*u > Q
    for j in (60,65,70):
        lo, hi = F(j,100),F(j+5,100)
        c = F(cold_slope(j*S//100),S)
        u = slope_heat(c*lo, False)
        z = u/lo
        print('cold',float(c*lo),'heat magnitude above',float(u))
        assert 4*z*z*(1-hi/(2*M)) > 1+2*z*hi/M
    v = F(10)
    width = A+C+BETA/(v*(1+v))
    excess = F(ehi(10*S),S)*v**3*(1+v)*width**2/(8*(1-(A+2*C)*Q))
    assert price(v)+excess/BETA < THRESHOLD


def price(v, q=F(0)):
    # Penalty bound before multiplying by v/(1+v).
    b = BETA*Q/(1+v)
    r = 1-C*Q
    hot = 2/(2+q*F(".15")) + AH*b/12+(AH*b)**2/48
    u = C*Q
    m1 = F("1.4")*u+AC*b/3
    m2 = F("3.3")*u*u+F("2.8")*u*AC*b/3+(AC*b)**2/6
    cold = 1/(1+r)+(m1/(1+r)+m2/(r*(1+r)**2))/(4*r)
    return BETA*(hot*AH*AH+cold*AC*AC)/2


def contact_upper(L, U, C0, cap, yh):
    B = max(ceil(A0*L,S)+ceil(H0*S,S+L), ceil(A0*U,S)+ceil(H0*S,S+U))
    R = max(ceil(C0*L,S)+ceil(K0*S,S+L), ceil(C0*U,S)+ceil(K0*S,S+U))
    t = ceil(cap*yh,S)
    return B+ceil(A0*t,S), R+ceil(2*C0*t,S)


def weight(L, U, ql, qh, yl, yh):
    # L <= v <= U, ql <= q <= qh, yl <= y <= yh. All scaled by S.
    l = ql*yl//S
    u = ceil(qh*yh,S)
    B, R = contact_upper(L, U, cold_slope(ql), qh, yh)
    if B+R <= yl:
        return 0
    # F(h)-F(x), t in [l,u], e^{-t}(1-e^{-t}) <= 1/4.
    a, b = elo(u), ehi(l)
    k = min(max(S//2, a), b)
    d = ceil(ehi(L)*k*(S-k), (S+elo(L+u))*(S+elo(L+2*u)))
    # Trial contact logits h + m*t and x - n*t.
    m = min(S,B*S//(2*yh))
    n = min(S,R*S//(2*yh))
    hot = m
    if l:
        high = ehi(l*m//S)
        low = elo(l)
        hot = max(m, (S-high)*(S+elo(L+2*u))*S//((S-low)*(S+ehi(L+l+l*m//S))))
    cold = max(0, (elo(ceil(u*(S-n), S))-ehi(u))*S//(S-elo(u)))
    if n == S:
        cold = S
    # Evaluate the larger of the two affine endpoint bounds.
    a = (S-hot)*B+(S-cold)*R
    b = ceil(hot*m+cold*n,S)-S
    cap = min(ceil(B+R-yl,2), ceil(a+max(yl*b,yh*b),S))
    return ceil(2*max(cap,0)*d,S)


def integrate(L, U, ql, qh, dy):
    C0 = cold_slope(ql)
    from0, to0 = contact_upper(L,U,C0,qh,0)
    stop = ceil((from0+to0)*S,S-ceil((A0+2*C0)*qh,S))
    total = sum(weight(L,U,ql,qh,y,y+dy) for y in range(0,stop,dy))
    return F(total*dy,S*S)


def cell(lo, hi, qmin, qmax, dy, depth=0):
    l, h = F(lo,S), F(hi,S)
    b = price(l,F(qmin,S))*h/(1+h) + h*(1+h)*integrate(lo,hi,qmin,qmax,dy)/BETA
    if b < THRESHOLD:
        return 1, b
    if depth == 5:
        raise ValueError(tuple(float(F(u,S)) for u in (lo,hi,qmin,qmax)),float(b))
    # Refine v and y, and refine q whenever it still has substantial width.
    mid = (lo+hi)//2
    z = (qmin+qmax)//2
    rows = ((qmin,z),(z,qmax)) if qmax-qmin > dy//2 else ((qmin,qmax),)
    res = [cell(l,r,p,q,dy//2,depth+1) for l,r in ((lo,mid),(mid,hi)) for p,q in rows]
    return sum(t for t,_ in res),max(u for _,u in res)


def main():
    constants()
    panels = []
    for i in range(10):
        for j in range(10):
            for lo,hi in [(0,30),(30,45),(45,55),(55,60),(60,65),(65,70),(70,75)]:
                panels.append(cell((10*i+j)*S//10, (10*i+j+1)*S//10,
                                   lo*S//100, hi*S//100, S//20))
        print(i+1,'panels',sum(n for n,_ in panels),'max',float(max(b for _,b in panels)),
              '<',float(THRESHOLD),flush=True)


if __name__ == '__main__':
    main()
