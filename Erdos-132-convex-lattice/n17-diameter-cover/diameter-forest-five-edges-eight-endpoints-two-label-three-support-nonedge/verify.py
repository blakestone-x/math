#!/usr/bin/env python3
"""Nonedge-gap S2, three supports, no ordinary S reuse: full endpoint exclusion."""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
from collections import Counter
from itertools import combinations, product
import sympy as S
base_path=Path(__file__).resolve().parents[1]/"diameter-forest-five-edges-eight-endpoints-two-label-three-support-phase"/"verify.py"
spec=spec_from_file_location("p4_three_support_phase_base",base_path)
base=module_from_spec(spec)
spec.loader.exec_module(base)
build,geometry,trans,add,sub,comp,Z,O=(
    base.build,base.geometry,base.trans,base.add,base.sub,base.comp,base.Z,base.O)
from functools import lru_cache
from math import comb
t=S.symbols("t")
def pad(row,d):return list(row)+[0]*(d+1-len(row))
@lru_cache(None)
def fourier(d,k):
    # Integer real/imaginary arrays for (1+it)^k(1-it)^(d-k).
    cc=[0]*(d+1);ss=[0]*(d+1)
    for i in range(k+1):
        for j in range(d-k+1):
            n=i+j
            v=comb(k,i)*comb(d-k,j)*(-1 if j%2 else 1)
            if n%4==0:cc[n]+=v
            if n%4==1:ss[n]+=v
            if n%4==2:cc[n]-=v
            if n%4==3:ss[n]-=v
    return cc,ss

def realproj(f):
    lo=min(k for k,j in f.d); hi=max(k for k,j in f.d); deg=hi-lo
    R0,R1,R2,R3=([0]*(deg+1) for i in range(4))
    for (k,j),v in f.d.items():
        cc,ss=fourier(deg,k-lo)
        for i,(a,b) in enumerate(zip(cc,ss)):
            R0[i]+=(2-j)*v*a;R1[i]+=(2-j)*v*b
            if j:R2[i]-=v*b;R3[i]+=v*a
    pol=[S.Poly(list(reversed(q)),t,domain=S.QQ) for q in (R0,R1,R2,R3)]
    A,B,C,D=pol
    G=S.gcd(A*A-3*C*C,B*B-3*D*D).monic()
    assert not G.is_zero
    return G


