#!/usr/bin/env python3
# Exact three-old directed-witness obstruction for ordinary gap shape (a,a,2a).
from collections import Counter,defaultdict
from itertools import combinations,product
from functools import lru_cache
import sympy as s
t=s.symbols('t',real=True)
I=(0,1,2,4)
@lru_cache(None)
def unit(i):
    C,S=(1-t*t)/(1+t*t),2*t/(1+t*t)
    x,y=s.Integer(1),s.Integer(0)
    for j in range(abs(i)):
        x,y=s.cancel(x*C-y*S),s.cancel(y*C+x*S)
    return x,y if i>=0 else -y
def sq(a,b):
    return (a[0]-b[0])**2+(a[1]-b[1])**2
A={i:unit(i) for i in I}
D={i:s.cancel(2*(1-unit(i)[0])) for i in range(1,5)}
D[5]=s.Integer(1)
def num(x):return s.Poly(s.cancel(x).as_numer_denom()[0],t)
@lru_cache(None)
def fac(f):
    o=[]
    for g,e in f.factor_list()[1]:
        for (a,b),mult in g.intervals(eps=s.Rational(1,10**10),inf=0,sup=s.Rational(2,15)):
            if a==b==0:continue
            o.append((g,a,b))
    return o
def sgn(f,G,a,b):
    if not f:return 0
    if a==b:return s.sign(f.eval(a))
    for repeat in range(10):
        if f.eval(a)*f.eval(b)>0 and f.count_roots(a,b)==0:return s.sign(f.eval(a))
        a,b=G.refine_root(a,b,eps=(b-a)/16)
    raise ArithmeticError((f,a,b))
# Passed the phase explicitly, not a numeric evaluation.
def sign(z,G,a,b):
    p,q=map(lambda x:s.Poly(x,t,domain=s.QQ),s.cancel(z).as_numer_denom())
    denominator=sgn(q.rem(G),G,a,b)
    assert denominator
    return sgn(p.rem(G),G,a,b)*denominator
def eqp(z,G):
    return not num(z).rem(G)
def circle3(pts,ds):
    (x0,y0),(x1,y1),(x2,y2)=pts
    p,q=x1-x0,y1-y0
    r,u=x2-x0,y2-y0
    v=(x1*x1+y1*y1-x0*x0-y0*y0+ds[0]-ds[1])/2
    w=(x2*x2+y2*y2-x0*x0-y0*y0+ds[0]-ds[2])/2
    det=s.cancel(p*u-q*r)
    return s.cancel((v*u-q*w)/det),s.cancel((p*w-v*r)/det)
def test3():
    stats=Counter()
    physical=[]
    for side in (-1,1):
      for ids in combinations(I,3):
        for labels in combinations(range(1,6),3):
          ds=tuple(D[j] for j in (labels if side<0 else labels[::-1]))
          p=circle3([A[i] for i in ids],ds)
          f=num(sq(p,A[ids[0]])-ds[0])
          stats['rows']+=1
          # A zero identity must be on the unit circle and is not permitted.
          if not f:
            assert s.cancel(sq(p,(0,0)))==1
            stats['identity radius one']+=1
            continue
          for G,a,b in fac(f):
            test=lambda z: sign(z,G,a,b)
            stats['positive roots in 2/15']+=1
            if test(1-D[4])<=0:continue
            if test(1-sq(p,(0,0)))<=0 or test(sq(p,(0,0)))<=0:continue
            stats['short and radial']+=1
            if side<0:
                if test(p[1])>=0:continue
            else:
                if test(A[4][0]*p[1]-A[4][1]*p[0])<=0:continue
            stats['directed']+=1
            ds_all=[s.cancel(sq(p,A[i])) for i in I]
            if any(test(1-v)<0 or test(v)<=0 for v in ds_all):continue
            known = tuple((i,j) for i,v in zip(I,ds_all) for j in D if eqp(v-D[j],G))
            print('known',side,ids,labels,known)
            physical.append((side,ids,labels,G,(a,b),p));stats['within lens']+=1
    print(stats)
    for side,ids,lab,G,ab,_ in physical:
        print('witness',side,ids,lab,'phase degree',G.degree(),'isolating interval',ab)
    return physical

