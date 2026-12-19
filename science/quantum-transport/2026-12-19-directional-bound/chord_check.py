"""Exact arithmetic certificate for the directional 18/5 upper bound.

All comparisons and subdivisions are rational. Floating-point display
is only for orientation. Requires standard-library Python 3.9+.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

S = 10**24
N = 2**28
TARGET = Q(18,5)


def up(n,d):
    return (n+d-1)//d


@lru_cache(None)
def exp_small(v):
    """Enclose exp(v) for 0 <= v <= 7 by the positive series."""
    v=Q(v)
    assert 0 <= v <= 7
    term=total=Q(1)
    for k in range(1,61):
        term *= v/k
        total += term
    return total,total+2*term*v/61


def power(v):
    l,u=exp_small(v)
    return v**3*l/(1+u)**2, v**3*u/(1+l)**2


def tanh_half(v):
    l=exp_small(v)[0]
    return (l-1)/(l+1)


@lru_cache(250000)
def negexp(u):
    """Enclose S*exp(-u/S^2) using (1-x/N)^N and (1+x/N)^(-N)."""
    assert 0 <= u <= 192*S*S
    lo=S-up(u,N*S)
    hi=up(N*S**3,N*S*S+u)
    for _ in range(28):
        lo=(lo*lo)//S
        hi=up(hi*hi,S)
    return lo,hi


def good_box(a,p,q,x,y,l,h,max_e):
    """Prove a strict bound on one (p to q, x to y, l to h) box.

    Except u in negexp(), fixed-point arguments use scale S.
    """
    alpha=max(a,(S*S-(S-a)*q)//a)
    beta=min(up(S*y,a),up((S-a)*q+a*y,S))
    gamma=max(p-up(S*y,a),a*(p-y)//S)
    A=negexp(x*l)[1]     # upper on exp(-x*l)
    B=negexp(S*h)[0]     # lower on exp(-l)
    C=negexp(p*l)[1]     # upper on exp(-p*l)
    assert 0<=B<=A<=S and 0<=C<=S and gamma>=0
    F=alpha*(S-B)
    G=beta*(A-B)
    H=gamma*max(0,B-C)
    # F(1+EA)(1+EC) - G(1+E)(1+EC) + H(1+E)(1+EA),
    # after adjustment for the common integer scale of A,B,C.
    c0=(F-G+H)*S*S
    c1=(F*(A+C)-G*(S+C)+H*(S+A))*S
    c2=F*A*C-G*S*C+H*S*A
    if c0<=0 or c0*S*S+c1*S*max_e+c2*max_e*max_e<=0:
        return False
    if c1<0 and c1*S+2*c2*max_e>0:
        return 4*c0*c2>c1*c1
    return True


def check_chord(a,v):
    hi=exp_small(v)[1]
    max_e=up(hi.numerator*S,hi.denominator)
    assert Q(1,2)<a<1 and (S*a).denominator==1
    a=int(a*S)
    stack=[(S,3*S,S//4,S,S//8,64*S)]
    leaves=0
    while stack:
        p,q,x,y,l,h=stack.pop()
        if good_box(a,p,q,x,y,l,h,max_e):
            leaves+=1
            continue
        lengths=[(q-p)*(l+h),(y-x)*(l+h),2*(h-l)*S]
        i=lengths.index(max(lengths))
        box=(p,q,x,y,l,h)
        j=2*i
        mid=(box[j]+box[j+1])//2
        assert box[j]<mid<box[j+1], (v,a,box)
        stack.append(box[:j]+(box[j],mid)+box[j+2:])
        stack.append(box[:j]+(mid,box[j+1])+box[j+2:])
    return leaves


def main():
    ref=power(Q(13,4))[0]
    assert tanh_half(Q(17,5))>Q(15,17)
    assert tanh_half(7)>Q(4,7)
    assert exp_small(2)[1]<9
    assert 2*(1+exp_small(7)[1]) < Q(1,4)*exp_small(4)[0]**4
    small=Q(9,8)
    assert (small/Q(5345,10000)**2)**9 < (small+1)**17
    # Bias endpoints in units of 1/40.
    boundaries=[0]+list(range(136,153))+[154,156,158,160,168,176,200,280]
    total=0
    for i,j in zip(boundaries,boundaries[1:]):
        lo=Q(i,40)
        hi=Q(j,40)
        ratio=power(lo)[1]/ref if i else Q(1)
        bound=(TARGET-2*ratio)/(TARGET+2*ratio)
        a=Q(isqrt((bound*10**10)//1),10**5)
        assert a>=Q(5345,10**4)
        coeff=2*(1+a*a)/(1-a*a)
        assert coeff*ratio<=TARGET
        leaves=check_chord(a,hi)
        total+=leaves
        print(f"({float(lo):5.3f},{float(hi):5.3f}]  a={float(a):.5f}  weighted={float(coeff*ratio):.7f}  boxes={leaves}")
    assert Q(38,3)*power(7)[1]/ref<TARGET
    print(f"{total} boxes certified. All ranges satisfy 18/5.")


if __name__=='__main__':
    main()
