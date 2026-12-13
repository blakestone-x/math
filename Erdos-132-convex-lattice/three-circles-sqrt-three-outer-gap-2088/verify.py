"""Exact diagnostics for sqrt(3) outer separation, including the distinct
15-degree case. No finite grid replaces the proof for arbitrary angles.
"""
from fractions import Fraction as F
from math import factorial

def rat(x): return F(str(x))
class I:
    def __init__(self,l,h=None):
        self.l=rat(l)
        self.h=rat(l if h is None else h)
        assert self.l<=self.h
    def __add__(self,z):
        z=interval(z)
        return I(self.l+z.l,self.h+z.h)
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,z): return self+(-interval(z))
    def __rsub__(self,z): return (-self)+z
    def __mul__(self,z):
        z=interval(z)
        p=[x*y for x in (self.l,self.h) for y in (z.l,z.h)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def inv(self):
        assert self.l>0
        return I(1/self.h,1/self.l)
    def __truediv__(self,z): return self*interval(z).inv()
    def __rtruediv__(self,z): return interval(z)*self.inv()
    def __lt__(self,z): return self.h<interval(z).l
    def __gt__(self,z): return self.l>interval(z).h
    def __repr__(self):
        # Display only; not used for tests.
        return '[%.7f,%.7f]'%(float(self.l),float(self.h))
def interval(x): return x if isinstance(x,I) else I(x)
def sq(x): return x*x

# Machin, alternating truncations
def atan_r(q,k):
    return sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k+1))
pi=I('3.1415926535','3.1415926536')
assert pi.l<16*atan_r(5,9)-4*atan_r(239,4)
assert pi.h>16*atan_r(5,10)-4*atan_r(239,3)
rt=I('1.7320508075','1.7320508076')
assert rt.l**2<3<rt.h**2
def trig(x,a,k):
    return sum((-1)**j*x**(2*j+a)/factorial(2*j+a) for j in range(k+1))
def s(deg):
    deg=interval(deg)
    assert 0<=deg.l<=deg.h<=90
    x=deg*pi/180
    return I(trig(x.l,1,7),trig(x.h,1,8))
def c(deg): return s(90-interval(deg))
from itertools import combinations,product
from collections import Counter

# All strict endpoint tests, including those near equality.
u=2*c(15)
v=1+rt
Rmin=v+rt
def T(x): return 2*u*s(I(x)/2)
def D(x): return 2*v*s(I(x)/2)
def L2(x): return sq(v-u)+4*u*v*sq(s(I(x)/2))
assert D(21)<1<D(22) and T(53)<rt and D(23)<rt
assert L2(39)<3<L2(45) and T(64)>2 and D(44)>2 and L2('52.5')>4
assert 2*Rmin*s('6.5')>1 and 2*s(55)>1+v/Rmin
assert sq(Rmin)+sq(u)+Rmin*u>4*sq(v) and v*c(30)>u
assert sq(c(15)*(1+I('.707'))*2-1)>5 and 2*F(707,1000)**2<1
assert 2*(1/(2*s(22)))<F(268,100)
v22=(c(22)/s(22)+rt)/2
assert v22<F(211,100)
assert 1/(2*s(8))-v22<rt
assert F(268,100)*s(40)<rt
assert 4*rt*s(9)>1
assert 2*s(55)>1+I('2.11')/(I('2.11')+rt)
assert 4*I('2.11')/(I('2.11')+rt)<3
assert sq(1+rt)>F(9,2)
print('scalar inequalities PASS')

# gamma=6 degree excesses. Exact arithmetic in Q[zeta_120].
def red(p):
    a=list(p)+[0]*max(32-len(p),0)
    for k in range(len(a)-1,31,-1):
        r=a[k]
        for j in (0,4,28):
            a[k-32+j]-=r
        for j in (12,16,20):
            a[k-32+j]+=r
    return tuple(a[:32])
def plus(x,y):
    return tuple(a+b for a,b in zip(x,y))
def minus(x,y):
    return tuple(a-b for a,b in zip(x,y))
def mul(x,y):
    z=[0]*63
    for i,a in enumerate(x):
        if a:
            for j,b in enumerate(y):
                z[i+j]+=a*b
    return red(z)
def power(j):
    return red([0]*(j%120)+[1])
def c(j):
    return plus(power(j),power(-j))
def sq(z):
    return mul(z,z)
def dist(P,Q):
    r,i=P
    s,j=Q
    return minus(plus(sq(r),sq(s)),mul(mul(r,s),c(i-j)))
def slots(vertices):
    hits={}
    for i,x in enumerate(vertices):
        for j,y in enumerate(vertices):
            if i!=j:
                hits[i,j]=dist(x,y)
    return hits
I=power(0)
s2,s3=c(15),c(10)
assert sq(s2)==plus(I,I)
assert sq(s3)==plus(sq(s2),I)


# In units of the middle radius: inner ratio 2cos(66), m=2cos(84).
t=c(22)
unit=sq(c(28))
y=dist((I,6),(t,0))
assert dist((I,6),(t,8))==unit and dist((t,0),(t,8))==y
assert y!=unit and y!=red([0])
P=[(r,j+h) for h in (0,24,48,72,96) for r,j in ((t,0),(I,6),(t,8))]
pairs=slots(P)
def orient(i,j):
    x=(P[j][1]-P[i][1])%120
    assert x not in (0,60)
    return 1 if x<60 else -1
