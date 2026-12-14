"""Exact finite tangent certificates and scalar checks for the odd-path phase transition."""
from fractions import Fraction as Q
from math import isqrt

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

def poly(h,Z):
    # Return S^(4h-4) times U_(2h-2)^2 - 4 z (z - T_(2h-1)), z=Z/S.
    n=2*h-1
    a,b,c,d=1,2*Z,1,Z
    for _ in range(1,n):
        a,b,c,d=b,2*Z*b-S*S*a,d,2*Z*d-S*S*c
    return a*a-4*Z*(Z*S**(n-1)-d)*S**(2*h-4)

def bracket(h):
    x=Q("3.14")/(2*h+1)
    y=Q(22,7)/(2*h+2)
    lo=1-x*x/2+x**4/24
    hi=1-y*y/2+y**4/24-y**6/720
    a=(lo*S)//1+1
    b=(hi*S)//1
    assert 0<x<1 and 0<y<1 and lo<Q(a,S)<Q(b,S)<=hi
    assert poly(h,a)<0<poly(h,b)
    while b-a>1:
        m=(a+b)//2
        if poly(h,m)<0:
            a=m
        else:
            b=m
    assert poly(h,a)<0<poly(h,b)
    return I(a,b)

def solve(rows,rhs):
    n=len(rows)
    assert n==len(rhs) and all(len(row)==n for row in rows)
    a=[list(map(cast,row))+[cast(r)] for row,r in zip(rows,rhs)]
    for k in range(n):
        p=max(range(k,n),key=lambda j:abs(a[j][k].a+a[j][k].b))
        a[k],a[p]=a[p],a[k]
        v=a[k][k]
        assert v.a*v.b>0
        for j in range(k+1,n+1):
            a[k][j]=a[k][j]/v
        a[k][k]=I(1)
        for i in range(n):
            if i==k:continue
            v=a[i][k]
            if v.a or v.b:
                for j in range(k+1,n+1):
                    a[i][j]=a[i][j]-v*a[k][j]
            a[i][k]=I(0)
    return [row[-1] for row in a]

def dot(x,y):
    assert len(x)==len(y)
    return sum(a*b for a,b in zip(x,y))

def get(h):
    z=bracket(h)
    sn=rt(1-z*z)
    # T_j(cos theta), U_j(cos theta)
    T=[I(1),z]
    U=[I(1),2*z]
    for _ in range(2,h+1):
        T.append(2*z*T[-1]-T[-2])
        U.append(2*z*U[-1]-U[-2])
    p=2*z/(U[h-1]*U[h-2])
    D=rt(1+p)
    sa=1/(2*D*U[h-1])
    sb=1/(2*D*U[h-2])
    ca=rt(1-sa*sa)
    cb=rt(1-sb*sb)
    q=p/(D*cb+rt(1-(D*sb)*(D*sb)))
    target=(1+(1-q*q)/(D*D))/(q*sb)
    fx=(ca/sa-sn/z)/2
    fy=(cb/sb-sn/z)/2
    R=fx/fy
    L=2/(D*p*fy)
    assert target.a>0 and L.a>0 and R.a>S
    # C_j=cos(s_j^* - T_*/2).
    n=2*h-1
    C=[]
    for j in range(n+1):
        k=j-(j%2)-(h-1)
        sine=I(0) if k==0 else (1 if k>0 else -1)*sn*U[abs(k)-1]
        C.append(T[abs(k)]*ca+(1 if j%2==0 else -1)*sine*sa)
    assert all(v.a>0 for v in C)
    rows=[]
    rhs=[]
    for j in range(n-1):
        r=[I(0)]*n
        r[j],r[j+1]=(-R,I(-1)) if j%2==0 else (I(-1),-R)
        rows.append(r)
        rhs.append(L)
    G=[sum((-1)**k*C[k] for k in range(j,n)) for j in range(1,n+1)]
    rows.extend([G,[C[n]-g for g in G]])
    rhs.extend([1/(D*D),1/(D*D)])
    return rows,rhs,target

