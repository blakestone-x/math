#!/usr/bin/env python3
"""Exclude all 53 periodic alternating (4,2) phase-chart boxes."""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
from pathlib import Path
import sympy as S

base=Path(__file__).resolve().parents[1]/"forest-seven-edge-four-plus-two-periodic-census"/"verify.py"
spec=spec_from_file_location("f42_periodic_census",base)
census=module_from_spec(spec)
spec.loader.exec_module(census)
t,coord,dist,sub,scale0,powers,phase_data,bracket,printbox=(
    census.t,census.coord,census.dist,census.sub,census.scale0,census.powers,
    census.phase_data,census.bracket,census.printbox)

from fractions import Fraction as Q
from functools import lru_cache
def qr(x):return Q(int(S.numer(x)),int(S.denom(x)))
class Context:
    def __init__(self,p,box):
        self.p=p
        assert p.LC()==1
        self.M=tuple(qr(p.nth(i)) for i in range(p.degree()+1))
        self.n=p.degree()
        self.box=tuple(qr(q) for q in box)
        a,b=self.box
        assert (horner(self.M,a)*horner(self.M,b)<0) if a<b else not horner(self.M,a)
        self.den={}
        self.sgn={}
        self.xyz={}
    def poly(self,a):return F(self,a)
    def mk(self,a=0,b=0):return E(self,a,b)
    def invden(self,d):
        if d not in self.den:
            dd=S.invert(S.Poly(2*(1+t*t)**d,t,domain=S.QQ),self.p)
            assert (dd*S.Poly(2*(1+t*t)**d,t,domain=S.QQ)).rem(self.p).as_expr()==1
            self.den[d]=self.poly(tuple(qr(dd.nth(i)) for i in range(self.n)))
        return self.den[d]
    def eval_L(self,f,imag=False):
        key=f,imag
        if key not in self.xyz:
            if not f:return self.mk()
            d=max(abs(k) for k,j in f.d)
            A,B=([0]*(2*d+1),[0]*(2*d+1))
            for (k,j),v in f.d.items():
                a,b=powers(d,k)
                for i,(u,w) in enumerate(zip(a,b)):
                    A[i]+=(2-j)*v*(w if imag else u)
                    if j:B[i]+=v*(u if imag else -w)
            x,y=self.poly(A),self.poly(B)
            d0=self.invden(d)
            self.xyz[key]=self.mk(x*d0,y*d0)
        return self.xyz[key]
    def real_sign(self,f):
        key=f.a
        if key in self.sgn:return self.sgn[key]
        if not f:return 0
        if not self.box[0]<self.box[1]:
            x=horner(f.a,self.box[0])
            assert x
            return 1 if x>0 else -1
        for _ in range(100):
            a,b=self.box
            lo=hi=Q(0)
            for c in reversed(f.a):
                lo,hi=min(lo*a,lo*b)+c,max(hi*a,hi*b)+c
            if lo>0 or hi<0:
                ans=1 if lo>0 else -1
                self.sgn[key]=ans;return ans
            m=(a+b)/2
            z=horner(self.M,m)
            if not z:
                self.box=(m,m)
                return self.real_sign(f)
            x=horner(self.M,a)
            self.box=(a,m) if x*z<0 else (m,b)
        raise AssertionError(("unresolved embedding sign",self.p,f.a))

def horner(a,x):
    out=Q(0)
    for c in reversed(a):out=out*x+c
    return out
def cv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:c[i+j]+=x*y
    return c

