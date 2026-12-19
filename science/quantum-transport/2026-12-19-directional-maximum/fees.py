"""Rational fees for the directional compact exterior.

Inputs lo, hi in thousandths of v. A price vector z=(t,lambda,m,s,r)
is scaled by 10**4. Return the whole-cell fee and endpoint base fee,
each rounded up at scale 10**7. C++ adds the endpoint x cost separately.
"""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Run Python without -O.")

S = 10**4
def fee(lo,hi,n,z):
    t,l,m,s,r=[Q(k,S) for k in z]
    assert 0<=lo<hi<=20000 and 0<=l<=Q(1,5)
    assert n>=10 and 1000%(2*n)==0 and lo%2==hi%2==0
    assert Q(1,4)<=m<=2 and -1<=s<=0 and abs(t)+abs(r)<=3
    assert 2*abs(t)<=4*m and abs(t)<=1
    for w in (-(l+s)/m,-s/m):
        assert Q(1,2)<=w<=2
    lo=Q(lo,1000);hi=Q(hi,1000)
    assert abs(r)+abs(t)<=14*m
    assert max(abs((1-l)*v-r) for v in (lo,hi))+abs(t)<=14*m
    dv=hi-lo
    dx=Q(1,n)
    assert dv+dx<2 and dx<1
    nu=max(l,abs(l+s))
    sigma=max(l,abs(s))
    mH=max(hi,max(abs((1+s)*lo-r),abs((1+s)*hi-r))+abs(t))
    mC=max((1-l)*hi,abs(r)+abs(t))
    cH=max(2*l,abs(2*l+2*s+m))
    cC=max(l,abs(m+s))
    h=mH+Q(7,5)*cH+(1-l)*dv+nu*dx
    c=mC+Q(7,5)*cC+(1-l)*dv+sigma*dx
    hot=2/(1-(dv+dx)/2)
    cold=1/(1-dx)
    err=((dv**2*(1-l+h/4)+dx**2*(nu+h/4))*hot
            +dx**2*(2*sigma+c)*cold)/8
    def price_cost(value):
        return -(-(10**7*(l*Q('1.5209252')+value+Q('0.00002')))//1)
    return price_cost(err),price_cost(dv**2*(1-l+h/4)*hot/8)


def check_constants():
    # Bound exp(-1/1000) by alternating partial sums.
    term = val = Q(1)
    for k in range(1,8):
        term *= Q(-1,1000*k)
        val += term
    q = 999000499833374991
    assert Q(q,10**18) < val < val-term < Q(q+1,10**18)

    # Elementary exponential bounds via positive Taylor sums.
    def reciprocal(x):
        t = s = Q(1)
        for i in range(1,100):
            t *= x/Q(i)
            s += t
        return 1/s
    assert 2*reciprocal(Q("0.7"))<1
    # Four lead-probe contacts in both tails plus direct and internal.
    tails = (16*(2*reciprocal(19)+(28+4*66)*reciprocal(22))
             + 40*reciprocal(32) + 80*reciprocal(20))
    # Clipping of the four lead-probe contacts and all external rounding.
    grid = 128*(4*240*reciprocal(24) + (4*340+100)*Q(4,10**13))
    assert tails+grid < Q("0.000006362") < Q("0.00002")
    print("Tail and arithmetic charge below 0.00002", float(tails+grid), flush=True)


if __name__ == "__main__":
    check_constants()
