"""Exact rational margin checks, not a geometric enumeration."""
from fractions import Fraction as F

def check():
    one=F(1)
    n=lambda i:F(i,1000)
    for B,x,y,k in [(1000,586,500,408),(597,443,299,720)]:
        B,x,y,k=map(n,(B,x,y,k))
        assert all(b/2+n(86)/b<=x for b in (n(540),B))
        assert B/2<=y
        assert (1-x*x)*(1-y*y)>(x*y+k)**2
        end=n(597) if B==1 else n(540)
        assert end*end*2*(1+k)>1
    A=n(962);u=n(866);v=n(694);p=n(172);b=n(540)
    assert A**2<1-b*b/4 and 2*A*A>n(1850)
    assert u*u<1-F(1,4) and v*v<1-b*b/4-F(4,9)
    k=n(663)
    assert n(1850)*(1-k)>F(1,2)+p*(1-k/2)
    assert n(770)**2+n(270)**2<1 and 2*A>n(920)*n(2084)
    assert b/(A+u)<n(300) and A-n(300)*b/2>=n(881)
    B=n(881)
    assert n(1090)-2*B+p<0
    assert B*B-n(1090)*p>(1/n(610)-B)**2
    assert 1/(A+u)<n(550) and 1/(A+v)<n(605)
    assert n(610)*n(1100)*n(86)<one
    assert n(1220)*n(1100)/4<n(336)<n(920)
    assert n(610)*n(1100)*b*b*(1-k)<2*k-1
    assert n(1220)*n(1100)*n(331)**2<2*k-1
    assert n(1220)*n(1100)/4<2*n(833)-1
    assert (1-k)/(1+k)<n(203)
    assert n(550)+n(203)*n(605)<n(680)
    assert n(610)*n(680)*b*b*(1-k)<n(41)
    print("angular and quadratic guards: pass")
    rows=[(0,260,833,354,270,287),(260,330,789,331,184,229),
          (330,400,734,261,94,157),(400,540,663,215,47,61)]
    for row in rows:
        lo,hi,k0,z,c,m=map(n,row)
        assert hi>lo and (k0==k or 1-(p+2*hi*hi)/n(1850)>k0)
        assert z*(2+k0)>1 or z*lo>=n(86)
        assert n(1220)*z*(n(1760)*z-lo/2)<c<m<k0/(1+k0)-(1-k0)
        print("b range",lo,hi,"pass")
    assert n(1042)<n(350)*3 and (n(1042)*n(520))**2<n(320)**2*3
    assert 2*n(1084)*n(350)<1
    print("saturated height guards: pass")

if __name__=="__main__":
    check()
