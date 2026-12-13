"""Independent integer-interval checks for the common-pressure equality-size proof.

Coordinates use four integers over D: x0+x1*sqrt(3), y0+y1*sqrt(3).
Strict comparisons are certified by the same short rational enclosure
throughout; no threshold testing with floating point numbers.
"""
from fractions import Fraction as Q
from itertools import product
from collections import Counter

D = 9150
low, high, unit = 173205080, 173205081, 10**8
assert low*low < 3*unit*unit < high*high
stats = Counter()


def plus(p, b):
    return p[0]+b[0], p[1]+b[1], p[2]+b[2], p[3]+b[3]


def diff(p, b):
    return p[0]-b[0], p[1]-b[1], p[2]-b[2], p[3]-b[3]


def dot(a,b):
    x,r,y,s = a
    X,R,Y,S = b
    return (x*X + 3*r*R + y*Y + 3*s*S, x*R + r*X + y*S + s*Y)


def exceeds(a,b,num,den=1):
    t,u = dot(a,b)
    return (den*t-num*D*D)*unit + den*u*(low if u>=0 else high) > 0


def trig(m,X,e):
    # The base row sits at altitude e*S/2; build from horizontal row slices.
    return [(X+(2*c+r-m)*(D//2),0,e*825,e*r*(D//2))
            for r in range(m+1) for c in range(m-r+1)]


def cap(X,B,Y,E,e,f,both):
    # Path flower, P=(X+B sqrt3,Y+E sqrt3)/D.
    p=(X,B,Y,E)
    V=[(D,0,0,0), (D//2,0,0,D//2), (-D//2,0,0,D//2)]
    tip=(3*f*(D//2),0,0,-e*(D//2))
    return ([p]+[plus(p,v) for v in V]+[diff(p,v) for v in V]
            +[plus(p,tip)]+([diff(p,tip)] if both else []))


def branch(m,X,e):
    # Generate its six neighbors from vertical negative unit direction,
    # turning by +/-30, 90 degrees before the common tilt.
    F,G=24,7
    T=(X,0,e*(D+825),e*m*(D//2))
    p=plus(T,(0,G*(D//25),0,e*F*(D//25)))
    R=[]
    for a,b in [(1,-1),(-1,-1),(2,0)]:
        # rotate (a/2, e*b*sqrt3/2) by -e*phi
        v=(a*F*(D//50), b*G*(D//50), -e*a*G*(D//50), e*b*F*(D//50))
        R.extend([plus(p,v),diff(p,v)])
    return [p,T]+R


def assembly(word,extra):
    nodes=[]
    edges=set()
    def put(block,parent=None):
        i=len(nodes)
        if parent is not None: edges.add((parent,i))
        nodes.append(block)
        return i
    X=0
    prev=put(cap(X,0,825,D//2,1,1,extra>0))
    m=3
    for i,n in enumerate(word+[3],1):
        X+=(m+n)*(D//2)+9000
        m=n
        e=(-1)**i
        if i>len(word):
            put(cap(X,0,e*825,e*(D//2),e,-1,False),prev)
            break
        prev=put(trig(n,X,e),prev)
        put(branch(n,X,e),prev)
    prev=0
    for j in range(1,extra+1):
        prev=put(cap(-3*j*D,-j*(D//2),825+j*(D//2),D//2+j*D,1,1,j<extra),prev)
    assert sum(map(len,nodes))==16+9*extra+sum(8+(m+1)*(m+2)//2 for m in word)
    for j,B in enumerate(nodes):
        for i,A in enumerate(nodes[:j]):
            if (i,j) not in edges:
                for a in A:
                    for b in B:
                        v=diff(a,b)
                        assert exceeds(v,v,4)
                stats['strict cross-piece distances']+=len(A)*len(B)
                continue
            pair=[(a,b) for a in A for b in B if dot(diff(a,b),diff(a,b))==(D*D,0)]
            assert len(pair)==1
            a,b=pair[0]
            v=diff(b,a)
            assert all(exceeds(v,diff(a,p),1,2) for p in A if p!=a)
            assert all(exceeds(v,diff(q,b),1,2) for q in B if q!=b)
            # Tip-to-center vectors: mean of two unit neighbors points
            # away from tip along -sqrt(3) * radial / 2.
            for P,T,M in ((A,a,b),(B,b,a)):
                radial=[diff(T,q) for q in P if dot(diff(T,q),diff(T,q))==(D*D,0)]
                assert len(radial)==2
                assert exceeds(plus(*radial),diff(M,T),3,2)
            stats['chord joins']+=1
    stats['placements']+=1


def tri_cells(r):
    # Work on an abstract triangular lattice, reconstruct the scaled
    # Green integral on each side with independent perturbed offsets.
    sites=[(u,v) for u in range(r+1) for v in range(r+1-u)]
    def adj(p,q):
        a,b=p[0]-q[0],p[1]-q[1]
        return a*a+b*b+a*b==1
    N={p:{q for q in sites if adj(p,q)} for p in sites}
    offs={p:(Q((11*p[0]+7*p[1])%31+1,120) if len(N[p])==6 else Q(0))
          for p in sites}
    wallterms=Q(0)
    zterms=0
    for u in sites:
        degree=len(N[u])
        assert degree in (2,4,6)
        if degree==2:
            # Joining a tip increases d by one and adds a bridge
            # with scaled length 3, unit-offset neighbor.
            wallterms+=Q(3,4)
            zterms+=1
        if degree==4:
            zterms+=1
        for v in N[u]:
            thirds=N[u]&N[v]
            assert len(thirds) in (1,2)
            # Each finite corner signed height in sqrt(3) units.
            L=sum(Q(1,2)+offs[u]+offs[v]-2*offs[c] for c in thirds)
            if len(thirds)==1:
                L+=Q(3,2)
            assert L>0
            wallterms+=L*(Q(1,2)+offs[u]-offs[v])/2
    n=(r+1)*(r+2)//2
    assert zterms==3*r and wallterms==Q(3*n,2)+Q(3,4)
    stats['direct Green sums']+=1


def arithmetic():
    # Derive lower bound for size of non-tip averages at r>=4.
    for z in (Q(9,10),Q(23,25)):
        lo,hi=z/7,(2*z-Q(1,4))/7
        assert lo<Q(7,36)<hi<Q(1,4)
        for x in (lo,hi):
            mn=z+Q(3,2)-x
            mx=mn+z-Q(1,4)
            assert mn<=Q(3,2)+6*x<=mx
            assert mn<=z+Q(3,2)<z+Q(7,4)<=mx
            for y in ((z-x)/6,x):
                assert mn<=Q(3,2)+6*y<=mx and mn<=z+Q(3,2)-y<=mx
        def excess(r):
            n=(r+1)*(r+2)//2
            return (n-3)*(z+Q(3,2)-hi)+3*(z+Q(7,4))-(Q(3*n,2)+Q(3,4)+3*r*z)
        a,b,c=excess(4),excess(5),excess(6)
        assert a>0 and b-a>0 and c-2*b+a>0
    vals={16}
    # Reachability by adding one internal node with the required leaf.
    for t in range(16,600):
        if t in vals:
            vals.update([t+9,t+3+8,t+6+8,t+10+8])
    assert 51 not in vals and all(t in vals for t in range(52,61))
    print('nonstandard equality sizes through 60:',[4]+sorted(t for t in vals if t<=60))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    arithmetic()
    for r in range(1,14):
        tri_cells(r)
    for k in range(1,6):
        for word in product((1,2,3),repeat=k):
            for tail in (0,1,4):
                assembly(list(word),tail)
    for word in ([1]*21,[1,3,2]*7,[3,3,3,1,2]*5):
        assembly(word,17)
    for k in sorted(stats):
        print(k+':',stats[k])
