"""Exact auxiliary checks; no floating-point or geometric enumeration."""
from fractions import Fraction as F

def cos_lo(x):
    return 1-x*x/2+x**4/24-x**6/720

def check_scales():
    q=F("1.73205")
    assert q*q<3
    for n,D,w,t,b,h in [
          (4,F("1.174"),F(".1962"),F(".387"),F(".808"),F(4)),
          (5,F("1.14"),F(".16"),F(".352"),F(".729"),2*F("2.449"))]:
        assert cos_lo(t)>(1+1/D)/2
        assert cos_lo(b)>(3-D*D)/(2*D)
        assert h*h<=4*((n*n)//4)
        assert h*t+2*b>F(22,7)
        assert w*(w+q)>D*D-1 and w+D<q and 5*w<1
        assert F(".8")**2<1-D*D/4 and F(".99")**2<1-w*w/4
        assert 2*F(".8")*F(".99")-D*w/2>1
    assert (2/q-1)**2+4*F(4,3)*F(".26")**2<1
    assert (2-q)/4<F(".26")**2 # sin^2(pi/12)
    print("turn, boundary, clearance and short-pair margins: OK")

def check_endpoint():
    zeta=F(".21")
    m=F(".16")
    assert F(22,7)/18+(2/F("1.732")-F(1,2))*m/3<zeta
    assert F(".916")**2<1-m and F("1.415")**2>2
    assert F("1.14")/F(".916")+F("1.415")*zeta<F("1.55")
    assert (4*zeta*F("1.55"))**2<3
    print("end test: zeta<.21, z<.42, PT<1.55m, 2z PT<sqrt(3)m")

def ledger():
    n6=nlong=minimum=left=0
    ranges=set()
    for r in range(6,10):
        u=9-r
        for i in range(11):
            b=10-i
            for c in range(2,b+1):
                for g in range(1,c//2+1):
                    for j in range(min(r-2,b-c)+1):
                        if r-3+4+c-g+b-c+j<20: continue
                        assert u+i+g<=j and 2*i<=1+r-c-g and i<=3
                        if r==6:
                            n6+=1
                            assert (i,g,b,j)==(0,1,10,4)
                            assert 3+4+c-g+b-c+j==20
                            assert u+b-c+b-1<=20
                            continue
                        nlong+=1
                        assert 18-r+2*i+(i==3)<20 and 27+3*u+i<40
                        h=2 if c==2 else 4
                        singles=b-c-j
                        for k in range(1,b+1):
                            for theta in range(c,b-j+1):
                                for v in range(u+1):
                                    if k+theta+v>u+i+(i==3): continue
                                    minimum+=1
                                    if 2*j>2*k+h+2*(theta-c)+2+2*v: continue
                                    ranges.add((i,r))
                                    assert i==3 and r>=8
                                    L=min(2+2*v,(1 if v==0 else 2)*singles)
                                    if 2*j<=2*k+h+2*(theta-c)+L: left+=1
    print("unit tuples r=6 / r>=7:",n6,nlong)
    print("long ledgers after minimum:",minimum)
    print("before counting singles (i,r):",sorted(ranges))
    print("after counting singles:",left)
    assert n6*nlong*minimum>0 and left==0

if __name__=="__main__":
    check_scales()
    check_endpoint()
    ledger()
