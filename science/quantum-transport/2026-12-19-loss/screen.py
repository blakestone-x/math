"""Exact band exclusion for row 0. Accept a measured power-fraction sum and error."""
from fractions import Fraction as F
import argparse
from math import prod
from adverse import witness, weights
from loss_check import angle, load, sqrt_product


def blocked(row,L,U,lower):
    # Bound 1-s=B²/(A²+B²), using independent enclosures for each linear factor.
    def distance(root,small):
        if small:
            return max(0,root-U,L-root)
        return max(abs(root-L),abs(root-U))
    p,z,g=row["s"]
    B=prod(distance(root,lower) for root in p)
    A=g*prod(distance(root,not lower) for root in z)
    assert A>0
    return B**2/(B**2+A**2)


def limits():
    d=load(0)
    bad=witness(d)
    assert d["extra"]==F(".001") and d["chi"]==F(".05")
    hc,ha=weights()[1],weights()[5]
    assert ha[0]==0 and hc[0]>0
    center=F("-7.173")
    intervals=[]
    for k in range(-100,100):
        L=center+F(k,1000)
        U=L+F(1,1000)
        eps=blocked(d,L,U,False)
        a,_=angle(L,U,d["root_centers"][0],d["rho"],d["phase"])
        envelope=eps+2*a*sqrt_product(eps,F(1))+a*a+d["sigma"]**2+4*d["mix"]**2
        bound=envelope+(1+d["chi"])*d["extra"]
        adverse=ha[1]+hc[1]+hc[0]*blocked(bad,L,U,True)
        intervals.append((bound,adverse))
    return max(x for x,y in intervals),min(y for x,y in intervals)


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("reading",type=F,nargs="*",metavar="VALUE",help="Provide SUM ABS_ERROR or omit both for self-test.")
    args=ap.parse_args()
    hi,lo=limits()
    print("Upper under row 0 and lower for adverse example",float(hi),float(lo))
    assert hi<F(".001534") and lo>F(".002407")
    # A nonnegative normalized instrument kernel, <=30 ppm weight out of band.
    t=F(".000030")
    hi,lo=(1-t)*hi+t,(1-t)*lo
    assert hi<F(".001564") and lo>F(".002406")
    e0=F(".0004")
    assert hi+e0<F(".001985")<lo-e0
    print("PASS 200 cells with 30 ppm response tail and sum error <= 0.0004")
    if args.reading:
        if len(args.reading)!=2:
            ap.error("Supply SUM ABS_ERROR together.")
        x,e=args.reading
        if e<0 or x+e<0 or x-e>1:
            ap.error("Require nonnegative error and an interval meeting [0,1].")
        print("EXCLUDED" if x-e>hi else "INCONCLUSIVE")