class F:
    def __init__(self,ctx,a):
        self.ctx=ctx
        a=list(a) if isinstance(a,(tuple,list)) else [Q(a)]
        n=ctx.n;M=ctx.M
        while len(a)>n:
            v=a.pop()
            if v:
                off=len(a)-n
                for j in range(n):
                    if M[j]:a[off+j]-=M[j]*v
        self.a=tuple(a+[0]*(n-len(a)))
    def cast(self,b):
        if isinstance(b,F):assert self.ctx is b.ctx;return b
        return F(self.ctx,b)
    def __add__(self,b):
        b=self.cast(b);return F(self.ctx,tuple(x+y for x,y in zip(self.a,b.a)))
    __radd__=__add__
    def __neg__(self):return F(self.ctx,tuple(-x for x in self.a))
    def __sub__(self,b):return self+(-self.cast(b))
    def __rsub__(self,b):return self.cast(b)+(-self)
    def __mul__(self,b):return F(self.ctx,cv(self.a,self.cast(b).a))
    __rmul__=__mul__
    def __bool__(self):return any(self.a)
    def sgn(self):return self.ctx.real_sign(self)

class E:
    def __init__(self,ctx,a=0,b=0):
        self.ctx=ctx
        self.a=a if isinstance(a,F) else F(ctx,a)
        self.b=b if isinstance(b,F) else F(ctx,b)
    def cast(self,c):
        if isinstance(c,E):assert self.ctx is c.ctx;return c
        return E(self.ctx,c)
    def __add__(self,b):
        b=self.cast(b)
        return E(self.ctx,self.a+b.a,self.b+b.b)
    __radd__=__add__
    def __neg__(self):return E(self.ctx,-self.a,-self.b)
    def __sub__(self,b):return self+(-self.cast(b))
    def __rsub__(self,b):return self.cast(b)+(-self)
    def __mul__(self,b):
        b=self.cast(b)
        return E(self.ctx,self.a*b.a+3*self.b*b.b,self.a*b.b+self.b*b.a)
    __rmul__=__mul__
    def sgn(self):
        a,b=self.a.sgn(),self.b.sgn()
        if not a:return b
        if not b or a==b:return a
        n=self.a*self.a-3*self.b*self.b
        return a*n.sgn()
    def __eq__(self,o):return (self-o).sgn()==0

def realdist(a,b):
    x,y=sub(a,b);return x*x+y*y
def zeropoint(P):
    return all(u==0 for u in P)
def uniq(a):
    b=[]
    for x in a:
        if x not in b:b.append(x)
    return b
def basis(Q,J):
    a,b,c=[Q[j] for j in J]
    r=2*(a[0]-b[0]);s=2*(a[1]-b[1]);u=2*(a[0]-c[0]);v=2*(a[1]-c[1])
    d=r*v-s*u
    return r,s,u,v,d,realdist(a,(0,0))-realdist(b,(0,0)),realdist(a,(0,0))-realdist(c,(0,0))

def max_compatible(pts,pal,limit):
    def novel_join(X,Y):
        out=X.copy()
        for r,s in Y:
            if not any(r*b==a*s for a,b in out):out.append((r,s))
        return out
    pair={}
    init=[[(r,d*d) for r in ls] for n,d,ls in pts]
    for i,j in combinations(range(len(pts)),2):
        (a,d,_),(b,e,_)=(pts[i],pts[j])
        numerator=realdist(scale0(a,e),scale0(b,d))
        denom=d*d*e*e
        if numerator.sgn()<=0 or (numerator-4*denom).sgn()>0:continue
        unit=int(numerator==4*denom)
        novel=[] if unit or any(numerator==r*denom for r in pal) else [(numerator,denom)]
        if len(novel_join(novel_join(init[i],init[j]),novel))<=limit:
            pair[i,j]=(novel,unit)
    best=0
    def walk(included,todo,common,units):
        nonlocal best
        best=max(best,len(included))
        for j in todo:
            ee=novel_join(common,init[j]);uu=units
            for i in included:
                if (i,j) not in pair:break
                v,w=pair[i,j]
                ee=novel_join(ee,v);uu+=w
            else:
                if len(ee)<=limit and uu<=3:
                    walk(included+[j],[i for i in todo if i>j],ee,uu)
    walk([],list(range(len(pts))),[],0)
    return len(pair),best
