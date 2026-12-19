"""Fixed-bias, fixed-band heat budget with no retuning. Exact arithmetic.

Needs heat_intervals.py from the matched-heat paper. No numerical libraries.
"""
from functools import cache
from math import prod
from fractions import Fraction as F
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '2026-12-19-matched-heat'))
from heat_intervals import integrated, moments, positive, benchmark, box

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def vec(s):
    return tuple(map(F,s.split()))


# Design and proof parameters. Variables are y=(-a_A,-b_A,-a_B,-b_B).
v,z,l,r,d = vec("1.552 .179 1.434 5.28 18")
center = vec("-1.2262418 -.8684756 -1.6957268 -.528113")
radius = vec(".0183 .0096 .0069 .00183")
states = {"A":(-center[0],-center[1]),"B":(-center[2],-center[3]),
          "H":(v,F(1,2)),"C":(v,F(1))}
bands = [("AC",F(-32),z),("HB",F(-32),z),("BA",l,r),("HC",z,d)]
alpha,kappa = F(".01"),F(".025")
leakage = F("0.000003")
precondition = [
    vec("2.070319 .5488056 .8858817 .1720371 0 0"),
    vec(".5521677 .2926517 .3403832 .066415 0 0"),
    vec(".5437094 .2032787 1.5841534 .2564615 0 0"),
    vec(".1037001 .038925 .2554909 .0664522 0 0"),
    vec(".2909345 .1071888 1.3266053 -.0428267 1 0"),
    vec("1.0468145 .3942514 2.1807323 .8205733 0 1")
]


def norm(X):
    return max(abs(X.lo),abs(X.hi))


def ceil(x):
    return F((x*10**25).__ceil__(),10**25)


def occupation(z):
    q=positive(abs(z))[0]
    return q if z>=0 else 1-q


@cache
def gram(i,L,U):
    a,b=states[i]
    p,q=integrated(a,b,L,U)
    f,g=occupation(a+b*L),occupation(a+b*U)
    return ((f-g)/b,(L*f-U*g+p)/b,(L*L*f-U*U*g+2*q)/b)


@cache
def diff(edge,L,U):
    return moments(states,edge,L,U)


def bounds(k,row,raw=False):
    # Forward scalar: row . (F_A0,F_A1,F_B0,F_B1,P,Q)
    lines={"A":row[:2],"B":row[2:4],"H":(v*(row[4]+2*row[5]),row[5]),
           "C":(F(0),F(0))}
    mid=box(0)
    spread=F(0)
    # Jacobian minus target unit row (or zero for adjusted P,Q).
    derivative=[box(-int(k==j)) for j in range(4)]
    deviation=[F(0)]*4
    for edge,L,U in bands:
        i,j=edge
        a,b=[x-y for x,y in zip(lines[i],lines[j])]
        if a==0 and b==0:
            continue
        da,db=[x-y for x,y in zip(states[i],states[j])]
        # Split at every zero of the polynomial and occupation difference.
        points=[L,U,F(0)]
        if b: points.append(-a/b)
        if db: points.append(-da/db)
        cut=sorted({x for x in points if L<=x<=U})
        p,q=diff(edge,L,U)
        K=F(0) if edge=="HC" else kappa
        heat=b*(1/states[i][1]-1/states[j][1])
        mid+=(1-alpha)*(a*p+b*q)+K*heat
        spread+=K*abs(heat)
        for left,right in zip(cut,cut[1:]):
            p,q=diff(edge,left,right)
            spread+=ceil(alpha*norm(a*p+b*q))
        # Finer derivative partition, retaining sign changes.
        sub=sorted(set(cut)|{F(m,2) for m in range(-64,37) if L<F(m,2)<U})
        for node,sign in ((i,1),(j,-1)):
            if node not in "AB":
                continue
            ix=0 if node=="A" else 2
            beta=states[node][1]
            assert F(1,2)<beta-radius[ix+1]<beta+radius[ix+1]<1
            derivative[ix+1]+=sign*K*b/beta**2
            deviation[ix+1]+=K*abs(b)*(2/(beta-radius[ix+1])**2-1/beta**2)
            G=gram(node,L,U)
            for m in (0,1):
                derivative[ix+m]+=sign*(1-alpha)*(a*G[m]+b*G[m+1])
            for left,right in zip(sub,sub[1:]):
                delta=radius[ix]+radius[ix+1]*max(abs(left),abs(right))
                assert delta<1
                growth=alpha+delta/(1-delta)
                G=gram(node,left,right)
                for m in (0,1):
                    deviation[ix+m]+=ceil(growth*norm(a*G[m]+b*G[m+1]))
    # Up to leakage additive error on all six pairs at all energies.
    # Every logit has slope >=1/2 and intercept of modulus <2.
    for node,ix in (("A",0),("B",2)):
        assert abs(center[ix])+radius[ix]<2
    assert 0<v<2
    m0,m1,m2=F(12),F(40),F(608,3)
    for i,j in ("HA","HB","HC","AB","AC","BC"):
        a,b=[abs(x-y) for x,y in zip(lines[i],lines[j])]
        spread+=leakage*(a*m0+b*m1)
        for node in (i,j):
            if node not in "AB":
                continue
            ix=0 if node=="A" else 2
            deviation[ix]+=leakage*(a*m0+b*m1)
            deviation[ix+1]+=leakage*(a*m1+b*m2)
    if raw:
        # Unadjusted Jacobian bounds require no target subtraction.
        assert k == 6
        return derivative, deviation
    lip=sum((norm(j)+e)*h for j,e,h in zip(derivative,deviation,radius))
    width=spread+lip
    return mid.lo-width,mid.hi+width,lip