def make_field(G):
    from sympy.polys.polyclasses import ANP
    mod=G.set_domain(s.QQ).rep.to_list()
    def elt(z):
        p,q=map(lambda x:s.Poly(x,t,domain=s.QQ),s.cancel(z).as_numer_denom())
        return ANP(p.rem(G).rep.to_list(),mod,s.QQ)/ANP(q.rem(G).rep.to_list(),mod,s.QQ)
    return elt
def fast_circle3(pts,ds):
    (x0,y0),(x1,y1),(x2,y2)=pts
    p,q=x1-x0,y1-y0
    r,u=x2-x0,y2-y0
    v=(x1*x1+y1*y1-x0*x0-y0*y0+ds[0]-ds[1])/2
    w=(x2*x2+y2*y2-x0*x0-y0*y0+ds[0]-ds[2])/2
    det=p*u-q*r
    if not det:return None
    return (v*u-q*w)/det,(p*w-v*r)/det

def set_as_list(seq):
    out=[]
    for x in seq:
        if x not in out:out.append(x)
    return out

def mod_support(G,V,L):
    def rt(coeff,factor,r):
        x=0
        for c in coeff:
            x=(x*r+c)%factor
        return x
    def pack(coef,p):
        return [int(v.numerator)*pow(int(v.denominator),-1,p)%p for v in coef]
    triples=list(combinations(range(6),3))
    g=G.rep.to_list()
    for p in s.primerange(101,3000):
        try:
            gs,ls,vs=pack(g,p),[pack(x.to_list(),p) for x in L],[[pack(x.to_list(),p) for x in v] for v in V]
        except ValueError:continue
        for r in range(p):
            if rt(gs,p,r):continue
            ll=[rt(row,p,r) for row in ls]
            if len(set(ll+[0]))!=8:continue
            vv=[tuple(rt(row,p,r) for row in v) for v in vs]
            def det(i,j,k):
                (x0,y0),(x1,y1),(x2,y2)=vv[i],vv[j],vv[k]
                return ((x1-x0)*(y2-y0)-(x2-x0)*(y1-y0))%p
            if not all(det(*row) for row in triples):continue
            return p,r,ll,vv
    raise ValueError("No prime found")
def mod_candidates(p,L,V):
    keep=[]
    for ids in combinations(range(6),3):
        (x0,y0),(x1,y1),(x2,y2)=[V[i] for i in ids]
        a,b,c,d=x1-x0,y1-y0,x2-x0,y2-y0
        inverse=pow(2*(a*d-b*c),-1,p)
        U,W=(x1*x1+y1*y1-x0*x0-y0*y0),(x2*x2+y2*y2-x0*x0-y0*y0)
        for lab in [None,*product(range(7),repeat=3)]:
            r=U if lab is None else U+L[lab[0]]-L[lab[1]]
            z=W if lab is None else W+L[lab[0]]-L[lab[2]]
            candidate=((d*r-b*z)*inverse%p,(a*z-c*r)*inverse%p)
            dists=[sq(candidate,v)%p for v in V]
            if lab is not None and any(dists[i]!=L[j] for i,j in zip(ids,lab)):continue
            if len(set(dists)-set(L))<=1:
                keep.append((ids,lab))
    return keep
def test_single(physical):
    for side,ids,lab,G,interval,P in physical:
        el=make_field(G)
        V=[(el(0),el(0)),*(tuple(map(el,A[i])) for i in I),tuple(map(el,P))]
        L=set_as_list(sq(v,w) for v,w in combinations(V,2))
        assert len(L)==7
        prime,r,ll,vv=mod_support(G,V,L)
        pool=mod_candidates(prime,ll,vv)
        keep=[]
        for jj,kk in pool:
            R=fast_circle3([V[i] for i in jj],[el(0)]*3 if kk is None else [L[i] for i in kk])
            assert R is not None
            if R in V or R in keep:continue
            dd=[sq(R,v) for v in V]
            if kk is not None and any(dd[i]!=L[j] for i,j in zip(jj,kk)):continue
            if len(set_as_list(d for d in dd if d not in L))<=1:
                keep.append(R)
        print("single witness extension",side,ids,lab,"prime/root",prime,r,"modular rows",len(pool),"exact positions",len(keep))
        assert len(keep)<11
if __name__=='__main__':
    phys=test3()
    test_single(phys)
