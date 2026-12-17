#!/usr/bin/env python3
"""Exact fixed-point certificates for the rectangular capillary profile.
Python >=3.10 with NumPy. No input files, external data or random choices.
All decisions and lower bounds use integer arithmetic. See the manuscript.
"""
import math
import numpy as np
if not __debug__:
    raise RuntimeError('Enable Python assertions')
I = np.int64
Q = 10**8
pi_lo = 314159265
a_lo = 20352179

def up(n,d):
    return -((-n)//d)

def root(n):
    # Integer square root. Floating evaluation only suggests a witness.
    assert np.min(n)>=0 and np.max(n)<=40*Q*Q
    x = np.sqrt(n).astype(I)
    assert np.all((0<=x)&(x<=7*Q))
    x = x - (x*x>n)
    x = x + ((x+1)*(x+1)<=n)
    assert np.all(x*x<=n) and np.all((x+1)*(x+1)>n)
    return x

def dual_table():
    # t=i/1000. Lower bound K(t)=integral_0^1 sqrt(1-t^2 x^2) dx - t/2.
    # Trapezoid of a concave integrand; each sampled root rounded down.
    L=4000
    x=np.arange(L+1,dtype=I)
    ans=[]
    for i in range(1001):
        u=(Q//(L*1000)*i)*x
        f=root(Q*Q-u*u)
        ans.append(int((2*f.sum()-f[0]-f[-1])//(2*L))-i*(Q//2000))
    return np.array(ans,dtype=I)
# Strict rational constant guards: alternating-series brackets for Machin.
from fractions import Fraction as F
def atan_range(n):
    s=sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(16))
    return s,s+F(1,33*n**33)
al,ah=atan_range(5)
bl,bh=atan_range(239)
assert F(pi_lo,Q)<16*al-4*bh
assert 16*ah-4*bl<F(31415926536,10**10)
assert 17320508075**2<3*10**20 and 346410162**2>12*Q**2
assert 4*F(a_lo,Q)*(F(2*31415926536,3*10**10)-F(17320508075,2*10**10))<1

K=dual_table()
assert K.min()>0 and K.max()<=Q

# Each row: left and right mass, cap on both diagonal areas, and c,
# in thousandths. The last column selects the angular potential.
rows=[
 (620,680,784,2910,0), (680,700,807,2600,0),
 (700,720,825,2430,0), (720,730,832,2320,0),
 (730,740,838,2240,0), (740,750,843,2170,0),
 (750,760,847,2090,2), (760,770,850,2020,2),
 (770,780,852,1950,1), (780,790,854,1880,1),
 (790,800,854,1790,1), (800,815,854,1680,1),
 (815,830,854,1570,1)]
def pressure(cap):
    assert cap in [945,1000]
    # Physical mean curvature h in [.8,8], lower endpoints i/2000.
    # Right Riemann sum for each m=j/5000, stopping at m=.91.
    n=5000
    m=np.arange(1,4551,dtype=I)*(Q//n)
    t=np.maximum.reduce([up(m*Q,pi_lo),up(m*m,Q),
                         up(m*m,pi_lo*(Q-m)//Q)])
    assert np.max(t)<3*Q
    i=np.arange(1600,16000,dtype=I)
    bounds=[]
    for group in np.array_split(i,120):
        h=group[:,None]
        z=up((h+1)**2*t,4*2000**2)
        v=root(np.maximum(0,Q-z)*Q)
        tests=[]
        for l in [800,765,729,700]:
            # g(v) = 2*l*v+2*(1-l)/v-1 with l denoting l/1000.
            # The threshold for v is sqrt((1-l)/l).
            b=math.isqrt((1000-l)*Q*Q//l)+1
            q=np.maximum(v,b)
            g=2*l*q//1000+((2*(1000-l)*Q*Q)//(1000*q))-Q
            g=np.where(v>=b,g,math.isqrt(16*l*(1000-l)*Q*Q//1000**2)-Q)
            assert np.min(g)>0
            # Minimize 1-q+d*q^2 over q in [0,cap/1000], d rounded down.
            d=l*h*a_lo//(1000*2000)
            base=np.where(2*d*cap<=1000*Q, Q-Q*cap//1000+d*cap**2//10**6, Q-up(Q*Q,4*d))
            tests.append(base+np.cumsum(g,axis=1)//n)
        test=np.maximum.reduce(tests)
        bounds.append((1+(test<Q).sum(axis=1))*(Q//n))
    lim=np.concatenate(bounds)
    def radial(M):
        R=up((i+1)*M,2000)
        return up(R*R,3*Q)
    if cap==945:
        gap=pi_lo*(Q-lim)//Q-radial(lim)
        assert gap.min()>0
        print("small-volume exclusion",int(gap.min()),flush=True)
        return
    small=np.minimum(lim,620*(Q//1000))
    assert np.all(radial(small)<pi_lo*(Q-small)//Q)
    assert np.all((lim<830*(Q//1000))|(radial(lim)<pi_lo*(Q-lim)//Q))
    assert rows[0][0]==620 and rows[-1][1]==830
    assert all(r[1]==u[0] for r,u in zip(rows,rows[1:]))
    for lo,hi,A,_,_ in rows:
        M=np.minimum(lim,hi*(Q//1000))
        R=radial(M)
        gap=pi_lo*(Q-M)//Q-R
        # Fixed cosine-slope witnesses for the two pieces of the bottom hole.
        for p,q in [(768,640),(823,567),(872,489),(912,409),(945,327),
                    (958,284),(970,242),(980,198),(988,155),(994,111),
                    (998,69),(1000,25),(1000,0)]:
            d=((p+q)*(Q-M)+(p-q)*(A*(Q//1000)-M))//1000
            gap=np.maximum(gap,2*(K[p]+K[q])*d//Q-R)
        assert np.all((M<lo*(Q//1000))|(gap>0)),(lo,hi,A,int(gap[M>=lo*(Q//1000)].min()))
        print("pressure",lo,hi,A,int(gap[M>=lo*(Q//1000)].min()),flush=True)
s4=[(360,40),(410,140),(470,250),(530,350),(590,450),(640,550),(660,400),(680,0),(700,-600),(720,-1200),(740,-2000),(760,-1555),(860,0)]
s3=[(360,40),(410,160),(470,250),(530,350),(590,450),(650,550),(680,650),(710,500),(730,-200),(750,-900),(770,-1600),(790,-2500),(810,-1405),(860,0)]
def jets(row):
    # m integer thousandths. k(320)=0. j fixed on each .001 segment.
    lo,hi,A,c,b=row
    grad=[]
    den=200*1940**2*1000
    for i in range(320,hi):
        a4=next(g for t,g in s4 if t>i)
        a3=next(g for t,g in s3 if t>i)
        a=(2*a4,2*a3,a3+a4)[b]
        grad.append(((a*Q*c**2+den//2)//den)*1000)
    j=np.array(grad,dtype=I)
    k=np.r_[0,np.cumsum(j//1000)]
    assert k.min()>=0
    return k,j

# Floating proposals only, never used as a lower bound. K is the rigorously
# rounded table. For each (area,radius) choose a trial tabulated support
# by its approximate envelope; bisect the radius to balance derivatives.
# est suggests B for each endpoint by sampling imbalance and bisecting B.
TK=np.arange(1001,dtype=float)/1000
KO=K/Q
brk=(KO[:-1]-KO[1:])*2000
def finv(g):
    return np.sqrt(np.clip(1-.25*np.maximum(1,g)**2,0,1))+np.maximum(0,1-g)/(2*3**.5)
def Froot(u,r):
    a=.5*u/r**2
    i=np.searchsorted(brk,2*a)
    p=TK[i]
    return i, KO[i]-a*p, r*(KO[i]+a*p)
def propose_wit(u,v,al,be,mixed,n=14):
    # both same in terms of r,r or both mixed r,1-r
    l=np.zeros_like(u); h=l+1
    for _ in range(n):
        r=.5*(l+h)
        s=np.where(mixed,1-r,r)
        _,d,_=Froot(u,r)
        _,e,_=Froot(v,s)
        der=al*d+np.where(mixed,-be,be)*e
        l=np.where(der<0,r,l);h=np.where(der>=0,r,h)
    r=.5*(l+h)
    s=np.where(mixed,1-r,r)
    p,dp,L=Froot(u,r)
    q,dq,H=Froot(v,s)
    return al*L+be*H,p,q,al*dp,be*dq,r
def fmasses(m,z):
    n=m+z;l=m-z
    return np.array([n,1-n,1-n,n]),np.array([l,1-l,l,1-l]),np.array([False,False,True,True])[:,None]
def est(m,k,j,A,c,nz=60,n=16):
    z=np.linspace(0,1,nz+1)[None,:]*np.minimum(m*(1-m),A-m)
    u,v,mixed=fmasses(m.ravel()[:,None],z)
    u=u.reshape(4,-1);v=v.reshape(4,-1)
    kz=(k*z).ravel()
    mz=np.broadcast_to(m,z.shape).ravel()
    l=np.full_like(mz,-3); h=2-kz
    for _ in range(n):
        y=.5*(l+h)
        al=finv(y-kz);be=finv(y+kz)
        b=propose_wit(u,v,al,be,mixed,n=10)[0].min(axis=0)>=c*mz/2
        l=np.where(b,y,l);h=np.where(b,h,y)
    val=l.reshape(z.shape)+.5*j*z**2
    return val.min(axis=1)
def lower_a(g):
    # Floor lower bound for G^{-1}(g); cells with g>2 are rejected.
    assert g.min()>-Q and g.max()<3*Q
    y=np.clip(g,Q,2*Q)
    return np.where(g<=Q,(4*Q-g)*Q//346410162,root(Q*Q-up(y*y,4)))

def cells(row,k,j,bl,br,ii,z0,z1):
    lo,hi,A,c,b=row
    # Each row is a mass-imbalance rectangle; columns are its four corners.
    x=ii
    l=(x+320)*(Q//1000); r=l+Q//1000
    m=np.stack((l,l,r,r),axis=1)
    z=np.stack((z0,z1,z0,z1),axis=1)
    B=np.stack((bl[x],bl[x],br[x],br[x]),axis=1)
    kv=np.stack((k[x],k[x],k[x+1],k[x+1]),axis=1)
    jv=j[x,None]
    dz=(z1-z0)[:,None]
    # Inflate for the quadratic interpolation error, rounding both g upward.
    h=B-((jv*z//Q)*z//(2*Q))+up(up(np.maximum(0,jv)*dz,Q)*dz,8*Q)
    G=h-kv*z//Q; H=h+up(kv*z,Q)
    yes=np.all((G<=2*Q)&(H<=2*Q),axis=1)
    a=lower_a(G); b=lower_a(H)
    def prod(a,u):
        # Lower corner products corrected by the covariance bound.
        err=up((a.max(axis=1,keepdims=True)-a.min(axis=1,keepdims=True))*(Q//1000+dz),4*Q)
        return a*u//Q-err
    Z=up(c*m,2000)
    for i in range(4):
        u=m+z if i in [0,3] else Q-m-z
        v=m-z if i in [0,2] else Q-m+z
        assert min(u.min(),v.min())>Q//12 and max(u.max(),v.max())<Q
        U=prod(a,u); V=prod(b,v)
        # Propose dual witnesses; all four corners use the same p,q.
        mixed=i>=2
        means=[t.mean(axis=1)/Q for t in (u,v,a,b)]
        _,p,q,da,db,_=propose_wit(*means,mixed,n=12)
        p=p[:,None];q=q[:,None]
        assert min(p.min(),q.min())>=0 and max(p.max(),q.max())<=1000
        C=a*K[p]//Q;D=b*K[q]//Q
        yes&=np.all((U>=0)&(V>=0),axis=1)
        U=np.maximum(0,U)*p//1000; V=np.maximum(0,V)*q//1000
        if not mixed:
            val=root(2*(C+D)*(U+V))
        else:
            eta=np.round(np.clip((da+db)/2,-2.,2.)*Q).astype(I)[:,None]
            eta=np.minimum(eta,np.minimum(C,D))
            assert eta.min()>=-2*Q and eta.max()<=2*Q
            val=eta+root(2*(C-eta)*U)+root(2*(D-eta)*V)
        yes&=np.all(val>=Z,axis=1)
    return yes

def initial(c):
    # m<=.32. k=j=0. Right Riemann sum.
    n=10000
    m=np.arange(1,3201,dtype=I)*(Q//n)
    t=up(c*c*np.maximum(up(m*Q,pi_lo),up(m*m,Q)),4000000)
    assert t.max()<3*Q//4
    B=2*root(Q*(Q-t))
    # Minimize 1-q+d*q^2 over q in [.945,1], d rounded down.
    d=c*a_lo//1000
    if 2*d<Q:
        base=d
    elif 2*d*945>=1000*Q:
        base=Q-Q*945//1000+d*945**2//10**6
    else:
        base=Q-up(Q*Q,4*d)
    return base+(B-Q).sum()//n

def checkrow(row,nz=50,eps=25000,fix=100000):
    lo,hi,A,c,_=row
    k,j=jets(row)
    assert k.max()<5*Q and np.max(np.abs(j))<40*Q
    l=(320+np.arange(hi-320,dtype=I))*(Q//1000)
    r=l+Q//1000
    k2=np.concatenate([k[:-1],k[1:]])
    mm=np.concatenate([l,r])
    JJ=np.concatenate([j,j])
    # Initial potential values; lowered at every failed interval below.
    g=est(mm[:,None]/Q,k2[:,None]/Q,JJ[:,None]/Q,A/1000,c/1000,20,n=16)
    bl,br=np.split(np.floor(g*Q).astype(I)-eps,2)
    assert bl.min()>0 and br.min()>0 and max(bl.max(),br.max())<2*Q
    # projection onto nonnegative z:
    t=np.clip(Q//2,l,r)
    top=np.minimum(up(t*(Q-t),Q),A*(Q//1000)-l)
    assert np.min(top)>0 and np.max(top)<=Q//4
    iz=np.arange(len(l),dtype=I)
    bounds=top[:,None]*np.arange(nz+1,dtype=I)[None,:]//nz
    ix=np.repeat(iz,nz)
    z0=bounds[:,:-1].ravel();z1=bounds[:,1:].ravel()
    # Earlier passing rectangles stay valid as B decreases and k stays fixed.
    for it in range(80):
        ok=cells(row,k,j,bl,br,ix,z0,z1)
        ix,z0,z1=ix[~ok],z0[~ok],z1[~ok]
        if not len(ix):break
        changed=np.unique(ix)
        bl[changed]-=fix; br[changed]-=fix
    assert not len(ix) and bl.min()>0 and br.min()>0
    val=initial(c)+np.r_[0,np.cumsum(bl+br-2*Q)//2000]
    # lower bound inside terminal intervals
    zl=A*(Q//1000)-l
    err=up(up(np.maximum(k[:-1],k[1:])*zl,Q)*zl,2*Q)
    low=val[:-1]+np.minimum(0,np.minimum(bl,br)-Q)//1000-err
    assert low[lo-320:].min()>Q
    print('potential',lo,hi,nz*len(l),int(low[lo-320:].min())-Q,flush=True)

if __name__=='__main__':
    pressure(945)
    pressure(1000)
    for row in rows:
        checkrow(row)
    print('PASS: all bottom and potential exclusions')
