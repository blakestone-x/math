from itertools import product,permutations
from collections import Counter
import sympy as sp
u,v=sp.symbols('u v')
m=7
def canon(w):
    return min(r[k:]+r[:k] for p in permutations('ABC') if all(w.count(a)==w.count(b) for a,b in zip('ABC',p)) for z in [''.join(dict(zip('ABC',p))[k] for k in w)] for r in (z,z[::-1]) for k in range(m))
def closure(w):
    a,b,c=map(w.count,'ABC')
    d={'A':(1,0,1),'B':(0,1,1),'C':(-a,-b,1)} if c==1 else {'A':(2,0,1),'B':(0,1,1),'C':(-3,-1,-1)}
    x=y=0; sgn=1; rows=[(x,y,sgn)]
    for s in w[:-1]:
        q,r,e=d[s]; x+=q;y+=r;sgn*=e;rows.append((x,y,sgn))
    def pp(f):
        xx=min(f*x for x,y,s in rows); yy=min(f*y for x,y,s in rows)
        return sp.Poly(sum(s*u**(f*x-xx)*v**(f*y-yy) for x,y,s in rows),u,v)
    return pp(1),pp(-1)
ws={canon(''.join(w)) for w in product('ABC',repeat=m) if set(w)==set('ABC') and w.count('A')>=w.count('B')>=w.count('C')}

