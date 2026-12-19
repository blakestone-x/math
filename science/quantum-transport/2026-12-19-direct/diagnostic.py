"""Numerical challenges to the frontier and time-sharing proofs. Requires mpmath."""
import mpmath as mp
mp.mp.dps=110
R=mp.mpf
exp=mp.exp
L=lambda v:mp.log1p(exp(-v))
D=lambda v:-mp.polylog(2,-exp(-v))
f=lambda v:1/(1+exp(v))
def root(fn):
    return mp.findroot(fn,(R('1.14'),R('3.25')),solver='bisect',maxsteps=375,
                       tol=R('1e-101'))


def setting(r,t):
    s=1-r
    c=s*t
    A=1/t
    B=1+(A-1)/r
    def slope(z):
        return ((s+c*r)*L(z)-(s-c)*z*f(z)-L(A*z)+r*(1-c)*L(B*z))
    v=root(slope)
    I=s*L(v)-L(A*v)+r*L(B*v)
    Q=s*v*L(v)+(1-r*r)*D(v)-A*v*(L(A*v)-r*L(B*v))-D(A*v)+r*r*D(B*v)
    return v,s*v*I,Q


def gap(r,t):
    v,P,Q=setting(r,t)
    s=1-r
    def Qstep(z):
        return s*z*L(z)+(1-r*r)*D(z)
    b=mp.findroot(lambda x:Qstep(x)-Q,v)
    c0=s*(b*f(b)-L(b))/(b*f(b)+r*L(b))
    gain=P-s*s*b*L(b)
    scale=c0*exp(-s*b/c0)
    assert gain>0 and abs(gain/scale-1)<R('0.15')
    print('ratio',r,'price/Carnot',t,'excess',mp.nstr(gain,10),'excess / equivalent',mp.nstr(gain/scale,18))


def check():
    ratios=list(map(R,('.001','.05','.25','.5','.88','.99','.9999')))
    prices=list(map(R,('.05','.13','.3','.55','.69','.92','.99','.999')))
    last=[R(0)]*len(prices)
    for r in ratios:
        old=R(0)
        previous=R(1)
        for i,t in enumerate(prices):
            v,P,Q=setting(r,t)
            assert max(last[i],old)<v<R('3.244') and 0<Q<previous and 0<P<(1-r)*Q
            old=last[i]=v
            previous=Q
    print('PASS',len(ratios)*len(prices),'settings, increasing scaled bias in both coordinates and decreasing heat')
    for r in map(R,('.1','.5','.9')):
        for t in map(R,('.05','.02','.01')):
            gap(r,t)


def raw(v,upper,height):
    # Full-line definition in physical energy at T_H=2 and T_C=1.
    density=lambda E:height*(f(E/2)-f(E-v))
    I=mp.quad(density,[2*v,upper])
    H=mp.quad(lambda E:E*density(E),[2*v,upper])
    return v*I,H


if __name__=='__main__':
    assert __debug__
    check()
    v,b=R('2.43934474'),R('3.71756353')
    p,q=raw(v,2*v*R('1.5611037105'),R('.5'))
    u,w=raw(b,mp.inf,1)
    a=(R('.185')-q)/(w-q)
    power=p+(u-p)*a
    print('Two-setting power, step share',mp.nstr(power,22),mp.nstr(a,22))
    assert R('.06812326819863')<power<R('.06812326819864')
    assert R('.37756618088831')<a<R('.37756618088832')
