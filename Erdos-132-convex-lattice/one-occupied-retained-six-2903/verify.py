"""2903. Exact squared chord order and weighted path checks."""
from fractions import Fraction as F
from math import isqrt

def L(x):
    assert x>=0
    return F(isqrt(x.numerator*10**20//x.denominator),10**10)
def U(x):
    return L(x)+F(1,10**10)
def mul(x,y):
    assert 0<=x[0]<=x[1] and 0<=y[0]<=y[1]
    return x[0]*y[0],x[1]*y[1]
def sq(x):
    return mul(x,x)
def twice(x):
    return 2*x[0],2*x[1]
def add(x,y):
    return x[0]+y[0],x[1]+y[1]

def spans():
    n=128
    low=F(16,15)
    step=(F(109,100)-low)/n
    margins=[F(100)]*10
    one=(F(1),F(1))
    for j in range(n):
        d=low+j*step
        e=d+step
        c=(e+1)/(2*e),(d+1)/(2*d)
        R=d/U(2+2*c[1]),e/L(2+2*c[0])
        x2=d*(d-1),e*(e-1)
        m=L(d*d-x2[1]/4)-U(1-x2[0]/4),U(e*e-x2[0]/4)-L(1-x2[1]/4)
        lam=1-m[1]/R[0],1-m[0]/R[1]
        assert 0<lam[0]<=lam[1]<1
        def g(t):
            return 4*t*t-2*t-1
        A1=sq((d,e))
        A2=x2
        A4=mul(sq(twice(c)),A2)
        A5=mul(A1,sq((g(c[0]),g(c[1]))))
        B1=mul(sq(lam),A1)
        B2=mul(sq(lam),A2)
        C0=sq(m)
        C2=add(C0,mul(lam,A2))
        C3=add(C0,lam)
        C4=add(C0,mul(lam,A4))
        a=[C0,B2,C2,A2,C4,A4,A5,B1,C3,one,A1]
        for k,(u,v) in enumerate(zip(a,a[1:])):
            assert u[1]<v[0]
            margins[k]=min(margins[k],v[0]-u[1])
    print("bins",n,"squared adjacent margin floors /10000",*[int(x*10000) for x in margins])

def masks():
    for lost in [-1]+list(range(8)):
        edges=[(x,x+1) for x in (0,1,2,3,4,6) if lost not in (x,x+1)]
        k=len(set(sum((list(x) for x in edges),[])))
        z=k-len(edges) # components of the nonisolated induced forest
        p=0
        for r in (0,1,2,3,4,5,6,7):
            if r==lost or (r-1,r) in edges or (r,r+1) not in edges:
                continue
            s=r
            while (s,s+1) in edges:
                s+=1
            p+=(s-r-1)//2
        weights=[3,3]+[4]*(z-1)+[2]*p
        f=3 if lost==-1 else 2
        need=sum(sorted(weights,reverse=True)[f:])
        assert need>11-k-2
        print("omitted",lost,"k,z,p",k,z,p,"needed",need,"free",11-k-2)
    assert 2*9+10>3*(11-3)

if __name__=="__main__":
    spans()
    masks()
