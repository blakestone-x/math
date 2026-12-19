"""Exact checks for split.md. The decimal printout is informational."""
from fractions import Fraction as Q
from math import factorial, pi, sqrt


def derivative(z):
    lower = sum(z**i/factorial(i) for i in range(21))
    upper = lower + (z**21/factorial(21))/(1-z/22)
    assert z < 22
    return 3/z-(upper-1)/(upper+1), 3/z-(lower-1)/(lower+1)


def verify():
    if not __debug__:
        raise ValueError('Use assertions')
    l, u = derivative(Q(3243,1000))
    assert 0 < l < u < Q(1,1000)
    l, u = derivative(Q(3244,1000))
    assert -Q(1,1000) < l < u < 0
    e = Q(1,10**8)
    d = 2-3*e
    slopes = [0,e,2*e,Q(1)]
    intercepts = [0,e*e,-e*e,0]
    edges = [(0,3),(0,1),(0,2),(1,3),(2,3),(1,2)]
    targets = [Q(1,2),Q(1,3),Q(2,3),(1-e)/d,(1-2*e)/d,-1/(3*d)]
    caps = [353554,20,77,353554,353554,7]
    currents, moments, roots = [0]*4, [0]*4, set()
    for (i,j), q, cap in zip(edges,targets,caps):
        slope = slopes[j]-slopes[i]
        root = (intercepts[i]-intercepts[j])/slope
        roots.add(root)
        dx = (1+slopes[i])*root+intercepts[i]
        assert slope>0 and abs(dx)<2
        assert slope*abs(q)**3 < ((1-abs(dx)/2)*Q(cap,10**6))**2
        currents[i] += q
        currents[j] -= q
        moments[i] += q*root
        moments[j] -= q*root
    assert len(roots)==6 and not any(moments)
    assert currents==[Q(3,2),0,0,-Q(3,2)]
    pi_lower = Q(314159,100000)
    # Machin identity, lower alternating bound on atan(1/5)
    assert 16*sum(Q((-1)**k,(2*k+1)*5**(2*k+1)) for k in range(6))-Q(4,239)>pi_lower
    sqrt_lower = Q(547722,100000)
    assert sqrt_lower**2<30
    a = Q(1,6)
    # Square of R(a)/pi from the closed form.
    assert (1+a)**4*(1-a)*(3-2*a)**3/(64*6) == Q(49,972)**2*30
    lower = Q(999999,10**6)*Q(3,2)**3/Q(sum(caps),10**6)**2*Q(49,972)*pi_lower*sqrt_lower
    assert sum(caps)==1060766 and lower>Q(26017,10000)
    print("Exact fixed-state ratio >",lower,"> 2.6017")
    a = (21-sqrt(249))/32
    print("Split optimum, limiting ratio",a,3*pi/(8*sqrt(6))*(1+a)**2*sqrt(1-a)*(3-2*a)**1.5)


if __name__ == "__main__":
    verify()
