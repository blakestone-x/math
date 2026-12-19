"""Integer enclosures for the all-order switch formula. Python 3.11+."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

S = 10**125
TERMS = 48

def up(a,b):
    return -((-a)//b)


def atan(x):
    v = sum(F((-1)**j, (2*j+1)*x**(2*j+1)) for j in range(96))
    return v, v+F(1,193*x**193)


al,ah = atan(5)
bl,bh = atan(239)
PI_L,PI_H = int(S*(16*al-4*bh)), int(S*(16*ah-4*bl))+1


def argument(n):
    """Return X=pi*sqrt(2n) and q=exp(-X), enclosed in units of 1/S."""
    assert type(n) is int and n>=2
    xl = isqrt(2*n*PI_L**2)
    xh = isqrt(2*n*PI_H**2)+1
    a = 1
    while xh>a*S:
        a *= 2
    # Positive Taylor series for exp(X/a), with an upper geometric tail.
    lo = hi = term0 = term1 = S
    for j in range(1,100):
        term0 = term0*xl//(S*a*j)
        term1 = up(term1*xh,S*a*j)
        lo += term0
        hi += term1
    hi += 2*up(term1*xh,S*a*100)
    ql,qh = S*S//hi,up(S*S,lo)
    while a>1:
        ql,qh = ql*ql//S,up(qh*qh,S)
        a //= 2
    assert 0<=ql<=qh<S//500
    return xl,xh,ql,qh


@lru_cache(maxsize=None)
def bounds(n):
    """Enclose R_n in integer units of 1/S."""
    xl,xh,ql,qh = argument(n)
    pl=ph=hl=hh=S
    gl=gh=0
    for j in range(1,TERMS+1):
        pl,ph = pl*ql//S,up(ph*qh,S)
        b = 24*sum(d for d in range(1,j+1,2) if j%d==0)
        hl += b*pl
        hh += b*ph
        gl += j*b*pl
        gh += j*b*ph
    # Both tails bounded by sum 24 j^3 q^j, with ratio at most 8/500.
    tail=48*(TERMS+1)**3*up(ph*qh,S)
    hh+=tail
    gh+=tail
    lo=(hl*S-xh*gh)*S//(hh*hh)
    hi=up((hh*S-xl*gl)*S,hl*hl)
    assert 0<lo<=hi<=S+10**10
    return lo,hi


# Independently certified lower endpoints from the polynomial enclosures.
# Each interval width is 10^(-20).
OLD = [
69813170079773183076,90689968211710892529,96737406863724834379,
98730731959074805489,99464903294354899162,99759727488730479859,
99886472152010022865,99944046600660983604,99971421119100476198,
99984948204945421067,99991857640704423250,99995490145143738052,
99997449018927676217,99998529527290539897,99999137751580850318,
99999486463880580510,99999689755717288926,99999810094360287135,
99999882336224104398]


def first_order(digits):
    """Use strict monotonicity to certify the first integer n with loss <=10^-digits."""
    if type(digits) is not int or not 1<=digits<=100:
        raise ValueError("Use budget.py for rational tolerances outside 1e-1 through 1e-100.")
    target=S-10**(125-digits)
    lo,hi=1,2
    while bounds(hi)[0]<target:
        hi*=2
    while lo+1<hi:
        n=(lo+hi)//2
        a,b=bounds(n)
        if a>=target:
            hi=n
        elif b<target:
            lo=n
        else:
            raise ArithmeticError("Increase precision")
    assert bounds(hi)[0]>=target and (lo==1 or bounds(lo)[1]<target)
    return hi


if __name__=='__main__':
    for n,v in enumerate(OLD,2):
        lo,hi=bounds(n)
        assert v*10**105<lo<=hi<(v+1)*10**105
        assert hi-lo<10**12
    print("PASS all 19 polynomial intervals, orders 2 through 20")
    for d in [1,2,3,4,5,6,9,12,15,20,30,40,60,80,100]:
        n=first_order(d)
        print(f"loss 1e-{d}   scalar order {n}, switch determinant budget {2*n}")
