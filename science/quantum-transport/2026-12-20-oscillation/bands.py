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

# Positive rational quadrature on [-1,1], exact through degree 32.
abscissas=[0,98,195,290,383,471,556,634,707,773,831,882,924,957,981,995,1000]
nodes=[Fraction(k,1000) for k in [-z for z in abscissas[:0:-1]]+abscissas]
def weight(x):
    p=[Fraction(1)]
    for y in nodes:
        if x==y: continue
        p=[(a-y*b)/(x-y) for a,b in zip([0]+p,p+[0])]
    return sum(p[i]/(i+1) for i in range(0,len(p),2))
weights=[weight(x) for x in nodes]
assert min(weights)>0
for i in range(33):
    assert sum(w*t**i for w,t in zip(weights,nodes))==Fraction(1-i%2,i+1)
quad=[(I(t),I(p)) for t,p in zip(nodes,weights)]
def mag(z): return max(abs(z.a),abs(z.b))
def symmetric(z): return I(-mag(z),mag(z))
def mean(gen):
    return sum(v*p for v,(_,p) in zip(gen,quad))+symmetric(I('1e-14'))
def occ(z,n):
    # |z-n|<1/4, truncate exponential at degree 24
    t=z-n
    assert mag(t)<D//4
    p=I(1)
    for k in range(24,0,-1): p=1+t*p/k
    return 1/(1+e**n*(p+symmetric(I('1e-39'))))

w0=I('.00917')
w=I('.00342')
eps=I('.2')
r=I('1e-8')
def system(radius):
    X=I('-.00034294467008')+symmetric(radius)
    Y=I('-.00127704420533')+symmetric(radius)
    M=I('6.00075553429678')+symmetric(radius)
    m=u+X
    temp=(1+(2*Y-2*u*X-X**2)/c).sqrt()
    temp.check('.95','1.05')
    m.check('1.95','2.05')
    def sample(t):
        E0=w0*eps*t/2
        Ey=y+w*eps*t/2
        Ex=x+eps*t/2
        mp=[(E,occ((m+E)/temp,n+u)) for E,n in ((E0,0),(Ey,y),(Ex,x),(-Ex,-x))]
        L0=occ((M+E0)/2,3)
        Ly=occ((M+Ey)/2,4)
        v=w0*(mp[0][1]-L0)
        j=w*(mp[1][1]-Ly)
        k0=w0*L0*(1-L0)/2
        ky=w*Ly*(1-Ly)/2
        return (mp,(v+j+2*(mp[2][1]+mp[3][1]-1))/scale,
                -(E0*v+Ey*j)/scale,(k0+ky)/scale,-(E0*k0+Ey*ky)/scale)
    pts,*cols=zip(*(sample(t) for t,p in quad))
    j0,j1,k0,k1=map(mean,cols)
    def jet(P,Q,odd=False):
        assert max(mag(P),mag(Q))<=4*D
        R=2*(Q-m*P)/(c*temp**2)
        S=-(P**2)/(c*temp**2)
        def occupation(E,Fp):
            a=(m+E)/temp
            z=P/temp
            p=z-a*R/2
            q=-z*R/2+a*(-S/2+3*R**2/8)
            t=z*(-S/2+3*R**2/8)+a*(3*R*S/4-5*R**3/16)
            h=1-2*Fp
            G=Fp*(1-Fp)
            return [-G*v for v in (p,q-h*p*p/2,t-h*p*q+(1-6*G)*p**3/6)]
        def at(pt):
            (E0,_),(Ey,_),(Ex,_),_=pt
            ans=[]
            for v,j,k,l in zip(*(occupation(E,p) for E,p in pt)):
                J=w0*v+w*j
                W=E0*w0*v+Ey*w*j
                if odd: W+=2*Ex*(k-l)
                else: J+=2*(k+l)
                ans.extend([J/scale,-W/scale])
            return ans
        ans=list(map(mean,zip(*(at(pt) for pt in pts))))
        return list(zip(ans[::2],ans[1::2]))
    H=jet(I(1),I(0))
    V=jet(I(0),I(1))
    xx=H[1]
    yy=V[1]
    xy=[s-j-k for s,j,k in zip(jet(I(1),I(1))[1],xx,yy)]
    a,h=H[0]
    b,d=V[0]
    return ([j0,j1,a+d],[[a,b,k0],[h,d,k1],[2*xx[0]+xy[1],xy[0]+2*yy[1],I(0)]],jet)

f0=system(I(0))[0]
_,A,jet=system(r)
B=[[I((v.a+v.b)//2,(v.a+v.b)//2) for v in row] for row in A]
def cofactor(i,j):
    (p,q),(x,y)=[[v for l,v in enumerate(row) if l!=j] for k,row in enumerate(B) if k!=i]
    return (-1)**(i+j)*(p*y-q*x)
delta=sum(B[0][j]*cofactor(0,j) for j in range(3))
def norm(A): return I(0,max(sum(mag(v) for v in row) for row in A))
R=norm([[cofactor(j,i)/delta for j in range(3)] for i in range(3)])
E=norm([[a-b for a,b in zip(row,mid)] for row,mid in zip(A,B)])
q=R*E
offset=R*norm([[x] for x in f0])/r
print('inverse norm bound',R,'derivative deviation',E)
print('Lipschitz bound',q,'relative offset',offset)
assert q.b+offset.b<D

a,h=jet(I(1),I(0),True)[0]
b,d=jet(I(0),I(1),True)[0]
tr=a+d
det=a*d-b*h
print('transverse trace',tr,'det',det)
tr.check(-100,0)
det.check(1,1000)
(a,b,j0),(h,d,j1),(z0,z1,_)=A
det=a*d-b*h
omega=det.sqrt()
xprime=(b*j1-d*j0)/det
yprime=(h*j0-a*j1)/det
Mprime=(z0*xprime+z1*yprime)/2
print('frequency',omega,'bias slope',Mprime)
omega.check('1.7','1.9')
Mprime.check('.60','.64')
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
l1.check('-5','-4')
