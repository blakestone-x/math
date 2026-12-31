from fractions import Fraction as F
from itertools import product
from math import gcd
def mm(a,b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(len(b))) for j in range(len(b[0]))) for i in range(len(a)))
def add(a,b):return tuple(tuple(x+y for x,y in zip(r,s)) for r,s in zip(a,b))
def sc(k,a):return tuple(tuple(k*x for x in r) for r in a)
I=((1,0),(0,1))
def det(a):return a[0][0]*a[1][1]-a[0][1]*a[1][0]
def tr(a):return a[0][0]+a[1][1]
# Exact arithmetic diagnostic for the arithmetic classification.
count=0
for t in range(-200,201):
    if not t:continue
    for k in range(-500,501):
        if k in (0,-1):continue
        h=k*(k+1)+t*(2*k+1)
        if not h:continue
        dt=F(k**3*t,h)
        tt=2*k-F(k*(k+1)*(2*k+1+t),h)
        if dt.denominator==tt.denominator==1:
            assert k in (-2*t,-2*t-1)
            assert k*k%(2*k+1)
            count+=1
print('integer trace/determinant exotic pairs:',count)
# Exact independent truncated Magnus bracket coordinates, not BCH.
W=['','x','y','xx','xy','yx','yy','xxx','xxy','xyx','xyy','yxx','yxy','yyx','yyy']
idx={w:i for i,w in enumerate(W)}
pairs=[(i,j,idx[v+w]) for i,v in enumerate(W) for j,w in enumerate(W) if len(v+w)<=3]
e=(1,)+(0,)*14
x=list(e);x[1]=1;x=tuple(x)
y=list(e);y[2]=1;y=tuple(y)
def mul(a,b):
    c=[0]*15
    for i,j,k in pairs:c[k]+=a[i]*b[j]
    return tuple(c)
def inv(a):
    t=(0,)+a[1:]
    p=mul(t,t);q=mul(p,t)
    return tuple(v-u+w-z for v,u,w,z in zip(e,t,p,q))
def pw(a,k):
    if k<0:return pw(inv(a),-k)
    z=e
    while k:
        if k%2:z=mul(z,a)
        a=mul(a,a);k//=2
    return z
def comm(a,b):return mul(mul(inv(a),inv(b)),mul(a,b))
z=comm(x,y);u=comm(x,z);v=comm(y,z)
def ff(a,b,c,d):
    h=a*d-b*c
    aa=b*d*a-a*c*b-h*(a+b-1)
    bb=b*d*c-a*c*d-h*(c+d-1)
    assert aa%2==bb%2==0
    return aa//2,bb//2
n=0
for a,b,c,d in product(range(-4,5),repeat=4):
    w=comm(mul(pw(x,a),pw(y,c)),mul(pw(x,b),pw(y,d)))
    h=a*d-b*c
    f,g=ff(a,b,c,d)
    assert w==mul(mul(pw(z,h),pw(u,f)),pw(v,g))
    n+=1
print('Magnus commutator coordinate equalities:',n)
# Exhaustive projected-defect check in adapted bases, genuine grade data.
n=0
for t in range(-30,31):
    if not t or t%2:continue
    M=abs(t)&-abs(t)
    for a,b,c,d in product(range(-12,13),repeat=4):
        if a+d!=t-1 or (a%M,b%M,c%M,(d+1)%M)!=(0,0,0,0):continue
        A=((a,b),(c,d))
        if det(A)%t:continue
        k=det(A)//t
        if k not in (-2*t,-2*t-1):continue
        D=add(sc(-4*t*t,I),sc(2*(1-2*t),A)) if k==-2*t else add(sc(k*k,I),sc(-2*k,A))
        assert mm(D,add(sc(1+k,I),A))==sc(k,A)
        p=ff(a+1,b,c,d+1);q=ff(a,b,c,d)
        f=tuple(q[i]+sum(D[i][j]*(q[j]-p[j]) for j in range(2)) for i in range(2))
        assert all(v%M==0 for v in f)
        n+=1
print('adapted-basis projected defects:',n)
print('PASS')
