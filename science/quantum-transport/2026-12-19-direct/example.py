"""Exact comparisons at T_H=2, T_C=1, with total variation at most 1."""
import sys
from pathlib import Path
from fractions import Fraction as R
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-matched-heat'))
from heat_intervals import Box,positive

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
Q=R('.185')


def span(x):
    return Box(x,x)


def fields(lo,hi):
    return [Box(y.lo,x.hi) for x,y in zip(positive(lo),positive(hi),strict=True)]


def moments(lo,hi,c,step):
    # The step transmits fully. The finite window transmits one half.
    v=Box(lo,hi)
    f,L,D=fields(lo,hi)
    P=v*L
    heat=2*P+3*D
    slope=(1+c)*L-(1-2*c)*v*f
    if step:
        return P,heat,slope
    A=1/(2*c)
    B=1/c-1
    _,l1,d1=fields(A*lo,A*hi)
    _,l2,d2=fields(B*lo,B*hi)
    p=v*(L-2*l1+l2)/2
    q=(heat-v*(2*l1-l2)/c-4*d1+d2)/2
    return p,q,(slope-2*l1+(1-c)*l2)/2


def root(c,step):
    # Unique maximizer from direct.md. Make no assumption about tails
    # based on the initial endpoints alone.
    a,b=R(1),R(6)
    def d(x):
        return moments(x,x,c,step)[2]
    assert d(a).lo>0>d(b).hi
    for _ in range(60):
        x=(a+b)/2
        u=d(x)
        if u.lo>0:
            a=x
        else:
            assert u.hi<0
            b=x
    return a,b


def at_max(c,step,left=R(0),right=None):
    l,h=root(c,step)
    if left>h:
        l=h=left
    elif right is not None and right<l:
        l=h=right
    else:
        # The full maximum also bounds an interval touching its bracket.
        pass
    P,H,_=moments(l,h,c,step)
    return P,H,P-c*H


def cap(c,left=R(0),right=None):
    # Common upper for all settings with the given bias range and this cap.
    return max(at_max(c,k,left,right)[2].hi for k in (True,False))+c*Q


def crossing(y):
    c=1/(2*(1+y))
    p,q,g=at_max(c,False)
    u,w,h=at_max(c,True)
    return h-g,(p,q,u,w)


def print_box(label,a,b,d=14):
    def fixed(x):
        n=10**d
        return f'{x//n}.{x%n:0{d}d}'
    print(label,fixed((a*10**d).__floor__()),fixed((b*10**d).__ceil__()))

if __name__=="__main__":
    # Bracket the crossing by opposite, strictly certified signs.
    l,h=R('.5611037105'),R('.5611037106')
    low,high=crossing(l),crossing(h)
    assert low[0].hi<0<high[0].lo
    for j,label in [(1,'lower heat endpoint'),(3,'upper heat endpoint')]:
        print_box(label,low[1][j].lo,high[1][j].hi)
    assert high[1][1].hi<Q<low[1][3].lo

    # One price per voltage interval. The last interval is unbounded.
    cuts=[R(i,100) for i in (0,267,303,335,370)]+[None]
    prices=list(map(R,('.295932366224','.31','.32','.33','.3355871873')))
    bounds=[cap(c,x,y) for c,x,y in zip(prices,cuts[:-1],cuts[1:],strict=True)]
    print('static uppers',*[float(x) for x in bounds])
    hi=max(bounds)
    # Choose the half-height window at a slightly lower price than the heat-matching one with heat just above
    # the cap. Scaling transmission down to match Q preserves TV<=1.
    c=R('.295932366224')
    P,H,_=at_max(c,False)
    assert H.lo>Q
    lo=Q*P.lo/H.hi
    print_box('static optimum',lo,hi)
    assert R('.06762751549')<lo<hi<R('.06762751553')

    # An explicit pair of rational biases and windows suffices.
    c=1/(2*(1+l))
    v,b=R('2.43934474'),R('3.71756353')
    p,q,_=moments(v,v,c,False)
    u,w,_=moments(b,b,c,True)
    assert 0<q.hi<Q<w.lo
    alpha=(Q-q)/(w-q)
    assert 0<alpha.lo<alpha.hi<1
    mix=p+(u-p)*alpha
    top=cap(c)
    print_box('fraction of time at full step',alpha.lo,alpha.hi)
    print_box('time-sharing optimum',mix.lo,top)
    print_box('relative gain',mix.lo/hi-1,top/lo-1)
    assert R('.06812326819')<mix.lo<top<R('.06812326822')
    assert mix.lo/hi-1>R('.00733063') and top/lo-1<R('.00733064')
    print('PASS uniform static comparison, crossing and fixed two-setting gain')