def verify_phase(ex,q,box,face,matching,meta):
    C=Context(q,box)
    t0=C.mk(C.poly((0,1)))
    if (t0*t0-4*t0+1).sgn()<=0:return ("outside aperture",)
    raw=coord(ex)
    assert all(a.b()==a and b.b()==-b for a,b in raw)
    Q=[(C.eval_L(a),C.eval_L(b,True)) for a,b in raw]
    for i,j in combinations(range(8),2):
        f=dist(raw[i],raw[j]); r=realdist(Q[i],Q[j])
        if f==4:
            assert r==4;continue
        if r.sgn()<=0 or (r-4).sgn()>=0:return ("invalid core radius",)
    if any(basis(Q,J)[4]==0 for J in combinations(range(8),3)):
        return ("collinear core",)
    pal=uniq([realdist(Q[i],Q[j]) for i,j in combinations(range(8),2)
              if dist(raw[i],raw[j])!=4])
    used=len(pal);h=7-used
    assert 5<=used<=6,(ex,q,used)
    if not face:assert used==6
    if face:
        n=2*h+3
        pool=((J,v,True) for J in combinations(range(n),3) for v in product(pal,repeat=3))
        cpool=((J,(C.mk(0),)*3,False) for J in combinations(range(n),3))
        rc=list(pool)+list(cpool)
    else:
        rc=[(J,tuple(C.eval_L(q0) for q0 in L),is_known) for J,L,is_known in (meta[i] for i in matching)]
    B={J:basis(Q,J) for J,_,_ in rc}
    ways=Counter(); pts=[]
    for J,(a,b,c),know in rc:
        X,Y,U,V,d,g,k=B[J]
        e=b-a+g;f=c-a+k
        n=(V*e-Y*f,X*f-U*e)
        ds=[realdist(n,scale0(v,d)) for v in Q]
        sq=d*d
        if know and ds[J[0]]!=a*sq:
            ways["absolute radius"]+=1;continue
        if any(r.sgn()<=0 or (4*sq-r).sgn()<=0 for r in ds):
            ways["zero, unit or long radius"]+=1;continue
        seen=[x*sq for x in pal]
        novel=uniq([q for q in ds if q not in seen])
        if len(novel)>h:
            ways["too many novel"]+=1;continue
        if any(zeropoint(sub(scale0(n,g),scale0(v,d))) for v,g,ls in pts):
            ways["duplicate recipe"]+=1;continue
        pts.append((n,d,novel))
        ways["accepted unique"]+=1
    assert sum(ways.values())==len(rc)
    e,k=max_compatible(pts,pal,h)
    return (used,len(rc),len(pts),e,k,tuple(sorted(ways.items())))


def main():
    for ex in ((0,3),(1,4)):
        first,other,bad,stat,hi0,matches,meta=phase_data(ex,True)
        c=Counter();ff=[]
        for q in (*hi0,*sorted(bad,key=str)):
            is_face=q in bad
            for box in bracket(q):
                r=verify_phase(ex,q,box,is_face,sorted(matches[q]),meta)
                assert isinstance(r[0],int) and r[4]<6,(ex,q,box,r)
                if is_face:
                    ff.append((r[2],r[3],r[4]))
                    print("exceptional",ex,printbox(box),r,flush=True)
                else:
                    c[r[2]]+=1
                    print("regular",ex,printbox(box),r[:5],flush=True)
        assert sorted(c.items())==([(0,15),(1,2),(3,1)] if ex==(0,3) else [(0,23),(1,7),(3,1)])
        assert ff==[(7,3 if ex==(0,3) else 5,3),(1,0,1)]
        print("chart",ex,"regular point-count histogram:",sorted(c.items()),
              "face configurations:",ff,flush=True)
    print("both periodic alternating (4,2) charts excluded at N17")
if __name__=="__main__":main()
