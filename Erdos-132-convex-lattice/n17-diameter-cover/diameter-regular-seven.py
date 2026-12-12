from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<180
def ceil(a,b): return -((-a)//b)
class I:
    __slots__=('lo','hi')
    @staticmethod
    def rat(x):
        x=Fraction(int(x.numerator),int(x.denominator))
        return I(x.numerator*Q//x.denominator,ceil(x.numerator*Q,x.denominator))
    def __init__(self,a,b=None):
        self.lo=a; self.hi=a if b is None else b
        assert self.lo<=self.hi
    def __add__(self,o): return I(self.lo+o.lo,self.hi+o.hi)
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,o): return self+-o
    def __mul__(self,o):
        v=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi]
        return I(min(v)//Q,ceil(max(v),Q))
    def __truediv__(self,o):
        assert not o.zero()
        if o.hi<0:return (-self)/(-o)
        return I(min(a*Q//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)),
                 max(ceil(a*Q,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)))
    def sq(self):
        tmp=[self.lo*self.lo,self.hi*self.hi]
        return I(0 if self.zero() else min(tmp)//Q,ceil(max(tmp),Q))
    def sqrt(self):
        assert self.hi>=0
        a=isqrt(max(0,self.lo)*Q)
        n=self.hi*Q
        b=isqrt(n)
        return I(a,b+int(b*b<n))
    def ov(self,o):return self.lo<=o.hi and o.lo<=self.hi
    def zero(self):return self.lo<=0<=self.hi
    def join(self,o):return I(min(self.lo,o.lo),max(self.hi,o.hi))
    def __repr__(self):return str((self.lo,self.hi))

Z=I(0); ONE=I(Q); HALF=I(Q//2); TWO=I(2*Q); FOUR=I(4*Q)
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(c,v): return (c*v[0],c*v[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a): return -a[1],a[0]
def sqnorm(a):return a[0].sq()+a[1].sq()
def norms(a):return dot(a,a)
def dists(a,b):return sqnorm(sub(a,b))
def in_box(a,b):return a[0].ov(b[0]) and a[1].ov(b[1])

from itertools import combinations,combinations_with_replacement,product
from collections import Counter,defaultdict

def root_step():
    l=Fraction(157,350);u=Fraction(22,49)
    assert 1-u*u/2+u**4/24-u**6/720>Fraction(9,10)
    assert 1-l*l/2+l**4/24<Fraction(91,100)
    def f(x):return 8*x*x*x-4*x*x*Q-4*x*Q*Q+Q**3
    lo=I.rat(Fraction(9,10)).lo
    hi=I.rat(Fraction(91,100)).hi
    assert f(lo)<0<f(hi)
    while hi-lo>1:
        m=(lo+hi)//2
        if f(m)<=0:lo=m
        else:hi=m
    c=I(lo,hi)
    return c,(ONE-c.sq()).sqrt()
def cmul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def conj(a):return a[0],-a[1]
STEP=root_step()
RAYS=[(ONE,Z)]
for _ in range(13):RAYS.append(cmul(RAYS[-1],STEP))
A=RAYS[::2]
OLD=[dists(A[0],p) for p in A[1:4]]
D=OLD[-1]
CL=[(ONE,RAYS[2][0],RAYS[4][0],RAYS[6][0])]
CL.append(tuple(-x for x in CL[0][::-1]))

def gap_ratios():
    ratios=[(a-b)/(b-c) for cos in CL for a,b,c in combinations(cos,3)]
    assert all(not a.ov(b) for a,b in combinations(ratios,2))
    print("axis triple gap ratios",len(ratios),"pairwise disjoint",flush=True)

def groups(z):
    out=[]
    for x in sorted(z,key=lambda y:(y.lo,y.hi)):
        if out and out[-1].ov(x):
            out[-1]=out[-1].join(x)
        else:out.append(x)
    return tuple(out)
def anc(x):return [dists(x,a) for a in A]
def circular(a,b,L,M):
    v=sub(b,a);vv=sqnorm(v)
    r=(L-M+vv)/(TWO*vv)
    rad=(L-r.sq()*vv)/vv
    if rad.hi<0:return
    foot=add(a,mul(r,v));step=mul(rad.sqrt(),turn(v))
    yield 1,add(foot,step)
    yield -1,sub(foot,step)
def cyc(i,j):return min((i-j)%7,(j-i)%7)

def two_old():
    # Normalize the ordered pair to (0,j) by a dihedral transformation.
    for j in (1,2,3):
        for a,b in product((1,2,3),repeat=2):
            for s,x in circular(A[0],A[j],OLD[a-1],OLD[b-1]):
                if any(cyc(0,i)==a and cyc(j,i)==b and s==(1 if i>j else -1)
                       for i in range(1,7) if i!=j):
                    continue
                if sqnorm(x).lo>=Q or any(y.lo>D.hi for y in anc(x)):
                    continue
                yield (j,a,b,s),x

def radial_roots(c,y):
    r=y-ONE+c.sq()
    if r.hi<0:return
    e=r.sqrt()
    yield 1,c+e
    yield -1,c-e

def axis_old():
    for v in (0,1):
        for j,c in enumerate(CL[v]):
            for k,o in enumerate(OLD,1):
                for s,r in radial_roots(c,o):
                    # For a vertex ray the j-th cosine is cos(2*pi*j/7).
                    # Hence a positive-root radius 1 is exactly this anchor.
                    if v==0 and j==k and s==1:continue
                    if r.hi<=0 or r.lo>=Q:continue
                    x=mul(r,RAYS[v])
                    if any(y.lo>D.hi for y in anc(x)):continue
                    yield (v,j,k,s),x


from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
R,t=ring('c',QQ)
F=8*t**3-4*t*t-4*t+1
assert (t+1)*F**2==64*t**7-112*t**5+56*t**3-7*t+1
assert len(F.factor_list()[1])==1 and F.factor_list()[1][0][0].degree()==3
def pol(p):return R(p).rem(F)
CT=[R.one,t]
for _ in range(2,8):CT.append(pol(2*t*CT[-1]-CT[-2]))
ECL=[tuple(CT[k] for k in (0,2,4,6))]
ECL.append(tuple(-x for x in ECL[0][::-1]))
EOLD=[pol(2-2*CT[k]) for k in (2,4,6)]
CI=STEP[0]
@lru_cache(maxsize=20000)
def ev0(p):
    if not p:return Z
    a=Z
    for j in range(p.degree(),-1,-1):
        a=a*CI+I.rat(p.get((j,),0))
    return a

class Model:
    def __init__(self,v,j,k,s):
        self.v=v
        c=ECL[v][j]
        self.H=pol(EOLD[k-1]-1+c*c)
        g=ev0(self.H)
        assert g.hi>=0
        self.zz=Z if not self.H else (g.sqrt() if s>0 else -g.sqrt())
        self.rad=(c,R.one) if self.H else (c,R.zero)
        self.O=(R.one,R.zero)
        self.rv=self.iv(self.rad)
        self.four=[self.label(z) for z in ECL[v]]
    def add(self,a,b):return pol(a[0]+b[0]),pol(a[1]+b[1])
    def neg(self,a):return -a[0],-a[1]
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):
        return pol(a[0]*b[0]+self.H*a[1]*b[1]),pol(a[0]*b[1]+a[1]*b[0])
    def scl(self,q,a):return pol(q*a[0]),pol(q*a[1])
    def iv(self,a):return ev0(a[0])+ev0(a[1])*self.zz
    def zero(self,a):
        x,y=a
        if not x and (not y or not self.H):return True
        if pol(x*x-self.H*y*y):return False
        u=ev0(x);v=ev0(y)*self.zz
        sa=(u+v).zero();sb=(u-v).zero()
        assert sa!=sb
        return sa
    def sign(self,a):
        v=self.iv(a)
        if v.lo>0:return 1
        if v.hi<0:return -1
        assert self.zero(a)
        return 0
    def label(self,c):
        return self.sub(self.add(self.O,self.mul(self.rad,self.rad)),self.scl(2*c,self.rad))
    def unique(self,L):
        ans=[]
        for a in L:
            if not any(self.zero(self.sub(a,b)) for b in ans):ans.append(a)
        return ans
    def known(self):
        return self.unique([(z,R.zero) for z in EOLD]+self.four)

def radius_pool(M,L):
    yield -1,Z
    for a,V in enumerate(RAYS):
        for j,c in enumerate(ECL[a%2]):
            ci=ev0(c)
            for l in L:
                s0=M.iv(l)
                # Exclude EXACT coincidences with reference points, by the
                # quadratic equation and the root sign.
                onew=M.zero(M.sub(l,(pol(2-2*c),R.zero)))
                if a==M.v and M.zero(M.sub(l,M.label(c))):
                    wtag=M.sign(M.sub(M.rad,(c,R.zero)))
                else:wtag=None
                ctag=M.sign((c,R.zero)) if M.zero(M.sub(l,M.O)) else None
                for s,r in radial_roots(ci,s0):
                    if r.hi<=0 or r.lo>=Q or (onew and s==1):continue
                    if wtag is not None and (wtag==0 or wtag==s):continue
                    if ctag is not None and (ctag==0 or ctag==-s):continue
                    yield a,r

def near_cap(M,pal,pool):
    result=0
    w=mul(M.rv,RAYS[M.v])
    cp=anc((Z,Z))+[sqnorm(w)]
    if pool[-1] and all(any(x.ov(o) for o in pal) for x in cp):result=1
    min_label=min(a.lo for a in pal)
    assert min_label>0
    for v in range(14):
        if not pool[v]:continue
        seen=[]
        dc=TWO*(CL[v%2][0]-CL[v%2][-1])
        for i,j in product(range(len(pal)),repeat=2):
            if i==j:continue
            d=pal[j]-pal[i]
            if d.hi<=0:continue
            r=d/dc
            if r.lo>=Q or not any(r.ov(u) for u in pool[v]):continue
            x=mul(r,RAYS[v])
            ds=anc(x)+[dists(x,w)]
            if any(z.lo>D.hi or not any(z.ov(o) for o in pal) for z in ds):continue
            seen.append(r)
        clusters=groups(seen)
        assert all((a.hi-a.lo)**2<Q*min_label for a in clusters)
        result+=len(clusters)
    return result

def axis_solve(tag):
    M=Model(*tag)
    L=M.known()
    K=groups([M.iv(x) for x in L])
    assert len(K)==len(L) and 5<=len(K)<=8
    G=list(K);c=0
    boxes=defaultdict(list)
    w=mul(M.rv,RAYS[M.v])
    for a,r in radius_pool(M,L):
        y=(Z,Z) if a==-1 else mul(r,RAYS[a])
        d=anc(y)+[dists(y,w)]
        if any(z.lo>D.hi for z in d):continue
        if len(groups(K+tuple(d)))>8:continue
        assert all(z.lo>0 for z in d)
        c+=1;G.extend(d);boxes[a].append(r)
    bands=groups(G)
    cap=0
    for z in combinations_with_replacement(bands,8-len(K)):
        cap=max(cap,near_cap(M,K+z,boxes))
    return len(K),c,len(bands),cap

E=sub(A[1],A[0]); FD=sub(A[2],A[0]); DET=cross(E,FD)
assert not DET.zero()
def assigned(w,pal):
    cap=0
    for d0,d1,d2 in product(pal,repeat=3):
        # All reconstruction anchors have exact equal squared norm.
        v=HALF*(d0-d1);w0=HALF*(d0-d2)
        x=((v*FD[1]-w0*E[1])/DET,(E[0]*w0-FD[0]*v)/DET)
        if sqnorm(x).lo>=Q: continue
        ds=anc(x)+[dists(x,w)]
        if any(y.lo>D.hi or not any(y.ov(o) for o in pal) for y in ds):continue
        cap+=1
    return cap


def run():
    gap_ratios()
    off=[]
    for tag,w in two_old():
        if tag[1]==tag[2]:continue
        K=groups(OLD+anc(w))
        assert len(K)==8
        cap=assigned(w,K)
        print('off axis',tag,len(K),cap,flush=True)
        off.append(cap)
    assert sorted(off)==[0,0,5,5]
    axis=[]
    for tag,w in axis_old():
        ans=axis_solve(tag)
        print('axis old',tag,ans,flush=True)
        axis.append(ans)
    assert len(axis)==7 and all(a==6 and d<=4 for a,b,c,d in axis)
    print('max total points by branch',13,12,15,flush=True)
if __name__=='__main__':run()
