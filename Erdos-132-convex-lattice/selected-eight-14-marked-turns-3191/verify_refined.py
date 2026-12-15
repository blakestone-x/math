from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Use assertions")
P=F(22,7); W=F(7071,2500); G=10000
assert W*W<8 and (6+W)*F(9,25)>P

def coeff(k):
    return F(isqrt((k*k-(k%2))*10000**2),10000)

def tmax(C,tau,z):
    if C<0 or C*C<4*z*tau*tau:
        return None
    if z==0:
        return C
    d=C*C-4*z*tau*tau
    s=1<<24
    u=F(isqrt(d.numerator*s*s//d.denominator)+1,s)
    return (C+u)/2

def check(c,n,floor):
    k=n-2; angular=sector=0; qm=1/floor
    for i in range(3600):
        a,b=F(i,G),F(i+1,G)
        tau=a*(1+a*a/24)
        clos=c*W*a*(1+a*a/12)
        if coeff(k)*tau+clos>P:
            angular+=k
            continue
        same=tmax(P-clos-2*(k//2-1)*tau,tau,1)
        if same is None:
            angular+=k
            continue
        D=1/(1-b*b)
        cap=F(1) if c==1 else 2-1/(1-a*a)
        for j in range(k):
            L,R=j,k-1-j
            arm=tmax(P-clos-(coeff(L)+coeff(R))*tau,tau,(L==1)+(R==1))
            if arm is None:
                angular+=1
                continue
            t=min(F(22,21),same,arm)
            x=min(cap,D*(t-t**3/24+t**5/1920))
            assert 0<=x<=1
            K=D*D-1-qm*qm
            if K>0:
                assert K*K<4*qm*qm*(1-x*x/4),(c,n,floor,i,j)
            sector+=1
    assert angular+sector==3600*k
    print(c,n,str(floor),angular,sector)

for c,n,g in ((1,8,F(137,20)),(1,9,F(17,2)),(1,11,F(129,10)),(1,13,F(18)),(2,9,F(148,10))):
    check(c,n,g)
