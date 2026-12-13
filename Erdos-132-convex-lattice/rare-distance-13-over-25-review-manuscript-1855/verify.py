"""Exact guard and comparison ledger, standard Python 3.9+."""
from fractions import Fraction as F

eps=F(1,50000)
alpha=F(13,25)
sigma=F('.097')
G=F('.5222')
T=F('.35')
u0=F('.0026')
beta=F(1,250)
gamma=max(F(0),alpha+(G-1)/2)


def energy(t):
    return max(F(0),(gamma+t)/2,(2*alpha+2*gamma+t)/6,gamma-alpha+t)


def pool():
    assert F(2,5)<alpha<1 and F(1,2)<=G<1
    disp=max((alpha+2)/3,F(7,12)+19*alpha/24)
    assert disp<1-beta
    print("alpha",alpha,"displacement",disp,"margin",1-beta-disp)
    for z,lo,hi in [(F('.0905'),G,F('.57')),
                    (F('.275'),F('.57'),F('.751'))]:
        assert 0<z<min(lo,F(2,5))
        E=(alpha-z)/2
        ext=[2*alpha-z-1,alpha+E-1,hi+alpha-z-1]
        # M §7 radial charges, using eta/r and eta from M (9).
        r=1+z-alpha+E
        total=2*r+1-lo
        top=lo+E
        radial=[3*(E-1-2*r)+(2+2*total+top),
                11*(E-1-2*r)+(6+9*total+2*top)+33*eps,
                2*E-2*r+hi,E-lo]
        assert radial==[3*(alpha-z)-1-lo,33*eps+17*(alpha-z)/2-7*lo,
                        hi+2*(alpha-z)-2,(alpha-z)/2-lo]
        # Nonradial ellipse labels from the same occupancy band.
        M=1+z
        V=1+(alpha+z)/2
        total=M+1-lo
        nonradial=[(2*V+2*total+lo)/3-M-1,
                   (4*V+7*total+lo)/8+2*eps-M-1,
                   V+hi-M-1,total-M-1]
        assert nonradial==[(alpha-lo)/3,(2+2*alpha+z-6*lo)/8+2*eps,
                           hi-1+(alpha-z)/2,-lo]
        assert max(ext+radial+nonradial)<0
        print('shell',z,'maxima',max(ext),max(radial),max(nonradial))


def frames(h,k,Q):
    assert Q==energy(G)
    ordinary=[Q-F(1,3), Q-3*h/2, min(F(1),2*G)-Q-5*h/2]
    assert min(ordinary)>0
    print('gamma Q h k',gamma,Q,h,k)
    print('ordinary margins',*ordinary)
    E=h/2
    L=k-2*E
    pinned=[T-k/2,L-T,T-E,L+2*T-1,2*(k-E)-G-Q,2*L-Q]
    assert 0<k<1 and min(pinned)>0
    print('pinned E Lambda',E,L)
    print('pinned margins',*pinned)
    tau0=2*L-gamma
    assert T<tau0<G and (gamma+tau0)/2==energy(tau0)==L
    # All nonconstant branches have positive slope. 2*tau-energy(tau)
    # is increasing, so the left endpoint suffices for the guard.
    assert max((2*alpha+2*gamma+tau0)/6,gamma-alpha+tau0,0)<L
    slope_gap=2*L+2*tau0-energy(tau0)-1-2*E
    assert slope_gap>0 and slope_gap==5*L-2*gamma-1-2*E
    print('continuum tau margin',tau0,slope_gap)
    U=E/2**8
    terminal=[beta-4*U,L-4*U,T-U,L+2*T-1-6*U]
    assert min(terminal)>0
    print('eight-pin margins',*terminal)
    assert 0<sigma<F(2,5) and 2*alpha-sigma-1<0 and (alpha-sigma)/2<h
    print('linear margins',1+sigma-2*alpha,h-(alpha-sigma)/2)


def layer(h,k,Q):
    assert 0<eps<F(2,21)
    A,B=10/(2-21*eps),21/(2-21*eps)
    M=1+2*sigma
    width=(alpha+sigma)/2
    target=2*(M+1)-(1+2*width)
    assert M*2<3 and 0<width<1 and 5*width/7==h
    assert target==3+3*sigma-alpha
    rows=[]
    for rho in (F(0),Q,F(1)):
        nu=min(rho,(3*rho+2*Q)/5)
        u=u0+max(F(0),rho-Q)/12
        assert 0<u<sigma
        b=M-rho
        b0=1+4*sigma/3-rho
        H=1+2*u
        assert 0<b0<=b and H<M
        assert M+1+nu-target==2+2*sigma+nu-target==nu-k
        raw=[M+b,M+2*(1+b0)/3,(2+2*(M+b)+H)/3,
             (10+19*(M+b)+2*H)/21+3*eps,2+(A-1)*sigma+(3-B)*u]
        rows.append([r+nu-target for r in raw])
    left=[(y-x)/Q for x,y in zip(*rows[:2])]
    right=[(z-y)/(1-Q) for y,z in zip(*rows[1:])]
    assert left==[0,F(1,3),F(1,3),F(2,21),1]
    assert right==[-F(2,5),-F(1,15),-F(1,15)+F(2,36),
                   F(3,5)-F(19,21)+F(4,252),F(3,5)+(3-B)/12]
    assert max(right)<0
    maxima=[max(c) for c in zip(*rows)]
    assert maxima==rows[1]==[
        alpha+sigma-1,alpha-F(2,3)-sigma/9+Q/3,
        alpha+(2*u0-sigma-2+Q)/3,alpha+(13*sigma+4*u0-13+2*Q)/21+3*eps,
        Q-k+(A-3)*sigma+(3-B)*u0]
    assert max(maxima)<0
    print('comparison target',target,'inverse exponents',A,B)
    print('left slopes',*left)
    print('right slopes',*right)
    print('comparison maxima',*maxima)


if __name__=="__main__":
    assert __debug__
    pool()
    h=5*(alpha+sigma)/14
    k=1-alpha+sigma
    Q=energy(G)
    frames(h,k,Q)
    layer(h,k,Q)
