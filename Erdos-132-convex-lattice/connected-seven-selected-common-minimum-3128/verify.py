"""Exact scalar checks and squared-distance certificates for the retained seven-path reduction."""
from fractions import Fraction as Q
from math import isqrt
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

S = 10**70

def ceildiv(a,b):
    return -((-a)//b)

class I:
    def __init__(self,a,b=None):
        self.a,self.b=(a*S,a*S) if b is None else (a,b)
        assert isinstance(self.a,int) and isinstance(self.b,int) and self.a<=self.b

    def __neg__(self):
        return I(-self.b,-self.a)

    def __add__(self,y):
        y=cast(y)
        return I(self.a+y.a,self.b+y.b)

    __radd__=__add__

    def __sub__(self,y):
        return self+(-cast(y))

    def __rsub__(self,y):
        return cast(y)+(-self)

    def __mul__(self,y):
        y=cast(y)
        v=(self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        return I(min(v)//S,ceildiv(max(v),S))

    __rmul__=__mul__

    def __truediv__(self,y):
        y=cast(y)
        assert y.a*y.b>0
        return self*I((S*S)//y.b,ceildiv(S*S,y.a))

    def __rtruediv__(self,y):
        return cast(y)/self

def cast(v):
    return v if isinstance(v,I) else I(v)

def rt(v):
    assert v.a>0
    return I(isqrt(v.a*S),isqrt(v.b*S)+1)


# The reference point z and its polynomial, from 3119.
z=I(917769770570*S//10**12,917769770571*S//10**12)
def f(t):
    return (16*t**4-12*t*t+1)**2-4*t*(t-(16*t**5-20*t**3+5*t))
assert f(Q(z.a,S)) < 0 < f(Q(z.b,S))
T=[I(1),z]
for _ in range(2,7):
    T.append(2*z*T[-1]-T[-2])
r,R=[1/(2*rt(1-T[i]*T[i])) for i in (3,2)]
D2=1+1/(4*z*z-1)
Dm=Q('1.192511')
qm=Q('.198799')
mm=Q('.1406')
assert Q(rt(D2).b,S)<Dm
radii=[r,R]
Y=[]
for j in range(1,6):
    x=(1/(4*z*z-1)) if j%2 else 1/(2*z)
    q=rt(D2-x*x/4)-rt(1-x*x/4)
    assert 0<Q(q.a,S) and Q(q.b,S)<qm
    rr=radii[j%2]-q
    assert rr.a>0
    Y.append((j,rr))
assert 2*mm*mm>qm*qm
print("Reference scale: D < 1.192511, q < .198799; q/sqrt(2) < .1406")

def dist2(A,B):
    i,x=A
    j,y=B
    k=abs(i-j)
    return x*x+y*y-2*((-1)**k)*x*y*T[k]

P=[(j,radii[j%2]) for j in range(7)]
for sub in combinations(Y,4):
    E=sorted((dist2(a,b) for a,b in combinations(P+list(sub),2)), key=lambda t:t.b)
    end=0
    nt=0
    for v in E:
        if v.a>end:
            nt+=1
            end=v.b
    assert nt>=19
    print("Reference with selectors", ''.join(str(j) for j,_ in sub),":",nt,"pairwise disjoint positive squared-length intervals")

# Lower Taylor estimates are used only on [0,pi/2].
def sl(x):
    assert 0<x<Q(157,100)
    return x-x**3/6+x**5/120-x**7/5040
def fordeg(d):
    return sl(Q(d)*Q('3.14')/180)
def cl(x):
    assert 0<x<1
    return 1-x*x/2+x**4/24-x**6/720
assert Q(22,21)-Q('.41')<Q('.719') and cl(Q('.719'))>Q(3,4)
assert Q('.5')/Dm>Q('.41')
assert 3*Dm**2<6
assert Dm+4*Q('.13')<Q('1.732') and Q('1.732')**2<3
assert Q('.13')>3*Q(22,7)/180 and 3*2*mm<1
for k,a in [(2,52),(3,54),(4,'61.5'),(5,'71.5')]:
    assert Dm+k*mm<2*fordeg(a)
for k,a in [(4,57),(3,47),(4,'54.5'),(5,'64.5')]:
    assert 1+k*mm<2*fordeg(a)
y=3*mm/2
assert Dm+5*mm<Q('1.732')*cl(y)+sl(y)
Q4=[K for K in product(range(4),repeat=4) if sum(K)>=10
    and all(sum(K[i:i+2])<=5 for i in range(3))
    and all(sum(K[i:i+3])<=7 for i in range(2))]
assert Q4==[(3,2,2,3)]
print("Short-cone and normal-spread comparisons: passed; exceptional contact roster",Q4)
assert 1-qm>Q('.801')>5*mm
assert Q('.801')/6==Q('.1335')
assert 2*Q('.1335')**2>Q('.188')**2
assert 1+Q('.188')**2+Q('1.732')*Q('.188')>Q('1.16')**2
assert 1-1/Q('1.16')>Q('.37')**2 and 6*Q('.37')**2>Q('.9')**2
assert 2*Q('1.16')*(Q('.9')-Q('.9')**3/6)-1>Q('.8')
assert Q('.8')-2*qm>2*mm
for N in range(5,14):
    paths=[(0,)]
    for _ in range(4):
        paths=[p+(z,) for p in paths for z in range(N) if z not in p
               and 6<=abs(z-p[-1])<=N-6]
    if N<13:
        assert not paths
    else:
        assert paths==[(0,6,12,5,11),(0,7,1,8,2)]
        print("Thirteen-cycle paths up to translation:",paths)
print("All checks passed")
