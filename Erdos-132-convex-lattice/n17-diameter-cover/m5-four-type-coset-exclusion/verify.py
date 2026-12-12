#!/usr/bin/env python3
"""Exact three-plus-two coset exclusion checks, standard Python only."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import isqrt
from hashlib import sha256

class I:
    def __init__(self, lo=0, hi=None):
        self.lo = Q(lo)
        self.hi = self.lo if hi is None else Q(hi)
        assert self.lo <= self.hi
    @staticmethod
    def make(x):
        return x if isinstance(x,I) else I(x)
    def __add__(self, x):
        x=I.make(x)
        return I(self.lo+x.lo,self.hi+x.hi)
    __radd__=__add__
    def __neg__(self):
        return I(-self.hi,-self.lo)
    def __sub__(self,x):
        return self+-I.make(x)
    def __rsub__(self,x):
        return I.make(x)+-self
    def __mul__(self,x):
        x=I.make(x)
        a=[s*t for s,t in product((self.lo,self.hi),(x.lo,x.hi))]
        return I(min(a),max(a))
    __rmul__=__mul__
    def __truediv__(self,x):
        return self*(1/Q(x))
    def sq(self):
        return I(0 if self.lo<=0<=self.hi else min(self.lo**2,self.hi**2),
                 max(self.lo**2,self.hi**2))
    def root(self):
        assert self.hi>=0
        # floor(2^32 sqrt(x)) for each nonnegative rational x.
        def floor(v):
            v=max(v,0)
            return isqrt((v.numerator<<64)//v.denominator)
        return I(Q(floor(self.lo),1<<32),Q(floor(self.hi)+1,1<<32))
    def overlaps(self,x):
        return self.lo<=x.hi and x.lo<=self.hi
    def split(self):
        m=(self.lo+self.hi)/2
        return I(self.lo,m),I(m,self.hi)

TRIPLES=list(combinations_with_replacement(range(7),3))
SIGNS=list(product((1,-1),repeat=2))

def reason(box,branch):
    U,V=box
    if branch=='y=0':
        x,z=U,V
        delta=(x.sq()-z.sq())/3
        if delta.hi<0:
            return 'conic'
        w=delta.root()
        r=x.sq()/36
        P=[I(),-w,w,1-x,1+x,1-z,1+z]
    else:
        assert branch=='z=0'
        w,x=U,V
        z=I()
        delta=w.sq()-x.sq()/3
        if delta.hi<0:
            return 'conic'
        y=delta.root()
        r=w.sq()/12
        P=[I(),-w,w,-y,y,1-x,1+x]
    if (12*r+2*x).lo>=1:
        return 'ring'
    # Each cross-orbit triple must match a multiset from this seven-level palette.
    sums=[P[i]+P[j]+P[k] for i,j,k in TRIPLES]
    D=[[(u-v).sq() if i!=j else I() for j,v in enumerate(P)] for i,u in enumerate(P)]
    variances=[D[i][j]+D[i][k]+D[j][k] for i,j,k in TRIPLES]
    for k,(a,b) in enumerate(SIGNS):
        S=Q(3,2)-6*r+a*x+b*z
        T=72*(r+Q(1,4)+a*x/6)*(r+Q(1,4)+b*z/6)
        if not any(s.overlaps(S) and v.overlaps(T) for s,v in zip(sums,variances)):
            return 'cross'+str(k)
    return ''

def line_check(branch,box):
    stack=[(box,'')]
    ct=Counter()
    h=sha256()
    while stack:
        box,word=stack.pop()
        why=reason(box,branch)
        ct['visited']+=1
        ct['max_depth']=max(ct['max_depth'],len(word))
        if why:
            ct[why]+=1
            h.update((word+':'+why+'\n').encode('ascii'))
            continue
        if len(word)>=32:
            raise AssertionError(('unresolved',branch,word))
        axis=len(word)%2
        halves=box[axis].split()
        for k in (1,0):
            next_box=list(box)
            next_box[axis]=halves[k]
            stack.append((next_box,word+str(k)))
    return dict(sorted(ct.items())),h.hexdigest()

# Explicit rational pairs encode Q(sqrt(3)), i.e. QQ[T]/(T^2-3).
def kadd(a,b):
    return (a[0]+b[0],a[1]+b[1])
def kmul(a,b):
    p,q=a;r,s=b
    return (p*r+3*q*s,p*s+q*r)
def ksign(a):
    a,b=a
    if not b:
        return (a>0)-(a<0)
    if not a:
        return (b>0)-(b<0)
    sa,sb=(a>0)-(a<0),(b>0)-(b<0)
    if sa==sb:
        return sa
    return sa*((a*a>3*b*b)-(a*a<3*b*b))
def padd(p,q):
    V=[(Q(0),Q(0))]*max(len(p),len(q))
    for S in (p,q):
        for i,a in enumerate(S):
            V[i]=kadd(V[i],a)
    return V
def pmul(p,q):
    V=[(Q(0),Q(0))]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            V[i+j]=kadd(V[i+j],kmul(a,b))
    return V
def neg(p):
    return [(-a,-b) for a,b in p]
def add(*args):
    v=[]
    for p in args:
        v=padd(v,p)
    return v
def rat(*args):
    return [(Q(a),Q(0)) for a in args]
def both():
    r2=rat(0,0,Q(1,36)); B=rat(Q(1,4),0,Q(1,12)); c=add(r2,rat(Q(1,4)))
    p=rat(Q(1,2),Q(1,6)); q=rat(Q(1,2),-Q(1,6))
    W=[(Q(0),Q(0)),(Q(0),Q(1,6))]
    K=[B,add(B,neg(W)),add(B,W)]+[add(B,rat(Q(1,2),Q(j,2))) for j in (-1,0,1)]
    X=(Q(-3),Q(2))
    ct=Counter()
    for i,j in product(range(6),repeat=2):
        # q*(K_i-p^2-c)+p*(K_j-q^2-c)
        g=add(pmul(q,add(K[i],neg(pmul(p,p)),neg(c))),
              pmul(p,add(K[j],neg(pmul(q,q)),neg(c))))
        assert len(g)==4 and g[3]==(0,0)
        u=kmul(g[1],X)
        v=kmul(g[2],kmul(X,X))
        bern=(g[0],kadd(g[0],kmul((Q(1,2),0),u)),kadd(kadd(g[0],u),v))
        signs=tuple(ksign(b) for b in bern)
        assert any(signs) and not (-1 in signs and 1 in signs),(i,j,signs)
        ct[signs]+=1
    return dict(sorted(ct.items()))

# Uniform rational cos(pi*t/3) encloses every real phase in a closed interval.
from functools import lru_cache

def arc(t,N):
    S=sum((-1)**j*t**(2*j+1)/(2*j+1) for j in range(N))
    E=t**(2*N+1)/(2*N+1)
    return I(S,S+E) if N%2==0 else I(S-E,S)
def get_pi():
    pp=16*arc(Q(1,5),20)-4*arc(Q(1,239),6)
    a=Q(3141592653589793,10**15)
    b=Q(3141592653589794,10**15)
    assert a < pp.lo <= pp.hi < b
    return I(a,b)
PI=get_pi()
@lru_cache(maxsize=32768)
def cp(t):
    v=t%6
    v=min(v,6-v)
    a=v*PI.lo/3
    e=v*(PI.hi-PI.lo)/3
    a2=a*a
    term=Q(1)
    S=term
    for j in range(1,17):
        term*= -a2/((2*j-1)*(2*j))
        S+=term
    # The first omitted term bounds the tail of the alternating series.
    err=term*a2/(33*34)+e
    den=1<<45
    return I(Q(((S-err)*den).__floor__(),den),Q(((S+err)*den).__ceil__(),den))

def ceil(a):
    return -((-a.numerator)//a.denominator)

def cosi(t):
    A=cp(t.lo)
    B=cp(t.hi)
    atmax=ceil(t.lo/6)<=t.hi/6
    atmin=ceil((t.lo-3)/6)<=(t.hi-3)/6
    return I(-1 if atmin else max(-1,min(A.lo,B.lo)),
             1 if atmax else min(1,max(A.hi,B.hi)))

def separated(P, groups):
    rg=[I(min(P[n].lo for n in g),max(P[n].hi for n in g)) for g in groups]
    rg.sort(key=lambda m:m.lo)
    return all(u.hi<v.lo for u,v in zip(rg,rg[1:]))
def mirror_reason(box,s):
    w,e,k=box
    if e.lo>=k.hi:
        return 'aperture'
    b=w.sq()
    center=1+b
    D=center+2*w*cosi(e)
    K=s*k
    P={'A':I(3),'B':3*b,'C+':center+2*w*cosi(e+2),'C-':center+2*w*cosi(e-2)}
    for j in (0,1,-1):
        P['H',j]=2*(1-cosi(K-e+2*j))
        P['L',j]=2*b*(1-cosi(K+e+2*j))
        P['M',j]=center+2*w*cosi(K+2*j)
    if any(x.lo>=D.hi or x.hi<=D.lo/1024 for x in P.values()):
        return 'distance'
    n=0
    top=None
    for x in sorted(P.values(),key=lambda m:m.hi):
        if top is None or x.lo>top:
            n+=1
            top=x.hi
    if n>=8:
        return 'eight'
    # General separation guards, named after the two limiting patterns.
    U,V=('H','L') if s==1 else ('L','H')
    groups36=[[(U,0),('M',s)],['C+',(V,0)],['C-',(V,-s)],
              [(U,-s),('M',-s)],['A','B'],[(U,s),('M',0)],[(V,s)]]
    if separated(P,groups36):
        return 'seven-groups-A-B'
    groups30=[[('H',0),('L',0),('M',s)],['C+','C-'],
              [('H',-s),('L',-s),('M',-s)],['A','B'],
              [('H',s),('L',s),('M',0)]]
    if separated(P,groups30):
        return 'five-groups-moment'
    return ''
def mirror(s):
    stack=[((I(Q(7,10),1),I(0,1),I(0,1)),'')]
    ct=Counter()
    h=sha256()
    while stack:
        box,word=stack.pop()
        why=mirror_reason(box,s)
        ct['visited']+=1
        ct['max_depth']=max(ct['max_depth'],len(word))
        if why:
            ct[why]+=1
            h.update((word+':'+why+'\n').encode('ascii'))
            continue
        if len(word)>=42:
            raise AssertionError(('unresolved',s,word,[(str(x.lo),str(x.hi)) for x in box]))
        axis=len(word)%3
        halves=box[axis].split()
        for j in (1,0):
            nxt=list(box)
            nxt[axis]=halves[j]
            stack.append((nxt,word+str(j)))
    return dict(sorted(ct.items())),h.hexdigest()

def main():
    for b,box in [('y=0',(I(0,Q(1,2)),I(0,Q(1,2)))),
                  ('z=0',(I(0,Q(15,16)),I(0,Q(1,2))))]:
        print(b,*line_check(b,box))
    print('both',both())
    for s in (1,-1):
        print('mirror',s,*mirror(s))
if __name__=='__main__':
    main()
