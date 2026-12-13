"""Supplementary exact arithmetic and finite block diagnostics. Python 3.9+."""
from fractions import Fraction as F
from math import isqrt, factorial
if not __debug__: raise RuntimeError('enable checks')
q=lambda x:F(str(x))
pi0,pi1=F(333,106),F(355,113)
def chi(x):
    return 1-x*x/2+x**4/24
def clo(x):
    return chi(x)-x**6/720
a=q(.242);c=q(.9707);K=q(.88);W=q(.916);g=q(.868)
assert pi1/13<a and clo(a)>c and 2*c*c-1>K and clo(3*a)>q(.74)
assert 2*clo(3*pi1/26)>q(1.868) and 2*clo(3*pi1/30)>q(1.90)
assert 2*chi(pi0/26)<q(1.986) and clo(2*pi1/13)>q(.885)
M=q(1.89); u=M/q(1.986)
assert 1+u*u+2*u*q(.885)>q(3.59)>M*M
assert 6*q(.03)/(2+2*K)<q(.048)
assert q(1.98)/q(1.048)>q(1.88)
assert chi(q(.35))<q(.94)
lo=lambda x:x-x**3/6
assert q(.11)/q(1.68)<lo(q(.07))
assert lo(q(.84))+q(.84)**5/120<q(.75)
assert 3*pi1*pi1/(4*13)<q(.57)
assert q(2.57)/M<q(1.37)
assert (9*a/4)**2<3*(1-a*a/6)**2
assert q(.89)*q(1.98)**2/4>q(.85)
assert F(-7,4)+24*q(.03)<0 and q(1.56)*a/q(.934)<q(.41)
assert 4*q(1.97)*(g+W)>40/(1+W+2*K)+2
assert (4*c*c-1)*W>2
assert (q(1.868)**2-a*a)*c*c>1
print("strict rational guards OK")

# Midpoints in the printed table are for inspection only. Prove ordering
# using rational intervals for every label on the sample polygon sizes.
class I:
    def __init__(self,x,y=None):
        self.l,self.r=x,(x if y is None else y)
    def __add__(self,z):
        return I(self.l+z.l,self.r+z.r)
    def __sub__(self,z):
        return I(self.l-z.r,self.r-z.l)
    def __mul__(self,z):
        assert self.l>=0 and z.l>=0
        return I(self.l*z.l,self.r*z.r)
    def sqrt(self):
        near=lambda x:F(isqrt(int(x*10**30)),10**15)
        return I(near(self.l),near(self.r)+F(1,10**15))
    def __str__(self):
        return f'{float((self.l+self.r)/2):.6f}'
p=F('3.141592653589793')
# Sufficient pi guard follows by Machin plus alternating-series truncation.
def atan(n,j):return sum(F((-1)**k,n**(2*k+1)*(2*k+1)) for k in range(j+1))
assert p<16*atan(5,15)-4*atan(239,6)<16*atan(5,16)-4*atan(239,5)<p+F(1,10**15)
one=I(F(1));two=one+one
for H in (13,15,17,19):
    def cos(k):
        alpha=I(k*p/H,k*(p+F(1,10**15))/H)
        ser=lambda t,j:sum((-1)**b*t**(2*b)/factorial(2*b) for b in range(j+1))
        return I(ser(alpha.r,9),ser(alpha.l,8))
    c,K,C=cos(1),cos(2),cos(3)
    D,L,J=two*cos(F(1,2)),two*cos(F(3,2)),two*cos(F(5,2))
    R=lambda u:(L*L+u*u-one).sqrt()-u
    W,r,g=R(K),R(c),L-one
    f=lambda u,v:(one+v*v+two*u*v).sqrt()
    G,B,E,Z=f(K,g),f(C,r),r*D,f(cos(4),W)
    r2=(W*W+r*r+two*W*r*K).sqrt()
    labels=[L,W*D,G,W+r,B,r2,E,W*L,Z,J]
    assert all(u.l>v.r for u,v in zip(labels,labels[1:]))
    print(H,"L WD G W+r B R2 E WL Z J:",*map(str,labels))

# Traverse every composition with a block starting at 0,
# keeping rotations/reversals. In each term u deleted, v retained.
def words(H):
    if not H: yield ()
    for u in (1,2):
        for v in range(2,H-u+1):
            for tail in words(H-u-v):yield ((u,v),)+tail
cases=continuations=windows=0
for H in range(13,26,2):
    for word in words(H):
        h=len(word)
        if h<4:continue
        T=set()
        ix=0
        for u,v in word:
            T.update(range(ix,ix+u))
            ix+=u+v
        A=set(range(H))-T
        e=sum(v==2 for u,v in word)
        k=len(T)
        l=k-h
        assert H>=3*h+l and h>=e and h>=l
        edge=lambda r:sum((t+r)%H in A for t in A)
        assert edge(1)==len(A)-h and edge(3)==H-2*k+e and edge(5)>0
        assert all((t+2)%H in A for t in T)
        assert len({(t+i)%H for t in T for i in (-2,2)})>=k
        for u in A:
            if all((u+j)%H in A for j in range(4)):
                windows+=1
                assert (u+2)%H in A and (u+1)%H in A
        for t in T:
            if (t+1)%H in T:
                assert all((t+d)%H in A for d in (-2,-1,2,3))
                assert (t+1)%H in {(t+2+d)%H for d in (-1,1)}
                assert t in {(t-1+d)%H for d in (-1,1)}
                continuations+=2
            elif (t-1)%H in A:
                assert all((t+d)%H in A for d in (-2,-1,1,2))
        assert H-e>=2*(h-l)+3*l and 2*k-e+1>2*l
        assert H-k-h-(H-2*k+l-k+e-1)>=1
        cases+=1
print("cyclic words",cases,"paired continuations",continuations,"windows",windows)
