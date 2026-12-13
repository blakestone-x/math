"""Finite checks for the critical matching shell. Python 3, standard library."""
from fractions import Fraction as F
from itertools import product
# Q[sqrt 3]
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]
def mul(x,y):return x[0]*y[0]+3*x[1]*y[1],x[1]*y[0]+x[0]*y[1]
def sq(x):return mul(x,x)
def norm(p):return add(sq(p[0]),sq(p[1]))
def d(p,q):return norm((sub(p[0],q[0]),sub(p[1],q[1])))

def corners():
    one=(F(1),F(0));zero=(F(0),F(0));a=(zero,zero)
    k=0
    for i in range(1,201):
        t=F(i,1600)
        m=4*t/(1+t*t)
        L=(1-t*t)/(1+t*t)
        assert 0<m<F(1,2) and L*L+m*m/4==1
        D=(L,m/2)
        T=(D,zero)
        w=((L/2,m/4),(-m/4,L/2))
        x=((F(0),m/2),(-m/2,F(0)))
        assert d(a,T)==sq(D)
        assert d(a,w)==d(w,T)==d(T,x)==d(w,x)==one
        assert d(a,x)==(m*m,F(0))
        assert sub(add(sq(D),d(a,x)),one)==mul((0,m),D)
        k+=1
    print("critical identity and four unit edges:",k)

def charge():
    k=0
    for a,b in product(range(6,31,2),range(41)):
        for S in range(b+1):
            for q in range((b-S)//2+1):
                v=min(a,b-S)-2*q
                if v<0:continue
                h=a+b
                M=b+min(S,2*a)
                N=h+q+v
                assert M+N<=h+2*b
                if b<=a+1:assert min(M,N)<=h
                k+=1
    print("charge extrema:",k)
if __name__=="__main__":
    assert __debug__
    corners()
    charge()
