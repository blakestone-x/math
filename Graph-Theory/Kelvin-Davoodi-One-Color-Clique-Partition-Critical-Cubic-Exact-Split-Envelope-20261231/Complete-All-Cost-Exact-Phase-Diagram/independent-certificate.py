#!/usr/bin/env python3
"""Independent exact all-cost Davoodi chart certificate checker.
Input: raw occupancy certificate JSON from the author's frozen JS.
Uses scale 2**52 exact arithmetic; validates each INDIVIDUAL edge via
uniform distribution over the chosen type-subsets. Separate implementation
of the geometric interval coverage, no JS execution or floating acceptance.
"""
import json,sys
from collections import Counter
from fractions import Fraction as Q
from math import factorial, isqrt, comb
from functools import lru_cache
S=1<<52
def ceil(a,b): return -((-a)//b)
class B:
    __slots__=('l','h')
    def __init__(self,l,h=None,raw=False):
        self.l=l if raw else l*S
        self.h=(l if h is None else h) if raw else (l if h is None else h)*S
        assert self.l<=self.h
    @classmethod
    def q(cls,n,d=1):
        assert d>0
        return cls(n*S//d,ceil(n*S,d),True)
    def __add__(x,y):
        if isinstance(y,int): return B(x.l+y*S,x.h+y*S,True)
        return B(x.l+y.l,x.h+y.h,True)
    __radd__=__add__
    def __neg__(x):return B(-x.h,-x.l,True)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if isinstance(y,int):
            return B(min(y*x.l,y*x.h),max(y*x.l,y*x.h),True)
        a=[x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h]
        return B(min(a)//S,ceil(max(a),S),True)
    __rmul__=__mul__
    def __truediv__(x,y):
        if isinstance(y,int):
            assert y>0
            return B(x.l//y,ceil(x.h,y),True)
        assert y.l>0
        low=min(x.l*S//y.l,x.l*S//y.h,x.h*S//y.l,x.h*S//y.h)
        high=max(ceil(x.l*S,y.l),ceil(x.l*S,y.h),ceil(x.h*S,y.l),ceil(x.h*S,y.h))
        return B(low,high,True)
    def square(x):
        a=x.l*x.l;b=x.h*x.h
        return B(0 if x.l<=0<=x.h else min(a,b)//S,ceil(max(a,b),S),True)
    def positive(x):return B(max(x.l,0),max(x.h,0),True)
    def sqrt(x):
        assert x.l>=0
        z=isqrt(x.h*S)
        return B(isqrt(x.l*S),z+(z*z<x.h*S),True)
    def power(x,n):
        assert n>=0 and x.l>=0
        if not n:return B(1)
        # Direct outward integer power, different from repeated rounded multiplication
        d=S**(n-1)
        return B(x.l**n//d,ceil(x.h**n,d),True)
    def mid(x):return (x.l+x.h)//2
    def split(x):
        z=x.mid();assert x.l<z<x.h
        return B(x.l,z,True),B(z,x.h,True)
    def __repr__(x):return repr((x.l/S,x.h/S))

def all_parts(n,low=1):
    if n==0:yield ()
    else:
        for i in range(low,n+1):
            for tail in all_parts(n-i,i): yield (i,)+tail

def validate(raw):
    out={};counts=[0,0]
    for k in range(5,9):
        expected={tuple(sorted(p,reverse=True)) for p in all_parts(k) if sum(comb(v,2) for v in p)>=2}
        records=raw[str(k)]
        assert {tuple(row['a']) for row in records}==expected and len(records)==len(expected)
        out[k]=[]
        for row in records:
            a=row['a']; ns=[1]+a; K=sum(comb(x,2) for x in ns)
            typ=sorted(set(ns)); cnt=Counter(ns); pos={t:i for i,t in enumerate(typ)}
            cert=[]
            for z,n,d in row['cert']:
                assert len(z)==len(typ) and n>=0 and d>0 and all(0<=q<=cnt[t] for q,t in zip(z,typ))
                assert all(isinstance(v,int) for v in z+[n,d])
                cert.append((z,Q(n,d)))
            U=sum((v for z,v in cert),Q(0))
            for i,t in enumerate(ns):
                for u in ns[i+1:]:
                    # Each type-count certificate represents the uniform average over cliques.
                    mass=Q(0)
                    for z,v in cert:
                        x=z[pos[t]];y=z[pos[u]]
                        if t==u: prob=Q(x*(x-1),cnt[t]*(cnt[t]-1))
                        else: prob=Q(x*y,cnt[t]*cnt[u])
                        mass+=v*prob
                    assert mass==t*u*(K+3-t-u),(k,a,t,u,mass)
                    counts[1]+=1
            cc=-K*(K+1)+sum(x*(x-1)**2 for x in ns)
            assert K==row['K'] and cc==row['cc'] and U==Q(*row['U'])
            mult=Q(factorial(k))
            for x in a: mult/=factorial(x)
            for m in Counter(a).values():mult/=factorial(m)
            assert mult.denominator==1
            base=U-K-1
            out[k].append((B.q(base.numerator,base.denominator),cc,int(mult),sum(x for x in a if x>=2)-2))
            counts[0]+=1
    return out,counts

def phi(j,c):
    # Direct split formula instead of flattened source expression.
    a=B.q(2,j*(j+1)); x=B.q(2,j+1)
    # exact numerator x^2-c*a; reduced direct rational form avoids interval cancellation
    return a*(2-c-B.q(2,j+1))/(c+2*x+a)

@lru_cache(maxsize=None)
def choosej(cmp):
    c=Q(cmp,S)
    return max(range(1,41),key=lambda j:Q(2,j*(j+1))*(2-c-Q(2,j+1))/(c+Q(4*j+2,j*(j+1))))

def prepare(c,p,b):
    M=1-p;M2=M.square()
    Cnum=(2-c)*p.square()-b
    if Cnum.h<0 or (1-(1+c)*p-b).h<0:return None
    C=(Cnum/c).positive();s2=C/M2;s=s2.sqrt()
    L=b+c*p;Y=b*(1-2*p)-c*p.square()
    return M,M2,C,s2,s,L,Y

def Ey(k,d):
    M,M2,C,s2,s,L,Y=d
    return k*L/M+comb(k,2)*Y/M2 if k>=1 else B(0)

def bound(k,c,d,pat):
    if k<=4:return -S
    _,_,_,s2,s,_,_=d
    base=1-c-Ey(k-2,d)
    U=min((3-c).h,(base+(6-c)*comb(k-2,2)*s2+3*(k-2)*s).h)
    if k in pat:
        P=B(0)
        for b,cc,m,kpow in pat[k]:
            dd=(b+cc*c).positive()
            if dd.h:P=P+m*dd*s.power(kpow)
        U=min(U,(base+P/comb(k,2)).h)
    return U

def chart(j,c,p,b,d,pat):
    # root p_j=(x_j+a_j)/(c+2x_j+a_j)
    pj=B(2*(j+1))/(j*(j+1)*c+4*j+2)
    def other(k):
        m=comb(k,2)
        return (1-(k+m)*b)/((1+(k+m)*c)*pj)
    right=other(j);left=other(j+1)
    if p.l>=left.h and p.h<=right.l and left.h<=pj.l and pj.h<=right.l:
        if bound(j,c,d,pat)<0 and bound(j+1,c,d,pat)<0:return True
    if p.l>=pj.h and p.h<=right.l and bound(j,c,d,pat)<0:return True
    if p.l>=left.h and p.h<=pj.l and bound(j+1,c,d,pat)<0:return True
    return False

def trial(c,p,pat):
    j=choosej(c.mid()); bs={}
    for j1 in [j,j-1,j+1]:
        if j1<1:continue
        b=phi(j1,c);d=prepare(c,p,b)
        if d is None:return 1
        bs[j1]=(b,d)
        if chart(j1,c,p,b,d,pat):return 2
    b,d=bs[j]
    cm=Q(c.mid(),S);pm=Q(p.mid(),S);bm=Q(2,j*(j+1))*(2-cm-Q(2,j+1))/(cm+Q(4*j+2,j*(j+1)))
    Ym=bm*(1-2*pm)-cm*pm*pm
    km=round((bm+cm*pm)*(1-pm)/(-Ym)+Q(1,2)) if Ym<0 else 40
    ks=list(dict.fromkeys([2,3,4,5,6,7,8,j,j+1,j+2]+list(range(km-4,km+5))))
    M,M2,C,*_=d
    for k in ks:
        if k<2 or k>150:continue
        # Work with numerator of EY_k-1; unlike source, use L,Y directly.
        T=k*d[-2]*M+comb(k,2)*d[-1]-M2
        if T.l<=0:continue
        U=bound(k,c,d,pat)
        if U<=0:return 3
        if T.l>(comb(k,2)*C*B(U,U,True)).h:return 4
    return 0

def main(path):
    pat,counts=validate(json.load(open(path)))
    print('independent occupancy pattern count, individual-edge checks:',counts,flush=True)
    grand=Counter();maxdep=0
    for lo in range(107,182,5):
        stack=[(B(B.q(i,100).l,B.q(i+1,100).h,True),B(0,S//2,True),0) for i in range(lo,min(lo+5,182))]
        nodes=0;cuts=Counter();depth=0
        while stack:
            c,p,dep=stack.pop();nodes+=1;depth=max(depth,dep)
            assert nodes<=250000 and dep<=60,(lo,nodes,dep,c,p)
            z=trial(c,p,pat)
            if z:cuts[z]+=1;continue
            # independent alternating aspect-ratio decision, close to source but not identical
            if c.h-c.l>5*(p.h-p.l):
                a,b=c.split(); stack.extend(((a,p,dep+1),(b,p,dep+1)))
            else:
                a,b=p.split(); stack.extend(((c,a,dep+1),(c,b,dep+1)))
        assert nodes==2*sum(cuts.values())-5
        grand.update(cuts);maxdep=max(maxdep,depth)
        print(lo,lo+5,nodes,dict(cuts),depth,flush=True)
    leaves=sum(grand.values());print('PASS 75 roots',2*leaves-75,leaves,dict(grand),maxdep,flush=True)
if __name__=='__main__': main(sys.argv[1])

