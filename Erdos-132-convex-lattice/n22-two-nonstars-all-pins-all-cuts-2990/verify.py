#!/usr/bin/env python3
"""Rational checks for the matched-row and pin charges, no configuration search."""
from fractions import Fraction as Q

if not __debug__:
    raise SystemExit("run without -O")

def atan(x, n):
    return sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
pi = Q(31416,10000)
assert 16*atan(Q(1,5),9)-4*atan(Q(1,239),2) < pi
def cos_lo(x):
    return 1-x*x/2+x**4/24-x**6/720

# D>1.073 then D>1.074.  S=pi-4psi, c^2=1-1/D.
assert Q('1.93')/3 < Q('.644')
for X,F,d,p,c,S,amax in [
    ('.644','.946','1.073','.3709','.068','1.659','.46'),
    ('.506','.967','1.074','.373','.0689','1.65','.45')]:
    X,F,d,p,c,S,amax = map(Q,(X,F,d,p,c,S,amax))
    assert 1-X*X/4 > F*F and 1+2*F/13+Q(1,169) > d*d
    assert cos_lo(p)>1/d and 1-1/d>c and pi-4*p < S
    assert 3*amax*amax > 2*c and 3*amax+2*c/amax > S
hi = Q('1.098')
assert hi*Q('.46') < Q('.506')
assert hi*Q('.45') < Q('.495')
assert 1-1/hi<Q('.09')
assert 1-Q('.495')**2/4>Q('.968')**2
assert (hi-1)/Q('.968')<Q('.102')
assert Q('1.083')-1 < Q('.086')*Q('.968')
assert 1-Q('.032')*Q('.102')>Q('.996')
assert Q(1,13)>Q('.064')
assert hi+4*Q('.102')<Q('1.51') and Q('1.51')**2<3
assert (hi+3*Q('.102'))**2<1+Q('.996')**2
print('pin orientation and displacement guards: PASS')

# Lower bounds on all real turns, including an unmarked final pair.
R=Q('.0689')
assert R>Q('.262')**2
assert Q('1.65')-2*Q('.262')<Q('1.13')
assert 3*Q('1.48')**2*Q('.09')<2
assert 3*Q('1.48')*R+2/Q('1.48')>Q('1.65')
assert Q('1.8')*Q('.09')<Q('.25')
assert Q('1.8')*Q('.45')<1
assert Q('1.732')**2<3
assert Q('1.65')-2*Q('1.732')*Q('.262')<Q('.743')
assert 3*Q('.25')**2>R
assert Q('1.65')-3*Q('.25')-4*R<Q('.625')
for t,V in [(Q('1.48'), Q('.743')), (Q('1.8'), Q('.625'))]:
    assert t*t*Q('.09')<1 and t*R+1/t>V
    assert t*Q('.09')<Q('.17')
print('turn products and independent selector mask bounds: PASS')

U=Q('1.13')
for t,alpha,X,F,L in [('1.48','.25','.275','.99','1.45'),
                       ('1.8','.45','.495','.968','1.71')]:
    t,alpha,X,F,L=map(Q,(t,alpha,X,F,L))
    assert hi*alpha<X and 1-X*X/4>F*F
    assert t*F*(1-Q('.17')**2/24)>L
    assert hi/Q('.996')+X < L
    assert (1+U+alpha)/(2*(1-U*U/8))<L
    print('alpha <= 1/4' if alpha==Q(1,4) else '1/4 < alpha < 9/20',': actual span factor >',L)
assert Q('.102')<Q('.2') and cos_lo(Q('.2'))>1/Q('1.074')
assert Q('.495')*Q('.102')/2<Q('.03')-Q('.03')**3/6

# Deficits and terminal perimeter checks.
from itertools import combinations
for pair in ((4,4),(4,5),(4,6),(5,5)):
    A=sum(pair)
    pivots=[(k,p) for k,t in enumerate(pair) for p in range(1,t-1)]
    chi=sum((t-1)//2 for t in pair)
    for i in range(2,6):
        masks=[z for z in combinations(pivots,i+1)
               if all((k,p+1) not in z for k,p in z)]
        if i>=chi:
            assert not masks
            continue
        assert masks
        surplus = 3+i-chi
        min_d = 3*A-25-i+surplus
        assert min_d=={((4,5),2):2, ((4,6),2):5, ((5,5),2):4,
                       ((5,5),3):4}[pair,i]
        print('orders',pair,'pins',i,'masks',len(masks),
              'lower bound for uncovered groups without cuts',min_d)

lo=Q('1.074')
assert 2*lo>1+12*Q('.086')
assert 2*lo>15*Q('.102')
c=Q('.262')
assert 2*(1+c-c*c/2-c**3/6)>Q('2.44')
assert lo**2-1>Q('.39')**2 and 2+2*Q('.39')>Q('2.44')*hi
for d in (lo,hi):
    assert Q('2.44')*d > 1+(10+2*pi)*(d-1)/Q('.968')
print('all order-22 perimeter margins: PASS')
