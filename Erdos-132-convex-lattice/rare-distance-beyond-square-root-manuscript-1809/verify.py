"""Exact power ledger and finite center-rotation checks (Python 3.9+)."""
from fractions import Fraction as F
from collections import Counter
from itertools import product

eps=F(1,50000)
G=F(257,500)
C=F(133,250)
shape=F(27,100)
sigma=F(1043,10000)
gamma=F(37,125)
q0=F(4963,10000)
loss=F(1,50000)
zcount=F(76,10000)
ztrim=F(78,10000)


def shells(a):
    for g,l,u,v in [(G,F(0),F(8,100),F(27,100)),(C,ztrim,F(109,1000),F(285,1000))]:
        for s,lo,hi in [(u,g,F(57,100)),(v,F(57,100),F(751,1000))]:
            assert 0<s<min(lo,F(2,5))
            assert a<1-l and a>=F(1,2)
            X=a+4*l
            E=(X-s)/2
            ext=[a+X-s-1,a+E-1+l,hi+X-s-1]
            # Directly substitute shell cardinality m, k circles and
            # both caps on eta into the original radial overlap count.
            m=1-l
            r=1+s-X+E
            total=2*r+m-lo
            top=lo+E
            radial=[3*(E-m-2*r)+(2*m+2*total+top),
                    11*(E-m-2*r)+(6*m+9*total+2*top)+33*eps,
                    2*E-2*r+hi,E-lo]
            assert radial==[3*(X-s)-1-l-lo,33*eps+17*(X-s)/2-4*l-7*lo,
                            hi+2*(X-s)-2,(X-s)/2-lo]
            M=m+s
            V=1+l+(a+s)/2
            total=M+m-lo
            nonradial=[(2*V+2*total+lo)/3-M-m,
                       (4*V+7*total+lo)/8+2*eps-M-m,
                       V+hi-M-m,total-M-m]
            assert nonradial==[(X-lo)/3,(2+6*l+2*a+s-6*lo)/8+2*eps,
                               hi-1+(a-s)/2+3*l,-lo]
            assert max(ext+radial+nonradial)<0
            print('shell',s,'maxima',max(ext),max(radial),max(nonradial))


def phi(t):
    return min(t-G,t/4,(t-F(4,11))/2,(6*t-2)/15)


def collisions(t,delta,M,H,k):
    target=2*(M+1)-(1+delta+t)
    assert target==3+3*t-delta
    assert M==1+2*t and 2*M<3
    assert k==1-delta+t
    assert H==1+2*shape*t
    rows=[]
    for rho in (F(0),G,F(49,50)):
        nu=min(rho,(rho+G)/2)
        b=M-rho
        b0=1+4*t/3-rho
        assert 0<b0<=b
        assert M+nu+1-target==nu-k
        raw=[M+b,M+2*(1+b0)/3,(2+2*(M+b)+H)/3,
             (10+19*(M+b)+2*H)/21+3*eps]
        rows.append([r+nu-target for r in raw])
    maxima=[max(c) for c in zip(*rows)]
    assert maxima==[delta+t-1,delta-F(2,3)-t/9+G/3,
                    delta+((2*shape-1)*t-2+G)/3,
                    delta+((13+4*shape)*t-13+2*G)/21+3*eps]
    assert max(maxima)<0
    print('collisions',t,delta,'target',target,'upper excesses',*maxima)


def powers(a):
    print("prefix exponent",a)
    assert a<F(10,19) and a<1
    displacement=max((a+2)/3,F(7,12)+19*a/24)
    assert displacement<1-F(1,100)
    print('displacement',displacement)
    shells(a)
    h=5*(a+sigma)/14
    k=1-a+sigma
    T=F(49,50)
    assert phi(T)>h
    for t in (G,T):
        assert phi(t)>=(t-G)/2
    aux=2*(a-gamma)
    haux=5*aux/14
    kaux=1-aux
    assert 0<haux<h
    assert phi(kaux)>haux/2
    print("auxiliary",kaux,haux,'pin margin',phi(kaux)-haux/2)
    collisions(F(0),aux,F(1),F(1),kaux)
    # Frequency of dangerous centers and trimming all exceptional anchors.
    ncircles=zcount+1-q0
    target=zcount+1-loss
    centers=[2+2*ncircles-3*target,6+9*ncircles+22*eps-11*target,
             1-target,ncircles-target]
    assert 0<zcount<ztrim and 0<ncircles<2
    assert max(centers)<0
    print('center excesses',*centers,'trim margin',ztrim-zcount)
    Frot=max(0,(gamma+3*G)/4,(2*a+2*gamma+7*G)/12,(gamma-a+2*G)/2)
    assert Frot==F(919,2000)
    E=h/2
    L=k-2*E
    q=k-E
    threshold=F(38,100)
    assert k/2<threshold<L and E<threshold<G and L>0
    assert L+2*threshold>1 and 2*L+9*threshold>4 and 3*L>1+3*E/2
    assert q0<q<G and 2*q>C+Frot
    print('pin k h q',k,h,q,'q margin',q-q0)
    print('radial margins',L+2*threshold-1,2*L+9*threshold-4,
          3*L-1-3*E/2,2*q-C-Frot)
    assert 2*a-sigma-1<0 and (a-sigma)/2<h and 0<sigma<F(2,5)
    assert F(4,15)<shape<F(1,2)
    collisions(F(0),a-sigma,F(1),F(1),k)
    collisions(sigma,a,1+2*sigma,1+2*shape*sigma,k)


