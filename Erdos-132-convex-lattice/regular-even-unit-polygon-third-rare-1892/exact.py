"""Independent 1892 algebra and literal geometric rank tests.
Python 3 + sympy; all comparisons exact (certified radicals)."""
import sympy as S
from math import isqrt
from fractions import Fraction as F
from itertools import combinations

def algebra():
    c,r=S.symbols("c r")
    R=1/(2*c)
    relation=r**2+r+R**2-1
    L2=1-4*r*(1-c**2)
    M2=1-4*R*(1-R)*(1-c**2)
    def identity(q):assert S.cancel(S.rem(q,relation,r))==0
    identity(4*r*r*c*c-L2-2*(2*c*c-1)*(1-2*r))
    identity((S.Rational(1,2)-r)*(S.Rational(3,2)+r)-(1-c*c)/(4*c*c))
    identity(4*r*r-M2-4*(S.Rational(1,2)-r)+2*(1-c)*(1-c*c)/(c*c))
    identity(R**2-r**2+2*(1-R)*(R*(2*c*c-1)-r*c)-2*(1-c)*(R**2-r**2))
    identity(L2-(r**2+R**2+2*R*r*(4*c**3-3*c)))
    assert S.cancel(M2-c*c-(2*R-1)**2*(1-c*c))==0
    print("six symbolic identities PASS")

def geometry(k,U,V):
    # Elements of Q(sqrt(U),sqrt(V)) use (1,sqrt(U),sqrt(V),sqrt(UV)).
    def e(a=0,b=0,c=0,d=0):return tuple(F(z) for z in (a,b,c,d))
    def scale(c,p):return tuple(c*z for z in p)
    def add(p,q):return tuple(a+b for a,b in zip(p,q))
    def sub(p,q):return tuple(a-b for a,b in zip(p,q))
    def mul(p,q):
        v=[F(0)]*4
        for i,a in enumerate(p):
            for j,b in enumerate(q):
                v[i^j]+=a*b*(U if i&j&1 else 1)*(V if i&j&2 else 1)
        return tuple(v)
    def norm2(v):return add(mul(v[0],v[0]),mul(v[1],v[1]))
    def dist2(p,q):return norm2([sub(x,y) for x,y in zip(p,q)])
    def complex_mul(a,b):
        x,y=a; z,w=b
        return sub(mul(x,z),mul(y,w)),add(mul(x,w),mul(y,z))
    def orbit(x):
        for i in range(k):
            yield x
            x=complex_mul(x,rot)
    h=F(1,2)
    if k==4:
        R=e(0,h);r=e(-h,0,h)
        rot=(e(),e(1))
        half=(R,R)
    elif k==6:
        R=e(0,F(1,3));r=e(-h,0,0,F(1,6))
        rot=(e(h),e(0,h))
        half=(e(0,h),e(h))
    A=list(orbit((R,e())))
    J=list(orbit((mul(r,half[0]),mul(r,half[1]))))
    B=list(orbit((sub(R,e(1)),e())))
    B+=[(sub(R,e(F(399,401))),e(F(40,401)))] # a non-axial single
    I=[(e(),e()),(e(F(1,8)),e()),(e(),e(F(-1,8)))]
    P=A+J+B+I
    assert len(set(P))==len(P)
    pairs=[(i,j,dist2(P[i],P[j])) for i,j in combinations(range(len(P)),2)]
    # Separate distinct radical distances by intervals. Widen both ends
    # by sum |coefficient|/scale; zero and equality use basis tuples.
    D=10**10
    rad=[isqrt(t*D**2) for t in (1,U,V,U*V)]
    def interval(x):
        estimate=sum(t*n for t,n in zip(x,rad));err=sum(map(abs,x))
        return estimate-err,estimate+err
    vals=sorted({v for i,j,v in pairs},key=interval)
    assert all(interval(l)[1]<interval(r)[0] for l,r in zip(vals,vals[1:]))
    index={x:i for i,x in enumerate(vals)}
    assert vals[-1]==scale(4,mul(R,R)) and vals[-2]==e(1)
    for p in J+B+I:
        assert sum(dist2(p,y)==e(1) for y in A)==(2 if p in J else 1 if p in B else 0)
    g=[((1<<i)|(1<<j),index[v]) for i,j,v in pairs]
    count=0;worst=10**9
    for m in range(1<<(len(P)-k)):
        j=(m&((1<<k)-1)).bit_count()
        t=(m>>(2*k+1)).bit_count()
        s=m.bit_count()-j-t
        if t>=j:continue
        mask=(m<<k)|((1<<k)-1)
        n=mask.bit_count(); mult=[0]*len(vals)
        for req,ii in g:
            if mask&req==req:mult[ii]+=1
        actual=[(d,q) for d,q in enumerate(mult) if q]
        assert actual[-1]==(len(vals)-1,k//2)
        assert actual[-2]==(len(vals)-2,k+2*j+s) and actual[-2][1]>n
        assert actual[-3][1]<n
        count+=1
        worst=min(worst,n-actual[-3][1])
    print('k, exact families, distinct full-set lengths, smallest rank-3 slack:',k,count,len(vals),worst)
if __name__=="__main__":
    assert __debug__
    algebra()
    geometry(4,2,3)
    geometry(6,3,11)
