"""Exact normalized minority-fence slab certificate (2868), integer intervals 10**15."""
from fractions import Fraction as Q
from math import factorial,isqrt

D=10**15
step=600
P= (157*D//100,157*D//100)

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
    for t in c[::-1]:x=add(mul(x,a),t)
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

SC=[exact(Q((-1)**i,factorial(2*i+1))) for i in range(18)]
CC=[exact(Q((-1)**i,factorial(2*i))) for i in range(18)]
AT=[exact(Q((-1)**i,2*i+1)) for i in range(24)]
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


def run(par):
    mass=mul(scale(B,Q(1,2)),par)
    V=0
    ms=(Q(0),Q(1,8),Q(1,4),Q(1,2),Q(1),Q(2),Q(4),Q(8))
    for k in range(step):
        a=exact(Q(k,step))[0];b=exact(Q(k+1,step))[1]
        Z=(a,b); g=sub(B,mul(mass,Z))
        # Uniform in the normalized V(z)=oldV(Mz)/M, any M in this parameter slab.
        p2=V+ceil(2*D,step)
        t=pos(mul(mass,sub(sub(one,scale(Z,Q(1,2))),(V,p2))))
        sn,cs=trig(g)
        hi=None
        for c in ms:
            area,l=arc(c,g,sn,cs)
            if area[0]<=0: continue
            if c!=0 and t[1]>area[0]:continue
            U=root(div(t,area))
            if c==0: U=(min(U[0],D),min(U[1],D))
            gain=mul(sub(one,l),U)[0]
            hi=gain if hi is None else max(hi,gain)
        assert hi is not None
        L=max(D,P[0]+hi)
        lb=scale(sub(sq((L,L)),one),Q(1,2))[0]
        V+=max(0,min(2*D,lb))//step
        target=sub(one,exact(Q(k+1,2*step)))
        if V>target[1]:return k+1,V,target[1]
    raise AssertionError("slab did not close")

if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions must be enabled")
    small=Q(157,100)-(Q(B[1],D)-1)/4
    assert small>0 and small*small>2 and P[1]<B[0]
    saved=[]
    for i in range(2,32):
        z,V,U=run((exact(Q(i,32))[0],exact(Q(i+1,32))[1]))
        assert 0<z<step and V>U
        saved.append((i,z,V,U))
    assert len(saved)==30 and max(z for i,z,V,U in saved)==593
    print("Small exterior ratio [0, 1/16]: rational slope lower bound strictly exceeds 1/2.")
    print("Thirty slabs [i/32,(i+1)/32], i=2..31, all close:")
    print("crossing steps", [z for i,z,V,U in saved])
    print("latest", max(z for i,z,V,U in saved), "of", step, "minimum strict grid margin", min(V-U for i,z,V,U in saved))