def sub(x,y):
    return x[0]-y[0],x[1]-y[1]


def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def sq(v):
    return v[0]*v[0]+v[1]*v[1]


def rot(v,t):
    x,y=v
    return ((x,y),(-y,x),(-x,-y),(y,-x))[t%4]


def overlap_checks():
    # Integer rotations about varying input centers; preimages of the
    # two anchors need not be among the retained radial tests.
    counts=Counter()
    anchors=((0,0),(1,0))
    for u in ((0,0),(1,-1),(-2,1)):
        for cap in (4,6,8):
            P=set(product(range(-5,6),repeat=2))
            occ=Counter(sq(sub(p,u)) for p in P if p!=u)
            clean={p for p in P if p==u or occ[sq(sub(p,u))]<=cap}
            counts["deleted anchor sites"]+=len(P)-len(clean)
            S={p for p in P if p!=u and 3<=occ[sq(sub(p,u))]<=8}
            assert S and u not in S
            # h_i(p) = z + R_t(p-u).
            images={}
            inverse={}
            for z,t in product(product(range(-3,4),repeat=2),range(4)):
                pre={y:add(u,rot(sub(y,z),-t)) for y in anchors}
                if not set(pre.values())<=clean:
                    continue
                inverse[z,t]=pre
                D={add(z,rot(sub(p,u),t)) for p in S if
                   (2*p[0]+p[1]+z[1]+t)%5}
                assert D and z not in D
                images[z,t]=D
                counts["absent normalized anchors"]+=sum(y not in D for y in anchors)
            for depth in (0,1):
                frames=dict(images)
                if depth:
                    x=Counter(p for D in frames.values() for p in D).most_common(1)[0][0]
                    frames={i:D for i,D in frames.items() if x in D}
                f=len(frames)
                Z=Counter(z for z,t in frames)
                assert max(Z.values())<=cap
                for z in Z:
                    chosen=anchors[1] if z==anchors[0] else anchors[0]
                    inv={inverse[i][chosen] for i in frames if i[0]==z}
                    assert len(inv)==Z[z] and inv<=clean
                    assert all(sq(sub(p,u))==sq(sub(chosen,z))>0 for p in inv)
                    counts["normalized center hitting an anchor"]+=int(z in anchors)
                rs=Counter({t:sum(add(u,rot(sub(p,u),t)) in S for p in S)
                            for t in range(4)})
                freq=Counter()
                total=0
                for i,j in product(frames,repeat=2):
                    if i[0]!=j[0]:
                        continue
                    t=(i[1]-j[1])%4
                    freq[t]+=1
                    Y=frames[i]&frames[j]
                    total+=len(Y)
                    for y in Y:
                        p=add(u,rot(sub(y,i[0]),-i[1]))
                        q=add(u,rot(sub(y,j[0]),-j[1]))
                        assert p in S and q in S and q==add(u,rot(sub(p,u),t))
                    assert len(Y)<=rs[t]
                    counts["same-center pairs"]+=1
                    counts["same-center overlaps"]+=len(Y)
                assert max(freq.values())<=f and sum(freq.values())<=f*cap
                assert freq[0]==f
                assert total**2<=f*f*cap*sum(t*t for t in rs.values())
                counts["families"]+=1
    assert min(counts.values())>0
    for key in sorted(counts):
        print(key,counts[key])


if __name__=="__main__":
    assert __debug__
    powers(F(1,2))
    powers(F(10001,20000))
    overlap_checks()
