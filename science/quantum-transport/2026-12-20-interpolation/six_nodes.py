"""Exact enclosures for a six-node interpolation and a finite 15-band device.
Python 3 standard library with assertions. No floating-point arithmetic.
"""
from fractions import Fraction as Q
from math import factorial
from itertools import permutations
if not __debug__:
    raise RuntimeError("Enable assertions")
S=10**120
class I:
    __slots__='l','h'
    def __init__(self,a=0):
        if isinstance(a,I):
            self.l,self.h=a.l,a.h
        else:
            assert isinstance(a,(int,Q,str))
            t=Q(a)*S
            self.l,self.h=t//1,-((-t)//1)
    @staticmethod
    def raw(l,h):
        assert l<=h
        x=object.__new__(I)
        x.l,x.h=l,h
        return x
    def __neg__(x): return I.raw(-x.h,-x.l)
    def __add__(x,y):
        y=I(y)
        return I.raw(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __sub__(x,y):return x+-I(y)
    def __rsub__(x,y):return I(y)+-x
    def __mul__(x,y):
        y=I(y)
        z=(x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h)
        return I.raw(min(z)//S,-((-max(z))//S))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I(y)
        assert y.l*y.h>0
        return x*I.raw(S*S//y.h,-((-S*S)//y.l))
    def __rtruediv__(x,y):return I(y)/x
    def mid(x):
        a=(x.l+x.h)//2
        return I.raw(a,a)
    def size(x): return max(-x.l,x.h)
    def sign(x): return 1 if x.l>0 else -1 if x.h<0 else 0
    def text(x,d=7):
        def dec(t):
            a,b=divmod(abs(t),10**d)
            return ('-' if t<0 else '')+str(a)+'.'+str(b).zfill(d)
        return '['+dec(x.l*10**d//S)+','+dec(-((-x.h*10**d)//S))+']'

def pm(a):
    t=I(a).size()
    return I.raw(-t,t)

assert 3*10**119<factorial(81)
def exp(x):
    x=I(x)/128
    assert x.size()<=S
    y=I(1)
    for j in range(80,0,-1): y=1+(y*x)/j
    y+=pm('1e-119')
    for j in range(7):y=y*y
    return y

def F(x):
    return 1/(1+exp(x))
def g(f):
    return f*(1-f)

def mat(n,m):
    return [[I() for j in range(m)] for i in range(n)]
def eye(n):
    return [[I(int(i==j)) for j in range(n)] for i in range(n)]
def inverse(M):
    n=len(M)
    A=[u+v for u,v in zip(M,eye(n))]
    for i in range(n):
        k=max(range(i,n),key=lambda j:A[j][i].size())
        A[k],A[i]=A[i],A[k]
        p=1/A[i][i]
        A[i]=[x*p for x in A[i]]
        for j in range(n):
            if j!=i:
                m=A[j][i]
                A[j]=[x-m*y for x,y in zip(A[j],A[i])]
    return [u[n:] for u in A]
def mv(A,b):
    return [sum(x*y for x,y in zip(u,b)) for u in A]
def defect(A,H):
    B=list(zip(*(mv(A,b) for b in zip(*H))))
    return max(sum((int(i==j)-x).size() for j,x in enumerate(u)) for i,u in enumerate(B))
def det(A):
    n=len(A)
    def term(p):
        u=I((-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:]))
        for i,j in enumerate(p):u*=A[i][j]
        return u
    return sum(term(p) for p in permutations(range(n)))
def norm(b):
    return max(x.size() for x in b)
def contract(fn,y,radius):
    r=pm(radius)
    for it in range(14):
        f,J=fn(y)
        A=inverse(J)
        step=mv(A,f)
        if norm(step)*10<r.h:break
        y=[(t-d).mid() for t,d in zip(y,step)]
    else:raise AssertionError('no convergence')
    box=[x+r for x in y]
    _,H=fn(box)
    err=defect(A,H)
    print('dimension',len(y),'radius',radius,'iterations',it,'step < r/10','rate < 1e-6')
    assert 10**6*err<S
    return box

a=I(1)/4
centers=[-7,0,7]
def gaussian(y):
    x,w=y[:6],y[6:]
    vals=[]
    jac=mat(12,12)
    for j,t in enumerate(centers):
        sig=I('0.6')*(1 if j==1 else -1)
        out=[I(-5),I(-5*t),I(),-5-2*sig]
        for l,z in enumerate(x):
            p,q=F(z-t-a),F(z-t+a)
            X=(p-q)/(2*a)
            Y=(g(p)-g(q))/(2*a)
            dY=(g(q)*(1-2*q)-g(p)*(1-2*p))/(2*a)
            v=[X,z*X,Y,z*Y]
            d=[-Y,X-z*Y,dY,Y+z*dY]
            for i in range(4):
                out[i]+=w[l]*v[i]
                jac[4*j+i][l]=w[l]*d[i]
                jac[4*j+i][6+l]=v[i]
        vals.extend(out)
    return vals,jac

x=list(map(I,['1.70','6.05','8.56']))
w=list(map(I,['18.83','14.15','14.41']))
gauss=contract(gaussian,x+[-u for u in x]+2*w,'1e-60')
nodes=gauss[:6]
assert all((x-y).sign() for i,x in enumerate(nodes) for y in nodes[:i])
assert all(t.l>0 for t in gauss[6:])
print('nodes',' '.join(x.text(11) for x in nodes))
print('weights',' '.join(x.text(11) for x in gauss[6:]))
H=gaussian(gauss)[1]
weights=[row[6:] for i,row in enumerate(H) if i%4<2]
assert defect(inverse(weights),weights)<S//10**25
print('six weight columns defect < 1e-25')

N=24
h=I('0.001')
eps=I('1e-70')
mus=[(t+a,t-a) for t in centers]
pin=[-2*N,-N]
def lead(i,E):
    return F((E+8)/2 if i==2 else 2*(E-8))
ext=[]
for i,d in enumerate([I(-4),I(7)/2+3*a/(4*N)]):
    u=pin[i]
    M=1/(2*h*h*N*g(F(u)))
    for sign in (-1,1):
        E=u+sign*N*h
        p=(F(u+sign*N*d*h)-lead(3,E))/(lead(2,E)-lead(3,E))
        assert p.l>0 and p.h<S
        # E is the midpoint of the two adjacent intervals together.
        # The full range encloses both, and suffices for all averages.
        band=E+pm(eps*M/2)
        ext.extend([(i,2,band,M*p,None),(i,3,band,M*(1-p),None)])

def bands(w):
    for row in ext:yield row
    for l,(z,m) in enumerate(zip(nodes,w)):
        yield (0,1,z+pm(eps*m/2),m,l)
def field(y,j):
    b=y[2*j:2*j+2]
    mu=mus[j]
    val=[I() for _ in range(4)]
    J=mat(4,12)
    L=mat(4,4)
    U=QH=I()
    for i,k,E,w,l in bands(y[6:]):
        f={t:F((E-mu[t])*b[t]) if t<2 else lead(t,E) for t in [i,k]}
        if k==2:
            Iout=w*(f[2]-f[i])
            U+=Iout
            QH+=(E+8)*Iout
        probes=[i,k] if k<2 else [i]
        for t in probes:
            diff=f[t]-f[i+k-t]
            for r in (0,1):
                line=2*t+r
                factor=(E-pin[t])/N if r else I(1)
                val[line]+=w*factor*diff
                if l is not None:
                    # Width derivative is the mean of endpoint integrands.
                    J[line][6+l]=factor*diff
                for v in probes:
                    sign=1 if t==v else -1
                    K=sign*w*g(f[v])
                    J[line][2*j+v]-=factor*K*(E-mu[v])
                    for c in (0,1):
                        L[line][2*v+c]+=(E if r else 1)*K*(E if c else 1)
    return val,J,L,U,QH
def together(y):
    Fm,J=[],[]
    for j in range(3):
        a,b,*_=field(y,j)
        Fm.extend(a)
        J.extend(b)
    return Fm,J

initial=[(-I(r)/(u-r)).mid() for pair in mus for r,u in zip(pin,pair)]
initial+=list(map(I,[18,10,18,20,5,97]))
solution=contract(together,initial,'1e-28')
temps=solution[:6]
assert all(S//2<t.l<=t.h<2*S for t in temps)
assert all(t.l>0 for t in solution[6:])
print('physical temperatures',' '.join((1/t).text(10) for t in temps))
print('internal widths / epsilon',' '.join(t.text(10) for t in solution[6:]))
for j in range(3):
    f,J,L,U,QH=field(solution,j)
    print('state',j,'I/eps',U.text(12),'Q/eps',QH.text(12))
    assert all(t.l<=0<=t.h for t in f)
    print('det',det(L).text(4))
    if j!=1:
        for k in range(1,5):
            sym=[[(L[i][r]+L[r][i])/2 for i in range(k)] for r in range(k)]
            z=det(sym)
            print(' p',k,z.text(4))
            assert z.l>0

# Disjoint unions at each shared pin, and bounded within all pairs of intervals.
# The optional direct swap is centered at 16 and shifts all currents equally.
D=I('83673.220321')/(lead(2,I(16))-lead(3,I(16)))
Ed=I(16)+pm(eps*D/2)
emitted=D*(lead(2,Ed)-lead(3,Ed))
gaps=[r[2] for r in ext[::2]]+[r[2] for r in list(bands(solution[6:]))[8:]]+[Ed]
assert all((x-y).sign() for i,x in enumerate(gaps) for y in gaps[:i])
assert D.l>0
print('direct width / epsilon',D.text(6))
for j in range(3):
    f,J,L,U,QH=field(solution,j)
    power=16*(U+emitted)
    heat=QH+(Ed+8)*emitted
    print('state',j,'P/eps',power.text(12),'Q/eps',heat.text(8))
    assert power.sign()==(1 if j==0 else -1) and heat.l>0
W=[row[6:] for i,row in enumerate(together(solution)[1]) if i%4<2]
assert defect(inverse(W),W)<S//10**18
print('width derivative at fixed states defect < 1e-18')

pi=I('3.14159265358979323846264338327950288419716939937510')+pm('1e-50')
def atanrec(q):
    return I(sum(Q((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(50)))+pm(Q(1,101*q**101))
p=16*atanrec(5)-4*atanrec(239)
assert pi.l<=p.l<=p.h<=pi.h
G=mat(4,4)
for i in range(2):
    b=solution[2+i]
    m=mus[1][i]
    G[2*i][2*i]=1/b
    G[2*i][2*i+1]=G[2*i+1][2*i]=m/b
    G[2*i+1][2*i+1]=(m*m+pi*pi/(3*b*b))/b
L=field(solution,1)[2]
for metric,label in ((eye(4),'affine'),(G,'flat inventory')):
    hits=[]
    old=0
    grid=[i*Q(10)**k for k in range(-10,14) for i in [1,2,5]]
    for t in [-v for v in grid[::-1]]+[0]+grid:
        Z=det([[x-I(t)*y for x,y in zip(row,u)] for row,u in zip(L,metric)])
        sign=Z.sign()
        if sign==0:continue
        if old*sign<0:hits.append((last,t))
        old,last=sign,t
    print('saddle',label,' '.join('('+str(x)+','+str(y)+')' for x,y in hits))
    assert len(hits)==4 and hits[0][1]<0<hits[1][0]
