#!/usr/bin/env python3
"""Exact extension exhaustion for shifted-reflection AP4 supports."""
from collections import Counter, defaultdict
from math import comb, lcm
from functools import lru_cache
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

P,t=ring('t', QQ)
T=(1+t*t)**4
def trig(k):
    q=abs(k)
    a,b=P.one,P.zero
    for _ in range(q):
        a,b=(1-t*t)*a-2*t*b,2*t*a+(1-t*t)*b
    D=(1+t*t)**(4-q)
    return a*D,b*D if k>=0 else -b*D
SS=[trig(k)[1] for k in (-4,-2,0,2,4)]
CC=[trig(k)[0] for k in (-4,-2,0,2,4)]
sz=[4*trig(k)[1]**2 for k in (1,2,3)]+[T*T]
rbound=sp.Rational(33,500)
factors={}
def possible(f):
    """Descartes on t=33*x/(500*(1+x)); overinclusive across the open interval."""
    key=tuple(sorted(f.terms()))
    if key not in factors:
        d=f.degree()
        c=[0]*(d+1)
        for (i,),a in f.items():
            c[i]=a
        l=lcm(*[int(getattr(a,"denominator",1)) for a in c])
        v=[int(a*l)*33**i*500**(d-i) for i,a in enumerate(c)]
        q=[sum(v[i]*comb(d-i,j-i) for i in range(j+1)) for j in range(d+1)]
        factors[key]=min(q)<0<max(q)
    return factors[key]
@lru_cache(maxsize=65536)
def clean(g):
    for p in (t,1+t*t,1-t,1+t):
        while g and not g.rem(p): g=g.exquo(p)
    return g
def nonzero_factors(g):
    if not g or g.degree()<=0 or not possible(g): return []
    return [f for f,_ in g.factor_list()[1] if f!=t and f!=1+t*t and possible(f)]

HITS=[(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,1),(2,2),(3,2),(4,3)]

def oldeq(k,j,Num,Den):
    # h=N/D. D nonzero in the open phase interval.
    return (5*T*T/4+SS[k]*T-sz[j])*Den*Den+T*T*Num*Num-2*CC[k]*T*Num*Den

def relevant(g):
    g=clean(g)
    assert g
    ans=[]
    for f in nonzero_factors(g):
        # Use exact Sturm counting after the safe quick Descartes gate.
        if sp.Poly(f.as_expr()).count_roots(0,rbound):
            ans.append(f.monic())
    return ans

def h_2old():
    roots=defaultdict(set)
    rows=0
    for k,j in HITS:
        for l,m in HITS:
            if not (k<l and j<m):
                continue
            rows+=1
            W=sz[j]-sz[m]+(SS[l]-SS[k])*T
            E=2*(CC[l]-CC[k])*T
            g=W if not E else oldeq(k,j,W,E)
            for f in relevant(g):
                roots[f].add((k,j,l,m))
    return rows,roots

def h_1old():
    roots=defaultdict(set)
    rows=0
    for k,j in HITS:
        for m in (1,2):
            # h=(1+S_m+sin gamma_k-S_j)/(2 cos gamma_k).
            Num=T*T+sz[m]+SS[k]*T-sz[j]
            Den=2*CC[k]*T
            g=T*T*Num*Num-(sz[m]-T*T/4)*Den*Den
            rows+=1
            for f in relevant(g): roots[f].add((k,j,'old',m))
        for l in range(5):
            if l==k: continue
            Num=T+SS[l]
            Den=2*CC[l]
            g=oldeq(k,j,Num,Den)
            rows+=1
            for f in relevant(g): roots[f].add((k,j,'arc',l))
    return rows,roots

def summary(name,result):
    rows,roots=result
    counts=Counter(len(x) for x in roots.values())
    print(name, rows, len(roots),sum(map(len,roots.values())),sorted(counts.items()))
    # Also bound number of candidate phase rows with multiplicity.
    print("Sturm-weighted roots",sum(sp.Poly(f.as_expr()).count_roots(0,rbound)*len(x) for f,x in roots.items()))
    return set(roots)

from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<150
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
def ev(p,x):
    if not p:return Z
    a=Z
    for j in range(p.degree(),-1,-1):
        a=a*x+I.rat(p.get((j,),0))
    return a

class Alg:
    __slots__=('a','b')
    def __init__(self,a,b=P.zero):
        self.a=P(a).rem(F);self.b=P(b).rem(F)
    def __add__(a,b):return Alg(a.a+b.a,a.b+b.b)
    def __neg__(a):return Alg(-a.a,-a.b)
    def __sub__(a,b):return a+-b
    def __mul__(a,b):
        return Alg(a.a*b.a+H*a.b*b.b,a.a*b.b+a.b*b.a)
    def iv(a):return ev(a.a,TT)+ev(a.b,TT)*ZZ
    def zero(a):
        if not a.a and (not a.b or not H):return True
        if (a.a*a.a-H*a.b*a.b).rem(F):return False
        av=ev(a.a,TT);bv=ev(a.b,TT)*ZZ
        a0=(av+bv).zero()
        a1=(av-bv).zero()
        assert a0!=a1
        return a0