t=sp.symbols('t',real=True)
from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<180
def ceil(a,b): return -((-a)//b)
class I:
    __slots__=('lo','hi')
    @staticmethod
    def rat(x):
        x=Fraction(int(x.numerator),int(x.denominator))
        return I(x.numerator*Q//x.denominator,ceil(x.numerator*Q,x.denominator))
    def __init__(self,a,b=None):
        self.lo=a; self.hi=a if b is None else b
        assert self.lo<=self.hi
    def __add__(self,o): return I(self.lo+o.lo,self.hi+o.hi)
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,o): return self+-o
    def __mul__(self,o):
        v=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi]
        return I(min(v)//Q,ceil(max(v),Q))
    def __truediv__(self,o):
        assert not o.zero()
        if o.hi<0:return (-self)/(-o)
        return I(min(a*Q//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)),
                 max(ceil(a*Q,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)))
    def sq(self):
        tmp=[self.lo*self.lo,self.hi*self.hi]
        return I(0 if self.zero() else min(tmp)//Q,ceil(max(tmp),Q))
    def sqrt(self):
        assert self.hi>=0
        a=isqrt(max(0,self.lo)*Q)
        n=self.hi*Q
        b=isqrt(n)
        return I(a,b+int(b*b<n))
    def ov(self,o):return self.lo<=o.hi and o.lo<=self.hi
    def zero(self):return self.lo<=0<=self.hi
    def join(self,o):return I(min(self.lo,o.lo),max(self.hi,o.hi))
    def __repr__(self):return str((self.lo,self.hi))

Z=I(0); ONE=I(Q); HALF=I(Q//2); TWO=I(2*Q); FOUR=I(4*Q)
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(c,v): return (c*v[0],c*v[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a): return -a[1],a[0]
def sqnorm(a):return a[0].sq()+a[1].sq()
def norms(a):return dot(a,a)
def dists(a,b):return sqnorm(sub(a,b))
def in_box(a,b):return a[0].ov(b[0]) and a[1].ov(b[1])




def phase(f,half):
    x=(-1 if not half else sp.I)*(1-sp.I*t)
    d=1+sp.I*t
    n=f.degree()
    h=sp.Poly(sum(c*x**e[0]*d**(n-e[0]) for e,c in f.terms()),t,extension=sp.I)
    a,b=map(lambda p:sp.Poly(p,t,domain=sp.QQ),sp.expand(h.as_expr()).as_real_imag())
    ans=[]
    bound=sp.Poly(t*t-4*t+1 if half else 3*t*t-1,t,domain=sp.QQ)
    for p,e in a.gcd(b).factor_list()[1]:
        if p.degree()==1 and p.eval(0)==0:continue
        if p.monic()==bound.monic():continue
        for (a,b),_ in p.intervals(eps=sp.Rational(1,10**32),inf=0,sup=sp.Rational(268,1000) if half else sp.Rational(58,100)):
            if b<=0:continue
            ans.append((p,a,b))
    return ans
def ri(lo,hi):return I(I.rat(lo).lo,I.rat(hi).hi)
def zt(s,half):
    x=(ONE-s.sq())/(ONE+s.sq()); y=TWO*s/(ONE+s.sq())
    return (y,x) if half else (-x,y)
def c_mul(P,Q):return (P[0]*Q[0]-P[1]*Q[1],P[0]*Q[1]+P[1]*Q[0])
def c_conj(P):return (P[0],-P[1])
def c_pow(P,n):
    if n<0:return c_pow(c_conj(P),-n)
    z=(ONE,Z)
    for _ in range(n):z=c_mul(z,P)
    return z
def c_eval(F,U,V):
    z=(Z,Z)
    for (i,j),c in F.terms():
        w=c_mul(c_pow(U,i),c_pow(V,j)); cc=I.rat(c)
        z=(z[0]+cc*w[0],z[1]+cc*w[1])
    return z

T=sp.Poly(t,t,domain=sp.QQ)
F5=5*T**4-10*T**2+1
F7=7*T**6-35*T**4+21*T**2-1
H5=T**4-4*T**3-14*T**2-4*T+1
H7=T**6-8*T**5-13*T**4+48*T**3-13*T**2-8*T+1
HB=sp.Rational(268,1000); B=sp.Rational(58,100)
# The explicit tangent values identify the only interior roots of these
# polynomials. The half-argument conversion has no extraneous root here.
for regular,h in ((F5,H5),(F7,H7)):
    n=regular.degree()
    f=sp.Poly(sum(c*(2*t)**j[0]*(1-t*t)**(n-j[0]) for j,c in regular.terms()),t,domain=sp.QQ)
    assert f.rem(h).is_zero
    assert f.count_roots(0,HB)==h.count_roots(0,HB)==regular.count_roots(0,B)==1
    assert regular.eval(0)!=0 and regular.eval(B)!=0 and f.eval(0)!=0 and f.eval(HB)!=0
# For k=5 and k=7 the polynomial F_k is the real part of (1+i t)^k,
# up to sign, at t=tan(pi/(2k)). These t and their half angles are in
# the two windows just proved to contain unique roots.
for k,f in ((5,F5),(7,F7)):
    assert sp.Poly(sp.expand((1+sp.I*t)**k).as_real_imag()[0],t,domain=sp.QQ).monic()==f.monic()

def reason(P,Q,half):
    f,g=P[0].monic(),Q[0].monic()
    if (f,g)==((H7 if half else F7).monic(),F7.monic()):
        return 'all equal'
    if half and (f,g)==(H5.monic(),F5.monic()):
        return 'zero C'
    raise AssertionError((P,Q,half))

TEMPLATES={'AAAABCB','AAABCCB','AABACAB','AABBAAC','AABCACB','ABABACC'}
assert Counter(tuple(map(w.count,'ABC')) for w in ws)=={(3,2,2):12,(3,3,1):7,(4,2,1):9,(5,1,1):3}
tot=Counter()
for w in sorted(ws,key=lambda w:(tuple(map(w.count,'ABC')),w)):
    F,G=closure(w); H=F.gcd(G); F1=F.exquo(H);G1=G.exquo(H)
    half=bool(w.count('C')==2)
    a,b,c=map(w.count,'ABC')
    if w in TEMPLATES:
        assert any(w==w[::-1][q:]+w[::-1][:q] for q in range(7))
        assert H.total_degree()>0
    elif w=='AAABCBC':
        assert half and H.as_expr()==u*u+u+1
    else:
        assert H.total_degree()==0
    K=sp.Poly(sp.resultant(F1.as_expr(),G1.as_expr(),v),u)
    L=sp.Poly(sp.resultant(F1.as_expr(),G1.as_expr(),u),v)
    assert K and L
    A,B0=phase(K,half),phase(L,False)
    out=Counter()
    for P,Q0 in product(A,B0):
        U,V=zt(ri(*P[1:]),half),zt(ri(*Q0[1:]),False)
        W0=c_mul(c_pow(U,-3 if half else -a),c_pow(V,-1 if half else -b))
        W=tuple(-x for x in W0) if half else W0
        if W[1].hi<0 or W[0].lo>-HALF.lo:out['C out']+=1;continue
        if not all(z.zero() for F0 in (F1,G1) for z in c_eval(F0,U,V)):out['closure out']+=1;continue
        out[reason(P,Q0,half)]+=1
    print(w, H.as_expr(), tuple(sorted(out.items())),flush=True)
    tot.update(out)
assert tot=={'C out':6,'closure out':10,'all equal':25,'zero C':4}
print('31 words; 6 reflective templates; isolated rows:',sorted(tot.items()))
