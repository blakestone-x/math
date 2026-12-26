"""Rational finite reconstruction from Theorem 2, Python 3.10+, standard library.

recover(delta, T, readings, E) returns two lists (clipped, full) of
(p-coordinate, mass) pairs. Use p=x/(1+x), with p=1 for infinity.
The first bin excludes delta. All bins include the right endpoint except
the last bin, which excludes T. E is the total absolute error budget.
"""
from fractions import Fraction as F


def recover(delta, T, readings, E=0):
    delta, T, E = map(F, (delta, T, E))
    data = [max(F(0), F(v)) for v in readings]
    n = len(data)
    if not (n and T >= 2 and 0 < delta <= F(1, 2) and E >= 0):
        raise ValueError("invalid horizon, start, data length or error budget")
    h = (T-delta)/n
    if h > delta/2:
        raise ValueError("mesh must be at most delta/2")
    if T*E > 1:
        return [(F(0), F(1))], [(F(0), F(1))]
    rho = h*h/T**3
    b = 4000/T
    # g[k] counts mass in units of rho at t_(i+1+k) before step i.
    g = []
    for y in reversed(data):
        b = b/(1+h*b/2)+y
        cap = (b+E)//rho
        size = len(g)
        # Prediction in units of rho, truncated before T. Integer convolution.
        conv = [0]*size
        for j, v in enumerate(g):
            if v:
                for k in range(size-j):
                    conv[j+k] += v*g[k]
        # Cell zero is newly added. The final reading at T drops out of
        # the predictor but is included in the scalar mass bound.
        levels = [0]
        total = born = 0
        obs, scale = y/rho, h*rho/2
        for j in range(size):
            total += g[j]
            born += conv[j]
            value = total + obs - scale*born
            levels.append(max(0, min(cap, value//1)))
        levels.sort()  # floor and scalar clipping commute with sorting
        g = [v-u for u,v in zip([0]+levels, levels)]
    xs = [j*h for j in range(n)]
    weights = [min(x*x, F(1)) for x in xs]
    z = 1-sum(x*(1-w)*k*rho for x,w,k in zip(xs,weights,g))
    clipped = []
    left = F(1)
    if z > 0:
        for x,w,k in zip(xs,weights,g):
            mass = min(left,x*w*k*rho/z)
            if mass:
                clipped.append((x/(1+x),mass))
                left -= mass
    R = T-delta
    if left:
        clipped.append((R/(1+R),left))
    full = [(p+1/(2*(1+T)),m) for p,m in clipped]
    return clipped,full
