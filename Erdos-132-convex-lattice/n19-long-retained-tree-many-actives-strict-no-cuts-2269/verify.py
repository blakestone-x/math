"""Exact scalar and integer checks, supplementary to theorem.md."""
from fractions import Fraction as F

def cos_lo(x):
    return 1-x*x/2+x**4/24-x**6/720

def guards():
    D=F("1.174")
    assert cos_lo(F(".584"))>F(5,6)
    assert cos_lo(F(".409"))>F(11,12)
    assert 4*F(".584")+2*F(".409")>F(22,7)
    c=F(".551")
    t=F(".387")
    assert cos_lo(c)>1/D and cos_lo(t)>(1+1/D)/2
    assert F("2.449")**2<6 and F("1.414")**2<2
    assert min(6*t,1-1/D+2*F("2.449")*t,4*F("1.414")*t)+2*c>F(22,7)
    w=F(".1962")
    assert F("1.73205")**2<3
    assert w*(w+F("1.73205"))>D*D-1
    print("scale bounds: OK")

def ledger():
    unit=basic=raw=last=0
    survivors=set()
    for a in range(10,20):
        for r in range(7,a+1):
            u=a-r
            for i in range(20-a):
                b=19-a-i
                for e in range(r):
                    for j in range(min(b,r)+1):
                        if e+b+j<20: continue
                        unit+=1
                        assert j>=u+2+i and 2*i<=17-2*a+r
                        assert a<=17 and i<=3 and 2<=b<=9
                        assert i<3 or r>=9
                        assert u+b+3*i+i*(i-1)//2<=19
                        assert u+2*b-j+3*i+i*(i-1)//2<=19
                        for v in range(u+1):
                            for k in range(1,b+1):
                                for q in range(b+1):  # unattached
                                    if u-v+(b-q)+(b-k)+3*i+(i==3)<20: continue
                                    basic+=1
                                    for s in range(j+1):
                                        if j-s>q or s>b-q: continue
                                        # Count attached doubles only.
                                        if 2*s>2*k+2*q+2+2*v: continue
                                        raw+=1
                                        survivors.add((a,r,i,b,j,s))
                                        if b==j and s>k+q: continue
                                        last+=1
    assert survivors=={(10,9,3,6,6,4)} and last==0
    print("unit tuples, tuples after minimum, incidences, final:",
          unit,basic,raw,last)
    print("before the no-single test (a,r,i,b,j,s):",sorted(survivors))

if __name__=="__main__":
    guards()
    ledger()
