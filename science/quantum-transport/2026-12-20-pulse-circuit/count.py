"""Pole count for the Foster synthesis. All sign tests use integer endpoints."""
from math import isqrt

scale=10**110
class I:
    def __init__(self,l,h):
        assert isinstance(l,int) and isinstance(h,int) and l<=h
        self.l,self.h=l,h
    def __add__(self,b):
        if isinstance(b,Dual):return NotImplemented
        b=ival(b)
        return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return b+(-self)
    def __mul__(self,b):
        if isinstance(b,Dual):return NotImplemented
        b=ival(b)
        r=[x*y for x in (self.l,self.h) for y in (b.l,b.h)]
        return I(min(r)//scale,-(-max(r)//scale))
    __rmul__=__mul__
    def inv(self):
        assert self.l>0
        return I(scale**2//self.h,-(-scale**2//self.l))
    def sq(self):return self*self
    def root(self):
        return I(isqrt(self.l*scale),isqrt(self.h*scale)+1)
    def mag(self):return max(abs(self.l),abs(self.h))
    def nonzero(self,threshold=0):return self.h<-threshold or self.l>threshold

class Dual:
    def __init__(self,x,d=1):
        self.x,self.d=ival(x),ival(d)
    def __add__(self,b):
        if not isinstance(b,Dual):b=Dual(b,0)
        return Dual(self.x+b.x,self.d+b.d)
    __radd__=__add__
    def __neg__(self):return Dual(-self.x,-self.d)
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return b+(-self)
    def __mul__(self,b):
        if not isinstance(b,Dual):b=Dual(b,0)
        return Dual(self.x*b.x,self.x*b.d+self.d*b.x)
    __rmul__=__mul__

def ival(x):
    if isinstance(x,I):return x
    return I(x*scale,x*scale)

def exact(n,d):
    assert scale%d==0
    return I(n*(scale//d),n*(scale//d))

def box(seeds,index):
    """Enclose positive-real-part lower roots of a normalized side factor."""
    nu=exact(1,250)
    h=(index//2)*nu
    U=(h+(1+h*h).root()).sq()
    aa=(exact(8255901,10**10)*nu).sq()
    bb=(exact(3079217,10**10)*nu*2*U*(1+U).inv()).sq()
    # p + sign*i*q = (z^2-1)^2 (z^2-U)^2
    #            + sign*i*z^2 (aa*(z^2-U)^2 + bb*(z^2-1)^2)
    p=[U*U,-2*U*(1+U),1+4*U+U*U,-2*(1+U),1]
    q=[0,aa*U*U+bb,-2*(aa*U+bb),aa+bb,0]
    radius=scale//10**64
    assert len(seeds)==4
    modes=[]
    for j,(u,v) in enumerate(seeds):
        assert radius<u<12*scale//10 and -scale//10<v<-radius
        assert all(max(abs(a-u),abs(b-v))>2*radius for a,b in seeds[:j])
        x,y=I(u,u),I(v,v)
        for sign in (1,-1):
            a,b,c,d=[ival(0)]*4
            for n in range(8,-1,-1):
                c,d=c*x-d*y+a,c*y+d*x+b
                a,b=a*x-b*y,a*y+b*x
                if n%2==0:
                    a+=p[n//2]
                    b+=sign*q[n//2]
            if a.mag()+b.mag()<scale//10**82:
                assert c.nonzero(scale//10**16) or d.nonzero(scale//10**16)
                break
        else:raise ArithmeticError("No root bracket")
        modes.append((I(u-radius,u+radius),I(v-radius,v+radius)))
    assert sum(1 for _,v in modes if v.h < -scale//10**6)>=2
    assert all(v.h < -4*scale//10**7 for _,v in modes)
    return modes

def cert(zones,brackets):
    nu=exact(1,250)
    k=exact(19672633,10**8)
    assert __debug__
    # At a given t evaluate d=A+i*x*B, x^2=X.
    def side(X,Z):
        A,B=ival(1),ival(0)
        for u,v in Z:
            r=X-u*u-v*v
            A,B=A*r+2*X*B*v,B*r-2*A*v
        return A,B
    a,b=box(zones[0],2),box(zones[1],-2)
    s5=ival(5).root()
    def test(t,j):
        X=1+exact(1,250)*t
        assert (X.x if isinstance(X,Dual) else X).l>0
        A,B=side(X,a)
        C,D=side(X,b)
        if j==0:return A
        if j==1:return C
        W=exact(19672633,10**8)*t
        P=t*t-100*X
        H=-(3+s5)*P*P*P*W*W+(1+s5)*X*P*W*W*W*W
        J=(1+s5)*P*P*P*P*W-(3+s5)*X*P*P*W*W*W+X*X*W*W*W*W*W
        return H*A*C-(2*P*P*P*P*P+X*H)*B*D-J*(A*D+B*C)
    radius=scale//10**47
    assert [len(v) for v in brackets]==[4,4,16]
    all_roots=sorted(sum(brackets,[]))
    assert all(u+2*radius<v for u,v in zip(all_roots,all_roots[1:]))
    for j,points in enumerate(brackets):
        for t in points:
            lo=test(I(t-radius,t-radius),j)
            hi=test(I(t+radius,t+radius),j)
            assert (lo.h<0<hi.l or hi.h<0<lo.l),(j,t,lo.l,lo.h,hi.l,hi.h)
    print("Verified 8 lower roots with positive real part and 4+4+16 disjoint positive frequency brackets")
    def splitter(x,c,group):
        U=(c+(1+c*c).root()).sq()
        aa=(exact(8255901,10**10)*nu).sq()
        bb=(exact(3079217,10**10)*nu*2*U*(1+U).inv()).sq()
        X=x*x
        p=(X-1).sq()*(X-U).sq()
        q=X*(aa*(X-U).sq()+bb*(X-1).sq())
        d=(p*p+q*q).root()
        alpha=0
        for u,v in group:
            for w in u,-u:
                alpha-=2*v*((x-w).sq()+v*v).inv()
        return p*d.inv(),q*d.inv(),d,alpha
    def tank(j,t):
        X=1+nu*t
        x=X.root()
        l,u,dl,al=splitter(x, nu,a)
        r,v,dr,ar=splitter(x,-nu,b)
        if j==0:
            alpha=al
            unit=[l,-u,0,0]
        elif j==1:
            alpha=ar
            unit=[0,0,-v,r]
        else:
            A,B=side(X,a)
            C,D=side(X,b)
            W=k*t
            P=t*t-100*X
            H=-(3+s5)*P*P*P*W*W+(1+s5)*X*P*W*W*W*W
            J=(1+s5)*P*P*P*P*W-(3+s5)*X*P*P*W*W*W+X*X*W*W*W*W*W
            F=P*P*P*P*P
            h=(F+X*H)*(A*D+B*C)+J*(A*C-X*B*D)
            assert h.nonzero()
            hi=h.inv() if h.l>0 else -(-h).inv()
            # h = Im(central denominator * d_left * d_right) / x
            alpha=2*X*test(Dual(t),2).d*hi*250
            a1=(1+F*(A*D-B*C)*hi)*exact(1,2)
            a2=1-a1
            cross=X*X*W*W*W*W*W*dl*dr*hi*exact(1,2)
            if a1.l>a2.l:
                w1=a1.root()
                w2=cross*w1.inv()
            else:
                w2=a2.root()
                w1=cross*w2.inv()
            unit=[w1*u,w1*l,w2*r,w2*v]
        factor=2*alpha.root().inv()
        return x,[factor*z for z in unit]
    entries=[tank(j,I(t-radius,t+radius)) for j,points in enumerate(brackets) for t in points]
    entries.sort(key=lambda row:row[0].l)
    def endpoint(group,dc):
        r=(1+s5)*k*nu
        for u,v in group:r-=4*v*((u*u+v*v).inv() if dc else 1)
        value=(2*r.inv()).root()
        assert 20*scale<value.l and value.h<30*scale
        return value
    return entries,[endpoint(z,dc) for dc in (True,False) for z in (a,b)]
