"""Diagnostics for the fifth spectrum. Real quantities are enclosed on
a rational lattice; overlap checks at analytic identities test consistency,
not a proof of the identity. No floating-point decisions. All capital letters
for lengths in the code represent their squares.
"""
from math import isqrt
from fractions import Fraction as F
from collections import Counter

# Real intervals with endpoints on the 10^-30 lattice.
S = 10**30
class I:
    def __init__(self, a, b=None):
        self.a,self.b = (a*S,a*S) if b is None else (a,b)
        assert self.a<=self.b
    def __neg__(self): return I(-self.b,-self.a)
    def __add__(self,z):
        if type(z) is int: z=I(z)
        return I(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __sub__(self,z): return self+(-z)
    def __rsub__(self,z): return -self+z
    def __mul__(self,z):
        if type(z) is int: z=I(z)
        a,b,c,d=self.a,self.b,z.a,z.b
        p=(a*c,a*d,b*c,b*d)
        return I(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(self,z):
        if type(z) is int: z=I(z)
        assert z.a>0
        return self*I(S*S//z.b,-((-S*S)//z.a))
    def root(self):
        assert self.a>0
        return I(isqrt(S*self.a),isqrt(S*self.b)+1)
    def below(self,z): return self.b<z.a
    def tie(self,z): return not (self.b<z.a or z.b<self.a)

def sq(x): return x*x
def mach(d):
    t=[F((-1)**k,(2*k+1)*d**(2*k+1)) for k in range(36)]
    return sum(t),sum(t[:-1])
u,v=mach(5)
w,z=mach(239)
pi=I((16*u-4*z)*S//1,-((-16*v+4*w)*S//1))
# Taylor intervals for x in [0,pi/7]; subsequent points by rotations.
def sh(h,odd):
    x=pi/h
    p=x if odd else I(1)
    y=I(0)
    for k in range(19):
        if k==18: return I(y.a,(y+p).b)
        y=y+(p if k%2==0 else -p)
        p=p*x*x/((2*k+odd+1)*(2*k+odd+2))
def dot(z,t):
    x,y=z;u,v=t
    return x*u-y*v,x*v+y*u
def d2(z,t):return sq(z[0]-t[0])+sq(z[1]-t[1])
def ss(a,b):return set(range(a,b+1))
stats=Counter()

def sect(lo,hi,extra):
    steps=[lo]+sorted([a for a in extra if lo.below(a) and a.below(hi)],
                      key=lambda x:x.a)+[hi]
    out=[]
    for p,q in zip(steps,steps[1:]):
        if p.tie(q):continue
        assert p.below(q)
        mid=(p+q)/2
        assert p.below(mid) and mid.below(q)
        out.extend((p,mid))
    return out

def projected(h):
    m=h//2
    c,s=sh(h,False),sh(h,True)
    x,C=2*sq(c)-1,4*c*c*c-3*c
    W=(x,2*c*s)
    A=[(I(1),I(0))]
    for _ in range(h-1): A.append(dot(A[-1],W))
    def radius(Z):return (sq(c)+Z-1).root()-c
    def T(Z):return Z-2*(Z.root()-1)*(1-x)
    def Junc(Z):return 1+sq(radius(Z))+2*C*radius(Z)
    def point(Z,Y):
        # Two neighboring outer supports at angular separation 2 alpha.
        # The contact at P is sqrt(Z); the one at Q is sqrt(Y).
        b=(Z-Y)/(4*s)
        a=c-(Z-sq(b+s)).root()
        p=dot((a,b),(c,s))
        assert d2(p,A[0]).tie(Z) and d2(p,A[1]).tie(Y)
        return p
    def far(Z,Y):return d2(point(Z,Y),A[-1])
    D,L=2+2*c,2+2*C
    r=radius(L);B=1+sq(r)+2*r*C
    M=D*sq(r);J=Junc(B)
    assert I(1).below(J) and J.below(M) and M.below(B)
    assert J.below(T(B)) and T(B).below(B)
    cuts=[T(B)]
    if h==7:
        assert M.below(T(B))
        twist=far(B,M)
        assert T(B).below(twist) and twist.below(B) and far(B,twist).tie(M)
        cuts.append(twist)
    else:assert T(B).below(M)
    data=[]
    for e in sect(M,B,cuts):
        eM=e.tie(M)
        vs=[T(B),T(e)]
        if T(B).below(e):
            V=far(B,e)
            assert J.below(V) and V.below(T(B))
            vs.append(V)
        rows=[]
        for v in sect(J if eM else M,e,vs):
            assert v.below(e)
            vM=v.tie(M)
            def U(Z):
                if v.below(T(Z)):return set()
                if v.tie(T(Z)):return {(0,2)}
                return {(0,0),(0,1)}
            # Local allowed contacts according to the table.
            G=U(B)
            if e.tie(T(B)):G.add((2,0))
            if T(B).below(e) and not v.below(V):
                G.add((1,int(v.tie(V))))
            Fset={(0,0),(0,1),(0,2),(2,0)}|{(1,b) for a,b in U(e)}
            H={(0,2*int(v.tie(J)))}
            # Cartesian reconstruction from boundary and axial intersections.
            # Ignore any site realizing an undesired label above v.
            truth={0:set(),1:set(),2:set()}
            def evaluate(p):
                top=ne=nv=0
                for outer in A:
                    d=d2(p,outer)
                    if d.tie(B):top+=1
                    elif d.tie(e):ne+=1
                    elif d.tie(v):nv+=1
                    elif not d.below(v):return
                truth[2-top].add((ne,nv))
            evaluate((I(0),I(0)))
            for Z in (B,e,v):
                evaluate((1-Z.root(),I(0)))
                evaluate((radius(Z),I(0)))
                for Y in (v,e):
                    if Y.below(Z) and Junc(Z).below(Y):
                        evaluate(point(Z,Y))
            assert truth=={0:H,1:G,2:Fset},(h,truth,(H,G,Fset))
            stats['contact tables']+=1
            if v.tie(J):stats['v=J']+=1
            if vM:stats['v=M']+=1
            if v.tie(T(e)) or v.tie(T(B)):stats['axial rows']+=1
            if T(B).below(e) and v.tie(V):stats['reflection rows']+=1
            rows.append((vM,truth))
        data.append((eM,e.tie(T(B)),e.below(T(B)),rows))
    if h>17:return
    peaks={t:0 for t in range(1,h)}
    for eM,special,low,rows in data:
        for t in range(1,h):
            n=2*h+t
            for j in range((h+t)//2+1,h+1):
                i=h+t-j
                found={w:set() for w in range(t)}
                for vM,choices in rows:
                    # Direct additive DP chooses each site's type, then
                    # accumulates (outer-contact deficit, ranks four,five).
                    P={(0,d*int(eM),d*int(vM)) for d in range(2*j-h,j+int(j==h))}
                    for _ in range(i):
                        P={(w+cost,a+na,b+nb) for w,a,b in P
                           for cost,pairs in choices.items() if w+cost<t
                           for na,nb in pairs}
                    for w,a,b in P:
                        if not a or not b:continue
                        stats['attainable tuples']+=1
                        found[w].add(a)
                        peaks[t]=max(peaks[t],b)
                for w in range(t):
                    if eM:
                        expected=ss(2*j-h,j-(j<h)+w) if h>=9 or w%2==0 else set()
                    elif special:
                        expected=set().union(*(ss(2*z,w+z) for z in range(w%2,w+1,2)))-{0}
                    else:expected=ss(1,w) if not low or w%2==0 else set()
                    assert found[w]==expected,(h,t,j,w)
                    stats['fourth projections']+=1
    for t,p in peaks.items():
        assert p==h+t-1-int(t%2==1 and (h>=9 or t==1))
    if h in (7,9):print('h',h,'peak by t',list(peaks.values()))
for h in (7,9,11,13,15,17,19,25,41,71,101):projected(h)
for k,v in sorted(stats.items()):print(k,v)
