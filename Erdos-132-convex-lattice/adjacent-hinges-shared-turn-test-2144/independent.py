"""2144 independent tests. The synthetic projection samples are local,
not claimed to extend to globally consistent hinge configurations.
"""
from fractions import Fraction as F
from math import isqrt
D=F(209,200); P=F(93,1000); L=F(896,1000); C=F(1732,1000)
assert C*C<3 and F(14142,10000)**2<2
assert (8+2*F(14142,10000))**2*(D*D-1)>D*D*F(22,7)**2
assert D*D-1<P<1-L*L and L*L-L+P<0 and 8*P<1
assert 1/L<F(12,10) and F(22,10)/C<F(13,10)
assert F(113,100)/(2*D)>F(54,100)
u=F(551,1000);v=F(27,1000)
assert u-u**3/6>D/2 and v-v**3/6>(D-1)/C
assert 1-(u+v)**2/2>F(83,100)
assert 1+2*L*F(54,100)*F(83,100)>F(18,10)
assert (D+1)*(1+1/L)-F(18,10)<F(254,100)
assert F(306,1000)**2>P and 6/D-F(26,10)*F(306,1000)>F(48,10)
assert (D+1)/(2*D)>F(97,100)
assert 2*97**2>137**2 and L*C>F(155,100)
assert F(55,100)*F(97,100)+F(155,100)*F(137,100)>F(265,100)
P=F(3,1000)
assert (F(22,7)/F(576,10))**2<P and F(254,100)*P/2<F(62,1000)**2
assert 2-F(1415,1000)>F(124,1000)**2
assert F(35,100)-F(35,100)**3*P**2/6>1/(2*C)
assert F(173,100)**2<3-P and 1/(2*(C+F(173,100)))<F(15,100)
assert F(12,10)+F(1,12)+F(1,2)+1/C<4
assert (1-F(12,10)*P)*(1+F(14,10)*P)>1
assert F(78,10)+F(7,10)*P<9
assert (1-P)*(1-F(12,10)*P)*F(96,10)*C>16
print('strict constants and analytic interval bounds: PASS')
def rot(q):
    return ((1-q*q)/(1+q*q),2*q/(1+q*q))
def norm(x,y):return x*x+y*y
def rt(x):
    G=10**24
    return F(isqrt((x.numerator*G**2)//x.denominator),G)
n=0
for i in range(1,12):
    D=1+F(1,10**i*100)
    sig=D-1;p=D*D-1
    for k in range(415,578,2):
        u=F(k,1000)
        if (u+F(33,10)*(rt(p)+F(1,10**24)))**2>=F(1,3):continue
        # 2 atan u < pi/3-4.8 sqrt(p), by d atan/dq >=3/4
        co,so=rot(u)
        assert 0<co<so
        target=1-F(4,5)*p
        cb,sb=rot(rt(target**2/(4*D*D-target**2)))
        y2=2*D*D*(1-cb)
        assert (1-F(12,10)*p)**2<y2<1
        for j in (111,133,155,177,199,221,243,265):
            ct,st=rot(F(j,1000))
            if st>u*ct:continue # theta <= omega/2
            l=F(105,100)*sig/st
            A=l*st;B=l*ct
            X=D-A;Y=B # R'
            RX=X-D*co;RY=Y-D*so # R
            assert norm(X,Y)<=1 and norm(RX-D,RY)<=1
            # Projection from the reversed same-row frame = l sin(omega-theta)
            assert -A*co+B*so==l*(so*ct-co*st)>=A
            # Diagonal in actual Cartesian coordinates
            diff=norm(X-D*cb,Y+D*sb)-y2
            assert diff==l*l-y2*A/D+2*D*B*sb
            assert diff>(2+9*p)*sig
            # opposite row gap from vector subtraction
            assert norm(RX,RY)>F(62,1000)**2
            n+=1
print('exact rational two-frame local projection tests',n)
