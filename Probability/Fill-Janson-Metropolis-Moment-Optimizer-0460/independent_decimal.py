# Independent compact-interval replay of Fill–Janson E.3, Dec 23 2026.
# Python decimal ln/exp correctly rounded (ROUND_HALF_EVEN); widen one ulp.
# Primitive arithmetic explicitly directed. Fractions provide exact partitions.
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN
from fractions import Fraction as Q
from math import ceil,log
C=[Context(prec=42,rounding=ROUND_FLOOR),Context(prec=42,rounding=ROUND_CEILING)]
T=Context(prec=42,rounding=ROUND_HALF_EVEN)
class I:
    def __init__(self,l,h=None):
        if isinstance(l,I):self.l,self.h=l.l,l.h;return
        if h is not None:self.l,self.h=l,h;return
        if isinstance(l,Q):self.l=C[0].divide(D(l.numerator),D(l.denominator));self.h=C[1].divide(D(l.numerator),D(l.denominator));return
        self.l=self.h=D(l)
    def __add__(a,b):
        b=I(b);return I(C[0].add(a.l,b.l),C[1].add(a.h,b.h))
    __radd__=__add__
    def __neg__(a):return I(a.h.copy_negate(),a.l.copy_negate())
    def __sub__(a,b):return a+(-I(b))
    def __rsub__(a,b):return I(b)+(-a)
    def __mul__(a,b):
        b=I(b);return I(min(C[0].multiply(x,y) for x in (a.l,a.h) for y in (b.l,b.h)),max(C[1].multiply(x,y) for x in (a.l,a.h) for y in (b.l,b.h)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.l*b.h>0
        return a*I(C[0].divide(D(1),b.h),C[1].divide(D(1),b.l))
    def __rtruediv__(a,b):return I(b)/a
    def exp(a):return I(T.next_minus(T.exp(a.l)),T.next_plus(T.exp(a.h)))
    def ln(a):assert a.l>0;return I(T.next_minus(T.ln(a.l)),T.next_plus(T.ln(a.h)))
def sums(k,R):
    q=min(k-1,60);z=I(1)
    for j in range(1,q+1):z+=(R*I(Q(k-j,k)).ln()).exp()
    if q==k-1:return z,z
    tail=(-R*Q(q+1,k)).exp()/(1-(-R/k).exp())
    return z,z+tail
def g(k,R):
    L,U=sums(k,R);return (R*I(1-Q(1,2*k)).ln()).exp()/U
def f(k,y,R):
    L,U=sums(k,R);return (k-y)*(R*I(Q(2*y+1,2*k)).ln()).exp()/L
def f1(k,R):
    L,U=sums(k,R)
    return k/(R+1)*(-R*(1+1/R).ln()+(R+1)*I(1+Q(1,2*k)).ln()).exp()/L
def qualify(a,b):
    R=I(I(a).l,I(b).h)
    if b<=Q(11,5):
        g0=max(g(j,R).l for j in (2,3,4))
        return f1(12,R).h<g0 and all(f(k,y,R).h<g0 for k in range(2,12) for y in range(k-1))
    K=int((I('0.5')+1/(1-(-I(2).ln()/I(a)).exp())).l.to_integral_value(rounding=ROUND_FLOOR))+1
    j=max(1,ceil(float((a+b)/2)/log(3)))
    return f1(K,R).h<g(j,R).l
def check(a,b):
    q=[(Q(a),Q(b),0)];c=d=0
    while q:
        a,b,e=q.pop()
        if qualify(a,b):c+=1;d=max(d,e)
        else:
            assert e<30
            m=(a+b)/2;q.extend([(a,m,e+1),(m,b,e+1)])
    return c,d
for a,b in [(Q(21,20),Q(11,5)),(Q(11,5),4),(4,8),(8,16),(16,32),(32,64),(64,128),(128,256),(256,512),(512,1000)]:
    print(a,b,check(a,b),flush=True)

