"""Robust rejection of signed center faults in the narrowest s pole."""
from fractions import Fraction as F
from screen import rows, tones, half
import sys

if not __debug__:
    raise RuntimeError("Run without -O")

limit={"A":F(".0027"), "B":F(".00115"), "C":F(".00235")}
onset = F(".01")
extent = F(".70")


def interval(name, fault):
    d = rows[name]
    G = d["roots"][0]
    g = d["angles"][0]
    rho = d["rho"]
    assert 0 < rho < 1
    narrow = min(abs(y) for _,y in G)
    assert sum(abs(y)==narrow for _,y in G)==1
    re,im = (1-g*g)/(1+g*g), 2*g/(1+g*g)
    eta = d["phase"]
    for a,b in G:
        selected = abs(b)==narrow
        shift = fault if selected else F(0)
        u = (tones[name]-a)/abs(b)-shift
        den = 1+u*u
        x = (u*u-1)/den
        y = -2*u*(1 if b>0 else -1)/den
        re,im = re*x-im*y,re*y+im*x
        h = half/abs(b) + (rho if shift==0 else 0)
        eta += ((1+rho)*h+(abs(u)+h)*rho) / (max(0,abs(u)-h)**2+(1-rho)**2)
    assert re*re+im*im==1
    if fault==0:
        # Separation from both real unit phasors for all displacements.
        assert 4*(eta+extent/(1-rho))**2 < 2-2*abs(re)
    mid = (1+re)/2
    assert 0 < mid-eta < mid+eta < 1
    return ((mid-eta)*(1-d["suppression"])-d["extra"], mid+eta+d["extra"])


def reject(name, reading, error):
    lo,hi = interval(name,F(0))
    assert 0<=error<=limit[name] and reading+error>=0 and reading-error<=1
    return "reject" if reading+error<lo or reading-error>hi else "inconclusive"


def test():
    for name in tones:
        lo,hi = interval(name,F(0))
        a,b = interval(name,-onset)
        c,d = interval(name,onset)
        gap = min(a-hi,lo-d)
        err = limit[name]
        assert gap > 2*err
        assert reject(name,a-err,err)=="reject"
        assert reject(name,d+err,err)=="reject"
        assert reject(name,F(".500"),err)=="inconclusive"
        print(name, "through interval",float(lo),float(hi))
        print("negative shift through >=",float(a),"positive shift through <=",
              float(d),"error",float(err),"spare gap",float(gap-2*err))


if __name__=="__main__":
    if sys.argv[1:]==["test"]:
        test()
    else:
        _,name,Y,E = sys.argv
        print(reject(name,F(Y),F(E)))
