"""Outward rational certificates for the three floating-probe branches."""
from fractions import Fraction as Q
from itertools import permutations
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Do not disable assertions")

S=10**65
class I:
    __slots__='l','h'
    def __init__(self,l=0,h=None):
        if h is None:h=l
        self.l=(Q(l)*S)//1
        self.h=-((-Q(h)*S)//1)
        assert self.l<=self.h
    @staticmethod
    def scaled(l,h):
        o=object.__new__(I)
        o.l=l;o.h=h
        return o
    def __neg__(self):return I.scaled(-self.h,-self.l)
    def __add__(self,v):
        if type(v) is int:return I.scaled(self.l+S*v,self.h+S*v)
        v=iv(v)
        return I.scaled(self.l+v.l,self.h+v.h)
    __radd__=__add__
    def __sub__(self,v):return self+(-iv(v))
    def __rsub__(self,v):return v+(-self)
    def __mul__(self,v):
        if type(v) is int:
            a,b=self.l*v,self.h*v
            return I.scaled(min(a,b),max(a,b))
        v=iv(v)
        p=(self.l*v.l,self.l*v.h,self.h*v.l,self.h*v.h)
        return I.scaled(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(self,v):
        if type(v) is int and v>0:return I.scaled(self.l//v,-((-self.h)//v))
        v=iv(v)
        assert v.l*v.h>0
        return self*I.scaled(S*S//v.h,-((-S*S)//v.l))
    def __rtruediv__(self,v):return I(v)/self
    def size(self):return Q(max(abs(self.l),abs(self.h)),S)
    def mid(self):return I.scaled((self.l+self.h)//2,(self.l+self.h)//2)
    def sign(self):return 1 if self.l>0 else -1 if self.h<0 else 0
    def bounds(self,n=8):
        def decimal(k):
            a,b=divmod(abs(k),10**n)
            return ('-' if k<0 else '')+str(a)+'.'+str(b).zfill(n)
        return '['+decimal(self.l*10**n//S)+','+decimal(-((-self.h*10**n)//S))+']'
def iv(v):return v if type(v) is I else I(v)
def noise(r):return I(-r,r)
def exp(x):
    assert x.size()<32
    t=x/32
    y=I(1)
    for j in range(55,0,-1):y=1+t*y/j
    y+=noise(Q(1,10**70)) # e/56! < 1e-70
    for _ in range(5):y=y*y
    return y

@lru_cache(None)
def moments(mid,delta,n):
    # Average over the symmetric interval of radius delta of E^r times (E-mid)^k
    power=[I(delta**j/(j+1)) if j%2==0 else I() for j in range(n+3)]
    m=I(mid)
    return [(a,m*a+b,m*m*a+m*2*b+c) for a,b,c in zip(power,power[1:],power[2:])]
def integrate(a,b,mid,delta):
    # F and F(1-F) use the logistic derivative recurrence.
    assert b.size()<=1 and delta<=Q(1,10) and abs(mid)+delta<21
    n=18 if delta<=Q(1,1000) else 47
    f=[1/(1+exp(a+b*I(mid)))]
    g=[]
    for k in range(n+1):
        g.append(f[k]-sum(f[i]*f[k-i] for i in range(k+1)))
        if k<n:f.append(-b*g[k]/(k+1))
    v=moments(mid,delta,n)
    def avg(y,r):
        return sum(t*z[r] for t,z in zip(y,v))+noise(21**r*delta**(n+1)/(1-delta))
    return [avg(f,0),avg(f,1)],[avg(g,j) for j in range(3)]

def geometry(kind):
    if kind=='mixed':
        h=Q('.04');tau=Q('1e-8');leads=[('-1.5','.5'),('-11',1)]
        sizes=[(4932,161101),(1935,172175),(211,3300),(1614,809)]
    elif kind=='thermal':
        h=Q('.001');tau=Q('1e-14');leads=[('-2.85','.5'),('-5.7',1)]
        sizes=[('2087842.19','270180655.40'),('1620229.69','270971088.41'),
               ('4392559.54','356286.03'),('4590078.14','115305.03')]
    else:
        assert kind=='bias'
        h=Q('.04');tau=Q('1e-8');leads=[(Q(2,3),Q(2,3)),(-8,Q(2,3))]
        sizes=[('1273.59','164759.24'),('452.82','173657.02'),
               ('68.32','3442.51'),('552.12','1871.78')]
    bands=[(0,1,Q(4),Q('12.243')),(0,1,Q(8),Q('1.910'))]
    for i,(p,q) in enumerate(sizes):
        x=(i//2)+(2*(i%2)-1)*h
        p,q=Q(p),Q(q)
        bands.append((i//2,2,x,p))
        for sign in [-1,1]:
            bands.append((i//2,3,x+sign*tau*(p/2+q/4),q/2))
    ranges=sorted((x-tau*w/2,x+tau*w/2) for i,j,x,w in bands)
    assert all(a<b<=c for (a,b),(c,d) in zip(ranges,ranges[1:]))
    assert all(w>0 for i,j,x,w in bands) and ranges[-1][1]<10
    assert sum(w for i,j,x,w in bands)<10**9
    return bands,tau,[(I(a),I(b)) for a,b in leads]

idx=range(4)
def balances(z,geo):
    bands,tau,leads=geo
    logits=[z[:2],z[2:]]+leads
    y=[I() for _ in range(8)]
    H=[[I() for _ in idx] for _ in idx]
    for i,j,x,w in bands:
        for h,k in [(i,j),(j,i)]:
            u,g=integrate(*logits[h],x,w*tau/2)
            for a in range(2):
                y[2*h+a]+=w*u[a]
                y[2*k+a]-=w*u[a]
                if h<2:
                    for b in range(2):
                        H[2*h+a][2*h+b]+=w*g[a+b]
                        if k<2:H[2*k+a][2*h+b]-=w*g[a+b]
    return y,H

def inverse(A):
    M=[A[i]+[I(int(i==j)) for j in idx] for i in idx]
    for i in idx:
        M[i]=[t/M[i][i] for t in M[i]]
        for j in idx:
            if j!=i:M[j]=[a-M[j][i]*b for a,b in zip(M[j],M[i])]
    return [row[4:] for row in M]
def mv(A,x):return [sum(a*b for a,b in zip(row,x)) for row in A]
def norm(v):return max(t.size() for t in v)
def matnorm(M):return max(sum(t.size() for t in row) for row in M)
def det(A):
    val=I()
    for p in permutations(idx):
        sign=(-1)**sum(p[j]>p[k] for j in idx for k in range(j+1,4))
        t=I(sign)
        for j in idx:t*=A[j][p[j]]
        val+=t
    return val

def pi_interval():
    def atan(k):
        z=sum(Q((-1)**j,(2*j+1)*k**(2*j+1)) for j in range(45))
        return I(z-Q(1,91*k**91),z)
    return 16*atan(5)-4*atan(239)
pi=pi_interval()

def spectrum(H,G,unstable):
    def s(lam):
        return det([[H[i][j]-lam*G[i][j] for j in idx] for i in idx]).sign()
    grid=[0]+[c*Q(10)**j for j in range(-4,10) for c in [1,2,5]]
    hits=[]
    if unstable:
        assert s(-100)*s(0)<0
        hits.append((-100,0))
    sign=s(0);assert sign
    prev=0
    for x in grid[1:]:
        v=s(x)
        if not v:continue
        if sign!=v:hits.append((prev,x))
        sign=v;prev=x
    assert len(hits)==4, hits
    return ' '.join('('+str(a)+','+str(b)+')' for a,b in hits)

def direct(geo,D):
    bands,tau,leads=geo
    a,b=[integrate(*l,Q(20),D*tau/2)[0] for l in leads]
    return [(u-v)*D for u,v in zip(a,b)]

def run(kind):
    geo=geometry(kind)
    rad=Q('1e-34')
    print(kind,flush=True)
    for index,start in enumerate([('-5.6','.52','-2.94','.54'),('-5.6','.70','-3.08','.68'),('-5.6','.98','-3.37','.97')]):
        z=list(map(I,start))
        for _ in range(9):
            y,A=balances(z,geo)
            inv=[[v.mid() for v in row] for row in inverse(A)]
            correction=mv(inv,y[:4])
            if norm(correction)<rad/4:break
            z=[(a+b).mid() for a,b in zip(z,correction)]
        assert norm(correction)<rad/4,correction
        H=[[t+noise(10**14*rad) for t in row] for row in A]
        defect=[[int(i==j)-sum(inv[i][k]*H[k][j] for k in idx) for j in idx] for i in idx]
        assert matnorm(defect)<Q(1,2)
        q=[t+noise(rad) for t in z]
        print(' root',' '.join(t.bounds(10) for t in q))
        G=[[I() for _ in idx] for _ in idx]
        for i in [0,2]:
            a,b=q[i:i+2]
            mu=-a/b
            assert b.l>0
            if kind!='bias':assert b.l>S//2 and b.h<S
            if kind=='mixed':assert mu.l>3*S and mu.h<11*S
            if kind=='bias':assert mu.l>-S and mu.h<12*S
            G[i][i]=1/b
            G[i+1][i]=G[i][i+1]=mu/b
            G[i+1][i+1]=(mu*mu+pi*pi/(3*b*b))/b
        eye=[[I(int(i==j)) for j in idx] for i in idx]
        print(' affine',spectrum(H,eye,index==1))
        print(' flat DOS',spectrum(H,G,index==1))
        if kind=='mixed':
            for D in [0,19523000,19540000]:
                di,dj=direct(geo,D)
                current=y[4]+di+noise(10**14*rad)
                heat=y[5]+dj-3*current+noise(10**14*rad)
                print(' D',D,'I/tau',current.bounds(6),'Q/tau',heat.bounds(6))
                assert heat.l>0
                if D==19523000:
                    if index==0:assert current.l>-S and current.h<0
                    if index==2:assert current.l>0 and current.h<S
                if D==19540000:assert current.l>0

if __name__=='__main__':
    for kind in ['mixed','thermal','bias']:run(kind)
