from fractions import Fraction as F
from math import isqrt,factorial
def floor10(x):
    return F(isqrt((x*10**32).numerator//(x*10**32).denominator),10**16)
def ceil10(x):
    return floor10(x)+F(1,10**16)
def t(x,n):
    return sum(F((-1)**(i//2),factorial(i))*F(x)**i for i in range(n%2,n+1,2))
cL,cH,sL,sH=[(lambda n:lambda x:t(x,n))(n) for n in (10,12,7,9)]
o=F(1)
checks=[]
def less(a,b):
    assert a<b,(a,b)
    checks.append((b-a))
l,h=floor10,ceil10
p,S,L,K,Y,D=map(F,['.16','.566','.989','.959','.283','1.078'])
less(h(1+p),D)
less(h(2*p),S)
less(h(F(9,2)*p),F('.849'))
less(h(p/2),Y)
less(L,l(1-Y**2/4))
less(K,l(1-S**2/4))
less(F(3,2)*S/(4*(L+K)),F('.11'))
less(p,8*sL('.1')*sL('.225')*cL('.325'))
less(2*D*sH('.1'),F('.216'))
less(F('.84'),sL('1'))
less(cH(F('3.1415')/6-F('.1')),F('.913'))
less(F('.41'),sL(F('3.1415')/6-F('.1')))
less(F('.26'),L*F('.41')-Y*F('.913')/2)
less(0,L*F('.84')-Y*D/4)
less((1-L)*F('.913')+Y*D/4,F('.09'))
less(F('.09')/2,F('.68')/8)
less(F('.422'),sL('.55')-sH('.1'))
less(h(2*p/(1+p)),2*F('.422')*F('.625'))
less(F('.5'),F('.51')-F('.51')**3*S**2/6)
less(F('.134'),1-F('1.02')*F('.849'))
for x in map(F,['.45','.70']):
    less(F('.08')+F('.76')*x,sL(x+F('.1'))-sH('.1'))
less(F('.18'),F('.08')+F('.76')*F('.134'))
less(F('.3809')**2,4*F('.12915')*F('.3116'))
less(F('.25')+F('.11')**2+F('.625')**2+F('.625')*D/2,1)
less(F('.25')+F('.11')**2,F('.513')**2)
less(F('.41')*D+F('.513'),1)
less(F('.513')*S,2*sL('.15'))
less(F('.75'),sL('.85'))
less(F('1.826')*F('.41'),F('.75'))
less(F('1.072'),2*sL('.7')-F('.216'))
less(D*h(F(3)),F('1.868'))
less(1/(4*(1+K)),F('.128'))
less(F('.515')*F('1.868'),F('1.072'))
print('rational guards:',len(checks),'min slack times 1e8 floored',min(checks)*10**8//1)

# Independent geometric stress: reconstruct X from XV=1 and XU=D
# in the QU frame and rotate into the trapezoid, no series used.
from decimal import Decimal as dec,getcontext
getcontext().prec=150
def rot(x):
    return (-x[1],x[0])
def mul(t,x):
    return (t*x[0],t*x[1])
def plus(x,y):
    return (x[0]+y[0],x[1]+y[1])
def dot(x,y):
    return sum(u*v for u,v in zip(x,y))
def cross(x,y):return dot(rot(x),y)
def sq(x,y):
    return sum((u-v)**2 for u,v in zip(x,y))
ns=0
for p in [dec('0.16')*(1-dec('1e-15'))]+[dec(10)**-j for j in [1,2,3,5,8,12,20,30,40,50,60]]:
    for j in range(161):
        ratio=dec(1)/2+dec(3)*j/320
        D=(1+p).sqrt()
        s=(p*ratio).sqrt()
        t=(p/ratio).sqrt()
        L=(1-(t-s)**2/4).sqrt()
        Q=(dec(0),dec(0))
        A=(t,dec(0))
        V=((t+s)/2,L)
        Y=((t-s)/2,L)
        E=(t/2,(1-t*t/4).sqrt())
        J=(t/2,L-(1-s*s/4).sqrt())
        U=mul(D,plus(mul(D/2,Y),mul(-(1-D*D/4).sqrt(),rot(Y))))
        B=4*cross(U,V)
        C=p+4*(D*D-dot(U,V))
        a=2*p/(B+(B*B-4*p*C).sqrt())
        X=mul(2*a/(1+a*a),plus(mul(a,U),rot(U)))
        assert abs(sq(X,U)-(1+p))<dec('1e-135')
        assert abs(sq(X,V)-1)<dec('1e-135')
        chain=[sq(x,y) for x,y in [(Q,J),(X,J),(Q,A),(X,A),(U,E),(X,Y),(X,E),(E,J)]]
        assert all(x<y for x,y in zip([0]+chain,chain+[1]))
        ns+=1
print('geometric stress only (up to p=1e-60 incl both s/t endpoints):',ns,'strict chains')
