"""Exact rational certificate by partial fractions and complex Euler--Maclaurin.
Run with Python 3 and assertions. No numeric library or floating-point input.
"""
from fractions import Fraction as Q
from pathlib import Path
import sys,json
if not __debug__: raise RuntimeError('Enable assertions')
S=10**50
def down(x): return x.numerator*S//x.denominator
def up(x): return -down(-x)
def times(a,b,c,d):
    vals=(a*c,b*c,a*d,b*d)
    return min(vals)//S,-(-max(vals)//S)
class C:
    __slots__=('l','h','p','q')
    def __init__(self,x=0,y=0):
        self.l,self.h=down(x),up(x)
        self.p,self.q=down(y),up(y)
    @classmethod
    def raw(cls,l,h,p,q):
        z=cls.__new__(cls)
        z.l,z.h,z.p,z.q=l,h,p,q
        return z
    def re(self): return C.raw(self.l,self.h,0,0)
    def conj(self): return C.raw(self.l,self.h,-self.q,-self.p)
    def norm(self): return Q(max(abs(self.l),abs(self.h))+max(abs(self.p),abs(self.q)),S)
    def __neg__(self): return C.raw(-self.h,-self.l,-self.q,-self.p)
    def __add__(self,b):
        b=box(b)
        return C.raw(self.l+b.l,self.h+b.h,self.p+b.p,self.q+b.q)
    __radd__=__add__
    def __sub__(self,b): return self+-box(b)
    def __rsub__(self,b): return box(b)+-self
    def __mul__(self,b):
        b=box(b)
        a0,a1=times(self.l,self.h,b.l,b.h)
        b0,b1=times(self.p,self.q,b.p,b.q)
        c0,c1=times(self.l,self.h,b.p,b.q)
        d0,d1=times(self.p,self.q,b.l,b.h)
        return C.raw(a0-b1,a1-b0,c0+d0,c1+d1)
    __rmul__=__mul__
    def inv(self):
        z=(self*self.conj()).re()
        assert z.l>0
        return self.conj()*C.raw(S*S//z.h,-(-S*S//z.l),0,0)
    def __truediv__(self,b): return self*box(b).inv()
    def __rtruediv__(self,b): return box(b)*self.inv()
    def pad(self,rad,imag=True):
        t=up(rad)
        y=t if imag else 0
        return C.raw(self.l-t,self.h+t,self.p-y,self.q+y)
def box(x):
    if isinstance(x,C):return x
    assert isinstance(x,(int,Q))
    return C(x)
def atan_recip(b):
    return C(sum(Q((-1)**i,(2*i+1)*b**(2*i+1)) for i in range(40))).pad(Q(1,81*b**81),False)
pi=16*atan_recip(5)-4*atan_recip(239)
tau=C(0,1)/(2*pi)
def log_near(y):
    w=(y-1)/(y+1)
    assert w.norm()<=Q(2,5)
    z=w*w
    t=C()
    for k in range(120,-1,-1): t=Q(1,2*k+1)+z*t
    return (2*w*t).pad(4*Q(2,5)**243)
def reference(u):
    assert u.l>S and u.h<2*S
    p=v=C(1)
    for k in range(1,81):
        p=p*u/k
        v=v+p
    t=1/v.pad(Q(1,10**60),False)
    assert t.norm()<Q(1,3)
    h=log_near(1+t).re()
    li=C()
    for j in range(120,0,-1): li=-t*(Q(1,j*j)+li)
    return h-u*t/(1+t), 2*u*h-3*li.pad(2*Q(1,3)**121,False)
u=C(Q('1.144554440911905470205106411159418'))
rad=Q(1,10**32)
assert reference(u-rad)[0].l>0>reference(u+rad)[0].h
target=reference(u.pad(rad,False))[1]
assert target.l>=down(Q('1.520925068455434282056455828881')) and target.h<up(Q('1.520925068455434282056455828882'))

# psi(x)-log(64) and its derivative. Bernoulli expansion through B20.
bern=[Q(1,6),-Q(1,30),Q(1,42),-Q(1,30),Q(5,66),-Q(691,2730),
      Q(7,6),-Q(3617,510),Q(43867,798),-Q(174611,330)]
def psi(x):
    assert x.l>=S//2
    W=x+64
    t=1/W
    t2=t*t
    a=log_near(W*Q(1,64))-t*Q(1,2)
    g=t+t2*Q(1,2)
    p=t2
    for i,b in enumerate(bern,1):
        a=a-p*(b/(2*i))
        g=g+p*t*b
        p=p*t2
    a=a.pad(Q(530,20*64**20))
    g=g.pad(Q(530,64**21))
    for j in range(64):
        z=1/(x+j)
        a=a-z
        g=g+z*z
    return a,g
def mat(n,fn):
    return [[box(fn(i,j)) for j in range(n)] for i in range(n)]
def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def solve(A,B):
    n=len(A)
    M=[u+v for u,v in zip(A,B)]
    for i in range(n):
        piv=M[i][i].inv()
        M[i]=[x*piv for x in M[i]]
        for j in range(n):
            if j!=i:
                t=M[j][i]
                M[j]=[x-t*y for x,y in zip(M[j],M[i])]
    return [row[n:] for row in M]
def unpack(path):
    cfg=json.loads(path.read_text())
    g=cfg['scale']
    assert type(g) is int and g>0
    def row(A): return [C(x,y) for x,y in zip(A[::2],A[1::2])]
    K=[row(a) for a in cfg['cayley']]
    assert all((K[i][j]+K[j][i].conj()).norm()==0 for i in range(4) for j in range(4))
    P=mat(4,lambda i,j:int('BCHA'[i]=='HABC'[j]))
    B=solve(mat(4,lambda i,j:g*(i==j)-K[i][j]),mul(mat(4,lambda i,j:g*(i==j)+K[i][j]),P))
    a,b=cfg['center'],cfg['width']
    assert min(b)>0 and len(set(zip(a,b)))==len(a)==len(b)==len(cfg['vector'])
    poles=[C(Q(x,g),-Q(y,g)) for x,y in zip(a,b)]
    U=[]
    for data,bj in zip(cfg['vector'],b):
        u=row(data)
        assert len(u)==4
        h=C(0,-Q(2*bj,g))/sum(v*v.conj() for v in u)
        U.append(mat(4,lambda i,j:h*u[i]*u[j].conj()))
    def scatter(x,r=None):
        M=B
        for k,p in enumerate(poles):
            t=U[k]
            if k!=r:
                v=(x-p).inv()
                t=mat(4,lambda i,j:int(i==j)+t[i][j]*v)
            M=mul(t,M)
        return M
    terms=[]
    for j,z in enumerate(poles):
        X,Y=scatter(z,j),scatter(z.conj())
        terms.append((z,mat(4,lambda i,j:X[i][j]*Y[i][j].conj())))
    T=mat(4,lambda i,j:(B[i][j]*B[i][j].conj()).re())
    return (T,terms,[C(Q(t,10**15)) for t in cfg['state']],
            [[C(Q(t,10**8)) for t in v] for v in cfg['inverse']])

def moments(T,terms,state,anchor=None):
    v,a,b,c,d=state
    s=[C(Q(1,2)),b,d,C(1)]
    v_ref=v if anchor is None else anchor
    h=[v_ref,a,c,2*v_ref-v] if anchor is not None else [v,a,c,v]
    # row integrals relative to a filled sea, then their derivatives
    H=[[C(int(j==k)) for k in range(5)] for j in [0,1,3,0]]
    if anchor is not None:
        H[0]=[C() for j in range(5)]
        H[3][0]=C(-1)
    R=[[C(int(j==k)) for k in range(5)] for j in [-1,2,4,-1]]
    M=[];W=[]
    for i in range(4):
        x,y=h[i],s[i]
        q=-x/y
        r=(x*x+pi*pi/3)/(2*y*y)
        M.append([q]+[-(j+q*k)/y for j,k in zip(H[i],R[i])])
        W.append([r]+[(x/y*j-2*r*k)/y for j,k in zip(H[i],R[i])])
    D=mat(4,lambda i,j:int(i==j)-T[i][j])
    U,V=mul(D,M),mul(D,W)
    logs=[log_near(y) for y in s]
    for z,B in terms:
        L=[];L1=[]
        for i in range(4):
            y=s[i]
            f,g=psi(Q(1,2)+tau*(h[i]+z*y))
            line=[f-logs[i]]+[g*tau*(j+z*k)-k/y for j,k in zip(H[i],R[i])]
            L.append(line)
            L1.append([u+z*w for u,w in zip(M[i],line)])
        for out,part in [(U,L),(V,L1)]:
            tmp=mul(B,part)
            for i,row in enumerate(tmp):
                for j,x in enumerate(row):
                    out[i][j]=out[i][j]-2*x.re()
    heat=[x+2*v_ref*y for x,y in zip(V[0],U[0])]
    heat[0]=heat[0]-target
    if anchor is None: heat[1]=heat[1]+2*U[0][0]
    data=[U[1],V[1],U[2],V[2],heat]
    return [[v[0]] for v in data],[v[1:] for v in data],v*U[0][0]
def certify(path,fixed=False):
    T,terms,center,A=unpack(path)
    if fixed:
        A=[[C(Q(t,10**8)) for t in row] for row in json.loads(path.read_text())['fixed_inverse']]
    anchor=center[0] if fixed else None
    radius=Q(1,10**11)
    f,_,_=moments(T,terms,center,anchor)
    boxstate=[u.pad(radius,False) for u in center]
    assert min(x.l for x in boxstate)>0
    _,J,power=moments(T,terms,boxstate,anchor)
    dist=max(x[0].norm() for x in mul(A,f))
    W=mul(A,J)
    mu=max(sum((int(i==j)-x).norm() for j,x in enumerate(row)) for i,row in enumerate(W))
    assert mu<Q(1,10) and dist<radius/2
    a=power.l*10**8//S
    b=1+power.h*10**8//S
    assert 37038078<a<b<37428424
    print(path.name,'fixed' if fixed else 'moving',len(terms),'poles, 10^8 times power in',a,b,
          'step <',1+dist*10**16//1,'e-16, contraction <',1+mu*10**8//1,'e-8')
if __name__=='__main__':
    for fname in sys.argv[1:]:
        certify(Path(fname))
        if 'fixed_inverse' in json.loads(Path(fname).read_text()): certify(Path(fname),True)
