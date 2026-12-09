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

from itertools import combinations,product,combinations_with_replacement
def c(a):return I(a*Q)
def cmul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
s5=c(5).sqrt()
cs=HALF*HALF*(ONE+s5)
sn=(ONE-cs.sq()).sqrt()
step=(cs,sn)
RAYS=[(ONE,Z)]
for _ in range(9):RAYS.append(cmul(RAYS[-1],step))
A=RAYS[::2]
L=(c(5)-s5)*HALF
D=(c(5)+s5)*HALF
r=D.sqrt()-ONE
assert r.lo>cs.hi
C=[mul(-r,a) for a in A]

def groups(z):
    out=[]
    for x in sorted(z,key=lambda y:(y.lo,y.hi)):
        if out and out[-1].ov(x):
            out[-1]=out[-1].join(x)
        else:out.append(x)
    return tuple(out)
def ids_for(ref,K):
    ids=[]
    for row in ref:
        v=[]
        for anchor in A:
            x=dists(row,anchor)
            m=[k for k,a in enumerate(K) if a.ov(x)]
            assert len(m)<=1
            v.append(m[0] if m else -1)
        ids.append(v)
    return ids
def affine(i,j,k):
    a,b,c0=A[i],A[j],A[k]
    v,w=sub(b,a),sub(c0,a)
    D0=cross(v,w)
    assert not D0.zero()
    def solve(x,y,z):
        u=HALF*(x-y);t0=HALF*(x-z)
        return (u*w[1]-t0*v[1])/D0,(v[0]*t0-w[0]*u)/D0
    return solve
def witnesses(mask,K,ids):
    yield Z,Z
    for i,j,k in combinations(range(5),3):
        solve=affine(i,j,k)
        for a,b,c0 in product(range(len(K)),repeat=3):
            if any(row[i]==a and row[j]==b and row[k]==c0 for row in ids):
                continue
            B=solve(K[a],K[b],K[c0])
            if sqnorm(B).lo<Q and dists(B,A[i]).ov(K[a]):yield B
    for n,V in enumerate(RAYS):
        ref_index=n//2 if n%2==0 else None
        if n%2:
            ref_index=next((5+j for j,i in enumerate(mask) if (2*i+5)%10==n),None)
        for k,A0 in enumerate(A):
            u=dot(V,A0)
            for a,l in enumerate(K):
                v=l-ONE+u.sq()
                if v.hi<0:continue
                for s0,z in ((1,u+v.sqrt()),(-1,u-v.sqrt())):
                    if s0==1 and ref_index is not None and ids[ref_index][k]==a:continue
                    if z.hi<=0 or z.lo>=Q:continue
                    yield mul(z,V)

def assigned(ref,L0):
    solve=affine(0,1,2)
    boxes=[]
    for a,b,c0 in product(L0,repeat=3):
        B=solve(a,b,c0)
        if sqnorm(B).lo>=Q:continue
        val=[dists(B,x) for x in ref]
        if any(v.lo>D.hi or not any(v.ov(l) for l in L0) for v in val):continue
        p=B;z=0
        while z<len(boxes):
            t0=boxes[z]
            if in_box(p,t0):
                p=(p[0].join(t0[0]),p[1].join(t0[1]))
                boxes.pop(z);z=0
            else:z+=1
        boxes.append(p)
    assert all(sum((v.hi-v.lo)**2 for v in b)<Q*min(v.lo for v in L0) for b in boxes)
    return len(boxes)
def audit(mask):
    ref=A+[C[i] for i in mask]
    known=groups([dists(a,b) for a,b in combinations(ref,2)])
    assert len(known)==6
    ids=ids_for(ref,known)
    T=list(known)
    good=0
    for B in witnesses(mask,known,ids):
        val=[dists(B,x) for x in ref]
        if any(v.lo>D.hi for v in val) or len(groups(known+tuple(val)))>8:continue
        assert all(v.lo>0 for v in val)
        good+=1
        T.extend(val)
    bands=groups(T)
    cap=max(assigned(ref,known+x) for x in combinations_with_replacement(bands,2))
    return good,len(bands),cap
from collections import Counter
def circ(a,b,L0,L1):
    v=sub(b,a);vv=sqnorm(v)
    x=(L0-L1+vv)/(TWO*vv)
    h=(L0-x.sq()*vv)/vv
    if h.hi<0:return
    foot=add(a,mul(x,v));w=mul(h.sqrt(),turn(v))
    yield 1,add(foot,w)
    yield -1,sub(foot,w)
def audit2(mask):
    ref=A+[C[k] for k in mask]
    K=groups([dists(a,b) for a,b in combinations(ref,2)])
    assert len(K)==5
    ids=ids_for(A+C,K)
    q0=next(k for k,L0 in enumerate(K) if L0.ov(D))
    cnt=Counter()
    for i in range(5):
        if i in mask:continue
        for j in range(5):
            if i==j:continue
            v=sub(A[j],A[i])
            for a,L0 in enumerate(K):
                sides=[]
                for k,row in enumerate(ids):
                    if row[i]==q0 and row[j]==a:
                        u=cross(v,sub((A+C)[k],A[i]))
                        assert not u.zero()
                        sides.append(1 if u.lo>0 else -1)
                for s,P in circ(A[i],A[j],D,L0):
                    if s in sides:
                        cnt['core or axial reference']+=1
                        continue
                    if sqnorm(P).lo>=Q:
                        cnt['radius']+=1
                        continue
                    ds=[dists(P,w) for w in ref]
                    if any(x.lo>D.hi for x in ds):
                        cnt['diameter']+=1
                        continue
                    k=len(groups(K+tuple(ds)))
                    if k>8:
                        cnt['palette']+=1
                        continue
                    cnt['UNRESOLVED']+=1
    return sorted(cnt.items())

if __name__=='__main__':
    for m in [(0,1,2),(0,1,3)]:
        ans=audit(m)
        assert ans[2]<=4
        print('three axial leaves',m,ans,flush=True)
    for m in [(0,1),(0,2)]:
        ans=audit2(m)
        assert ans==[('core or axial reference',30),('palette',6),('radius',72)]
        print('two axial leaves',m,ans,flush=True)
