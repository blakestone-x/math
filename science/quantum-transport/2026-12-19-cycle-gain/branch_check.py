"""Rational certificate for the choice of return crossings in branch.md."""
from pathlib import Path
import argparse
import sys
if not __debug__:
    raise RuntimeError("Enable assertions.")
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--second", type=Path,
    default=Path(__file__).resolve().parent.parent/"2026-12-19-second-order")
sys.path.insert(0,str(parser.parse_args().second.resolve()))
from second_check import Q,I,box,gradient,root,exp,v,g0

f0=Q('1.547904587828160832')
r0=Q('-0.290303162566490029')
radius=Q(1,10**13)
step=radius/8
center=gradient(f0,r0)[0]
pm=I(-radius,radius)
for sign in (-1,1):
    val,df,dr=gradient(f0+sign*step,r0)
    assert (val+df*(sign*(radius-step))+dr*pm).lo>center.hi
    val,df,dr=gradient(f0,r0+sign*step)
    assert (val+dr*(sign*(radius-step))+df*pm).lo>center.hi
print("Convex minimizer within 1e-13 of (1.547904587828160832,-0.290303162566490029).")

def absolute(y):
    assert y.lo>0 or y.hi<0
    return y if y.lo>0 else -y

def evaluate(f,r):
    # Dimensionless substitution h=1, allowing both signs of the minimizing pair.
    u,w=1+r,1-r
    q=[u,w,r]
    z=[f/u,-f/w,f/r]
    gaps=[-u/f,-w/f,2*r/f]
    R,L,T=[],[],[]
    for a,p,x in zip(gaps,q,z):
        b=exp((v+x)/2)
        g=1/((b+1/b)*(b+1/b))
        R.append(absolute(p)*root(absolute(a)*g0*absolute(p)/g))
        L.append((1 if (p/a).lo>0 else -1)*root(g0*absolute(p)/(g*absolute(a))))
        T.append((1-b*b)/(1+b*b))
    m=[2*l/(3*x) for l,x in zip(L,z)]

    def correction(X,Y):
        # Rows are (1/u-1/r,1), (-1/w-1/r,-1)
        b1=m[2]-m[0]-X/u
        b2=m[2]-m[1]-Y/w
        a1=1/u-1/r
        a2=-1/w-1/r
        P=(b1+b2)/(a1+a2)
        shift=b1-a1*P
        delta=[shift*z[0],-shift*z[1],box(0)]
        increments=[P+X,Y-P,P]
        return sum(c*(3*j/(2*p)-k*d/2-k*l/4)
                   for c,j,p,k,d,l in zip(R,increments,q,T,delta,L))

    C=correction(0,0)
    A=correction(1,0)-C
    B=correction(0,1)-C
    if f.lo>0:
        ratio=(B-A)/sum(R)
        assert Q("0.098")<ratio.lo<=ratio.hi<Q("0.099")
        print("0.098 < (C_B−C_A)/R < 0.099 for f>0.")
        # Use the global coefficient bracket from the second-order theorem.
        constant=I(Q("8.9168636931798"),Q("8.9168636931799"))
        gain=constant*constant*(25*ratio*ratio-2)/192
        assert Q("-0.728162333")<gain.lo<=gain.hi<Q("-0.728162332")
        print("-0.728162333 < normalized gap correction < -0.728162332.")
    K=sum(R)/6
    return -2/f-2*C+2*K*B

f=box(f0)+pm
r=box(r0)+pm
gap=evaluate(-f,-r)-evaluate(f,r)
assert Q('2.58413860')<gap.lo<=gap.hi<Q('2.58413861')
print("2.58413860 < normalized fourth-order advantage of f<0 < 2.58413861.")
