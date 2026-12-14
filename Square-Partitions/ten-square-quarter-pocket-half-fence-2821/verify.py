"""Exact floating-free quarter-disk half-fence threshold.

Intervals are in units 10**15. Coordinates/lengths have been divided
by the quarter disk radius. Only the short private geometric proof's
scalar recursion is tested here, not the geometric lemmas.
"""
from fractions import Fraction as Q
from math import factorial,isqrt

D=10**15
step=2000
P=(31*D//20,31*D//20)
M=(2*D,2*D)

def ceil(a,b):return -((-a)//b)
def exact(q):
    q=Q(q)
    return q.numerator*D//q.denominator,ceil(q.numerator*D,q.denominator)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def scale(a,q):
    q=Q(q)
    if q<0:return neg(scale(a,-q))
    return a[0]*q.numerator//q.denominator,ceil(a[1]*q.numerator,q.denominator)
def mul(a,b):
    z=[x*y for x in a for y in b]
    return min(z)//D,ceil(max(z),D)
def sq(a):
    return ((0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2))//D,
        ceil(max(a[0]**2,a[1]**2),D))
def div(a,b):
    assert b[0]>0
    return mul(a,(D*D//b[1],ceil(D*D,b[0])))
def root(a):
    assert a[0]>=0,a
    return isqrt(a[0]*D),1+isqrt(a[1]*D)
def pos(a):return max(0,a[0]),max(0,a[1])
def poly(a,c):
    x=exact(0)
    for t in c[::-1]:x=add(mul(x,a),exact(t))
    return x
def outer(a,e=1):return a[0]-e,a[1]+e
def atan_box(x,n):
    a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    b=a+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(a,b),max(a,b)
pi_alo,pi_ahi=atan_box(Q(1,5),32)
pi_blo,pi_bhi=atan_box(Q(1,239),16)
pi=exact(16*pi_alo-4*pi_bhi)[0],exact(16*pi_ahi-4*pi_blo)[1]
B=scale(pi,Q(1,2))
one=exact(1)
two=exact(2)

SC=[Q((-1)**i,factorial(2*i+1)) for i in range(18)]
CC=[Q((-1)**i,factorial(2*i)) for i in range(18)]
AT=[Q((-1)**i,2*i+1) for i in range(24)]
assert Q(8,5)**36/factorial(36)<Q(1,D)
assert Q(8,5)**37/factorial(37)<Q(1,D)
assert Q(42,100)**49/Q(49)<Q(1,D)

def sinpoint(t):
    a=(t,t)
    return outer(mul(a,poly(sq(a),SC)))
def cospoint(t):
    a=(t,t)
    return outer(poly(sq(a),CC))
def trig(a):
    assert 0<=a[0]<=a[1]<8*D//5
    return ((max(0,sinpoint(a[0])[0]),D if a[1]>=B[0] else min(D,sinpoint(a[1])[1])),
       (max(0,cospoint(a[1])[0]),min(D,cospoint(a[0])[1])))
def atan(a):
    assert a[0]>=0
    for j in range(2):
        a=div(a,add(one,root(add(one,sq(a)))))
    assert 0<=a[0]<=a[1]<42*D//100
    return scale(outer(mul(a,poly(sq(a),AT))),4)

def arc(c,g,s,w):
    # Unscaled arc in the unit disk from the adjacent wall to the ray.
    # Its center is (-c,0), radius R, and central angle alpha.
    if c==0:return scale(g,Q(1,2)),g
    R2=add(exact(1+c*c),scale(w,2*c))
    R=root(R2)
    al=atan(div(s,add(w,exact(c))))
    A=scale(sub(mul(R2,al),scale(s,c)),Q(1,2))
    return A,mul(R,al)

def run(target=P):
    # There is some choice of the first wall for which the median is at least pi/4.
    # Assume that choice and force V to exceed the median's target first.
    V=0
    used={}
    cams=(Q(0),Q(1,8),Q(1,4),Q(1,2),Q(1),Q(2),Q(4),Q(8))
    for k in range(1560): # theta < .78 < pi/4
        a=exact(Q(k,step))[0]
        b=exact(Q(k+1,step))[1]
        g=sub(B,(a,b))
        u=scale(g,Q(1,2))
        # Harmless if V has already passed V+2/step; otherwise this box applies.
        z=pos(sub(u,(V,V+2*D//step)))
        S,C=trig(g)
        best=None
        which=None
        for c in cams:
            A,l=arc(c,g,S,C)
            if A[0]<=0:continue
            # c=0 is always feasible pointwise as delta=gamma/2 - V.
            if c!=0 and z[1]>A[0]:continue
            U=root(div(z,A))
            if c==0:U=(U[0],min(U[1],D)) # exact candidate scale ≤1
            gain=mul(sub(one,l),U)[0]
            if best is None or gain>best:best,which=gain,c
        assert best is not None
        used[which]=used.get(which,0)+1
        r=max(D,target[0]+best)
        low=scale(sub(sq((r,r)),one),Q(1,2))[0]
        V+=min(M[1],max(0,low))//step
        b1=sub(B,exact(Q(k+1,step)))
        if V>scale(b1,Q(1,2))[1]:
            assert Q(k+1,step)<Q(B[0],2*D)
            print("strict target length",Q(target[0],D))
            print("before midpoint at theta",Q(k+1,step),"normalized angle")
            print("outside area lower",V,"median-needed upper",scale(b1,Q(1,2))[1],"on grid",D)
            print("arc centers counted",sorted((str(k),v) for k,v in used.items()))
            return
    raise AssertionError("failed to force the angular median early")

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions must be enabled')
    assert D % step == 0 and P[1] < B[0]
    run()
