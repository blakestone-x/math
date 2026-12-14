from fractions import Fraction as F
from math import factorial

S=1000000
def C6(t):
    return 1-t*t/2+t**4/24-t**6/720

def low(c,xmax=1000000):
    a,b=0,xmax
    assert C6(F(a,S))>c and C6(F(b,S))<c
    while a+1<b:
        m=(a+b)//2
        if C6(F(m,S))>c:a=m
        else:b=m
    return F(a,S)

def verify(a,b,odd):
    D,E=F(a,S),F(b,S)
    q=F(1,13)
    tau=low((D+1)/(2*D)); psi=low(1/D)
    x=2*low((E*E-1+q*q)/(2*E*q))
    c,k,p=(F(4,5),9,5) if odd else (F(5,4),7,4)
    assert x*x>c*tau*tau
    b0=(F(22,7)-x-2*psi)/k
    if b0>0:assert (c*tau*tau)**p/x>b0**k, (D,E,x,tau,psi)
    # Stronger certificate for a modest explicit slack if desired.
    return x,tau,psi

for odd,limit in ((True,1076100),(False,1074000)):
    count=0
    for a in range(1067300,limit,100):
        verify(a,a+100,odd);count+=1
    print('odd' if odd else 'even',count)
D=F(10761,10000)
assert C6(F(266718,S))>(D+1)/(2*D) and C6(F(378332,S))>1/D
assert F(89442,10000)**2<80
assert F(89442,10000)*F(266718,S)+2*F(378332,S)>F(355,113)
D=F(537,500)
assert C6(F(2632,10000))>(D+1)/(2*D) and C6(F(3733,10000))>1/D
assert F(89442,10000)*F(2632,10000)+2*F(3733,10000)+F(71,1000)>F(22,7)
D=F(10761,10000)
assert 1/(13*D)>F(71,1000)
print('P11 odd-seam exclusion, D lower bound, no omitted mates')
