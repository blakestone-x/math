"""Interval proof of a periodic orbit for the modified probe widths. Python 3, assertions on."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
if not __debug__:raise RuntimeError("enable assertions")
S=10**60
def dn(x):return x.numerator*S//x.denominator
def up(x):return -dn(-x)
class I:
    __slots__=('l','h')
    def __init__(self,l,h):self.l,self.h=l,h
    def norm(self):return max(abs(self.l),abs(self.h))
    def __neg__(self):return I(-self.h,-self.l)
    def __add__(self,v):
        if type(v)==int:return I(self.l+v*S,self.h+v*S)
        return I(self.l+v.l,self.h+v.h)
    __radd__=__add__
    def __sub__(self,v):return self+(-v)
    def __rsub__(self,v):return v+(-self)
    def __mul__(self,v):
        if type(v)==int:
            return I(self.l*v,self.h*v) if v>=0 else I(self.h*v,self.l*v)
        a=self.l*v.l;b=self.l*v.h;c=self.h*v.l;d=self.h*v.h
        return I(min(a,b,c,d)//S,-(-max(a,b,c,d)//S))
    __rmul__=__mul__
    def inv(self):
        assert self.l*self.h>0
        return I(S*S//self.h,-(-S*S//self.l))
    def __truediv__(self,v):
        if type(v)==int:
            assert v>0
            return I(self.l//v,-(-self.h//v))
        return self*v.inv()
    def __rtruediv__(self,v):return v*self.inv()
    def pad(self,e):return I(self.l-e,self.h+e)
    def sqrt(self):
        assert self.l>=0
        return I(isqrt(self.l*S),isqrt(self.h*S)+1)
def num(x):
    z=Q(x)
    return I(dn(z),up(z))
def span(a,b):return I(num(a).l,num(b).h)
def inside(x,l,h):assert num(l).h<x.l<=x.h<num(h).l
def vec(x,n):return [x for j in range(n)]
def norm(v):return max(x.norm() for x in v)
def op(m):return max(sum(t.norm() for t in row) for row in m)
def mat(n,fn):return [[fn(i,j) for j in range(n)] for i in range(n)]
def eye(n):return mat(n,lambda i,j:num(int(i==j)))
def mul(A,B):return [[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]
def inv(A):
    n=len(A)
    L=[r+s for r,s in zip(A,eye(n))]
    for i in range(n):
        k=max(range(i,n),key=lambda k:L[k][i].norm())
        L[i],L[k]=L[k],L[i]
        p=L[i][i].inv()
        L[i]=[v*p for v in L[i]]
        for k in range(n):
            if k!=i:
                q=L[k][i]
                L[k]=[x-q*v for x,v in zip(L[k],L[i])]
    return [r[n:] for r in L]
def atan(m):
    return num(sum(Q((-1)**j,m**(2*j+1)*(2*j+1)) for j in range(50))).pad(1)
pi=16*atan(5)-4*atan(239)
c=pi*pi/3
def expneg(x):
    assert 0<=x<=300*S
    a=b=S
    for j in range(45,0,-1):
        a,b=S-x*b//(1024*S*j)-1,S-x*a//(1024*S*j)+1
    a-=1;b+=1
    for _ in range(10):
        assert a>=0
        a,b=a*a//S,-(-b*b//S)
    return I(a,b)
def F0(x):
    y=expneg(abs(x))
    return (y if x>=0 else 1)/(1+y)
def F(x):return I(F0(x.h).l,F0(x.l).h)
def quadrature(n=25):
    from math import cos,pi as approx
    def leg(x):
        p=1;q=x
        for j in range(2,n+1):p,q=q,((2*j-1)*x*q-(j-1)*p)/j
        return q,n*(p-x*q)/(1-x*x)
    out=[]
    for k in range(n):
        x=num(Q.from_float(cos(approx*(k+.75)/(n+.5))))
        for _ in range(7):
            v,d=leg(x)
            y=x-v/d;z=(y.l+y.h)//2;x=I(z,z)
        r=Q('1e-52')
        a=Q(z,S)
        assert leg(a-r)[0]*leg(a+r)[0]<0
        x=x.pad(up(r))
        assert x.norm()<S and (not out or x.h<out[-1][0].l)
        d=num(leg(a)[1]).pad(up(n**4*r))
        out.append((x,1/((1-x*x)*d*d)))
    return out


def make_data():
    x,p,a,y,w1,w2,wa,wx,wy=map(num,'11.63716255 4.94734489 5.565449505 11.70074541 9.6809e-07 1.2223e-09 4.7607e-09 4.1127e-05 .004'.split())
    gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
    for s in (-1,1):gates.append((x+s*(2*w1+wx)/4,wx/2,1,2))

    nodes=quadrature()
    contacts=[]
    for e,w,i,j in gates:
        for t,b in nodes:
            E=e+t*w/2
            h=F((E-mh)/2);q=F(E-mc)
            contacts.append((i,j,E,w*10**9*b,h,q))
    return contacts

A=list(map(num,'4.70 .56 11.04 .062'.split()))
B=[A[1],A[1],A[3],A[3]]
mh,mc=num('-.78'),num('-1.48')
ct=make_data()
def field(Y):
    ma,ta,mb,tb=[a+b*y for a,b,y in zip(A,B,Y)]
    assert ta.l>num('.41').h and tb.l>num('.024').h
    inside(ma,"4.57","4.86");inside(ta,".41",".72")
    inside(mb,"10.75","11.441");inside(tb,".024",".089")
    mu=ma,mb
    temp=ta,tb
    U=vec(num(0),4)
    D=mat(4,lambda i,j:num(0))
    ih=qh=num(0)
    for i,j,E,w,h,b in ct:
        if i==2:
            ij=w*(h-b)
            ih+=ij;qh+=(E-mh)*ij
            continue
        a=(E-mu[i])/temp[i];f=F(a)
        if j==1:
            d=(E-mu[j])/temp[j];q=F(d)
            parts=((i,a,f,-w),(j,d,q,w))
        else:
            q=h if j==2 else b
            parts=((i,a,f,-w),)
        flux=(q-f)*w
        if j==2:
            ih+=flux;qh+=(E-mh)*flux
        for k,sign in ((i,1),(j,-1)):
            if k>=2:continue
            a0=2*k
            e=E-mu[k]
            U[a0]+=sign*flux;U[a0+1]+=sign*e*flux
            for l,r,z,bw in parts:
                dI=sign*bw*z*(1-z)*B[2*l]/temp[l]
                D[a0][2*l]+=dI;D[a0][2*l+1]+=dI*r
                D[a0+1][2*l]+=dI*e;D[a0+1][2*l+1]+=dI*e*r
    for k in [0,1]:
        n=2*k
        D[n+1][n]-=B[n]*U[n]
        D[n+1][n+1]-=U[n+1]*B[n]/temp[k]
        for i,u in [(n,B[n]),(n+1,B[n]*c*temp[k])]:
            U[i]=U[i]/u
            D[i]=[v/u for v in D[i]]
    pad=up(Q('1e-36'))
    return [v.pad(pad) for v in U],[[v.pad(pad) for v in r] for r in D],ih.pad(pad),qh.pad(pad)


K=4096
def trig():
    # Positive cosine half-angle recurrence, followed by angle addition.
    c=num(0)
    n=4
    while n<K:
        c=((1+c)/2).sqrt()
        n*=2
    s=(1-c*c).sqrt()
    tab=[]
    x,y=num(1),num(0)
    for _ in range(K):
        tab.append((x,y))
        x,y=x*c-y*s,y*c+x*s
    return tab
tr=trig()
def parse(file):
    data=Path(file).read_text().splitlines()
    def value(k):return num(Q(k,10**50))
    T,a,b=map(value,map(int,data[0].split()))
    inside(T,'5.33854236895','5.33854236897')
    inside(a,'-1.46','-1.45')
    inside(b,'-36','-35')
    assert len(data)==17
    P=[];M=[];R=[]
    for i,row in enumerate(data[1:]):
        n,c0,*v=map(int,row.split())
        assert 1<=n<=330 and len(v)==2*n
        p=[(value(c0),num(0))]+[(value(c1),value(c2)) for c1,c2 in zip(v[::2],v[1::2])]
        def major(w,l):
            return sum((Q(x.norm()+y.norm(),S))*w**k*(2*Q(pi.h,S)*k)**l for k,(x,y) in enumerate(p))
        M.append([major(1,j) for j in range(4)])
        R.append([major(Q(9,8),j) for j in range(2)])
        P.append([p])
        for _ in range(2 if i<4 else 1):
            P[-1].append([(y*2*pi*k,-x*2*pi*k) for k,(x,y) in enumerate(P[-1][-1])])
    return T,a,b,P,M,R


def speed(u,v):
    return 1-num('.46')*u+num('.30')*v

def true_harmonic(u,v):
    # exp(i phase) with phase correction of modulus below .86 radians.
    x=-num('.46')*v-num('.30')*(u-1)
    assert x.norm()<up(Q('.86'))
    c,s=num(1),num(0)
    for k in range(32,0,-1):
        c,s=1-x*s/k,x*c/k
    c,s=c.pad(up(Q('1e-34'))),s.pad(up(Q('1e-34')))
    return c*u-s*v,c*v+s*u

def sample(j,T,a,b,P):
    def evaluate(row):
        z=num(0)
        for k,(x,y) in enumerate(row):
            u,v=tr[j*k%K]
            z+=x*u+y*v
        return z
    L=[[evaluate(row) for row in p] for p in P]
    Y,dY,ddY=zip(*L[:4])
    B=[[L[4+i+4*k][0] for k in range(3)] for i in range(4)]
    dB=[[L[4+i+4*k][1] for k in range(3)] for i in range(4)]
    M=[[x]+y for x,y in zip(dY,B)]
    dM=[[x]+y for x,y in zip(ddY,dB)]
    U=inv(M)
    F,J,Ih,Qh=field(Y)
    T=T*speed(*tr[j])
    R=norm([T*x-y for x,y in zip(F,dY)])
    W=mul(J,B)
    W=[[T*x-y for x,y in zip(r,s)] for r,s in zip(W,dB)]
    ell=W[3][2]
    u,v=tr[j]
    g=2*pi*(num('2.15')*v+num('3.38')*u+num('1.68')*2*u*v+num('1.88')*(u*u-v*v))
    assert g.l>-27*S
    b=b-g
    E=[[x-y*z for x,y,z in zip(r,s,[a,b,ell])] for r,s in zip(W,B)]
    return [op(U),op(mul(U,dM)),R,op(E),(ell+360000).norm()],Ih,Qh

def report(label,x,p):
    print(label,x.l*10**p//S,-(-x.h*10**p//S),'e-'+str(p),flush=True)
def chunk(data):
    start,T,a,b,P=data
    return [sample(j,T,a,b,P) for j in range(start,start+32)]

def samples(T,a,b,P):
    from multiprocessing import Pool
    import os
    pieces=[(k,T,a,b,P) for k in range(0,K,32)]
    workers=int(os.environ.get('CYCLE_WORKERS','1'))
    if workers==1:
        for piece in pieces:
            yield from chunk(piece)
    else:
        with Pool(workers) as pool:
            for part in pool.imap(chunk,pieces):
                yield from part

def verify():
    T,a,b,P,M,R=parse('guide.dat')
    report('guide period',T,16)
    report('radial exponent',a,12)
    report('second exponent',b,12)
    assert all(R[i][0]-M[i][0]<Q(v) for i,v in enumerate(('.07','.08','1.22','.12')))
    assert all(R[i][1]<75 for i in range(4))
    for i in range(4):
        for k,r,m in ((0,15,10),(1,450,200),(2,0,7000)):
            if k<2:assert sum(R[i+j*4][k] for j in range(1,4)) < r
            assert sum(M[i+j*4][k] for j in range(1,4)) < m
        assert M[i][3]+sum(M[i+j*4][2] for j in range(1,4))<30000
    h=vec(0,5)
    Qsum=Psum=Real=Imag=num(0)
    minp=minq=10000*S;maxp=maxq=0
    for j,(checked,i,q) in enumerate(samples(T,a,b,P)):
        h=[max(x,y) for x,y in zip(h,checked)]
        p=i
        w=speed(*tr[j])
        Qsum+=q*w;Psum+=p*w
        u,v=true_harmonic(*tr[j])
        Real+=p*u*w;Imag+=p*v*w
        minp=min(minp,p.l);maxp=max(maxp,p.h)
        minq=min(minq,q.l);maxq=max(maxq,q.h)
    for name,v,n in zip(('inverse','frame change','vector residual','frame residual','third exponent offset'),h,(1,1,38,10,1)):
        report(name,I(0,v),n)
    assert h[0]<300*S and h[1]<1400*S and h[2]<S//10**33
    assert h[3]<5*S//10**8 and h[4]<190000*S
    report('sample current',I(minp,maxp),9)
    report('sample heat',I(minq,maxq),9)
    assert minp>71*S and maxp<81*S and minq>880*S and maxq<1010*S
    report('first cosine',Real/K,12)
    report('first sine',Imag/K,12)
    assert (Real*Real+Imag*Imag).l>K*K*S//4
    q=Qsum/K;p=Psum/K
    report('guide mean current',p,12)
    report('guide mean heat',q,12)
    pad=S//10**7
    report('bare cycle mean current',p.pad(pad),8)
    report('bare cycle mean heat',q.pad(pad),8)
    inside(q.pad(pad),'978','980')
    inside(p.pad(pad),'78.824293','78.824295')
    print('all interval tests passed')
if __name__=='__main__':verify()
