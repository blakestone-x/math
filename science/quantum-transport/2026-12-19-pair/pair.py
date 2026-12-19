"""Enclose the second inverse temperature using the matched saddle certificate."""
from single_band import Box, fixed, power, proposal, residual, S
from matched_saddle import terms,v0,t0,s0,d0,e0
if not __debug__:raise RuntimeError('Run with assertions enabled.')
rad=fixed('.0000002')
v,t,s,d,e=[a+Box(-rad,rad) for a in (v0,t0,s0,d0,e0)]
def shift(x,w):
    lo=Box(proposal(x.h/S,w.l/S)-10**15)
    hi=Box(proposal(x.l/S,w.h/S)+10**15)
    assert residual(Box(x.h),Box(w.l),lo).h<0,(x,w,lo)
    assert residual(Box(x.l),Box(w.h),hi).l>0,(x,w,hi)
    return Box(lo.l,hi.h)
def sign(x):
    return terms(v,t,s,d,e,(Box.of(x)-v)/2)[0]
assert sign('2.846').h<0 and sign('2.848').l>0
assert sign('16.08').l>0 and sign('16.10').h<0
assert t.l>fixed('.2157') and t.h<fixed('.216')
assert s.l>fixed('-.3355') and s.h<fixed('-.3352')
print('Direct x endpoints within [2.846,2.848] and [16.08,16.10]',flush=True)
def add(x):
    val=Box.of(0)
    coeff=Box.of(0)
    for a,r,offset in (((x+v)/2,t,d),(x,s,e)):
        ell=shift(a,r*a+offset)
        z=a+ell
        j=1/(1+power(a))-1/(1+power(z))
        k=(z-x*Box.of('.57'))*j
        val+=k*z
        coeff+=k*x
    return val,coeff
def integrate(n):
    a=b=Box.of(0)
    assert S%n==0 and n%500==0
    for i in range(-32*n,32*n):
        if 1000*i>=2848*n and 1000*(i+1)<=16080*n:
            continue
        x=Box(i*(S//n),(i+1)*(S//n))
        u,w=add(x)
        if 1000*(i+1)>2846*n and 1000*i<16100*n:
            u=Box(min(0,u.l),max(0,u.h))
            w=Box(min(0,w.l),max(0,w.h))
        a+=u
        b+=w
    a=a/n; b=b/n
    for q,sgn in [('.755',1),('.8',-1)]:
        J=a-Box.of(q)*b
        print('Inverse temperature',q,'compact integral',J,flush=True)
        assert (sgn*J).l>fixed('.001')
integrate(1000)
