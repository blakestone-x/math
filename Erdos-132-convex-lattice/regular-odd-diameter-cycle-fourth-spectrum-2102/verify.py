"""Reproduce selected strict comparisons and interval contacts; Python 3.10+.
Declared exact ties come from the formulas in the proof, not overlap tests.
All non-ties relevant to the four-rank claims below have strict enclosures.
Each palette is checked simultaneously, not point-by-point in isolation.
"""
from math import isqrt
from fractions import Fraction as F
from itertools import product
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
def geometry(h):
    m=h//2
    c,s=sh(h,False),sh(h,True)
    x,C=2*sq(c)-1,4*c*c*c-3*c
    W=(x,2*c*s)
    A=[(I(1),I(0))]
    for _ in range(h-1):A.append(dot(A[-1],W))
    D,L=2+2*c,2+2*C
    def radius(Z):return (sq(c)+Z-1).root()-c
    r=radius(L)
    B=1+sq(r)+2*r*C
    q=radius(B)
    M=D*sq(r)
    J=1+sq(q)+2*q*C
    T=B-2*(B.root()-1)*(1-x)
    assert all(a.below(b) for a,b in zip([I(1),J,M,B,L],[J,M,B,L,D]))
    if h==7: assert M.below(T) and T.below(B)
    else:
        assert T.below(M) and (1+sq(q)+2*q*x).below(M)
    for k in range(1,h):
        l=min(k,h-k)
        for rad,labels in [(I(1),[D,L]),(r,[L,B]),(q,[B,J])]:
            val=d2((rad,I(0)),A[k])
            if l>=m-1:assert val.tie(labels[m-l])
            else:assert val.below(M)
    facts={}
    cases={'M':M,'upper':(B+(T if h==7 else M))/2}
    if h==7:cases.update({'lower':(T+M)/2,'axis':T})
    for kind,Y in cases.items():
        P={'middle':(r,I(0)),'BB':(q,I(0)),'ee':(radius(Y),I(0)),
           'free1':(1-Y.root(),I(0)),'free0':((1-Y.root())/2,I(0))}
        expected={'BB':(2,0),'ee':(0,2),'free1':(0,1),'free0':(0,0)}
        if not Y.below(T):
            P['axis']=(1-B.root(),I(0))
            expected['axis']=(1,2 if kind=='axis' else 0)
        if T.below(Y):
            # P=(1,0), Q next outer site. In the orthonormal frame
            # of their angular bisector, the two contacts fix y0,y1.
            y1=(B-Y)/(4*s)
            y0=c-(B-sq(y1+s)).root()
            a,b=dot((y0,y1),(c,s))
            for side in (1,-1):
                k='mixed'+str(side)
                P[k]=(a,b*side)
                expected[k]=(1,1)
        for name,(b,e) in expected.items():
            classes=[d2(P[name],z) for z in A]
            cntB=sum(v.tie(B) for v in classes)
            cntY=sum(v.tie(Y) for v in classes)
            assert (cntB,cntY)==(b,e)
            assert all(v.tie(B) or v.tie(Y) or v.below(Y) for v in classes)
            stats['support tests']+=h
        # Simultaneous arbitrary rotations of all positions, including
        # both reflected mixed orbits and all aligned layers together.
        for left,right in product(P,repeat=2):
            for k in range(h):
                if left==right and k==0:continue
                v=d2(P[left],dot(P[right],A[k]))
                assert I(0).below(v)
                if left==right=='middle' and min(k,h-k)==m: assert v.tie(M)
                else:assert v.below(M)
                stats['rotation tests']+=1
        facts[kind]=set(expected.values())
    return facts

def combinations(h):
    facts=geometry(h)
    # Recover all cycle counts by the actual diameter offset on indices.
    # For larger sample orders use the analytic run formula instead.
    cyc={j:ss(2*j-h,j-(j<h)) for j in range(h//2+1,h+1)}
    if h<=17:
        seen={j:set() for j in cyc}
        for p in range(1<<h):
            j=p.bit_count()
            if j not in seen: continue
            u=(p<<(h//2))| (p>>(h-h//2))
            seen[j].add((p&u).bit_count())
            stats['middle subsets']+=1
        assert seen==cyc
    # Minkowski sums over independent position types. Every type offers
    # h or more positions and i<h, so reuse of a type is valid.
    reach={}
    for kind,types in facts.items():
        z={(0,0)}
        for i in range(1,h):
            z={(a+2-b,r+s) for a,r in z for b,s in types if a+2-b<i}
            # States with w>=i at an intermediate step can recover: any
            # rich final combination can order its doubles first, followed
            # by singles then free sites; all prefixes then have w<i.
            reach[kind,i]={w:{r for v,r in z if v==w} for w in range(i)}
    for t in range(1,h):
        n=2*h+t
        peak=0
        for j in range((h+t)//2+1,h+1):
            i=h+t-j
            for w in range(t):
                assert n<h+2*j and n<2*(h+t)-w and i<j<=h
                for kind in facts:
                    values=reach[kind,i][w]
                    if kind=='M':
                        values={a+b for a in values for b in cyc[j]}
                        aim=ss(2*j-h,j-(j<h)+w) if h>=9 or w%2==0 else set()
                    elif kind=='axis':
                        aim=set().union(*(ss(2*z,w+z) for z in range(w%2,w+1,2)))
                    else: aim=ss(1,w) if kind!='lower' or w%2==0 else set()
                    assert values-{0}==aim-{0}
                    peak=max(peak,max(values,default=0))
                    stats['joint rows']+=1
        assert peak==n-h-1-(h==7 and n%2==0)
        assert 3*peak<=2*n-4 and (3*peak==2*n-4)==(t==h-1 and h>=9)
        stats['orders']+=1
        if h in (7,9) and t in (1,h-1):
            print('h n peak',h,n,peak)
for h in range(7,40,2): combinations(h)
for h in (61,89,121): geometry(h)
for k,v in sorted(stats.items()):print(k,v)
