"""Standard-library interval proof of the full-routing local maximum."""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path

if not __debug__:
    raise RuntimeError('Use Python with assertions enabled.')

S=10**38

def ceil(a,b):
    return -((-a)//b)

class I:
    __slots__=('l','h')
    def __init__(self,l,h):
        assert type(l)==type(h)==int and l<=h
        self.l,self.h=l,h
    def __neg__(self):return I(-self.h,-self.l)
    def __add__(self,y):
        y=box(y)
        return I(self.l+y.l,self.h+y.h)
    __radd__=__add__
    def __sub__(self,y):return self+(-box(y))
    def __rsub__(self,y):return box(y)+(-self)
    def __mul__(self,y):
        y=box(y)
        p=(self.l*y.l,self.l*y.h,self.h*y.l,self.h*y.h)
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def inv(self):
        assert self.l*self.h>0,(self.l,self.h)
        return I(S*S//self.h,ceil(S*S,self.l))
    def __truediv__(self,y):return self*box(y).inv()
    def __rtruediv__(self,y):return box(y)*self.inv()
    def __pow__(self,k):
        assert type(k)==int and k>=0
        if k==0:return box(1)
        if k==1:return self
        return self*(self**(k-1))
    def __abs__(self):
        return I(max(self.l,-self.h,0),max(-self.l,self.h))
    def __repr__(self):
        return f'[{self.l/S:.15g}, {self.h/S:.15g}]'
    def mid(self):
        return Q(self.l+self.h,2*S)
    def bracket(self,l,h):
        assert box(l).h<self.l<=self.h<box(h).l,(self,l,h)

def box(x):
    if isinstance(x,I):return x
    if type(x)==int:return I(x*S,x*S)
    if type(x)==str:x=Q(x)
    assert isinstance(x,Q)
    return I(S*x.numerator//x.denominator,ceil(S*x.numerator,x.denominator))

def hull(l,h):
    return I(box(l).l,box(h).h)

def pm(x):
    b=box(x).h
    return I(-b,b)

def negexp(t):
    assert 0<=t<=64*S
    lo=hi=r=u=S
    for k in range(1,43):
        r=r*t//(64*S*k)
        u=ceil(u*t,64*S*k)
        lo+=r;hi+=u
    hi+=ceil(2*S,factorial(43))
    x=I(S*S//hi,ceil(S*S,lo))
    for j in range(6):x=x*x
    return x

def logistic_point(z):
    w=negexp(abs(z))
    f=w/(1+w)
    return f if z>=0 else 1-f

def logistic(z):
    z=box(z)
    return I(logistic_point(z.h).l,logistic_point(z.l).h)

def atan(x,m):
    return sum(Q((-1)**j,(2*j+1)*x**(2*j+1)) for j in range(m))

pi=16*hull(atan(5,34),atan(5,35))-4*hull(atan(239,34),atan(239,35))
C=pi*pi/6

def primitive(z):
    """Centered Fermi integrals in logit coordinates."""
    assert z.l*z.h>0,z
    q=logistic(abs(z))
    assert 0<=q.l<=q.h<=S//2
    r=u=S
    a=b=c=d=0
    for k in range(1,155):
        r=r*q.l//S
        u=ceil(u*q.h,S)
        a+=r//k
        b+=ceil(u,k)
        c+=r//(k*k)
        d+=ceil(u,k*k)
    L=I(a,b+1)
    V=I(c,d+1)+L*L/2
    A=-L
    B=abs(z)*A-V
    if z.h<0:return A+z,z*z/2-C-B
    return A,B

def benchmark():
    l,h=Q(1),Q(5,4)
    for q,sign in ((l,1),(h,-1)):
        z=box(q)
        assert (sign*(-primitive(z)[0]-z*logistic(z))).l>0
    for _ in range(84):
        x=box((l+h)/2)
        A,_=primitive(x)
        derivative=-A-x*logistic(x)
        if derivative.l>0:l=(l+h)/2
        else:
            assert derivative.h<0
            h=(l+h)/2
    x=hull(l,h)
    A,B=primitive(x)
    P=-x*A
    return P,2*P+3*(x*A-B)

P0,Q0=benchmark()
pairs=[(0,2),(1,3),(0,3),(2,1),(0,1),(2,3)] # HB AC HC BA HA BC

def endpoint(a,b,x):
    """Primitive of F-step, x(F-step), g x^k, F'' x^k, k ranges 0:2 and 0:3."""
    if x=='+':
        return [box(0)]*9
    if x=='-':
        return [a/b,(-a*a/2-C)/b**2,-1/b,a/b**2,-(a*a+2*C)/b**3,
                 box(0),-1/b**2,2*a/b**3,-3*(a*a+2*C)/b**4]
    z=a+b*x
    f=logistic(z)
    g=f*(1-f)
    A,B=primitive(z)
    R=A/b
    J=(B-a*A)/b**2
    G=[-f/b,(R-x*f)/b,(2*J-x*x*f)/b]
    U=[-g/b]+[(k*G[k-1]-x**k*g)/b for k in range(1,4)]
    assert x.l*x.h>0
    if x.h<0:R,J=R-x,J-x*x/2
    return [R,J,*G,*U]

def setup(Y):
    v,a,b,d,e,A,B,C,D,L,z,t=Y
    s=[v,a,d,v];u=[box('0.5'),b,e,box(1)]
    p=[v*(1-2*L),A,C,box(0)];q=[-L,B,D,box(0)]
    return s,u,p,q

def endpoints(setup0):
    s,u,p,q=setup0
    xs=[]
    for i,j in pairs:
        xs.append(((s[j]-s[i])/(u[i]-u[j]),(p[j]-p[i])/(q[i]-q[j])))
    return xs

def zeros(n):return [box(0)]*n

def structure(Y, k):
    """Derivatives of i,j logits and their price difference as affine functions."""
    v,a,b,d,e,A,B,C,D,L,z,t=Y
    ds=[{0:0},{1:0,2:1},{3:0,4:1},{0:0}]
    dp=[{0:(0,1-2*L),9:(0,-2*v),10:(1,-1)},{5:(0,1),6:(1,1)},{7:(0,1),8:(1,1)},{}]
    i,j=pairs[k]
    price=[]
    for n,m in [(i,1),(j,-1)]:
        for ix,(power,factor) in dp[n].items():
            price.append((min(ix,9),power,m*factor))
    return ds,price

def gain(Y,S0,k,x):
    i,j=pairs[k]
    s,u,p,q=S0
    pa=p[i]-p[j]+(q[i]-q[j])*x
    f=logistic(s[i]+u[i]*x);h=logistic(s[j]+u[j]*x)
    g=f*(1-f);l=h*(1-h)
    ds,price=structure(Y,k)
    grad=zeros(10)
    for ix,power,factor in price:grad[ix]+=factor*(x**power)*(f-h)
    for n,w in [(i,-g),(j,l)]:
        for ix,power in ds[n].items():grad[ix]+=w*(x**power)*pa
    return pa*(f-h), (q[i]-q[j])*(f-h)+pa*(u[j]*l-u[i]*g),grad

def switch(Y,S0,x):
    F,dF,g=box(0),box(0),zeros(10)
    for k,sg in ((0,1),(1,1),(2,-1)):
        f,df,grad=gain(Y,S0,k,x)
        F+=sg*f
        dF+=sg*df
        for j in range(10):g[j]+=sg*grad[j]
    return F,dF,g

def value(Y):
    n=12
    s,u,p,q=S0=setup(Y)
    z,t=Y[10:]
    val=Q0*Y[9]
    G=zeros(n);G[9]=Q0
    H=[zeros(n) for i in range(n)]
    cuts=endpoints(S0)
    for k,(i,j) in enumerate(pairs[:4]):
        occ,cost=cuts[k]
        if k<2:intervals=[('-',cost),(occ,z),(t,'+')]
        if k==2:intervals=[(z,t)]
        if k==3:intervals=[(occ,cost)]
        ds,price=structure(Y,k)
        for left,right in intervals:
            M=zeros(2)
            for h,sg in [(i,1),(j,-1)]:
                m=[x-y for x,y in zip(endpoint(s[h],u[h],right),endpoint(s[h],u[h],left))]
                M[0]+=sg*m[0]
                M[1]+=sg*m[1]
                for ix,ipow in ds[h].items():
                    G[ix]-=sg*((p[i]-p[j])*m[2+ipow]+(q[i]-q[j])*m[3+ipow])
                    for jx,jpow in ds[h].items():
                        r=5+ipow+jpow
                        H[ix][jx]+=sg*((p[i]-p[j])*m[r]+(q[i]-q[j])*m[r+1])
                    for jx,jpow,factor in price:
                        v=sg*factor*m[2+ipow+jpow]
                        H[ix][jx]-=v;H[jx][ix]-=v
            val+=(p[i]-p[j])*M[0]+(q[i]-q[j])*M[1]
            for ix,ipow,factor in price:G[ix]+=factor*M[ipow]
            if i==0:
                H[0][9]-=2*M[0];H[9][0]-=2*M[0]
        if k!=2:
            # One factor vanishes at each moving zero. Cancel before bounding.
            for x,occupation in ((occ,True),(cost,False)):
                grad=zeros(10)
                fi=logistic(s[i]+u[i]*x)
                if occupation:
                    for h,sg in ((i,1),(j,-1)):
                        for ix,power in ds[h].items():grad[ix]+=sg*x**power
                    pa=p[i]-p[j]+(q[i]-q[j])*x
                    scale=abs(pa)*fi*(1-fi)/abs(u[i]-u[j])
                else:
                    for ix,power,factor in price:grad[ix]+=factor*x**power
                    scale=abs(fi-logistic(s[j]+u[j]*x))/abs(q[i]-q[j])
                assert scale.l>0
                for i0 in range(10):
                    for j0 in range(10):H[i0][j0]+=grad[i0]*grad[j0]*scale
    for i,sg in [(10,1),(11,-1)]:
        f,d,grad=switch(Y,S0,Y[i])
        G[i]=sg*f
        H[i][i]=sg*d
        for j in range(10):H[i][j]=H[j][i]=sg*grad[j]
    return val,G,H

def transpose(M):return list(zip(*M))
def matmul(A,B):return [[sum(a*b for a,b in zip(row,col)) for col in transpose(B)] for row in A]
def matvec(A,b):return [sum(x*y for x,y in zip(row,b)) for row in A]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def norm(A):return max(sum(abs(x).h for x in row) for row in A)

def approximate_inv(H):
    n=len(H)
    A=[[q.mid() for q in row]+[Q(j) for j in e] for row,e in zip(H,eye(n))]
    for j in range(n):
        pivot=A[j][j]
        assert pivot
        A[j]=[x/pivot for x in A[j]]
        for i in range(n):
            if i!=j:
                coef=A[i][j];A[i]=[x-coef*y for x,y in zip(A[i],A[j])]
    return [[box(x) for x in row[n:]] for row in A]

def root_box(Y,rad):
    J=[y+pm(rad) for y in Y]
    val,g,h=value(Y)
    V,G,H=value(J)
    M=approximate_inv(h)
    effect=norm([[x-y for x,y in zip(row,e)] for row,e in zip(matmul(M,H),eye(12))])
    assert effect<S//100
    disp=max(abs(x).h for x in matvec(M,g))
    assert disp<box(rad).l//100
    print('Contraction norm < 0.01, displacement < 0.01 radius')
    print('Power',V,'gain percent',100*(V/P0-1))
    return J,V

def nonnegative(x):return I(max(0,x.l),max(0,x.h))

def topology(Y):
    s,u,p,q=S0=setup(Y)
    cuts=endpoints(S0)
    # The sign of active gain is sign(-(u_i-u_j)(q_i-q_j)) away from its two roots.
    signs=[]
    for i,j in pairs:
        r=-(u[i]-u[j])*(q[i]-q[j])
        assert r.h<0 or r.l>0
        signs.append(1 if r.l>0 else -1)
    assert signs==[1,1,-1,-1,-1,-1]
    # Price and occupation roots. Outside [0,23] only HB and AC can pay.
    bounds=[[('-5.13','-5.10'),('-5.24','-5.21')],
            [('-2.49','-2.45'),('-2.71','-2.68')],
            [('-1e-3','1e-3'),('22','23')],
            [('1.32','1.38'),('5.10','5.18')],
            [('.84','.88'),('7.40','7.49')],
            [('.28','.32'),('12.5','12.7')]]
    for r,bounds_i in zip(cuts,bounds):
        for x,(l,h) in zip(r,bounds_i):x.bracket(l,h)
    # HC occupation crossing is exactly zero by definition.
    def check(x,target):
        f=[logistic(c+d*x) for c,d in zip(s,u)]
        prices=[c+d*x for c,d in zip(p,q)]
        v=[nonnegative((prices[i]-prices[j])*(f[i]-f[j])) for i,j in pairs]
        S0=v[0]+v[1];D=v[2]+v[3];O=v[4]+v[5]
        if target==0:return S0.l>max(D.h,O.h)
        if target==1:return D.l>max(S0.h,O.h)
        # In both transition neighborhoods O vanishes, S,D are their smooth expressions.
        assert O.h==0 and v[3].h==0
        fd=switch(Y,setup(Y),x)[1]
        return fd.h<0 if target==2 else fd.l>0
    count=0
    def partition(l,r,target):
        nonlocal count
        x=I(l,r)
        if check(x,target):
            count+=1
            return
        assert r-l>S//10**9,(x,target)
        m=(l+r)//2
        partition(l,m,target);partition(m,r,target)
    points=[box(x).l for x in ('0','.16','.21','16.72','16.95','23')]
    for l,r,target in zip(points,points[1:],(0,2,1,3,0)):partition(l,r,target)
    print('All-energy topology verified in',count,'cells')

def adapted(Y,K,r):
    Z=[x+pm(r) for x in Y[:5]]
    Z.extend(y+sum(b*pm(r) for b in row) for y,row in zip(Y[5:10],K))
    assert Z[9].l>0
    S0=setup(Z+[box(0)]*2)
    for ratio,i,sign in [(30,10,1),(1200,11,-1)]:
        t=Y[i]
        bracket=pm(box(r)*ratio)
        l=t-box(r)*ratio
        h=t+box(r)*ratio
        Z.append(t+bracket)
        if i==10:Z[-1].bracket('.16','.21')
        else:Z[-1].bracket('16.72','16.95')
        f=sign*switch(Z[:10]+[box(0)]*2,S0,l)[0]
        g=sign*switch(Z[:10]+[box(0)]*2,S0,h)[0]
        assert f.l>0 and g.h<0,(i,f,g)
    return Z

def reduced(Z,K):
    _,_,H=value(Z)
    # Eliminate the maximizing cut variables by their negative diagonal Hessian.
    for i in (10,11):assert H[i][i].h<0
    A=[[H[i][j]-sum(H[i][r]*H[r][j]/H[r][r] for r in (10,11)) for j in range(10)] for i in range(10)]
    T=eye(5)+K
    return matmul(transpose(T),matmul(A,T))

def definite(B,target):
    # Interval Schur pivots of -B-target I, in a fixed order.
    order=(4,0,2,3,1)
    A=[[-B[i][j]-box(target)*int(i==j) for j in order] for i in order]
    lower=[]
    for k in range(5):
        assert A[k][k].l>0,(k,A[k][k])
        lower.append(A[k][k].l/S)
        for i in range(k+1,5):
            for j in range(k+1,5):A[i][j]-=A[i][k]*A[k][j]/A[k][k]
    print('Positive pivots, rounded diagnostics',lower)

def data():
    here=Path(__file__).resolve().parent
    Y=[box(x.strip()) for x in (here/'root.txt').read_text().splitlines()]
    K=[[box(t) for t in x.split()] for x in (here/'price-matrix.txt').read_text().splitlines()]
    assert len(Y)==12 and len(K)==5 and all(len(row)==5 for row in K)
    return Y,K

if __name__=='__main__':
    center,K=data()
    X,V=root_box(center,'1e-19')
    V.bracket('.37038077406152','.37038077406154')
    (100*(V/P0-1)).bracket('17.08064624957','17.08064624959')
    # The neighborhood also contains the earlier five rational nominal states.
    r='3e-6'
    nominal=['1.51406771','1.19472883','0.87075601','1.65638981','0.52779851']
    assert all(abs(x-y).h<box(r).l for x,y in zip(X,nominal))
    Z=adapted(X,K,r)
    assert all(z.l<=x.l<=x.h<=z.h for z,x in zip(Z,X))
    print('Reduced envelope')
    definite(reduced(Z,K),'.02')
    topology(Z)