def dual(h,j,rows,rhs,target):
    # j = 1-based marked even turn. Remove pair j,j+1.
    n=2*h-1
    if j<h:
        take=[i for i in range(n+1) if i!=j-1]
        r=[rows[i] for i in take]
        b=[rhs[i] for i in take]
        length=n
    else:
        # Central turn. Equal dual weights on reflected pairs; omit both adjacent pairs.
        r=[[a+b for a,b in zip(rows[i],rows[n-2-i])] for i in range(h-2)]
        b=[rhs[i]+rhs[n-2-i] for i in range(h-2)]
        r.extend(rows[-2:])
        b.extend(rhs[-2:])
        length=h
    J=[[row[i] for row in r] for i in range(length)]
    w=solve(J,[int(i+1==j) for i in range(length)])
    assert min(v.a for v in w)>0
    ratio=dot(w,b)/target
    assert ratio.b<S
    return ceildiv(ratio.b*10**6,S)

def primal(rows,rhs,target):
    # Omit the pair between turns 2 and 3. Scale the solution strictly inward.
    u=solve(rows[:1]+rows[2:],rhs[:1]+rhs[2:])
    v=[99*t/100 for t in u]
    assert all(dot(row,v).b<bound.a for row,bound in zip(rows,rhs))
    ratio=v[1]/target
    assert ratio.a>S
    return ratio.a*10**6//S

for h in range(3,31):
    rows,rhs,target=get(h)
    if h<=12:
        bounds=[dual(h,j,rows,rhs,target) for j in range(2,h+1,2)]
        print(h,'dual upper ppm',*bounds)
    else:
        print(h,'primal lower ppm',primal(rows,rhs,target))

# Strict comparisons in the analytic range h>=31.
t=Q(".05")  # upper bound on theta
assert Q(22,7)/63<t
assert 1-(2*t)**2/2>=Q(".995")
assert Q(".5")/Q(".995")<Q(".503")
assert 8*Q(".5")**2*(1-t*t/2)*(1-t*t/6)**2>Q("1.99")
assert 8*Q(".503")**2<Q("2.03")
assert 1+Q("2.03")*t**2<Q("1.003")**2
assert Q(".5")*(1-t*t/6)/Q("1.003")>Q(".498")
assert 1/(2*Q(".498"))<Q("1.005")
assert 2/(Q("1.003")*Q("2.03")*Q("1.005"))>Q(".97")
assert Q("1.99")/(2*Q("1.003"))>Q(".99")
assert 2/(Q(".99")*Q(".498"))<Q("4.1")
assert 3/(Q(".995")**2*Q("1.995"))<Q("1.6")
assert Q("1.6")*Q(11,7)*t<1
assert Q("1.5")*(1-(Q("1.5")*t)**2/6)>Q("1.49")
assert (1-t*t/8)*(1-9*t*t/2)>Q(".98")
assert Q("2.5")/Q(".98")<Q("2.56")
assert Q("1.49")*(1-Q(1,31))/(Q("1.6")*t)>1+Q("1.6")*t*t
assert Q("1.57")-t*(2+2*Q("2.56")*t*t)>Q("1.46")
assert Q("1.46")*Q(".9")*Q(".97")/(Q("1.6")+Q("2.56"))>Q(".30")
assert Q(".30")>Q("4.1")*t
print("All h >= 31: analytic margins OK")

assert Q(".45")>Q(22,7)/7
assert Q(".5")/(1-Q(".45")**2/2)<Q(".562")
assert Q(".5")/(1-Q(".9")**2/2)<Q(".848")
assert 8*Q(".562")*Q(".848")*Q(".45")**2<Q(".78")
assert 2*Q(".562")*Q(".45")<Q(".51")
assert Q("1.53")<(Q(".4")+Q(".866"))**2 and Q(".866")**2<Q(".75")
assert 3*Q(".58")**2>1
assert Q("1.32")**2<Q("1.75")<Q("1.33")**2
assert Q(".86")**2<Q(".75")<Q(".87")**2
print("Reference selection margins OK")
