from fractions import Fraction
from hashlib import sha256
from math import isqrt

S=1<<36
def flo(x):return x.numerator//x.denominator
def cei(x):return -flo(-x)
def const(x):
    u=Fraction(x)*S
    return flo(u),cei(u)
zero=(0,0);one=(S,S)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def k(n,a):return (n*a[0],n*a[1]) if n>=0 else (n*a[1],n*a[0])
def mult(a,b):
    p=[x*y for x in a for y in b]
    return min(p)//S,-(-max(p)//S)
def div(a,b):
    assert b[0]>0
    p=[Fraction(x*S,y) for x in a for y in b]
    return flo(min(p)),cei(max(p))
def sqr(a):
    l=min(abs(a[0]),abs(a[1])) if a[0]*a[1]>0 else 0
    r=max(abs(a[0]),abs(a[1]))
    return l*l//S,-(-r*r//S)
def sqrt(a):
    assert a[0]>=0
    i=isqrt(a[0]*S);j=isqrt(a[1]*S)
    return i,j+(j*j<a[1]*S)
def mm(a,b):
    return sub(mult(a[0],b[0]),mult(a[1],b[1])),add(mult(a[0],b[1]),mult(a[1],b[0]))
def cis(t):return sqrt(sub(one,sqr(t))),t
def incl0(a):return a[0]<=0<=a[1]

assert Fraction('1.732')**2<3
assert 1+Fraction(1,169)+Fraction('1.732')/13>Fraction(16,15)**2
tlow=const('1.732')
def root_reason(D,m):
    p=sub(sqr(D),one)
    if m[1]<D[0]-S or add(sqr(m),mult(tlow,m))[0]>p[1]:return 1
    b=cis(div(p,k(2,D)))
    g=cis(div(m,k(2,D)))
    a=mm(b,mm(g,g))
    if not incl0(sub(mult(mult(k(2,D),m),a[0]),add(p,sqr(m)))):return 2
    ab=mm(a,b)
    if not incl0(sub(mult(k(4,D),mult(a[1],ab[0])),one)):return 3
    a2=mm(a,a)
    t=mm(mm(a2,a2),b)
    if not incl0(sub(mult(D,t[1]),one)):return 4
    return 0

stats=[0]*5
root=((const(Fraction(16,15))[0],const('1.194')[1]),(const(Fraction(1,13))[0],const('.219')[1]))
digest=sha256()
visits=deep=0
def rec(v,n):
    global visits,deep
    visits+=1;deep=max(deep,n)
    assert visits<1000000 and n<48
    r=root_reason(*v)
    stats[r]+=1
    if r:
        digest.update(('%d %d %d %d %d %d\n'%(*v[0],*v[1],n,r)).encode())
        return
    u=0 if v[0][1]-v[0][0]>=v[1][1]-v[1][0] else 1
    l,h=v[u];c=(l+h)//2
    assert l<c<h
    v1=list(v);v1[u]=(l,c);rec(v1,n+1)
    v2=list(v);v2[u]=(c,h);rec(v2,n+1)
rec(root,0)
assert visits==sum(stats) and stats[0]+1==sum(stats[1:])
print('scalar two-parameter visits, maximum depth:',visits,deep)
print('internal nodes; range, near-displacement, odd closing, equal-leg phase:',*stats)
print('ordered closed-leaf SHA-256:',digest.hexdigest())
