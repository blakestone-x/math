"""Necessary two-lead heat limits in SI units. See README.md before using."""
from fractions import Fraction as F
from math import isqrt
from typing import NamedTuple

H = F('6.62607015e-34')
K = F('1.380649e-23')
E = F('1.602176634e-19')
PI_UP = F('3.141592653589794')
SCALE = 10**60


class Heat(NamedTuple):
    floor: F
    ceiling: F


def sqrt_lo(x):
    n = x*SCALE*SCALE
    return F(isqrt(n.numerator//n.denominator), SCALE)


def sqrt_hi(x):
    return sqrt_lo(x) + F(1,SCALE)


def outer_bounds(modes, hot_hi, cold_lo, power_lo, current_squared_lo,
                 hot_variance_lo=0, cold_variance_lo=0):
    """SI, outward rational interval or None for exclusion by power/current alone.

    modes = assumed common upper bound on spin-resolved mode counts at both leads.
    Inputs after temperatures are lower bounds on generated power in watts, the
    square of the time-averaged electric current and the two variances, in A^2.
    Only nonnegative power and closed records. Variances are those of conditional
    mean electric current rates. Never count detector or shot noise.
    """
    if type(modes) is not int or modes<1:
        raise ValueError("positive integer mode count required")
    args=(hot_hi,cold_lo,power_lo,current_squared_lo,hot_variance_lo,cold_variance_lo)
    if any(isinstance(x,(float,bool)) for x in args):
        raise ValueError("use decimal strings or fractions")
    hot,cold,p,i2,wh,wc=map(F,args)
    if not hot>cold>0 or min(p,i2,wh,wc)<0:
        raise ValueError("ordered positive temperatures and nonnegative lower bounds required")
    R=H/(E*E*modes)
    A=PI_UP**2*K*K*modes/(3*H)
    delta=hot-cold
    total=hot+cold
    cost=p+R*(i2+(wh+wc)/2)
    center=p/2+R*(wc-wh)/4
    disc=delta**2-4*cost/A
    if disc<0:
        return None
    root=sqrt_hi(disc)
    return Heat(center+cost*total/(delta+root),center+A*total*(delta+root)/4)


def screen(outer,heat_lo,heat_hi):
    """Classify calibrated electronic heat readings.
    For total heat use only the floor directly, never the electronic ceiling.
    """
    if any(isinstance(x,(float,bool)) for x in [heat_lo,heat_hi]):
        raise ValueError("use decimal strings or fractions")
    a,b=F(heat_lo),F(heat_hi)
    if a>b:
        raise ValueError("empty electronic heat interval")
    if outer is None:
        return "EXCLUDED_BY_POWER"
    if outer.floor>b:
        return "EXCLUDED_BELOW_FLOOR"
    if outer.ceiling<a:
        return "EXCLUDED_ABOVE_CEILING"
    return "INCONCLUSIVE"
