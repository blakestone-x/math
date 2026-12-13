from fractions import Fraction as Q

scale=10**38
class I:
    def __init__(self,a,b=None):
        a=Q(a)
        b=a if b is None else Q(b)
        assert a<=b
        self.a=Q((a*scale)//1,scale)
        self.b=Q(-((-b*scale)//1),scale)
    def __add__(self,z):
        z=iv(z)
        return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,z):return self+(-iv(z))
    def __rsub__(self,z):return iv(z)+(-self)
    def __mul__(self,z):
        z=iv(z)
        w=(self.a*z.a,self.a*z.b,self.b*z.a,self.b*z.b)
        return I(min(w),max(w))
    __rmul__=__mul__
    def __truediv__(self,z):
        z=iv(z)
        assert z.a>0
        return self*I(1/z.b,1/z.a)
    def __rtruediv__(self,z):return iv(z)/self
    def __pow__(self,n):
        assert n>=1
        return self if n==1 else self*(self**(n-1))
    def has(self,x):return self.a<=x<=self.b
    def inside(self,a,b):return Q(a)<self.a<=self.b<Q(b)
    def dec(self,n=15):
        return (int(self.a*10**n),int(self.b*10**n)+1)
def iv(x):return x if isinstance(x,I) else I(x)
# Independent degree-three calculation directly from the two area
# constraints and the pressure jump. No use of the F' formula or integration
# of a pressure derivative to get the cubic length coefficient.
def rad(v):
    v=iv(v)
    assert 0<=v.a<=v.b<=16
    def isolevel(t):
        lo=Q(0);hi=Q(4)
        for _ in range(135):
            mid=(lo+hi)/2
            if mid*mid<t:lo=mid
            else:hi=mid
        return lo,hi
    return I(isolevel(v.a)[0],isolevel(v.b)[1])
from math import comb
def pi_interval():
    n=75
    part=sum(Q(3*comb(2*j,j),16**j*(2*j+1)) for j in range(n))
    return I(part,part+Q(4,4**n))
def segment():
    n=75
    s=Q(1,3); z=Q(1)
    for j in range(1,n):
        z*=Q(2*j-3,2*j)
        s+=z*(Q(1,2)**(2*j+1)-Q(1,6)**(2*j+1))/(2*j+1)
    return I(s-Q(1,4**n),s)
def add(*polys):
    return [sum(row) for row in zip(*polys)]
def mult(p,q):
    return [sum(p[j]*q[k-j] for j in range(k+1)) for k in range(4)]
def const(a,b=0):return [iv(a),iv(b),I(0),I(0)]
def sc(a,x):return [a*u for u in x]
def ratio(p,q):
    a=[]
    for k in range(4):a.append((p[k]-sum(a[j]*q[k-j] for j in range(k)))/q[0])
    return a
def sq(x):return mult(x,x)
def expr(x,d,h,w):
    h2=sq(h);h3=mult(h2,h)
    sh=add(h,sc(Q(-1,6),h3)); ch=add(const(1),sc(Q(-1,2),h2))
    J=add(sc(Q(1,3),h),sc(Q(2,45),h3))
    off=add(x,sc(-1,mult(ratio(sh,ch),add(sc(rt,p),ratio(add(sq(p),sc(-1,sq(x))),sc(2,d))))))
    area=[];length=[]
    for q in [-1,1]:
        T=add(p,sc(q,x))
        t=add(const(pi/6),sc(q,h))
        s=sc(Q(1,2),add(ch,sc(q*rt,sh)))
        c=sc(Q(1,2),add(sc(rt,ch),sc(-q,sh)))
        G=ratio(add(t,sc(-1,mult(s,c))),sc(4,sq(s)))
        area.append(add(mult(d,T),mult(G,sq(T)),sc(-2*q,mult(sq(d),J))))
        length.append(mult(T,ratio(t,s)))
    L=add(*length,sc(2,mult(d,add(const(1),sc(Q(1,6),h2)))))
    total=add(*area,sc(-1,const(2*a,Q(-1,6))))
    diff=add(area[1],sc(-1,area[0]),const(0,-w))
    return total,off,diff,L
def ray(w):
    x=const(0);d=const(d0);h=const(0)
    C=2*d0+4*g*p[0]
    K=rt*p[0]+p[0]**2/(2*d0)
    Q0=2*(Q(1,2)-2*rt*g)*p[0]**2-4*d0**2/3
    for k in (1,2,3):
        a0,b0,c0,_=expr(x,d,h,w)
        d[k]=-a0[k]/H
        h[k]=(C*b0[k]-c0[k])/(C*K+Q0)
        x[k]=K*h[k]-b0[k]
    a0,b0,c0,L=expr(x,d,h,w)
    assert all(t.has(0) for t in a0+b0+c0)
    assert L[0].has(3) and L[1].has(0)
    return L
assert __debug__
pi=pi_interval();rt=rad(3);c=pi/6+rt/4;g=pi/6-rt/4
H=5/(3*c);a=H/3;p=const(H/2,Q(1,2));d0=I(2)/3-g*p[0]
D=8*((I(2)/3-c*p[0])*p[0]/3+p[0]**2*segment())
assert D.inside('1.5094787841074','1.5094787841075')
l0,l1=ray(I(0)),ray(I(1))
w=rad(l0[2]/(l0[2]-l1[2]))
assert w.inside('1.9791874204303','1.9791874204304')
L=ray(w);chi=-L[3]
assert L[2].has(0) and chi.inside('.3459096477835','.3459096477836')
assert (D**2/chi).inside('6.5870559386548','6.5870559386549')
assert ray(Q(5,2))[2].b<0<l0[2].a
for name,x in [('D',D),('w',w),('chi',chi),('D^2/chi',D**2/chi)]:
    print(name,'times 10^15 enclosed in',x.dec())