def inv(p):
    s,_,g=p.gcdex(F)
    assert g==P.one and (s*p).rem(F)==P.one
    return s.rem(F)

def compile_geometry(f,tr,row):
    global F,H,TT,ZZ
    F=f
    lo,hi=tr
    TT=I(I.rat(lo).lo,I.rat(hi).hi)
    IT=inv(T)
    sn=[(p*IT).rem(F) for p in SS]
    cs=[(p*IT).rem(F) for p in CC]
    old=[(p*IT*IT).rem(F) for p in sz]
    assert TT.lo>0
    angle=sn[4]-P(QQ(1,2))
    if not angle or ev(angle,TT).lo>=0:return
    k,j,l,m=row
    H=P.zero
    sign=(0,)
    if l=='old':
        h0=(P.one+old[m]+sn[k]-old[j])*inv(2*cs[k])
        hb=P.zero
    elif l=='arc':
        h0=(P.one+sn[m])*inv(2*cs[m])
        hb=P.zero
    elif CC[l]==CC[k]:
        H=(old[j]-(P(QQ(1,2))+sn[k])**2).rem(F)
        hb=P.one
        h0=cs[k]
        v=ev(H,TT)
        if v.hi<0:return
        sign=(-1,1) if H else (0,)
    else:
        h0=(old[j]-old[m]+sn[l]-sn[k])*inv(2*(cs[l]-cs[k]))
        hb=P.zero
    c1,s1=map(lambda x:Alg(x*IT),trig(1))
    aa=[tuple(Alg(x*IT) for x in trig(i)) for i in (-3,-1,1,3)]
    def rotate(x,y):return c1*x-s1*y,s1*x+c1*y
    for s in sign:
        ZZ=Z if s==0 else (ev(H,TT).sqrt() if s>0 else -ev(H,TT).sqrt())
        h=Alg(h0,hb)
        if h.iv().hi<=0 or h.zero():continue
        subr=h*h-Alg(QQ(3,4))
        if subr.iv().lo>=0 or subr.zero():continue
        e=rotate(h,Alg(QQ(-1,2)))
        g=rotate(h,Alg(QQ(1,2)))
        side1=cross(aa[0],e);side2=cross(aa[3],g)
        if side1.zero() or side1.iv().lo>=0 or side2.zero() or side2.iv().hi<=0:continue
        refs=[(Alg(0),Alg(0)),*aa,e,g]
        ds=[[norms(sub(a,b)) for b in refs] for a in refs]
        dsi=[[a.iv() for a in b] for b in ds]
        if any(dsi[i][j].lo>Q or ds[i][j].zero() for i in range(7) for j in range(i)): continue
        Fv=[Alg(QQ(5,4)+z)+h*h-Alg(2*w)*h for z,w in zip(sn,cs)]
        FF=[x.iv() for x in Fv]
        if any(a.lo>=b.hi or (Fv[i]-Fv[i+1]).zero() for i,(a,b) in enumerate(zip(FF,FF[1:]))):continue
        if not (Fv[k]-Alg(old[j])).zero():continue
        if isinstance(l,int) and not (Fv[l]-Alg(old[m])).zero():continue
        if l=='old' and not (ds[5][0]-Alg(old[m])).zero():continue
        if l=='arc' and not (ds[5][0]-Fv[m]).zero():continue
        asi=[(a.iv(),b.iv()) for a,b in refs]
        if any(cross(sub(refs[j],refs[i]),sub(refs[k],refs[i])).zero() for i,j,k in combinations(range(7),3)):continue
        yield refs,asi,[Alg(a) for a in old],ds,dsi

