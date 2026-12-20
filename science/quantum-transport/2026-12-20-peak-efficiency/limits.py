"""Bracket efficiencies using the adjacent integer interval library."""
from pathlib import Path
from math import isqrt
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "2026-12-20-optimal-bias"))
from frontier import I, S, iv, log

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def root(y):
    return I(isqrt(y.l*S), isqrt(y.h*S)+1)


def limit(r, rho):
    s = 1-r
    if rho == '-1':
        return 1-root(r)
    if rho == '0':
        return s*s/(s+r*log(1/r))
    positive = not rho.startswith('-')
    sign = 1 if positive else -1
    scale = iv(rho)*sign

    def equations(a):
        b = root(s+r*a*a)
        x = log(scale*(1+a)/(sign*(1-a)))
        delta = log((b+r*a+s)/(b+r*a-s))
        w = 2/(a+b)
        return sign*(x-r*delta/s-w), s*w, x

    def residual(k):
        return equations(I(k,k))[0]

    lo, hi = ((S//100, S-10**12) if positive else (S+10**12, 100*S))
    assert residual(lo).h < 0 < residual(hi).l
    for _ in range(72):
        m = (lo+hi)//2
        y = residual(m)
        if y.h < 0:
            lo = m
        elif y.l > 0:
            hi = m
        else:
            break
    assert residual(lo).h < 0 < residual(hi).l
    _, voltage, x = equations(I(lo, hi))
    assert x.l > voltage.h > 0
    return voltage/x

def rounded(x, digits=12):
    unit = S//10**digits
    k = (x.l+unit//2)//unit
    assert k == (x.h+unit//2)//unit and x.h < S
    return '0.' + str(k).zfill(digits)


laws = ['-1', '-.9', '-.5', '0', '.5', '.9', '1']
print('TC/TH', *laws)
for name in ['.01', '.1', '.25', '.5', '.75', '.81', '.95', '.999']:
    r = iv(name)
    row = [limit(r, rho) for rho in laws]
    assert all(a.h < b.l for a,b in zip(row,row[1:]))
    assert row[-1].h < (1-r).l
    print(name, *map(rounded, row))