from fractions import Fraction as Q
from math import isqrt
class I:
    def __init__(self,l,h=None):
        d=10**24
        a,b=Q(l)*d,Q(l if h is None else h)*d
        self.l=Q(a.numerator//a.denominator,d)
        self.h=Q(-((-b.numerator)//b.denominator),d)
        assert self.l<=self.h
    def __add__(self,b):
        b=i(b);return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,b): return self+-i(b)
    def __rsub__(self,b): return i(b)+-self
    def __mul__(self,b):
        b=i(b);pts=[u*w for u in (self.l,self.h) for w in (b.l,b.h)]
        return I(min(pts),max(pts))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=i(b);assert not b.zero()
        return self*I(1/b.h,1/b.l)
    def __rtruediv__(self,b): return i(b)/self
    def __pow__(self,n):
        if n==0:return I(1)
        if n==1:return self
        if n%2:return self**(n-1)*self
        if self.zero():return I(0,max(self.l**n,self.h**n))
        return I(min(self.l**n,self.h**n),max(self.l**n,self.h**n))
    def zero(self): return self.l<=0<=self.h
    def meet(self,b):
        b=i(b);return self.l<=b.h and b.l<=self.h
    def root(self):
        assert self.l>0
        z0=10**18
        def sd(a):return isqrt(a.numerator*z0*z0//a.denominator)
        return I(Q(sd(self.l),z0),Q(sd(self.h)+1,z0))
    def scaled(self, scale=10**12):
        l,h=self.l*scale,self.h*scale
        return l.numerator//l.denominator,-((-h.numerator)//h.denominator)
def i(w):return w if isinstance(w,I) else I(w)
def qq(w):return Q(int(w.p),int(w.q))
def qi(a,b):return I(qq(a),qq(b))

def C(a,b=0):return (i(a),i(b))
def ca(a,b):return (a[0]+b[0],a[1]+b[1])
def cs(a,b):return (a[0]-b[0],a[1]-b[1])
def cm(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def cj(a):return (a[0],-a[1])
def cn(a):return a[0]**2+a[1]**2
def rt(a):return (a[0]/4,a[1]/4)
def route_data(case):
    dirs,p,e,f=geometry(case)
    P=[(i,j) for i,j in zip(p,p[1:])]
    R=[]
    for g,h,k in product(trans(P[0],P[1],dirs),trans(P[0],P[2],dirs),trans(e,f,dirs)):
        Md={p[0]:(Z,Z),p[1]:(O,Z),p[2]:add((O,Z),g),p[3]:add(add((O,Z),g),h)}
        a,b=Md[3]
        x,y=sub(sub(Md[f[1]],Md[f[0]]),comp(k,sub(Md[e[1]],Md[e[0]])))
        R.append((a,b,x,y,Md))
    return dirs,R
def prime_poly(deg):
    return S.Poly([((-1)**(k//2)*comb(deg,k) if k%2==0 else 0) for k in range(deg,-1,-1)],t,domain=S.QQ)
def endpoint_factors(poly):
    c=2*prime_poly(12)
    d=S.Poly((1+t*t)**6,t,domain=S.QQ)
    if ((c-d).rem(poly).is_zero or c.rem(poly).is_zero
            or (c*c+c*d-d*d).rem(poly).is_zero):
        return True
    return False
def rootcheck(t0,case):
    dirs,R=route_data(case)
    z=C((1-t0**2)/(1+t0**2),2*t0/(1+t0**2)); om=C(Q(1,2),I(3).root()/2)
    zz={0:C(1)}
    for j in range(1,13):
        zz[j]=cm(zz[j-1],z);zz[-j]=cj(zz[j])
    cps=(C(1),om)
    @lru_cache(None)
    def ev(f):
        r=C(0)
        for (j,k),v in f.d.items():
            r=ca(r,cm(C(v),cm(zz[j],cps[k])))
        return r
    wh=zz[6]
    co=i(Q(1,2))+wh[0]
    if co.l>=1 or co.h<=Q(1,2):return ("outside",)
    assert (1-co**2).l>0,co.scaled()
    beta=C(co,(1-co**2).root());alpha=cm(wh,cj(beta))
    tau=ca(cs(C(1),cm(C(2),alpha)),wh)
    spec=(cn(cs(C(1),alpha)),cn(cs(alpha,wh)),cn(tau))
    stat=Counter()
    for a,b,x,y,Md in R:
        a,b,x,y=map(ev,(a,b,x,y))
        r0,r1,r2,r3=ca(a,b),cm(C(0,1),cs(a,b)),ca(x,y),cm(C(0,1),cs(x,y))
        eq=[(r0[0],r1[0],tau[0]),(r0[1],r1[1],tau[1]),(r2[0],r3[0],i(0)),(r2[1],r3[1],i(0))]
        d=None
        for (a,b,c),(u,v,w) in combinations(eq,2):
            f=a*v-b*u
            if not f.zero():
                d=((c*v-b*w)/f,(a*w-c*u)/f);break
        if d is None:
            if any(not (a*w-c*u).zero() or not (b*w-c*v).zero() for (a,b,c),(u,v,w) in combinations(eq,2)):
                stat['singular incompatible']+=1;continue
            stat['singular pending']+=1;continue
        if any(not (a*d[0]+b*d[1]-c).zero() for a,b,c in eq):
            stat['rank2 incompatible']+=1;continue
        cc={j:ca(cm(ev(a),d),cm(ev(b),cj(d))) for j,(a,b) in Md.items()}
        all_q=[]
        for j,k in ((0,1),(0,2),(1,2),(1,3),(2,3)):
            vv=cs(cc[k],cc[j])
            for a,b in product((-1,1),repeat=2):
                vv0=ca(vv,ca(cm(C(a),ev(dirs[j])),cm(C(b),ev(dirs[k]))))
                all_q.append(cn(vv0)/4)
        if any(v.l>=1 or v.h<=0 for v in all_q):
            stat['invalid metric']+=1;continue
        # Find a maximum disjoint subfamily of the closed intervals via earliest-right-first.
        n=0;last=Q(-1)
        for s in sorted(all_q+list(spec),key=lambda s:s.h):
            if s.l>last:
                n+=1;last=s.h
        if n>=8:
            stat['too many labels']+=1;continue
        stat['metric pending']+=1
    assert sum(stat.values())==64
    return tuple(sorted(stat.items()))

def main():
    xx=S.Rational(11,84)
    assert S.Rational(87,1000)<S.Rational(157,1800)
    assert (xx-xx**3/6+xx**5/120)/(1-xx*xx/2)<S.Rational(132,1000)
    allpol=set(); polys=[]
    for case in (1,2):
        out=build(case,"nonedge")
        uni={q.monic() for f in out for q,e in realproj(f).factor_list()[1]
                                 if q.degree()>0 and q.as_expr() not in (t,t*t+1)}
        assert len(uni)==40
        polys.append(uni)
        print("rational irreducible projection factors:",case,len(uni),flush=True)
        allpol|=uni
    assert polys[0]==polys[1]
    boxes=[];excluded=0
    for q in sorted(allpol,key=lambda q:(q.degree(),str(q.as_expr()))):
        if endpoint_factors(q):
            excluded+=1;continue
        for (a,b),m in q.intervals(eps=S.Rational(1,10**14),inf=S.Rational(87,1000),sup=S.Rational(132,1000)):
            boxes.append(I(Q(int(a.p),int(a.q)),Q(int(b.p),int(b.q))))
    assert len(boxes)==19
    print("factor faces removed / remaining root boxes:",excluded,len(boxes),flush=True)
    for c in (1,2):
        summary=Counter()
        for t0 in sorted(boxes,key=lambda q:q.l):
            rows=rootcheck(t0,c)
            assert rows!=("outside",)
            tab=dict(rows)
            assert "singular pending" not in tab and "metric pending" not in tab,(c,t0.scaled(),rows)
            print(c,t0.scaled(),rows,flush=True)
            summary.update(tab)
        assert summary==Counter({"invalid metric":31 if c==1 else 38,
                                 "rank2 incompatible":1178,"too many labels":7 if c==1 else 0})
        print("route tally",c,sorted(summary.items()),flush=True)
    print("nonedge-gap special support of size two: impossible in the no-reuse three-support scope")
if __name__=="__main__":main()
