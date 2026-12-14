# Python 3, standard library. Exact scalar/finite roster checks.
from fractions import Fraction as F
from itertools import combinations
def atan_series(x,n):
    return sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
def cos_lo(x): return 1-x*x/2+x**4/24-x**6/720
PI=F("3.1416")
assert 16*atan_series(F(1,5),9)-4*atan_series(F(1,239),2)<PI
s3lo=F("1.73205")
assert s3lo*s3lo<3
assert 1+F(1,169)+s3lo/13>F("1.06731")**2>F(21,20)**2
assert F("1.93")/3<F(".644")
for signals in [(".644",".946","1.073",".3709",".068","1.659",".46"),
                (".506",".967","1.074",".373",".0689","1.65",".45")]:
    X,R,d,p,c2,S,h=map(F,signals)
    assert 1-X*X/4>R*R
    assert 1+2*R/13+F(1,169)>d*d
    assert cos_lo(p)>1/d and 1-1/d>c2 and PI-4*p<S
    assert 3*h*h>2*c2 and 3*h+2*c2/h>S
hi=F("1.098"); lo=F("1.074")
assert hi*F(".46")<F(".506") and hi*F(".45")<F(".495")
assert 1-1/hi<F(".09")
assert 1-F(".495")**2/4>F(".968")**2
assert (hi-1)/F(".968")<F(".102")
assert (F("1.083")-1)/F(".968")<F(".086")
assert 1-F(".032")*F(".102")>F(".996")
assert F(1,13)>2*F(".032")
assert hi+4*F(".102")<F("1.51") and F("1.51")**2<3
assert (hi+3*F(".102"))**2<1+F(".996")**2
cmin=F(".0689"); cmax=F(".09"); U=F("1.13")
assert cmin>F(".262")**2 and F("1.65")-2*F(".262")<U
assert 3*F("1.48")**2*cmax<2
assert 3*F("1.48")*cmin+2/F("1.48")>F("1.65")
assert F("1.8")*cmax<F(".25")
assert F("1.8")*F(".45")<1
assert F("1.732")**2<3 and F("1.65")-2*F("1.732")*F(".262")<F(".743")
assert 3*F(".25")**2>cmin and F("1.65")-3*F(".25")-4*cmin<F(".625")
for row in [("1.48",".743",".25",".275",".99","1.45"),
            ("1.8",".625",".45",".495",".968","1.71")]:
    T,V,alpha,X,R,cut=map(F,row)
    assert T*T*cmax<1 and T*cmin+1/T>V and T*cmax<F(".17")
    assert hi*alpha<X and 1-X*X/4>R*R
    assert T*R*(1-F(".17")**2/24)>cut
    assert hi/F(".996")+X<cut
    assert (1+U+alpha)/(2*(1-U*U/8))<cut
assert F(".495")*F(".102")/2<F(".03")-F(".03")**3/6
assert F(".102")/(2*F(".996"))<F(".06")-F(".06")**3/6
assert F(".09")<PI/2
print("scalar pin, turn and row guards: PASS")
expected={((4,5),2):3,((4,6),2):6,((5,5),2):5,((5,5),3):5}
seen={}
for orders in [(4,4),(4,5),(4,6),(5,5)]:
    A=sum(orders)
    pp=[(k,p) for k,t in enumerate(orders) for p in range(1,t-1)]
    chi=sum((t-1)//2 for t in orders)
    for i in range(2,len(pp)+2):
        masks=[set(Q) for Q in combinations(pp,i+1)
               if all((k,p+1) not in Q for k,p in Q)]
        assert bool(masks)==(i+1<=chi)
        if not masks: continue
        assert A-(2*i-1)>=5
        assert 21-2*A+5>=6
        for mask in masks:
            # Three required turns can be chosen to have >=2 distinct
            # nonrequired neighbors, with only the stated P5 end exception.
            three=next(Q for Q in combinations(sorted(mask),3)
                       if orders!=(5,5) or any((k,1) in Q and (k,3) in Q for k in (0,1)))
            neigh={(k,p+r) for k,p in three for r in (-1,1)
                   if (k,p+r) in pp and (k,p+r) not in three}
            assert len(neigh)>=2
            extra=set(pp)-set(three)-neigh
            for k,j in extra:
                assert orders==(5,5) and j in (1,3)
                assert (k,4-j) in three and (1-k,1) in three and (1-k,3) in three
        J_min=3+i-chi
        d_min=3*A-24-i+J_min
        seen[orders,i]=d_min
        print(orders,"pins",i,"masks",len(masks),"minimum d",d_min)
assert seen==expected
assert 2*lo>14*F(".102") and 2*lo>12*F(".102")
print("strict original n=21 perimeter contradictions: PASS")