def spectral_check():
    # A 96th-degree polynomial per scalar response for each band.
    scales=[F(1,2**j) for j in range(24)]
    eta=scales[-1]
    tol=F(8,10**5)
    for s in scales[1:]:
        for k in range(16):
            lo=s*(1+F(k,16))
            hi=lo+s/16
            assert prod(max(abs((lo-t)/(lo+t)),abs((hi-t)/(hi+t)))**2
                        for t in scales)<tol
    assert (12*tol)**2<F(1,10**6)
    # Length of both strips for unit band width is 2 eta / sqrt(1-eta^2).
    assert eta<F(1,8)
    assert 3*eta*((z+32)+(r-l)+(d-z))<F(2,10**5)
    for moment,sup in ((12,1),(40,4),(F(608,3),16)):
        assert F(1,10**6)*moment+F(2,10**5)*sup<=leakage*moment
    print('Verified scalar approximation and integrated error budget')


def main():
    spectral_check()
    print('Bounds for the four iteration displacements and adjusted outputs')
    for k,row in enumerate(precondition):
        low,high,lip=bounds(k,row)
        print(k,*(format(float(x),'.10f') for x in (low,high,lip)))
        if k<4:
            assert -radius[k]<low<high<radius[k]
            assert lip<F(".23")*radius[k]
            assert max(abs(low),abs(high))<F(".96")*radius[k]
        elif k==4:
            power=low,high
        else:
            heat=low,high
    P,Q=benchmark()
    print('Guaranteed fractional improvement',float(power[0]/P.hi-1))
    print('Heat headroom',float(Q.lo-heat[1]))
    print('Efficiency floor',float(power[0]/heat[1]))
    assert F(".354818")<power[0]<power[1]<F(".37071")
    assert F("1.46399")<heat[0]<heat[1]<F("1.52040")
    assert power[0]>F('1.1216')*P.hi and 0<heat[0]<heat[1]<Q.lo
    net=F(".999")*power[0]-F(".0001")
    total=heat[1]+F(".0004")
    print("Loaded minimum power and maximum total heat",float(net),float(total))
    assert net>F("1.12")*P.hi and total<Q.lo
    assert net/total>F(".233")


if __name__=='__main__':
    main()
