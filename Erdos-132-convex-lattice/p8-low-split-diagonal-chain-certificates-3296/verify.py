from fractions import Fraction as F
from math import isqrt
class I:
    def __init__(self,a,b=None):
        a,b=F(a),F(a if b is None else b)
        assert a<=b
        k=10**14
        self.a=F((a.numerator*k)//a.denominator,k)
        self.b=F(-((-b.numerator*k)//b.denominator),k)
    def __add__(self,b):
        b=iv(b);return I(self.a+b.a,self.b+b.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,b):return self+-iv(b)
    def __rsub__(self,b):return iv(b)+-self
    def __mul__(self,b):
        b=iv(b)
        q=[x*y for x in [self.a,self.b] for y in [b.a,b.b]]
        return I(min(q),max(q))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b);assert not b.a<=0<=b.b
        return self*I(1/b.b,1/b.a)
    def sq(self):
        return I(0 if self.a<=0<=self.b else min(self.a*self.a,self.b*self.b),max(self.a*self.a,self.b*self.b))
    def sqrt(self):
        assert self.a>=0
        scale=10**15
        j=lambda r:isqrt(r.numerator*scale**2//r.denominator)
        return I(F(j(self.a),scale),F(j(self.b)+1,scale))
def iv(x):return x if isinstance(x,I) else I(x)
def add(z,w):return z[0]+w[0],z[1]+w[1]
def mul(z,w):return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]
def scale(z,k):return z[0]*k,z[1]*k
def conj(z):return z[0],-z[1]
def abssq(z):return z[0].sq()+z[1].sq()
def normdiv(a,b):return scale(mul(a,conj(b)),I(1)/abssq(b))
def sub(a,b):return add(a,scale(b,-1))
one=(I(1),I(0))
zero=(I(0),I(0))
reps=[(0,8),(0,7),(1,3),(0,9),(0,2),(8,9),(1,5),(0,5),(0,4),(1,6),(1,9),(0,3),(0,6),(0,1)]
def polys(u):
    z=(u,(1-u.sq()).sqrt())
    z2=mul(z,z);z3=mul(z,z2);z4=mul(z2,z2)
    G=add(one,add(scale(z,-1),add(z2,add(scale(z3,-1),z4))))
    return z,z4,G,abssq(G),2*u-1
def A_case(u):
    z,z4,G,N,k=polys(u)
    T=(1+N-k.sq())/2
    W=mul(G,(T/N,(N-T.sq()).sqrt()/N))
    X=mul(conj(z4),W)
    if mul(X,conj(z))[0].a>1-F(8,81)**2/2+F(8,81)**4/24:return 100
    ang=one
    vs=[zero]
    for i,gap in enumerate([X,z,z,z,z,X,one]):
        vs.append(add(vs[-1],scale(ang,(-1)**i)))
        ang=mul(ang,gap)
    vs.extend([sub(vs[1],mul(X,conj(z))),add(vs[6],mul(W,z))])
    IV=sorted((abssq(sub(vs[i],vs[j])) for i,j in reps),key=lambda x:x.b)
    mi=None;n=0
    for v in IV:
        if mi is None or v.a>mi:
            n+=1;mi=v.b
    return n
def B_case(u):
    z,z4,G,N,k=polys(u)
    R=(k.sq()/N-I(F(1,4))).sqrt()
    for sig in (-1,1):
        W=mul(G,(I(F(1,2)),sig*R))
        H=mul(W,conj(z4))
        J=sub(one,H)
        Q=abssq(J) # 4 sin²(y/2)
        if Q.a>1: continue
        assert 0<Q.a<Q.b<1
        Y=(1-Q/2,(Q*(1-Q/4)).sqrt())
        A=normdiv(J,sub(one,Y))
        Z=sub(sub(G,W),one)
        Phi=scale(mul(Z,Z),I(1)/abssq(Z))
        B=mul(Phi,conj(mul(mul(z4,mul(A,A)),Y)))
        if not B[1].b<F(49,500):return False,B[1]
    return True,None

def certify(a,b,depth=0):
    u=I(a,b)
    n=A_case(u)
    yes,_=B_case(u)
    if n>=13 and yes:return (1, int(n==100), depth)
    assert depth<9,(a,b,n,yes)
    m=(a+b)/2
    x=certify(a,m,depth+1)
    y=certify(m,b,depth+1)
    return (x[0]+y[0],x[1]+y[1],max(x[2],y[2]))
if __name__=='__main__':
    L=Z=M=0
    for j in range(94400,95160):
        l,z,m=certify(F(j,100000),F(j+1,100000))
        L+=l;Z+=z;M=max(M,m)
    assert (L,Z,M)==(1290,536,2)
    assert F(35,16)+F(8,81)>F(22,7)-F(707,250)*2*(F(5,32)-F(5,32)**3/6)
    assert F(8,81)-F(8,81)**3/6>F(49,500)
    print('PASS exact rational certificates: 1290 leaves, 536 atom-short, all other A leaves with 13 distances, B atom-short')
