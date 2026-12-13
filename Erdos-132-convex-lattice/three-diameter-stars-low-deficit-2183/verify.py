"""Exact rational guards for the low-deficit three-star account."""
from fractions import Fraction as f
def F(x): return f(str(x))
def C(t): return 1-t*t/2+t**4/24-t**6/720
pi=f(22,7)
def c(t,x):
    assert 0<x<1 and C(F(t))>x
def scale(p,l,u):
    assert F(l)**2<1+F(p)<F(u)**2
def row(D,d,t):
    c(t,1/F(D)); assert F(d)<1
def floor6(q): return f(q.numerator*10**6//q.denominator,10**6)

D=F(1.155)
assert D*D>f(4,3) and D*(1+D)<3
assert F(.816)**2<f(2,3) and D<2*F(.816)
assert F(1.732)**2<3<F(1.733)**2
assert F(.80)**2*D<f(3,4)
assert (F(1.732)-F(.155))*F(1.732)>D+1
assert F(.155)*(F(1.733)-F(.155))<F(.732)
assert F(.841)**2<(2-D)**2*(1-(D-1)**2/4)
# (2-D)^2(1-sigma^2/4) - (1-D^2/4) = 1/4 - 3 sigma/2 + sigma^2 + sigma^3/2 - sigma^4/4
assert f(1,4)-f(3,2)*F(.155)>0
scale(.255,1.12025,1.121)
assert 1-F(.12025)*(F(1.732)-F(.12025))<F(.898)**2
row(1.12025,.898,.467); c(.559,F(1.898)/F(2.24050)); c(.640,F(.898)/F(1.12025))
assert 4*F(.467)+2*F(.640)>pi and 2*F(.467)+4*F(.559)>pi
scale(.25,1.118,1.119)
row(1.118,.886,.463)
assert 1-F(.25)/D<F(.886)**2
c(.655,F(.886)/F(1.118)); assert 4*F(.463)+2*F(.655)>pi
assert 1-F(.67)*F(.25)<F(.913)**2
c(.544,F(1.913)/F(2.236)); assert 4*F(.463)+2*F(.544)+F(.25)/F(1.119)>pi
scale(.28,1.1313,1.132)
c(.486,1/F(1.1313)); assert 6*F(.486)+F(.28)/F(1.132)>pi
scale(.2,1.0954,1.096)
assert 1-F(.2)*F(.844)<F(.912)**2
row(1.0954,.912,.420);c(.586,F(.912)/F(1.0954))
assert 2*F(.420)+4*F(.586)>pi
print("scale and turn gates: PASS")
# 2029(A): if (A) fails and >=2 missing legs then p<.255.
for a,b in [(0,.05),(.05,.10),(.10,.15),(.15,.20),(.20,.23),(.23,.255)]:
    a,b=map(F,[a,b])
    # d>ds; D<Di; sigma>sg unless a=0.
    def lo(v): 
        from math import isqrt
        return f(isqrt(v.numerator*10**12//v.denominator),10**6)
    ds=lo(1-b); Di=lo(1+b)+F(.000001); sg=lo(1+a)-1
    sl=(1/ds-ds/3)/(4*lo(F(.75)-b))
    rr=f(3,2)/lo(1-sl**2)
    lhs=(F(.965)+sg)*(1+(1-(rr*b/ds)**2)/Di)/(2*rr*(Di+1))
    assert lhs>F(.268)
    print('forward test',a,b,'ratio >',floor6(lhs))
assert F(.965)**2<1-F(.268)/4
# Strip guards.
assert F(1.0825)**2<1+F(.172)
assert F(1.0825)*F(2.0825)*F(.444)>1
assert F(.52)+F(.25)/(F(1.732)*F(.52))<F(.80)
assert F(1.49)**2<f(20,9)
assert F(.444)*F(.80)+F(1.56)/F(1.732)<F(1.49)
assert F(.968)**2+F(.25)**2<1
assert F(.444)*F(.80)/F(.5)+F(1.56)*F(.25)/F(1.968)<F(1.49)
assert F(.992)**2+F(.125)**2<1
assert F(.444)*F(.80)/F(.26)+F(1.56)*F(.125)/F(1.992)<F(1.49)
assert F(.26)**2*F(.25)/F(1.992)<F(.009)
assert F(.509)**2+F(.26)**2<F(.6)**2 and F(.26)*F(2.119)*F(1.733)<1
assert 4*F(.26)**2*F(.25)*F(2.119)<2-F(.119)
assert F(.6)*F(1.733)/2<2/F(2.119)
assert F(2.119)/6<F(.354) and F(2.119)*F(.52)/(2*F(1.732))<F(.32)
assert 2*F(1.119)*F(.354)<1
print('saturated strip guards: PASS')
# EE
assert F(.222)*(F(1.732)-F(.222))>f(1,3)
assert (1-F(.222)**2/2)/D>F(.844)
assert F(.13)*(F(1.732)-F(.13))>F(.2)
assert F(.625)*(F(1.732)-F(.13))>1
assert (1-F(.13)**2/2)/F(1.096)>F(.89)
assert F(.894)**2<F(.8)
assert F(1.003)**2*(1-(F(.13)/F(1.788))**2)>1
assert F(1.003)/F(1.788)<F(.562)
assert (1/F(2.096)+F(.89)/2)/F(1.733)-F(.625)*F(.562)>F(.18)
assert F(.22)-F(1.89)**2*F(.20)>-F(.495)
assert 3*F(.11)**2+F(.495)*(2*F(.24)+F(.24)**2*F(.20))<3*F(.24)**2+F(.15)
assert 6*(F(.24)-F(.11))-F(.495)>F(.15)*F(.20)
assert F(.18)*F(1.732)>F(.24)
print("repeated EE tie guards: PASS")
# Four-charge test
p=F(.28)
for hi,aa,bb,cc,out in [(1,.592,.462,.44,.61),(.61,.494,.282,.69,.55)]:
    h,a,b,c,y=map(F,[hi,aa,bb,cc,out])
    for r in (F(.55),h):
        assert r/2+p/(2*r)<F(1.0825)*a and r<F(1.0825)*2*b
    assert (1-a*a)*(1-b*b)>(c+a*b)**2
    assert 2*y*y*(1+c)>1
assert 1-F(.55)**2/4>F(.961)**2
assert 1+F(.172)-F(.55)**2/4>F(1.047)**2
assert F(1.047)*(F(1.047)+F(.961))>F(2.10)
assert (F(2.10)-F(.5)-p)/(F(2.10)-p/2)>F(.67)
assert F(.775)**2+F(.275)**2<1
assert 2*F(.961)>F(.90)*F(2.132)
assert 1-F(.55)**2/4-f(4,9)>F(.692)**2
assert F(.55)/(F(.961)+F(.866))<F(.302)
assert F(.961)-F(.302)*F(.55)/2>F(.877)
assert F(.877)**2-(1+F(.302)**2)*p>F(.680)**2
assert F(.645)*(F(.877)+F(.680))>1
assert 2/(F(.961)+F(.866))<F(1.10)
assert F(1.29)*F(1.10)/4<F(.355)<2-1/F(.67)
assert F(.645)*F(1.10)*F(.55)**2<F(.355)
assert 1/(F(.961)+F(.692))<F(.605)
assert F(.55)+2*F(.605)==F(1.76)
assert F(.55)+F(.605)*F(.33)/F(1.67)<F(.68)
assert F(.645)*F(.68)*F(.55)**2*F(.33)<F(.045)
assert 1-F(.172)*F(.67)<F(.941)**2
print("four-charge and full-leg guards: PASS")
p=F(.25)
assert (F(2.10)-F(.5)-p)/(F(2.10)-p/2)>F(.68)
for a,b in [(0,.25),(.25,.30),(.30,.35),(.35,.375),(.375,.40),(.40,.425),(.425,.45),(.45,.55)]:
    a,b=map(F,[a,b])
    k=max(F(.68),1-(p+2*b*b)/F(2.10))
    z=F(.941)/(2+k)
    if a:z=min(z,p/(2*a))
    margin=1/(1+k)-(1-k)/k - max(F(.045),F(1.29)*z*(F(1.76)*z-a/2))
    assert margin>F(.01)
    print('four-charge, one missing leg:',a,b,'margin >',floor6(margin))
