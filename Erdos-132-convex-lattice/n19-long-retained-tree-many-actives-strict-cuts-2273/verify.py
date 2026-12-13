"""Supplementary rational margins and cut/minimum ledger, no imports outside stdlib."""
from fractions import Fraction as F

def cos_lo(x):
    return 1-x**2/2+x**4/24-x**6/720

def sin_lo(x):
    return x-x**3/6

def margins():
    D=F("1.14")
    w=F(".16")  # strict upper bound used for m
    q=F("1.73205")
    assert q*q<3
    assert cos_lo(F(".352"))>(1+1/D)/2
    assert cos_lo(F(".729"))>(3-D**2)/(2*D)
    assert F("2.449")**2<6
    assert 2*(F("2.449")*F(".352")+F(".729"))>F(22,7)
    assert w*(w+q)>D**2-1
    print("cut strip D<1.14, w<.16")
    assert 1-q/2<F(".134") and F(".134")/q<F(".08")
    eta=F(".134")*w
    assert F(".155")*q>2-q  # eta/sigma < 2/sqrt(3)-1
    assert 1-D**2/4>F(".8")**2
    assert F(".8")**2-2*eta>F(".75")**2
    assert 2/(F(".8")+F(".75"))<F("1.3")
    assert 1+F("1.3")**2<F("1.65")**2 and F("1.65")*F(".155")<1
    assert 1-eta>F(".97") and 1/(2*F(".97"))<F(".517")
    assert F("1.18")**2*(1-F(".517")**2)>1
    assert F("1.18")*F(".134")/F(".97")<F(".2")
    assert D+3*w<q and 4*w<1
    assert 1-4*D*w-4*w*w>0 and 1-6*D*w-9*w*w>-F(1,2)
    # 3.14 < pi < 22/7, radians here; sin increasing through 50 degrees.
    assert 1-q/2<sin_lo(F("3.14")/18)
    assert F("1.48")<2*sin_lo(F("3.14")*5/18)
    assert F(".25")<sin_lo(F("3.14")/12)
    print("contact margins OK")

def ledger():
    total=0
    maximum={}
    for a in range(10,20):
        for r in range(6,a+1):
            u=a-r
            for i in range(20-a):
                b=19-a-i
                for c in range(2,b+1):
                    for g in range(1,c//2+1):
                        for j in range(min(b-c,r-2)+1):
                            if r-3+4+c-g+b-c+j<20: continue
                            total+=1
                            assert u+i+g<=j and r>=7
                            assert 2*i<=19-2*a+r-c-g<=16-2*a+r
                            assert 3<=b<=9 and a<=16 and i<=3
                            if i==2: assert r>=8
                            if i==3: assert r==a==10
                            nmin=u+(b-c)+(b-1)+3*i+(i==3)
                            assert nmin<=35-a-r+i+(i==3)<=19
                            maximum[i]=max(nmin,maximum.get(i,0))
    assert total and set(maximum)==set(range(4))
    print("unit tuples (a,r,i,c,g,j):",total)
    print("largest minimum ledger by i:",sorted(maximum.items()))

if __name__=="__main__":
    margins()
    ledger()
