"""Interval proof of the optimized smooth-weight bound. Requires python-flint."""
from flint import arb as R, ctx
if not __debug__:raise RuntimeError("enable assertions")
ctx.prec = 160
def u(t):
    return t*(1-t)
def C(r):
    return (1-r)*u(r)**2
def central(s,b):
    d=R(1)/2-s
    A=(2-b)/8
    D=1+5*b/2
    h=(A+D*d*d).sqrt()
    p=(D+4*A).sqrt()
    J=4*(p*d/h).atanh()/p
    K=(d*(D/A).sqrt()).asinh()/D.sqrt()
    return J/4-5*K/4+d/(4*h), u(s)**2*h, (A+D/4)*J-D*K
def J3(t):
    x=1-2*t
    return 8*x/(1-x*x)**2+12*x/(1-x*x)+12*x.atanh()
def a(t,r):
    v=lambda z:z**4/2-2*z**5/5
    return (u(r)**2+2*C(r)**2*(J3(r)-J3(t))-v(t)+v(r))/u(t)**2
def midpoint_bound(r,s,b):
    return (r.log()+C(r)*(J3(r)-J3(s))+central(s,b)[2])/2-3*R(2).log()

sa,sb=R('.1874016008'),R('.1874016010')
ra,rb=R('.17310783'),R('.17310785')
ba,bb=R('1.55969842'),R('1.55969843')
r,s,b=ra.union(rb),sa.union(sb),ba.union(bb)
# For each s solve the stationarity condition for b, then slope matching for r.
assert central(sb,ba)[0]>0 and central(sa,bb)[0]<0
assert C(ra)<central(s,b)[1]<C(rb)
for index,(z,b0,b1,r0,r1) in enumerate([
 (sa,'1.5596984245118','1.5596984245121','.1731078380367','.1731078380370'),
 (sb,'1.5596984234186','1.5596984234189','.1731078381561','.1731078381564')]):
    b0,b1,r0,r1=map(R,[b0,b1,r0,r1])
    assert ba<b0<b1<bb and ra<r0<r1<rb
    print(central(z,b0)[0],central(z,b1)[0])
    assert central(z,b0)[0]>0 and central(z,b1)[0]<0
    bz=b0.union(b1)
    assert C(r0)<central(z,bz)[1]<C(r1)
    diff=a(z,r0.union(r1))-(R(1)/2+bz*(R(1)/2-z))
    print('endpoint value mismatch',diff)
    assert diff<0 if index==0 else diff>0
# Concavity inside the free arc.
for i in range(16):
    t=ra+(sb-ra)*R(i).union(R(i+1))/16
    h2=C(r)**2/u(t)**4
    value=a(t,r)
    slope=2*((1-2*t)*value+t*t-h2)/u(t)
    neg_second=(8*(1-2*t)*h2/u(t)+4*(t-value)-3*(1-2*t)*slope)/u(t)
    assert neg_second>0
bound=midpoint_bound(r,s,b)
print('optimized lower endpoint',bound)
assert R('-2.581853')<bound<R('-2.581852')

print('margin over lower cutoff',(bound+R('2.581853')).lower())
print('margin under upper cutoff',(-R('2.581852')-bound).lower())