def new_pool(ref,ar,ol,ds):
    oi=[x.iv() for x in ol]
    eq=[[[None]*4 for _ in ar] for _ in ar]
    beq={}
    def eqo(k,e,d):
        a=eq[k][e][d]
        if a is None:
            a=(ds[k][e]-ol[d]).zero();eq[k][e][d]=a
        return a
    def eqb(k,e,f):
        key=(k,min(e,f),max(e,f))
        if key not in beq:beq[key]=(ds[k][e]-ds[k][f]).zero()
        return beq[key]
    def signok(k,a,b,c,pos):
        v=cross(sub(ref[b],ref[a]),sub(ref[k],ref[c]))
        si=v.iv()
        if pos and si.hi<0 or not pos and si.lo>0:return False
        if pos and si.lo>=0 or not pos and si.hi<=0:return True
        assert v.zero()
        return True
    def no_ref(B,rule):
        return not any(in_box(B,A) and rule(k) for k,A in enumerate(ar))
    for a,b in combinations(range(7),2):
        v=sub(ar[b],ar[a])
        vv=sqnorm(v)
        jp=turn(v)
        e=sqnorm(ar[b])-sqnorm(ar[a])
        for d,k in product(range(4),repeat=2):
            w=(oi[d]-oi[k]+vv)/(TWO*vv)
            r=(oi[d]-w.sq()*vv)/vv
            if r.hi<0:continue
            foot=add(ar[a],mul(w,v)); growth=mul(r.sqrt(),jp)
            for pos,B in [(True,add(foot,growth)),(False,sub(foot,growth))]:
                if no_ref(B,lambda c:eqo(c,a,d) and eqo(c,b,k) and signok(c,a,b,a,pos)):yield B
        for c in range(7):
            if c in (a,b):continue
            w=(e-HALF*FOUR*dot(v,ar[c]))/(TWO*vv)
            foot=add(ar[c],mul(w,v))
            for d in range(4):
                r=(oi[d]-w.sq()*vv)/vv
                if r.hi<0:continue
                growth=mul(r.sqrt(),jp)
                for pos,B in [(True,add(foot,growth)),(False,sub(foot,growth))]:
                    if no_ref(B,lambda k:eqo(k,c,d) and eqb(k,a,b) and signok(k,a,b,c,pos)):yield B
    def bis(a,b,c,d):
        v=sub(ar[b],ar[a]);w=sub(ar[d],ar[c])
        det=cross(v,w)
        if det.zero():
            ex=cross(sub(ref[b],ref[a]),sub(ref[d],ref[c]))
            assert ex.zero()
            return
        k=HALF*(sqnorm(ar[b])-sqnorm(ar[a]))
        l=HALF*(sqnorm(ar[d])-sqnorm(ar[c]))
        B=((k*w[1]-l*v[1])/det,(v[0]*l-w[0]*k)/det)
        if no_ref(B,lambda x:eqb(x,a,b) and eqb(x,c,d)):yield B
    for a,b,c in combinations(range(7),3):yield from bis(a,b,a,c)
    for a,b,c,d in combinations(range(7),4):
        for x,y,z,w in [(a,b,c,d),(a,c,b,d),(a,d,b,c)]:yield from bis(x,y,z,w)

def groups(data):
    ans=[]
    for a,flag in sorted(data,key=lambda x:(x[0].lo,x[0].hi,x[1])):
        if ans and ans[-1][0].ov(a):
            b,c=ans.pop();ans.append((a.join(b),c or flag))
        else: ans.append((a,flag))
    return ans

def assigned(iar,L):
    # Count possible FOUR-ANCHOR label tuples, hence possible additional points.
    _,a0,a1,a2,a3,p,q=iar
    s=a2[1];v=a3[1];k=a1[0]-a0[0]
    cap=0
    pair={(i,j):(a+b,a-b) for i,a in enumerate(L) for j,b in enumerate(L)}
    for i,j,k0,l in product(range(len(L)),repeat=4):
        A,B=pair[i,l]
        C,D=pair[j,k0]
        if not (s*B-v*D).zero():continue
        x=(A-C)/(FOUR*k)
        y=D/(FOUR*s)
        r=HALF*C-ONE+TWO*x*a1[0]
        if r.lo>=Q or r.hi<=0 or not r.ov(sqnorm((x,y))):continue
        if not any(r.ov(w) for w in L):continue
        if not all(any(dists((x,y),e).ov(w) for w in L) for e in (p,q)):continue
        cap+=1
    return cap

def extend_model(args):
    ref,ar,ol,ds,dsi=args
    known=[(dsi[i][j],True) for i in range(7) for j in range(i)]
    free=[]
    good=0
    for B in new_pool(ref,ar,ol,ds):
        d=[dists(B,e) for e in ar]
        if d[0].lo>=Q or any(x.lo>Q for x in d):continue
        G=groups(known+[(x,False) for x in d])
        if len(G)>8:continue
        assert all(x.lo>0 for x in d)
        good+=1
        free.extend((x,False) for x in d)
    if not good:return (0,0,0,0)
    G=groups(known+free)
    fixed=[x for x,b in G if b]
    assert len(fixed)<=8
    boxes=[x for x,b in G]
    cap=0;checked=0
    for C in combinations_with_replacement(range(len(G)),8-len(fixed)):
        pal=fixed+[boxes[i] for i in C]
        checked+=1
        cap=max(cap,assigned(ar,pal))
    # Also account for a palette seen by the seven references alone.
    cap=max(cap,assigned(ar,fixed))
    return good,len(G),checked,cap

def main():
    co=Counter()
    for _,d in (h_2old(),h_1old()):
        for f,rows in sorted(d.items(),key=lambda x:str(x[0])):
            for (lo,hi),_ in sp.Poly(f.as_expr()).intervals(eps=sp.Rational(1,10**42)):
                if hi<=0 or lo>=rbound:continue
                for row in sorted(rows):
                    co['phase']+=1
                    for args in compile_geometry(f,(lo,hi),row):
                        co['geometry']+=1
                        verdict=extend_model(args)
                        co[verdict]+=1
                        print("choice",row,verdict,flush=True)
    assert co['phase']==60 and co['geometry']==26
    assert sum(co[k] for k in co if isinstance(k,tuple))==26
    assert max(k[3] for k in co if isinstance(k,tuple))<=1
    print(sorted(co.items(),key=str))
if __name__=='__main__':main()
