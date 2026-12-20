"""Outward integer verification of the two-probe supercritical Hopf."""
from fractions import Fraction
from math import isqrt, factorial

D=10**42
def ceildiv(a,b): return -((-a)//b)
def show(a):
    return ('-' if a<0 else '')+str(abs(a)//10**12)+'.'+str(abs(a)%10**12).zfill(12)

class I:
    def __init__(self,x,y=None):
        if y is not None:
            self.a,self.b=x,y
        elif isinstance(x,I):
            self.a,self.b=x.a,x.b
        else:
            x=Fraction(x)
            self.a=(x.numerator*D)//x.denominator
            self.b=ceildiv(x.numerator*D,x.denominator)
        assert self.a<=self.b
    def __neg__(self): return I(-self.b,-self.a)
    def __add__(self,x):
        x=I(x)
        return I(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __sub__(self,x): return self+(-I(x))
    def __rsub__(self,x): return I(x)+(-self)
    def __mul__(self,x):
        x=I(x)
        p=[u*v for u in (self.a,self.b) for v in (x.a,x.b)]
        return I(min(p)//D,ceildiv(max(p),D))
    __rmul__=__mul__
    def __truediv__(self,x):
        x=I(x)
        assert x.a*x.b>0
        p=[(u*D,v) for u in (self.a,self.b) for v in (x.a,x.b)]
        return I(min(u//v for u,v in p),max(ceildiv(u,v) for u,v in p))
    def __rtruediv__(self,x): return I(x)/self
    def __pow__(self,n):
        assert type(n)==int
        if n<0: return 1/(self**(-n))
        a=I(1)
        for _ in range(n): a=a*self
        return a
    def sqrt(self):
        assert self.a>0
        return I(isqrt(self.a*D),isqrt(self.b*D)+1)
    def __str__(self):
        return '['+show(self.a//10**30)+', '+show(ceildiv(self.b,10**30))+']'
    def check(self,lo,hi):
        assert I(lo).b<self.a and self.b<I(hi).a,(str(self),lo,hi)
        return self

def atan_inv(n):
    terms=[Fraction((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(51)]
    return I(I(sum(terms[:-1])).a,I(sum(terms)).b)
pi=16*atan_inv(5)-4*atan_inv(239)
s=sum(Fraction(1,factorial(k)) for k in range(51))
e=I(I(s).a,I(s+Fraction(2,factorial(51))).b)
def F(n): return 1/(1+e**n)
def g(n): return F(n)*F(-n)

u,x,y=2,10,2
c=pi**2/3
scale=g(x-u)
w0=2*(F(x-u)-F(x+u))/(F(u)-F(3))
w=-(w0*(u*u+c)*g(u)+2*((u*u+c+u*x)*g(u+x)+(u*u+c-u*x)*g(u-x)))/(((u+y)**2+c)*g(u+y))
for name,z in [('w0',w0),('w*',w),('time scale',scale)]:
    print(name,z)
    z.check(0,1)

def jet(X,Y,odd=False):
    # Degree one through three along (X,Y) times the expansion variable.
    R=2*(Y-u*X)/c
    S=-(X**2)/c
    def occupation(E):
        a=u+E
        p=X-a*R/2
        q=-X*R/2+a*(-S/2+3*R**2/8)
        r=X*(-S/2+3*R**2/8)+a*(3*R*S/4-5*R**3/16)
        h=1-2*F(a)
        return [-g(a)*v for v in (p,q-h*p*p/2,r-h*p*q+(1-6*g(a))*p**3/6)]
    ans=[]
    for v,j,k,l in zip(*map(occupation,(0,y,x,-x))):
        J=w0*v+w*j
        W=y*w*j
        if odd: W+=2*x*(k-l)
        else: J+=2*(k+l)
        ans.append((J/scale,-W/scale))
    return ans

for odd in (True,False):
    a,h=jet(I(1),I(0),odd)[0]
    b,d=jet(I(0),I(1),odd)[0]
    tr=a+d
    det=a*d-b*h
    print('transverse' if odd else 'symmetric','trace',tr,'det',det)
    det.check(1,1000)
    if odd: tr.check(-100,0)
    else:
        # Exact zero follows algebraically from the definition of w.
        assert tr.a<=0<=tr.b
omega=det.sqrt()
slope=(((u+y)**2+c)*g(u+y)*w)/(2*c*scale)
print('frequency',omega,'real-part slope',slope)
omega.check('1.79','1.80')
slope.check(0,5)

def N(p,q):
    v=jet(I(p),(-omega*q-a*p)/b)
    return [(f,-(a*f+b*g1)/omega) for f,g1 in v]

H,V,S,T=N(1,0),N(0,1),N(1,1),N(1,-1)
fxx,gxx=[2*z for z in H[1]]
fyy,gyy=[2*z for z in V[1]]
fxy,gxy=[s-h-v for h,v,s in zip(H[1],V[1],S[1])]
fxxx,gyyy=6*H[2][0],6*V[2][1]
fxyy=S[2][0]+T[2][0]-2*H[2][0]
gxxy=S[2][1]-T[2][1]-2*V[2][1]
l1=(fxxx+fxyy+gxxy+gyyy+(fxy*(fxx+fyy)-gxy*(gxx+gyy)-fxx*gxx+fyy*gyy)/omega)/16
print('first Lyapunov coefficient',l1)
l1.check('-4.50','-4.49')
j0=(w0*g(3)+w*g(4))/(2*scale)
j1=-y*w*g(4)/(2*scale)
xprime=(b*j1-d*j0)/det
yprime=(h*j0-a*j1)/det
xx=jet(I(1),I(0))[1]
yy=jet(I(0),I(1))[1]
xy=[s-j-k for s,j,k in zip(jet(I(1),I(1))[1],xx,yy)]
Mprime=((2*xx[0]+xy[1])*xprime+(xy[0]+2*yy[1])*yprime)/2
print('bias equilibrium slope',xprime,yprime)
print('bias real-part slope',Mprime)
Mprime.check('0.619','0.620')
