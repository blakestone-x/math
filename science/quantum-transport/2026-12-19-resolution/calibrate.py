"""Exact rational checks for resolution.md. Python 3.11+, no third-party packages.

The optional first argument is the parent folder of the matched-heat
and elliptic releases. Decimal seeds are used only as rational inputs.
Every bound is verified before printing. Do not disable assertions.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled')
source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent
sys.path.insert(0,str(source/'2026-12-19-matched-heat'))
sys.path.insert(0,str(source/'2026-12-19-elliptic'))
from heat_intervals import Box, box, positive
from budget import loss


def sqrt(x):
    x = box(x)
    assert x.lo>0
    scale = 10**32
    a = isqrt((x.lo*scale**2).__floor__())
    b = 1+isqrt((x.hi*scale**2).__floor__())
    return Box(F(a,scale),F(b,scale))


def f(x):
    x = box(x)
    def value(t):
        return positive(t)[0] if t>=0 else 1-positive(-t)[0]
    return Box(value(x.hi).lo,value(x.lo).hi)


def density(q):
    return q*(1-q)


def root(seed, derivative, width=F('1e-11')):
    a, b = F(seed)-width, F(seed)+width
    assert derivative(box(a)).lo > 0 > derivative(box(b)).hi
    return Box(a,b)


@lru_cache(None)
def shift(v):
    # Find the unique thermal displacement t maximizing k_v(-t).
    assert type(v) is F and v>0
    a,b = v,4*v/3
    for _ in range(54):
        t = (a+b)/2
        H,C = f(v-t/2), f(v-t)
        sign = t*(density(C)-density(H)/2)-(C-H)
        if sign.lo>0:
            a = t
        else:
            assert sign.hi<0
            b = t
    return Box(a,b)


def multiplier(v):
    # t(v) increases. At its root the derivative of the sign expression
    # in v is t(g'_C-g'_H/2)+g_C-g_H > 0, since 0<t-v<v-t/2.
    t = Box(shift(v.lo).lo,shift(v.hi).hi)
    H,C = f(v-t/2),f(v-t)
    p = 2*(C-H)/(t*density(f(v)))
    slope = v*(1-2*f(v)+(density(H)-density(C))/(C-H))
    return t,p,slope


def power(v):
    return v*v*v*density(f(v))


ideal = root('3.2436373502',lambda v:3-v*(1-2*f(v)))
M = power(ideal)
t,p,_ = multiplier(ideal)
t.inside('4.15009593','4.15009594')
p.inside('6.33518397','6.33518399')
print('PASS ideal v within 1e-11 of 3.2436373502, t in (4.15009593,4.15009594)')
print('PASS thermal multiplier in (6.33518397,6.33518399)')


def critical(eta,seed,lower,upper):
    eta = F(eta)
    def derivative(v):
        _,p,z = multiplier(v)
        return 2-eta*p*z/(1+eta*(p-1))
    v = root(seed,derivative)
    _,p,_ = multiplier(v)
    limit = v/(2*sqrt(1+eta*(p-1)))
    limit.inside(lower,upper)
    print('PASS tail budget', eta, 'critical S0 in', (lower,upper))


critical('1','2.484103147657','0.67991394','0.67991395')
critical('.01','5.719664519061','2.26587003','2.26587004')


def optimize(S, seed, rms):
    S = F(S)
    def evaluate(v):
        _,p,slope = multiplier(v) if rms else (0,box(1),box(0))
        L = S*S*p/(v*v)
        L.inside('0','0.25')
        u = (3+sqrt(9-32*L))/8
        variance = u*(1-u)-L
        G = power(v)*16*sqrt(3)*u*sqrt(variance)/(9*M)
        derivative = 3-v*(1-2*f(v))-L*(slope-2)/(2*variance)
        return derivative,G,u,sqrt(variance)
    v = root(seed,lambda x:evaluate(x)[0])
    return evaluate(v)[1:]


def factor(n):
    return box(1) if n is None else 1-Box(*loss(n))


G,u,sd = optimize('.5','2.919926372482',True)
G.inside('.57914385','.57914387')
u.inside('.64030785','.64030787')
sd.inside('.29973358','.29973360')
(2*factor(2)*G).inside('.808','.809')
(2*factor(3)*G).inside('1.050450','1.050452')
print('PASS S0=0.50, G in (.57914385,.57914387), mean and width checks')
print('PASS direct ratios d=4 in (.808,.809), d=6 in (1.050450,1.050452)')

# Two rational S values 1e-7 apart, each with a supplied center for
# bracketing the unique optimal operating bias by derivative signs.
rows = [
 (2, True,'0.4146907','3.030434521818','3.030434410258'),
 (2,False,'1.1314756','3.839005686800','3.839005794666'),
 (3, True,'0.5150186','2.896784875851','2.896784717421'),
 (3,False,'1.5072654','4.305610994046','4.305611132981'),
 (4, True,'0.5327254','2.867760886249','2.867760716632'),
 (4,False,'1.5870619','4.418637893819','4.418638038094'),
 (6, True,'0.5397297','2.855713219916','2.855713045485'),
 (6,False,'1.6203530','4.467019152004','4.467019298372'),
 (None, True,'0.5410412','2.853419465587','2.853419290226'),
 (None,False,'1.6267084','4.476333802701','4.476333949459')]
for n,rms,lo,left,right in rows:
    hi = F(lo)+F('1e-7')
    a = 2*factor(n)*optimize(lo,left,rms)[0]
    b = 2*factor(n)*optimize(hi,right,rms)[0]
    assert b.hi<1<a.lo
    print('PASS n=%4s %-6s parity in (%s, %s + 1e-7)'%(n,'RMS' if rms else 'fixed',lo,lo))
