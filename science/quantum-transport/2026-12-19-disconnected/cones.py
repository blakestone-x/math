"""Finite cross-checks for the four-bin rule, plus the strict endpoint inequalities."""
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent/'2026-12-19-support'))
from single_band import Box, S, fixed, residual, proposal
from matched_saddle import v0, t0, s0, d0, e0

if not __debug__:
    raise RuntimeError('Keep assertions enabled')
r = fixed('.0000002')
v, t, s, d, e = [a+Box(-r, r) for a in [v0,t0,s0,d0,e0]]
X0, X1 = Box.of('2.86'), Box.of('15.2')
zH = -d/t
xH = 2*zH-v
xC = e/(-s)


def chord(x, q, z, m):
    return z+Box.of(m)*(x-q)


assert (chord(X0,xH,zH,'.5')-chord(X0,xC,xC,'.90')).l > 0
assert (chord(X1,xC,xC,'.6645')-chord(X1,xH,zH,'.56')).l > 0


def point(x, hot):
    a = (x+v)/2 if hot else x
    w = t*a+d if hot else s*a+e
    lo = Box(proposal(a.h/S,w.l/S)-10**15)
    hi = Box(proposal(a.l/S,w.h/S)+10**15)
    assert residual(Box(a.h), Box(w.l), lo).h < 0
    assert residual(Box(a.l), Box(w.h), hi).l > 0
    return a+Box(lo.l,hi.h)


for x, sign in [(Box.of('2.925'),1), (Box.of('15.735'),-1)]:
    for p in ['.6645','.90']:
        assert (sign*(point(x,True)-chord(x,xC,xC,p))).l > 0
    for p in ['.5','.56']:
        assert (sign*(chord(x,xH,zH,p)-point(x,False))).l > 0
print("Endpoint inequalities passed")

def lines(hot):
    start = xH if hot else xC
    left, mid, right = [], [], []
    for i in [*range(-48,12), *range(65,97)]:
        x = Box.of(i)/4
        z = point(x,hot)
        if i > 12:
            right.append((x,z))
        elif x.h < start.l:
            left.append((x,z))
        else:
            assert x.l > start.h
            mid.append((x,z))
    for u,f in mid:
        for x,z in left+right:
            slope = (z-f)/(x-u) if x.l>u.h else (f-z)/(u-x)
            assert (slope.l>fixed('.5') and slope.h<fixed('.56')) if hot else (
                slope.l>fixed('.57') and slope.h<fixed('.90'))
            yield f-slope*u,slope


hot, cold = list(lines(True)), list(lines(False))
print('Test chords per lead',len(hot),len(cold))
low,high = X1.h,X0.l
for (a,b),(c,g) in product(hot,cold):
    assert (g-b).l > fixed('.01')
    x = (a-c)/(g-b)
    low,high = min(low,x.l),max(high,x.h)
    assert X0.h < x.l <= x.h < X1.l
print('Test intersections',len(hot)*len(cold))
print('Union enclosed by thousandths',low*1000//S,-(-high*1000//S))