arcs={(i,h):[] for i in range(15) for h in (1,-1)}
for (i,j),r2 in pairs.items():
    if r2==y: arcs[i,orient(i,j)].append(j)
charged=0
for mask in range(1<<15):
    active={i for i in range(15) if (mask>>i)&1}
    occupied={(i,h):[j for j in T if j in active] for (i,h),T in arcs.items() if i in active}
    images=set()
    for (i,h),T in occupied.items():
        assert len(T)<=2
        if len(T)==2:
            j,=[j for j in T if P[j][0]==I]
            assert (j,h) not in images and not occupied[j,h]
            images.add((j,h))
    assert sum(map(len,occupied.values()))<=2*len(active)
    charged+=len(images)
assert charged==5*(1<<12)
print('six-degree tests: 32768 masks;',charged,'signed transfers')

# Exact counting ledger before and after proving a matching. A crude
# upper bound on t from total exceptional width suffices: t>0 requires
# one occupied gap of width >78, each further pin costs >21, while all
# other exceptional gaps have width >53.
count=Counter()
first=0
for b in range(1,13):
    for g in range(b+1):
        if 30*b+23*g>360 or g==0 and b!=12: continue
        total=360-30*(b-g)
        tmax=0 if not g else max(0,(total-53*(g-1)-78+20)//21)
        for d in range(b//2+1):
            for ell in range(b+1-2*d):
                if not g and ell: continue
                for t0 in range(tmax+1):
                    a=d+ell+t0
                    for P in range(int(t0>0),t0+1):
                        for eps in range(2):
                            for f in range(1,d-g-P-eps):
                                first+=1
                                assert 2*t0+ell<=8
                                assert ell+2*P+2*g+4*a-4<=2*(a+b+eps)
                                for z in range(f,2*f+1):
                                    n=a+b+z+eps
                                    if n<19: continue
                                    assert b>=10 and d+ell>=3
                                    if b==10 and g==2:
                                        assert d==5 and n==19
                                    if b<12:
                                        assert n<=2*b+1
                                    else:
                                        assert a==d<=6 and n<=10+3*a-eps
                                        assert n<28 or z>1
                                    count[b]+=1
print('population tests:',first,'pre-matching;',sorted(count.items()),'post-matching')
# Between two non-grid runs, the forward differences have nine offsets.
for i in range(1,10):
    assert {a+b for a in range(i) for b in range(10-i)}==set(range(9))
assert {x for x in range(15,360,15) if 2*53<2*x<2*67}=={60}

# p + q sqrt(3).  Squared norms may be compared by exact rational coefficients.
def times(A,B):
    p,q=A
    r,s=B
    return (p*r+3*q*s,p*s+q*r)
def sub(A,B):
    return (A[0]-B[0],A[1]-B[1])
U=(2,1)
V=(4,2)
two=(2,0)
three=(3,0)
# 2cos(k*30deg) and 2sqrt(2)cos(15+k*30deg)
co=[(0,1),(1,0),(0,0),(-1,0),(0,-1),(-2,0)]
mix=[(1,1),(2,0),(-1,1),(1,-1),(-2,0),(-1,-1)]
BB=[times(U,sub(two,h)) for h in co]
AA=[times(V,sub(two,h)) for h in co]
AB=[times(U,sub(three,h)) for h in mix]
assert BB==[(1,0),(2,1),(4,2),(6,3),(7,4),(8,4)]
assert AB==[(1,0),(2,1),(5,2),(7,4),(10,5),(11,6)]
assert AA==[(2,0),(4,2),(8,4),(12,6),(14,8),(16,8)]
assert len(set(BB+AB))==9 and len(set(BB+AB+AA[1:]))==12
def steps(Q):
    return [min((i-j)%12,(j-i)%12)-1 for i,j in combinations(Q,2)]
def cross(A,B):
    return [(min((2*i+1-2*j)%24,(2*j-2*i-1)%24)-1)//2 for i,j in product(A,B)]
# 15+30*i (A), 30*i (B).  Endpoints of the rotating C window change only at
# phases congruent to 0 degrees; 0 and 15, modulo 30, test open cells and ties.
allA=[]
for a in range(3,7):
    for A in combinations(range(12),a):
        aa=steps(A)
        if 0 in aa: continue
        assert len(set(aa)&{3,4,5})>=1+int(a>=5)
        allA.append((A,aa))
checks=Counter()
for b in (10,11,12):
    for B in combinations(range(12),b):
        bb=steps(B)
        assert len(set(bb))==6
        high=99
        for t in range(0,360,15):
            angles={min((30*j-t)%360,(t-30*j)%360) for j in B}
            high=min(high,sum(r>=120 for r in angles))
        assert high>=1+int(b>=11)
        for A,aa in allA:
            ab=cross(A,B)
            assert len(set(ab))==6
            labels={AA[i] for i in aa}|{BB[i] for i in bb}|{AB[i] for i in ab}
            own=len(labels)
            assert own>=10+int(len(A)>=5)
            # Use the analytic caps without pruning by realized short counts.
            nmax=2*b+1 if b<12 else 10+3*len(A)
            assert 2*(own+high+int(len(A)==6))>min(27,nmax)
            checks[b]+=1
print("staggered grid tests (including masks not realizable under all hypotheses):",sorted(checks.items()))
print("PASS")

