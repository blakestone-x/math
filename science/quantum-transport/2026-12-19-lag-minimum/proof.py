"""Standard-library ball proof of the strict local 42-pole minimum."""
from fractions import Fraction
from math import isqrt
from pathlib import Path
from decimal import Decimal, getcontext
import json

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

S=10**110


class B:
    """(x+i y)/S with Euclidean radius r/S. All three fields integers."""
    __slots__=('x','y','r')
    def __init__(self,x,y=0,r=0):
        self.x=x;self.y=y;self.r=r

    def __neg__(a):
        return B(-a.x,-a.y,a.r)

    def __add__(a,b):
        if type(b)==int:
            return B(a.x+b*S,a.y,a.r)
        return B(a.x+b.x,a.y+b.y,a.r+b.r)
    __radd__=__add__

    def __sub__(a,b):
        if type(b)==int:
            return B(a.x-b*S,a.y,a.r)
        return B(a.x-b.x,a.y-b.y,a.r+b.r)

    def __rsub__(a,b):
        return -a+b

    def __mul__(a,b):
        if type(b)==int:
            return B(a.x*b,a.y*b,a.r*abs(b))
        r=((abs(a.x)+abs(a.y))*b.r+(abs(b.x)+abs(b.y)+b.r)*a.r)//S+3
        return B((a.x*b.x-a.y*b.y)//S,(a.x*b.y+a.y*b.x)//S,r)
    __rmul__=__mul__

    def inv(a):
        h=max(abs(a.x),abs(a.y))
        assert h>a.r
        mag=a.x*a.x+a.y*a.y
        return B(S*S*a.x//mag,(-S*S*a.y)//mag,
                 S*S*a.r//(h*(h-a.r))+3)

    def __truediv__(a,b):
        if type(b)==int:
            return B(a.x//b,a.y//b,a.r//abs(b)+3)
        return a*b.inv()

    def __rtruediv__(a,b):
        return a.inv()*b

    def conj(a):
        return B(a.x,-a.y,a.r)

    def expand(a,r):
        return B(a.x,a.y,a.r+r)

    def real(a):
        return B(a.x,r=a.r)

    def imag(a):
        return B(a.y,r=a.r)

    def low(a):
        assert a.y==0
        return a.x-a.r

    def high(a):
        assert a.y==0
        return a.x+a.r

    def ub(a):
        return abs(a.x)+abs(a.y)+a.r

    def lb(a):
        return max(abs(a.x),abs(a.y))-a.r

    def sqrt(a):
        lo=isqrt(a.low()*S)
        hi=isqrt(a.high()*S)+1
        return B((lo+hi)//2,r=(hi-lo+1)//2)

    def __repr__(a):
        return '(%g,%g)+/-%g'%(a.x/S,a.y/S,a.r/S)


def dec(s):
    a=Fraction(s)*S
    assert a.denominator==1
    return B(a.numerator)


def arctan(q):
    return sum(dec(1)*((-1)**j)/((2*j+1)*q**(2*j+1))
               for j in range(100)).expand(1)


pi=16*arctan(5)-4*arctan(239)
zero=B(0)
unit=B(S)
ii=B(0,S)
target=dec('0.999999')
sign=[1]*21+[-1]*18
even=[[(j,1),(20-j,-1)] for j in range(10)]+[
    [(21+j,1),(38-j,-1)] for j in range(9)]+[[(40,1)]]
odd=[[(j,1),(20-j,1)] for j in range(10)]+[
    [(21+j,1),(38-j,1)] for j in range(9)]+[[(10,1)],[(39,1)]]


def series(z,scale,r):
    # Coefficients of the product of linear factors (z+scale*t-r_i).
    p=[unit]
    for u in r:
        p=[(z-u)*a+scale*b for a,b in zip(p+[zero],[zero]+p)]
    return p


def disks(r,c,centers,rad):
    scale=B(rad)
    poles=[]
    for j,z in enumerate(centers):
        assert z.y>rad and (z.x>rad if j<10 else z.x==0)
        assert all(abs(z.y-w.y)>2*rad for w in centers[:j])
        p=series(z,scale,r[:21])
        q=series(z,scale,r[21:])+[zero]*3
        # P is monic. Q=-c times the product of the q factors here.
        a=[t+ii*((-1)**j)*c*u for t,u in zip(p,q)]
        assert a[1].lb()>sum(v.ub() for k,v in enumerate(a) if k!=1), (j,a[0],a[1])
        poles.append((z.expand(rad),j%2))
    return poles+[(-z.conj(),j) for z,j in poles[:-1]]


def square(n):
    return [[zero]*n for _ in range(n)]


def project(v,basis):
    return [sum(v[j]*f for j,f in row) for row in basis]


def restrict(H,basis):
    return [[sum(H[i][j]*(a*b) for i,a in u for j,b in v)
             for v in basis] for u in basis]


def real_data(r,c,poles,hessian):
    n=41
    M=[zero]*4
    d=[[zero]*n for k in range(4)]
    H=[square(n) for k in range(4)]
    records=[]
    for z,parity in poles:
        t=[1/(z-u) for u in r]
        l=[-a*b for a,b in zip(t,sign)]
        a=[-w*v for w,v in zip(l,t)]
        h=[-2*w*v for w,v in zip(a,t)]
        g=-sum(l)
        gp=-sum(a)
        gpp=-sum(h)
        f=1/g
        l.extend([-z,-1/c])
        a.extend([-unit,zero])
        h.extend([zero,zero])
        ll=[-x for x in a[:39]]+[z*z,1/(c*c)]
        hdiag=[-x for x in h[:39]]+[2*z,zero]
        dz=[-x*f for x in l]
        dg=[x+y*gp for x,y in zip(a,dz)]
        F=[f,z*f,z*z*f]
        v=1/(1-z);w=1/(-1-z)
        F.append(v+w if not parity else zero)
        k1=v*v+w*w if not parity else zero
        k2=2*(v*v*v+w*w*w) if not parity else zero
        records.append((z,f,gp,t))
        for k in range(4):
            M[k]+=F[k].imag()
        grad=[]
        for i in range(n):
            line=[-F[0]*dg[i]*f,(dz[i]-F[1]*dg[i])*f,
                  (2*z*dz[i]-F[2]*dg[i])*f,k1*dz[i]]
            grad.append(line)
            for k in range(4):
                d[k][i]+=line[k].imag()
        if not hessian:
            continue
        for i in range(n):
            for j in range(i+1):
                du=dz[i]*dz[j]
                zz=-(a[i]*dz[j]+a[j]*dz[i]+gp*du+(ll[i] if i==j else zero))*f
                gg=h[i]*dz[j]+h[j]*dz[i]+gpp*du+gp*zz+(hdiag[i] if i==j else zero)
                for k,p in ((0,zero),(1,zz),(2,2*(du+z*zz))):
                    H[k][i][j]+=((p-grad[i][k]*dg[j]-grad[j][k]*dg[i]-F[k]*gg)*f).imag()
                H[3][i][j]+=(k1*zz+k2*du).imag()
    assert M[1].low()<=0<=M[1].high()
    return M,d,H,records


def derivatives(M,d,H,mu,hessian):
    m0,_,m2,G=M
    scale=(3*m2/m0).sqrt()
    R=pi*m0/(2*scale)
    cost=scale*G
    n=41
    g0=[u/m0 for u in d[0]]
    g2=[u/m2 for u in d[2]]
    a=[(y-x)/2 for x,y in zip(g0,g2)]
    l=[x-t for x,t in zip(g0,a)]
    y=[scale*(x+G*s)-mu*10**9*R*t for x,s,t in zip(d[3],a,l)]
    F=project(y,even)+[10**9*(target-R)]
    J=square(n)
    if hessian:
        for i in range(n):
            for j in range(i+1):
                l0=H[0][i][j]/m0-g0[i]*g0[j]
                l2=H[2][i][j]/m2-g2[i]*g2[j]
                hs=(l2-l0)/2-d[1][i]*d[1][j]/(m0*m2)
                ds=(H[3][i][j]+G*(hs+a[i]*a[j])+a[i]*d[3][j]+a[j]*d[3][i])*scale
                v=ds-mu*10**9*R*(l0-hs+l[i]*l[j])
                J[i][j]=J[j][i]=v
    col=project([-10**9*R*x for x in l],even)
    A=restrict(J,even)
    T=[x+[y] for x,y in zip(A,col)]+[col+[zero]]
    return F,T,A,restrict(J,odd),scale,R,cost


def inverse(H):
    n=len(H)
    getcontext().prec=75
    A=[[Decimal(x.x)/S for x in row]+[Decimal(int(i==j)) for j in range(n)]
       for i,row in enumerate(H)]
    for i in range(n):
        j=max(range(i,n),key=lambda t:abs(A[t][i]))
        A[i],A[j]=A[j],A[i]
        q=A[i][i]
        A[i]=[x/q for x in A[i]]
        for j in range(n):
            if i!=j:
                A[j]=[x-A[j][i]*y for x,y in zip(A[j],A[i])]
    return [[B(int(x*S)) for x in row[n:]] for row in A]


def contraction(J,F,rad,mu):
    M=inverse(J)
    norm=max(sum((sum(a*b for a,b in zip(row,col))-int(i==j)).ub()
                 for j,col in enumerate(zip(*J))) for i,row in enumerate(M))
    displacement=max(sum(a*b for a,b in zip(row,F)).ub() for row in M)
    print('Contraction norm %.6g, displacement %.6g'%(norm/S,displacement/S))
    assert norm<S//10
    assert displacement<rad//10
    # Enclose the final diagonal entry of J^{-1} at the stationary root.
    # If v=J^{-1}e, then v=Me+(I-MJ)v and ||v-Me|| <= rho ||Me||/(1-rho).
    delta=norm*max(row[-1].ub() for row in M)//(S-norm)+1
    slope=-1000*mu
    curvature=-10**6*M[-1][-1].expand(delta)
    assert dec('-1305.9996941480').high()<slope.low()
    assert slope.high()<dec('-1305.9996941479').low()
    assert dec('4308.23734972').high()<curvature.low()
    assert curvature.high()<dec('4308.23734973').low()
    print('Loss in ppm, slope %.10f and curvature %.8f'%(slope.x/S,curvature.x/S))


def inertia(H):
    A=[row[:] for row in H]
    n=len(H)
    pivots=[]
    for k in range(n):
        x=A[k][k]
        assert x.low()>0 or x.high()<0,(k,x)
        pivots.append(x)
        for i in range(k+1,n):
            for j in range(k+1,n):
                A[i][j]-=A[i][k]*A[k][j]/x
    print('LDL signs',''.join('+' if x.low()>0 else '-' for x in pivots))
    assert sum(x.high()<0 for x in pivots)==1


def inputs():
    data=json.loads(Path(__file__).with_name('seed.json').read_text())
    assert data['digits']==70 and len(data['state'])==21 and len(data['poles'])==11
    def conv(x):
        assert type(x)==int
        return x*10**40
    state=[B(conv(x)) for x in data['state']]
    centers=[B(conv(x),conv(y)) for x,y in data['poles']]
    return state,centers


def symmetric(w):
    r=w[:10]+[zero]+[-x for x in w[:10][::-1]]+w[10:19]+[-x for x in w[10:19][::-1]]
    assert all((x-y).lb()>0 for i,x in enumerate(r) for y in r[:i])
    assert all(x.low()>0 for x in w)
    return r,w[19],w[20]


def solve():
    seed,z=inputs()
    rad=S//10**35
    r,c,mu=symmetric(seed)
    poles=disks(r,c,z,S//10**55)
    M,d,H,_=real_data(r,c,poles,False)
    F,*_=derivatives(M,d,H,mu,False)
    print('Center residual',max(x.ub() for x in F)/S,flush=True)
    r,c,mu=symmetric([a.expand(rad) for a in seed])
    poles=disks(r,c,z,S//10**26)
    M,d,H,records=real_data(r,c,poles,True)
    _,J,A,O,scale,R,cost=derivatives(M,d,H,mu,True)
    print('Scale, R, cost',scale,R,cost)
    contraction(J,F,rad,mu)
    inertia(A)
    inertia(O)
    return r,c,mu,poles,M,scale,R,cost,records


def checks_complex(r,c,mu,M,scale,R,records):
    # First one-sided derivatives of the sharp phase lower bound and
    # two moments when a real pair is moved off the real axis.
    n=40
    g0=[zero]*n
    g2=[zero]*n
    dq=[zero]*n
    for z,f,gp,t in records:
        a=1/(1-z);b=1/(-1-z)
        for i in range(n):
            if i<39:
                L=sign[i]*t[i]*t[i]/2
                D=-2*L*t[i]
            else:
                L=-z*z/2
                D=-z
            dz=-L*f
            dg=D+dz*gp
            g0[i]+=(-f*f*dg).imag()
            g2[i]+=((2*z*dz-z*z*f*dg)*f).imag()
            dq[i]+=((a*a+b*b)*dz/2).imag()
    values=[]
    for x in (1,-1):
        y=-1/c
        g=zero
        for v,j in zip(r,sign):
            y=y*(x-v) if j>0 else y/(x-v)
            g+=j/(x-v)
        W=1/(1+y*y)
        assert W.low()>0 and W.high()<S
        assert (x*g).low()>0
        a=(W*(1-W)).sqrt()
        angle=x*g*a
        trace_half=sum((1/(x-z)).imag() for z,_,_,_ in records)
        values.append(trace_half+angle)
        for i in range(n):
            if i<39:
                t=1/(x-r[i])
                L=sign[i]*t*t/2
                D=-2*L*t
            else:
                L=-unit/2
                D=-x
            dq[i]+=x*a*(D+g*(2*W-1)*L)/2
    dsum=sum(values)/2
    assert (dsum-M[3]).lb()<=0
    slopes=[]
    for p,q,d in zip(g0,g2,dq):
        a=(q/M[2]-p/M[0])/2
        slopes.append(scale*(d+dsum*a)-mu*10**9*R*(p/M[0]-a))
    lo=min(x.low() for x in slopes)
    print('Minimum transverse derivative lower bound %.11f'%(lo/S))
    assert lo>11*S


def certify_peak(poles,scale,cost):
    width=dec('.0002')
    main=poles[0][0]
    offset=main.real()-1
    h=main.imag()
    dist=B(offset.ub())
    assert dist.high()<width.low()
    d=dist+width
    curvature=4*h*(3*d*d-h*h)/((h*h+d*d)*(h*h+d*d)*(h*h+d*d))
    assert curvature.high()<0
    outer=width-dist
    away=2*h/(h*h+outer*outer)
    opposite=zero
    for z,branch in poles[1:]:
        u=z.real()
        v=z.imag()
        assert v.low()>0
        cap=2*v/(u*u+v*v) if u.high()<0 else 2/v
        if branch==0:
            away+=cap
            curvature+=12*v/((u*u+v*v)*(u*u+v*v)) if u.high()<0 else 4/(v*v*v)
        else:
            opposite+=cap
    assert curvature.high()<0
    assert (scale*away).high()<1620*S
    assert (scale*opposite).high()<500*S
    assert dec('1630.21974336114085').high()<cost.low()
    assert cost.high()<dec('1630.21974336114087').low()
    print('Remote and other-channel ceilings %.9f %.9f'%(
        (scale*away).high()/S,(scale*opposite).high()/S))
    print('Unscaled main peak curvature upper %.6g'%(curvature.high()/S))
    print('Certified peak 1630.21974336114085 < D < 1630.21974336114087')


if __name__=='__main__':
    r,c,mu,poles,M,scale,R,cost,records=solve()
    checks_complex(r,c,mu,M,scale,R,records)
    certify_peak(poles,scale,cost)
    print('PASS strict local minimum at one part per million')
