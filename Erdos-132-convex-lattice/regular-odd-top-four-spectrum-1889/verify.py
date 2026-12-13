"""Exact rational margins, discrete menu and symmetry diagnostics for 1889."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def margins():
    # Rational interval endpoints used in the proof, no float conversion.
    C=F(9,10)
    U=F(59,100)
    V=F(1,4)
    E=F(451,500)
    q=lambda c:4*c**3-3*c
    P=lambda c:4*c*c-2*c-1
    Q=lambda c:1+2*q(c)
    H=lambda c,x:x*x+2*c*x-Q(c)
    B=lambda c:2*c-1
    assert q(C)==F(216,1000)
    assert H(C,U)<0 and 2*U<2*(12*C*C-3)
    assert U*U+2*q(C)*U>V*V+2*V
    assert (1-C)*(2*C*C-1)==F(62,1000)
    assert -6*C*C+4*C+1<0 and -12*C+4<0
    assert P(C)==F(44,100)
    assert 16*F(62,1000)/(B(C)*(U+2*C)+P(C))<F(1,2)
    w=F(73,100)
    assert w*w+2*w<2 and 1+w*w+w>F(9,4)
    g=lambda c:8*c**3-4*c**2-4*c+1
    assert g(C)<0<g(E) and 24*C*C-8*C-4>0 and 48*C>8
    assert q(E)<F(23,100) and P(E)<F(451,1000)
    u=F(61,100)
    assert H(E,u)>0 and 2*u<2*(12*C*C-3)
    assert 1+u*u+2*u*F(23,100)<F(13,10)**2
    assert 16*C*(1-E)*(2*C*C-1)/(B(E)*(u+2*E)+F(451,1000))>F(1,3)
    # Each identity has degree at most seven in c, and the mixed
    # comparison after substituting u^2 is affine in u.
    for c in map(F,range(9)):
        assert 64*c**7-112*c**5+56*c**3-7*c+1==(c+1)*g(c)**2
        assert B(c)**2*Q(c)-P(c)**2-2*c*B(c)*P(c)==16*c*(1-c)**2*(2*c*c-1)
        assert 2*(c-q(c))==8*c*(1-c*c)
        for t in (0,1):
            assert 1-(1+2*c)*(Q(c)-2*c*t)+2*q(c)*t==4*c*(1+c)*(B(c)*t-P(c))
    print("PASS: rational margins and polynomial identities")

def possible(k,a,b,f,e):
    # Reachable counts by elementary local actions, before forming intervals.
    # Relative fourth-height to the singleton minimum: -1, 0, +1.
    target=[(0,1),(1,1)] if k>=9 else [(0,-1),(1,-1),(1,0),(1,1)]
    out=set()
    for above,sgn in target:
        h={0 if above else e}
        for i in range(a):
            opts=[[],[2],[0,1]][1+sgn]
            h={x+u for x in h for u in opts}
        for i in range(f):
            h={x+u for x in h for u in (0,1,2)}
        out|=h-{0}
    return out

def menus():
    checked=0
    subs=0
    for k in range(7,32,2):
        best={}
        for j in range(k//2+1,k+1):
            es={k} if j==k else set(range(2*j-k,j))
            if k<=15:
                actual=set()
                for cut in combinations(range(k),j):
                    subs+=1
                    actual.add(sum((i+(k-1)//2)%k in cut for i in cut))
                assert es==actual
            for t in range(j):
                n=k+j+t
                for b in range(t+1):
                    for a in range(t-b+1):
                        f=t-a-b
                        assert ((j+b>k+f)==(2*j+2*b+a>n))
                        if j+b<=k+f:continue
                        assert 2*k<n<3*k
                        for e in es:
                            actual=possible(k,a,b,f,e)
                            claim=set(range(1,a+2*f+1))
                            if k>=9 or not a:
                                claim.update(range(e,e+a+2*f+1))
                            if k==7 and a:
                                claim.update(range(2*a,2*a+2*f+1))
                            assert claim==actual and claim
                            best[n]=max(best.get(n,0),max(actual))
                            equality=(j==k and (b-f==1 if k>=9 else not a and f==(t-1)//2))
                            assert equality==(max(actual)==n-k-1-int(k==7 and not n%2))
                            checked+=1
        assert set(best)==set(range(2*k+1,3*k))
        assert all(3*m<2*n and m==n-k-1-int(k==7 and not n%2) for n,m in best.items())
    print("PASS: longest-cycle subsets",subs,"count ledgers",checked)

def symmetries():
    # Junction index i has angle 2*pi*i/k. Each singleton (i,+/-) is
    # at a fixed nonzero offset in a symmetric pair around its support axis.
    def mask(n,k):return [sum(1<<i for i in s) for s in combinations(range(n),k)]
    def rot(x,k):return ((x<<1)&((1<<k)-1))+(x>>(k-1))
    def ref(x,k):return sum(((x>>i)&1)<<((-i)%k) for i in range(k))
    tests=choices=classes=0
    for k,hmax in [(7,6),(9,4),(11,3)]:
        for h in range(1,hmax+1):
            for f in range((h-1)//2+1):
                if k==7 and f!=(h-1)//2:continue
                b=h-f if k==7 else f+1
                a=h-f-b
                M=(1<<k)-1
                unseen=set((x,y,z&M,z>>k) for x,y,z in product(mask(k,b),mask(k,f),mask(2*k,a)))
                T=comb(k,b)*comb(k,f)*comb(2*k,a)
                J=comb(k//2,b//2)*comb(k//2,f//2)*(0 if a%2 else comb(k,a//2))
                assert len(unseen)==T
                tests+=1
                choices+=T
                orbits=0
                while unseen:
                    x,y,l,r=next(iter(unseen))
                    o=set()
                    for _ in range(k):
                        o.add((x,y,l,r))
                        o.add((ref(x,k),ref(y,k),ref(r,k),ref(l,k)))
                        x,y,l,r=(rot(i,k) for i in (x,y,l,r))
                    assert len(o) in [k,2*k] and o<=unseen
                    unseen-=o
                    orbits+=1
                assert 2*k*orbits==T+k*J
                classes+=orbits
    print("PASS: symmetry profiles",tests,"configurations",choices,"dihedral classes",classes)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    margins()
    menus()
    symmetries()
