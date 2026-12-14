"""Fixed-denominator outward arithmetic and automatic differentiation."""
from math import factorial
from fractions import Fraction as F
from functools import lru_cache

Q=10**56
class I:
    __slots__='a','b'
    def __init__(self,a,b):
        assert type(a)==int and type(b)==int and a<=b
        self.a=a;self.b=b
    def __neg__(self):return I(-self.b,-self.a)
    def __add__(self,t):
        if not isinstance(t,I):t=pt(t)
        return I(self.a+t.a,self.b+t.b)
    __radd__=__add__
    def __sub__(self,t):return self+(-t)
    def __rsub__(self,t):return -self+t
    def __mul__(self,t):
        if type(t)==int:
            return I(self.a*t,self.b*t)if t>=0 else I(self.b*t,self.a*t)
        if not isinstance(t,I):t=pt(t)
        x,y=self.a,self.b;z,w=t.a,t.b
        a=x*z,x*w,y*z,y*w
        return I(min(a)//Q,-((-max(a))//Q))
    __rmul__=__mul__
    def __truediv__(self,d):
        assert type(d)==int and d>0
        return I(self.a//d,-((-self.b)//d))
    def mag(self):return max(abs(self.a),abs(self.b))
    def inside(self,a,b):return a*Q<self.a and self.b<b*Q


def pt(x):
    if type(x)==int:return I(x*Q,x*Q)
    if isinstance(x,I):return x
    t=F(x)*Q
    return I(t//1,-((-t)//1))

def atan(q):
    a=sum(F((-1)**j,(2*j+1)*q**(2*j+1))for j in range(44))
    return I(pt(a).a,pt(a+F(1,89*q**89)).b)
PI=16*atan(5)-4*atan(239)

@lru_cache(None)
def coeff(name):
    assert name in ('S','C','H','A')
    d=int(name in ('S','A'))
    h={'S':0,'C':0,'H':1,'A':2}[name]
    return [pt(F((-1)**j*(2**(2*j+d)if name=='A' else 1),factorial(2*j+d+h)))
            for j in range(31,-1,-1)]

def trig(name,t):
    # Simultaneous Horner evaluation of the series and its derivative.
    assert t.mag()<=Q*(1 if name=='A' else 2)
    z=t*t
    s=ds=pt(0)
    for a in coeff(name):
        ds=ds*z+s
        s=s*z+a
    ds=ds*t*2
    if name in ('S','A'):
        ds=ds*t+s
        s=s*t
    assert 2*65*2**64*Q<factorial(64)
    tail=I(-1,1)
    return s+tail,ds+tail

class Jet:
    def __init__(self,v,g=None):
        self.v=pt(v)
        self.g={}if g is None else g
    def __neg__(self):return Jet(-self.v,{i:-u for i,u in self.g.items()})
    def __add__(self,b):
        if not isinstance(b,Jet):return Jet(self.v+b,self.g)
        g=dict(self.g)
        for i,u in b.g.items():g[i]=g.get(i,pt(0))+u
        return Jet(self.v+b.v,g)
    __radd__=__add__
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        if not isinstance(b,Jet):return Jet(self.v*b,{i:u*b for i,u in self.g.items()})
        g={i:u*b.v for i,u in self.g.items()}
        for i,u in b.g.items():g[i]=g.get(i,pt(0))+u*self.v
        return Jet(self.v*b.v,g)
    __rmul__=__mul__
    def __truediv__(self,d):return Jet(self.v/d,{i:u/d for i,u in self.g.items()})

def jets(name,x):
    v,d=trig(name,x.v)
    return Jet(v,{i:a*d for i,a in x.g.items()})
def vals(name,x):return trig(name,x)[0]

def inverse(rows):
    # Only proposes a preconditioner, rounded to 12 places.
    n=len(rows)
    def approx(v):return F(round(F(v.a+v.b,2*Q)*10**12),10**12)
    a=[[approx(z.g.get(i,pt(0)))for i in range(n)]+[F(int(i==j))for i in range(n)]
       for j,z in enumerate(rows)]
    for i in range(n):
        k=max(range(i,n),key=lambda k:abs(a[k][i]))
        a[i],a[k]=a[k],a[i]
        t=a[i][i];assert t
        a[i]=[v/t for v in a[i]]
        for k in range(n):
            if i!=k and a[k][i]:a[k]=[v-a[k][i]*w for v,w in zip(a[k],a[i])]
    return [[pt(F(round(v*10**12),10**12))for v in row[n:]]for row in a]

CENTER=[
    1538206496786983140054880747131573217788350,
    1814470096982702909988830644614386205906301,
    1195019093714830446985551248367590380271662,
    1691123634651858818105048778172668571703736,
    2611735116359630735129769829861126573595386,
    2492811871091652162178186226465954872369496,
    692240933901991561862548628242878182203714,
    772653404652704737041794098862887504135240,
    3771093417428292431866729578360072453989661,
]
C0=[pt(F(t,10**43))for t in CENTER]

def plus(a,b):return a[0]+b[0],a[1]+b[1]
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def model(z,PI,func):
    a,R,C,g,r,b,u,v,t=z
    zero=a*0
    half=(zero+1)/2
    def chord(x,y,th):
        d=x*func('H',y/2)
        return d*func('C',th+y/2),d*func('S',th+y/2)
    def rise(t):
        h=func('H',t/2)
        return h*h*t/2
    def area(l,t):
        return l*l*func('A',t/2)/2
    w=u+v
    A=(a,zero)
    B=plus(A,chord(R,u,PI/3))
    dx,dy=chord(C,v,PI/3-u-v)
    D=plus(B,(-dx,dy))
    M=plus(D,(-g*func('H',w),-g*rise(w)))
    S=plus(B,(r*func('H',u),r*rise(u)))
    T=plus(D,(b*rise(t),b*func('H',t)))
    qa=area(R,u)
    qc=area(C,v)
    qg=-area(g,w)
    qr=-area(r,u)
    qb=area(b,t)
    AF=(det(A,B)+det(B,D)+det(D,M))/2+qa+qc+qg
    AR=(S[1]/2-det(B,S)-det(A,B))/2-qr-qa
    AB=(-det(D,M)+det(D,T)+T[0]/2)/2-qg+qb
    vals=[M[0],S[0]-half,T[1]-half,AF-half/10,AR-half/10,AB-half/10,
          u*C*(r+R)-v*r*R,(w*C+v*g)*b-t*g*C,t+w-PI/6]
    return vals,(A,B,D,M,S,T),(AF,AR,AB)

def total(z):
    a,R,C,g,r,b=z[:6]
    return 2*a+4*(R+C+g+r+b)
def check(radius):
    rad=radius*Q
    assert rad.denominator==1
    rad=rad.numerator
    box=[v+I(-rad,rad)for v in C0]
    f0=model(C0,PI,vals)[0]
    variables=[Jet(v,{i:pt(1)})for i,v in enumerate(box)]
    rows=model(variables,Jet(PI),jets)[0]
    assert len(rows)==len(f0)==9
    C=inverse(rows)
    err=max(sum((b*t for b,t in zip(row,f0)),pt(0)).mag()for row in C)
    jac=[[y.g.get(i,pt(0))for y in rows]for i in range(9)]
    norm=max(sum((int(i==j)-sum((b*r for b,r in zip(row,col)),pt(0))).mag()
                   for j,col in enumerate(jac))for i,row in enumerate(C))
    assert norm*10**10<Q   # Contraction factor < 10^-10 on the small box.
    assert err<5*10**12     # Center displacement < 5*10^-44.
    assert err*Q+norm*rad<rad*Q
    return box,norm,err

from math import isqrt
def sq(t):
    assert t.a>=0
    return I(isqrt(t.a*Q),isqrt(t.b*Q)+1)
def lt(x,y):return pt(x).b<pt(y).a
def chain(*xs):return all(lt(x,y) for x,y in zip(xs,xs[1:]))
def fmt(i,x):return f'{i} {F(x.a,Q)} {F(x.b,Q)}'
def require(x,a,b):assert chain(a,x,b),(a,x.a,x.b,b)
def old_rational_floor():
    # Compare with the audited 2543 polynomial competitor; even Taylor order.
    edges=[(852,1602,'7/200'),(-705,964,'39/1000'),(-1685,-124,'-206905299/2854601000'),
           (2610,90,'-3808313/113670000'),(465,2434,'1163104701/6140581000')]
    lower=pt(F(3076,10000))
    for x,y,m in edges:
        m=F(m)
        multiplier=1+m*m/6-m**4/40+m**6/112-5*m**8/1152
        assert multiplier>0
        lower+=4*pt(multiplier)*sq(pt(F(x*x+y*y,10**8)))
    return lower.a

def certify():
    if not __debug__:raise RuntimeError("Run without -O")
    small,norm,err=check(F(1,10**31))
    print('9 equations: defect < 5e-44; contraction < 1e-10 on radius 1e-31')
    a,R,C,g,r,b,u,v,t=small
    assert all(lt(0,z) for z in small)
    w=u+v
    assert chain(0, PI/3, PI/3+u, PI/2)
    assert chain(PI/2, 2*PI/3+u,2*PI/3+w,PI)
    assert chain(0,u,w,PI/6,PI/2)
    assert chain(0,PI/3+w,PI/2)
    _, ((ax,ay),(bx,by),(dx,dy),(mx,my),(sx,sy),(tx,ty)),areas=model(small,PI,vals)
    assert chain(0,ax,dx,tx,bx,F(1,2)) and chain(0,by,sy,my,dy,F(1,2))
    assert ay.a==ay.b==0
    for x,y in [(mx,0),(sx,F(1,2)),(ty,F(1,2))]+[(x,F(1,20))for x in areas]:
        assert x.a<=pt(y).a<=pt(y).b<=x.b
    print('monotone boxes separated; two smooth mirrors; exact areas by root equations')
    length=total(small)
    require(length,'4.2297052244776666569659308404','4.2297052244776666569659308405')
    print('4.2297052244776666569659308404 < interior length < 4.2297052244776666569659308405')
    assert old_rational_floor()>pt('4.2297057302').b>length.b
    print('audited 2543 rational competitor > 4.2297057302 in the same normalization')
    normalized=sq(pt(10))*(4+length)
    require(normalized,'26.02461298113672270649560023','26.02461298113672270649560025')
    print('26.02461298113672270649560023 < exterior-once perimeter, unit cells < 26.02461298113672270649560025')
if __name__=='__main__':certify()
