"""Exact arithmetic certificate for the temperature-dependent directional ceilings.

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



def up(n,d):
    return (n+d-1)//d


@lru_cache(None)
def exp_small(v):
    """Enclose exp(v) for 0 <= v <= 8 by the positive series."""
    v=Q(v)
    assert 0 <= v <= 8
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
    assert 0 <= u <= 768*S*S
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


def check_chord(a,v,num,den):
    hi=exp_small(v)[1]
    max_e=up(hi.numerator*S,hi.denominator)
    assert Q(424,1000)<=a<1 and (S*a).denominator==1
    a=int(a*S)
    stack=[(S,4*S,S//8,S,S//10000,96*S)]
    leaves=0
    while stack:
        p,q,x,y,l,h=stack.pop()
        if good_box(a,p,q,x,y,l,h,up(max_e*negexp((p*l*num)//den)[1],S)):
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
    assert tanh_half(Q(69,20))>Q(20,23)
    assert tanh_half(8)>Q(4,8)
    assert exp_small(2)[1]<9
    assert 2*(1+exp_small(8)[1]) < Q(1,8)*exp_small(4)[0]**3
    assert 1-2/(1+Q(424,1000))**2>Q(53,10000)
    assert Q(424,1000)**2>Q(1,8)
    assert Q(424,1000)*4>1+Q(424,1000)
    rows=[(2,1,288),(1,1,294),(2,3,300),(1,2,308),(1,3,318),(1,5,330),(1,9,340)]
    grid=[0,69,71,73,76,80,90,100,120,160]
    total=0
    for num,den,tgt in rows:
        target=Q(tgt,100)
        print('T_H/T_C <=',1+Q(den,num),'target',target)
        subtotal=0
        for i,j in zip(grid,grid[1:]):
            lo,hi=Q(i,20),Q(j,20)
            ratio=power(lo)[1]/ref if lo else Q(1)
            boundary=(target-2*ratio)/(target+2*ratio)
            a=Q(isqrt((boundary*10**10)//1),10**5)
            assert a>=Q(424,1000)
            coeff=2*(1+a*a)/(1-a*a)
            assert coeff*ratio<=target
            leaves=check_chord(a,hi,num,den)
            subtotal+=leaves
            print(f"({float(lo):5.3f},{float(hi):5.3f}]  a={float(a):.5f}  weighted={float(coeff*ratio):.7f}  boxes={leaves}")
        assert 14*power(8)[1]/ref<target
        print(subtotal,'boxes for this temperature range.')
        total+=subtotal
    print(total,'boxes verified across all temperature ranges.')


if __name__=='__main__':
    main()
