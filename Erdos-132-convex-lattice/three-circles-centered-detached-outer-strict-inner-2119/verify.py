"""Rational diagnostics for the selected-center strict inner argument. Standard library only.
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


def chord(w,p):
    return 2*p*s(interval(w)/2)
def mixed2(w,u,v):
    return sq(v-u)+4*u*v*sq(s(interval(w)/2))
def at(lo,hi,p,z=1):
    assert chord(lo,p)<z<chord(hi,p)
    return I(lo,hi)

# §§1 and 2. All comparisons are on exact rational endpoints.
assert 2*rt*s(17)>1
assert 2*s(55)>1+3/(3+rt)
assert 4*s(14)<1
assert s('16.77')<1/(2*rt)<s('16.78')
assert 4*rt*s(9)>1
assert (c(17)/s(17)+rt)/2>2
print("outer reserve and peak cutoff: PASS")

# §3. eta for u=sqrt(2), and counting with Q >= 2g + 6.
r2=I('1.4142135623','1.4142135624')
assert r2.l**2<2<r2.h**2
eta=at('41.1','41.9',r2)
assert 66<360-7*eta<73 and chord(74,r2)<rt
strict=[(b,g,Q) for b in range(1,9) for g in range(1,b+1)
        for Q in range(2*g+6,b+1)]
assert strict==[(8,1,8)]
print("strict residual (b,g_B,Q):",strict)

# §4. Minus branch, first bracket the unique root,
# then substitute the whole interval (without assuming equality).
def outer(g):
    return (c(g)/s(g)-rt)/2,1/(2*s(g))
for g,elo,ehi,sign in [('12.904','44.6459','44.6460',-1),
                       ('12.905','44.6521','44.6522',1)]:
    g=I(g)
    u,v=outer(g)
    eta=at(elo,ehi,u)
    assert sign*(v/(2*u)-c(eta-g))>0
g=I('12.904','12.905')
u,v=outer(g)
eta=at('44.641','44.659',u)
tau=at(34,35,v,u)
om=eta-g
assert I('31.73')<om<I('31.76')
assert 0<tau-om<g
assert g<60-om<om
assert om-g<2*g
assert g<tau-g<om
assert 60-g>om and mixed2(60-g,u,v)<3
assert 8*eta<360<9*eta
u,v=outer(12)
at(39,40,u)
assert 24<39 and 40-36<12
assert all(2*gb-(gb+3)<6 for gb in range(7))
print("outer equality: both branches PASS")

# §5. Inner peak d != u.
assert 2*rt*s(F(33,2))<1<2*r2*s(21)
assert 11*33>360
assert 60-3*I('16.77')<I('16.77')
ordinary=[(b,g,Q) for b in range(1,11) for g in range(b+1)
          for Q in range(2*g+6,b+1)]
assert max(g for b,g,Q in ordinary)==2
assert all(4*g-Q<6 for b,g,Q in ordinary)
print("ordinary peak unit ledgers:",len(ordinary),"PASS")

# §5. Inner peak d=u root and nonunit gap cutoff.
g=I('19.2646','19.2647')
assert -s(60-2*g.l)<(1-rt)/2<-s(60-2*g.h)
u=1/(2*s(g))
assert I('1.515')<u<I('1.516')
# Deliberately use the widened radius bounds in the next comparisons.
u=I('1.515','1.516')
v=sq(u)
alpha=at(25,26,v)
assert chord('69.6',u)<rt
g=I('19.26','19.27')
assert alpha+g>60-g and 60-2*g<alpha
eta=2*g
assert 9*eta<360<10*eta
assert 7*eta<300<8*eta
assert 120<360-6*eta<I('129.6')
profiles=[]
for b in range(1,10):
    for gb in range(1,b+1):
        e=b-gb
        for t in range(gb+1):
            if e*eta.l+60*t+F('69.6')*(gb-t)>=360: continue
            if t==gb and e*eta.h+60*t<=360: continue
            for p in range(gb+3,e+1):
                for gc in range(1,p-gb-1):
                    if gb==1:
                        assert t==0 and 2*gb<3
                        continue
                    assert (b,gb,e,p,gc)==(7,2,5,5,1)
                    maxa=e+2*gb-t
                    maxc=t+1
                    profiles.append((b,gb,e,p,gc,t,maxa,maxc))
                    assert maxa+b+maxc+1<=18
assert profiles==[(7,2,5,5,1,0,9,1),(7,2,5,5,1,1,8,2)]
print("exceptional peak (b,g_B,e,p,g_C,t,max a,max c):",profiles)
print("all rational diagnostics PASS")
