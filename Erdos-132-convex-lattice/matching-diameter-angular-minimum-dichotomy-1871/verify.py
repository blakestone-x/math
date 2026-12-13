"""Finite exact checks of identities and charging. Standard Python 3.9+."""
from fractions import Fraction as F
from itertools import product, combinations

def angular():
    k=0
    for i in range(1,100):
        # 2 sin(2 arctan(q)), with ell the rational cosine.
        q=F(i,800)
        m=4*q/(1+q*q)
        L=(1-q*q)/(1+q*q)
        assert 0<m<F(1,2) and L>F(2,3) and L*L+m*m/4==1
        # Pairs (x,y) represent x+y*sqrt(3).
        mul=lambda x,y:(x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
        D=L,m/2
        p0=m*m/2,m*L
        assert mul(D,D)==(1+p0[0],p0[1])
        assert mul(D,(F(0),m))==(m*m+p0[0],p0[1])
        # z at angle phi; multiply by exp(i*pi/3) in coordinates.
        assert (m/4,-L/2)==((m*m-p0[0])/(2*m),-p0[1]/(2*m))
        # Verify the ray endpoint identity over rational angles.
        for j in range(1,51):
            h=F(j,60)
            c,s=(1-h*h)/(1+h*h),2*h/(1+h*h)
            lhs=(2*c*c-m*m/2)**2+(2*s*c+m*L)**2
            assert lhs==4*(L*c+m*s/2)**2
            r=1-m+F(j,50)*m
            assert (r*r+m*m-1)-m*m*r==(r-1)*(r+1-m*m)<=0
            assert (1-m)*r*r+m*m+m/3<1
            k+=1
    print('angle and ray identities',k)

def charging():
    count=0
    for size in range(3,10):
        for has in product((0,1,2),repeat=size):
            # 0 absent, 1 unmarked, 2 critical side
            crit=has.count(2)
            if crit>has.count(0):
                assert any(x==2 and (has[i-1] or has[(i+1)%size])
                           for i,x in enumerate(has))
            count+=1
    print('marked polygon subgraphs',count)

def distances():
    # Test the conclusions in squared integer coordinates. Small square
    # lattice samples may have no matching of three diameters, so use the
    # six integer sites inscribed in a circle below and vary further sites.
    core=[(5,0),(3,4),(-3,4),(-5,0),(-3,-4),(3,-4)]
    extra=[(0,0),(1,0),(-1,0),(0,4),(0,-4),(0,3),(0,-3),(4,0),(-4,0)]
    ct=[0,0];inactive=0
    for include in product((0,1),repeat=len(extra)):
        P=core+[x for x,t in zip(extra,include) if t]
        n=len(P)
        d={(i,j):(x-u)**2+(y-v)**2 for (i,(x,y)),(j,(u,v))
           in combinations(enumerate(P),2)}
        S,T=sorted(set(d.values()))[-2:]
        m2=min(d.values())
        if 4*m2>=S:continue
        diam=[ij for ij in d if d[ij]==T]
        A={x for ij in diam for x in ij}
        assert 2*len(diam)==len(A)==6
        H={x for ij in d if d[ij]>=S for x in ij}
        deg=lambda i,L:sum(i in ij and set(ij)<=L and v==m2 for ij,v in d.items())
        e=lambda L:sum(set(ij)<=L and v==m2 for ij,v in d.items())
        I=set(range(n))-H
        inactive+=bool(I)
        f=2*(T-S)-m2;g=3*m2*(4*S-m2)
        if f<0 or f*f<g:
            ct[0]+=1
            assert all(deg(i,H)<=2 for i in H)
        elif f*f>g:
            ct[1]+=1
            assert all(deg(i,set(range(n)))<=1 for i in A)
        else:
            continue
        assert e(H)<=len(H) and e(set(range(n)))<=n+5*len(I)-e(I)
    assert all(ct) and inactive
    print('integer test sets lower/upper, containing inactive sites',*ct,inactive)

if __name__=='__main__':
    assert __debug__
    angular();charging();distances()
