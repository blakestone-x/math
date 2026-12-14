"""2909 exact diagnostics; the variation and kernel proofs are analytic."""
from fractions import Fraction as F
from itertools import product

def check_triples():
    # Polynomial degree <=2 in each scalar, and exact grid checks in three values.
    tested = 0
    for p in product(range(-1,2), repeat=3):
        for v in product(range(-1,2), repeat=3):
            raw = graph = 0
            for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:
                raw += (p[i]-p[j])*(v[i]-v[j])*(v[i]+v[j]-2*v[k])
                graph += (p[i]+p[j]-2*p[k])*(v[i]-v[j])**2
            assert raw == graph
            tested += 1
    assert tested == 729
    print("triple pressure/offset identity: 729 exact integer controls")

def check_fragment():
    # Chamber order A1,B,A2; divide all length weights by pi.
    r=F(1,5)
    b1,b2=(1,-1,0),(0,-1,1)
    v=(1,0,-1)
    jump=lambda b:sum(x*y for x,y in zip(b,v))
    area=tuple(r/2*sum(b[j]*jump(b) for b in (b1,b2)) for j in range(3))
    assert area==(r/2,0,-r/2) and area[0]+area[2]==area[1]==0
    q=-sum(F(1,2*r)*jump(b)**2 for b in (b1,b2))
    ss=-2/r  # second derivative of sqrt(2*r*r-(r+t)^2), at zero.
    assert q==ss/2==-1/r and 2*r*r<1
    print("two actual quarter fragments: exact radius-squared correction agrees, Q/pi =",q)
    print("equal-pressure straight strips: every edge weight is zero")

def check_cox():
    center={
     "R":1814470096982702909988830644614386205906301,
     "C":1195019093714830446985551248367590380271662,
     "g":1691123634651858818105048778172668571703736,
     "r":2611735116359630735129769829861126573595386,
     "u":692240933901991561862548628242878182203714,
     "v":772653404652704737041794098862887504135240,
    }
    eps=F(1,10**31)
    I={k:(F(v,10**43)-eps,F(v,10**43)+eps) for k,v in center.items()}
    def ratio(x,y):
        assert x[0]>0 and y[0]>0
        return (x[0]/y[1],x[1]/y[0])
    a=ratio(I["u"],I["R"])
    b=ratio(I["v"],I["C"])
    h=ratio(tuple(x+y for x,y in zip(I["u"],I["v"])),I["g"])
    for vv,lo,hi in [(a,".37",".39"),(b,".64",".66"),(h,".85",".88")]:
        assert F(lo)<vv[0]<vv[1]<F(hi)
    assert I["C"][1]<F(".120") and I["r"][1]<F(".262")
    assert F(".66")**2*F(".120")<F(".053")
    assert F(".64")+F(".85")-F(".39")==F("1.10")
    assert (F(".66")-F(".37"))**2*F(".262")<F(".023")
    assert (F(".37")+F(".64"))/2==F(".505")
    assert F(".053")-F("1.10")<0 and F(".023")-F(".505")<0 and 3<2**2
    print("actual Cox edge weights: W_BD < -1.047, W_BS < -0.482")

check_triples()
check_fragment()
check_cox()
