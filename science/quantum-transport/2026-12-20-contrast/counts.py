"""Exact inequalities for a two-scale test with arbitrary predictable probes."""
from fractions import Fraction as F
from math import factorial,ceil
import sys

def screen(values):
    if len(values)!=2026 or any(type(x) is not int or abs(x)>33993 for x in values):
        raise ValueError("Expected 2026 consecutive signed counts within range")
    S=[0]
    for v in values:S.append(S[-1]+v)
    high=max(values)
    low=min(S[i+400]-S[i] for i in range(1627))
    return high,low,high>=10193 and low<=7133

def verify():
    if not __debug__:raise RuntimeError("Use assertions")
    D=13500000
    unit=F("1.380649e-23")/F("6.62607015e-34")
    duration=F(D,656)/unit
    assert F("0.9876e-6") < duration < F("0.9877e-6")
    assert 2026*duration>=F(".002")
    assert 2*duration < F(".002278e-3") and 401*duration < F(".397214e-3")
    n0,n2=D*F(".001834"),D*F(".000684")
    assert (n0,n2)==(24759,9234)
    def exp_low(x):
        return sum(x**i/factorial(i) for i in range(70))
    def exp_high(x):
        return exp_low(x)+x**70/factorial(70)/(1-x/71)
    a,b=F(".004"),F(".0041")
    assert 1/(1+exp_high(F('5.501'))) > a
    assert 1/(1+exp_low(F('5.499'))) < b
    assert 1/(1+exp_low(F('6.499'))) < F(".00151")
    assert n0*b+n2*F(".00151")<116
    assert 2*D*F("1e-7")<3
    assert 9*F(22,7)/(8*n0*a*(1-b))<F(".19")**2
    print("duration 0.9876 to 0.9877 microseconds")
    print("trials per band",n0,n2,"lead mean below 116")
    print("fixed-bin probability within 1e-7 below 0.19")
    # Tail on one block. All means are in signed count units.
    for n,z,s in [(1,9585,10193),(1,10800,10192),(400,8910,7133),(400,5400,7134)]:
        d=abs(s-z)
        V=z+232*n
        t=F(d)/(V+F(d,3))
        g=t*t/(2*(1-t/3))
        assert 0<g<t<1
        exponent=t*d-g*V
        assert exponent>15
        print("block",n,"mean boundary",z,"count boundary",s,
              "exponent x 1000 at least",int(1000*exponent))
    assert F(71000,165)>430
    assert 3653/exp_low(F(15)) < F(".00112")
    print("one-sided family error below 0.00112 in either direction")
    assert screen([10193]+[0]*2025)[2]
    assert not screen([10192]+[0]*2025)[2]
    assert not screen([10193]+[18]*2025)[2]
    print("decision tests passed")
    for p,v in [('52383.4','12328400'),('52387.7','12579600'),
                ('1142805.4','10254.53'),('1146170.2','11924.36')]:
        print("channel endpoint rounded up",ceil(F(p)*F(v)*1000/unit))
    assert 1110*7507<8333127 and 1113*7490>8333155

if __name__=='__main__':
    if sys.argv[1:]==['screen']:
        high,low,ok=screen([int(s) for s in sys.stdin])
        print('peak',high,'minimum block',low,'contrast supported' if ok else 'abstain')
    elif not sys.argv[1:]:
        verify()
    else:
        raise SystemExit('usage: counts.py [screen]')
