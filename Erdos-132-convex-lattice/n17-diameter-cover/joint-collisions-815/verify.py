from fractions import Fraction as F
from math import isqrt
W=2**60
class I:
    def __init__(self,l,h):self.l=int(l);self.h=int(h);assert self.l<=self.h
    def __repr__(self):return f"[{self.l},{self.h}]"
    def __add__(self,o):o=iv(o);return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,o):return self+-iv(o)
    def __rsub__(self,o):return iv(o)+-self
    def __mul__(self,o):
        o=iv(o);a=[x*y for x in (self.l,self.h) for y in (o.l,o.h)]
        return I(min(a)//W, -((-max(a))//W))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=iv(o)
        if o.h<0:return (-self)/(-o)
        assert o.l>0
        a=[(x*W,y) for x in (self.l,self.h) for y in (o.l,o.h)]
        return I(min(x//y for x,y in a), max(-((-x)//y) for x,y in a))
    def __rtruediv__(self,o):return iv(o)/self
    def mid(self):return (self.l+self.h)//2
    def sq(self):
        a=[self.l**2,self.h**2];return I(0 if self.l<=0<=self.h else min(a)//W,-((-max(a))//W))
    def root(self):
        if self.h<0:return None
        return I(isqrt(max(0,self.l)*W),isqrt(self.h*W)+1)
    def hit(self,o):
        o=iv(o);return self.l<=o.h and o.l<=self.h
    def meet(self,o):
        if not self.hit(o):return None
        return I(max(self.l,o.l),min(self.h,o.h))
def iv(v):
    if isinstance(v,I):return v
    v=F(v);return I(v.numerator*W//v.denominator,-((-v.numerator*W)//v.denominator))
def cover(a,b):return I(iv(F(a)).l,iv(F(b)).h)
from itertools import combinations
import sympy as S
x,q=S.symbols('x q')
H=4-x*x
Z=[1+q*q+x*q,H,q*q*H,1+q*q+(x**3-3*x)*q,x*x*H,q*q*x*x*H,1+q*q+(x**5-5*x**3+5*x)*q]
edges=[(0,4),(3,4),(3,5),(1,3),(1,5),(1,6),(2,6),(4,6),(5,6)]
curves=[]
for i,j in edges:
    if (i,j)==(1,5):f=q*x-1
    else:
        ff=S.factor_list(Z[i]-Z[j])[1]
        assert len(ff)==1 and ff[0][1]==1
        f=ff[0][0]
    assert S.rem(Z[i]-Z[j],f,q)==0
    if (i,j)==(1,5):assert S.expand((Z[i]-Z[j])-(4-x*x)*(1-q*x)*(1+q*x))==0
    curves.append(f)
def horner(c,x):
    v=iv(0)
    for y in c:v=v*x+y
    return v
def coeffs(poly,h,xx):
    P=S.Poly(poly,q)
    P=S.Poly(sum(S.rem(v,h,x)*q**j[0] for j,v in P.terms()),q)
    assert not P.is_zero
    for k in (0,1): # q=0,1 not in our open asymmetric parameter range
        while S.rem(P,S.Poly(q-k,q)).is_zero:P=S.div(P,S.Poly(q-k,q))[0]
    return [horner([iv(F(c)) for c in S.Poly(v,x).all_coeffs()],xx) for v in P.all_coeffs()]
def squares(xx,qq):
    h=4-xx.sq();a=xx.sq()*h;d=1+qq.sq()+xx*qq
    t=d-qq*xx*h;C=t-qq*xx*h*(xx.sq()-2)
    return [d,h,qq.sq()*h,t,a,qq.sq()*a,C]
def order(vals):
    d,a,b,t,A,B,C=vals
    return all(v.l<=d.h and (v.l<=C.h or v.hit(t) or v.hit(d)) for v in (a,b,A,B))
def enumerate_shapes():
    out={};nbase=0
    for i,j in combinations(range(len(curves)),2):
        f,g=curves[i],curves[j];rr=S.resultant(f,g,q)
        assert rr!=0
        for h,pow0 in S.factor_list(rr)[1]:
            if h in (x-2,x*x-x-1):continue
            for (lo,hi),m in S.intervals(h,eps=S.Rational(1,2**80),inf=S.Rational(8,5),sup=2):
                xx=cover(lo,hi)
                if (xx.sq()-xx-1).h<=0:continue
                assert xx.h<2*W and (xx.sq()-xx-1).l>0
                nbase+=1;F1,F2=coeffs(f,h,xx),coeffs(g,h,xx)
                def rec(qq):
                    if not horner(F1,qq).hit(0) or not horner(F2,qq).hit(0):return
                    if not order(squares(xx,qq)):return
                    if qq.h-qq.l>2**14:
                        t=qq.mid();rec(I(qq.l,t));rec(I(t,qq.h));return
                    key=(str(h),xx.l,xx.h)
                    # Combine *all* q boxes for this h/root, even if separated.
                    if key in out:
                        old=out[key][1];qq=I(min(old.l,qq.l),max(old.h,qq.h))
                    out[key]=(xx,qq)
                rec(I(0,W))
    assert len(out)==4
    print("resultant pairs:",len(list(combinations(edges,2))),"root fibers in range:",nbase)
    for k,(xx,qq) in sorted(out.items(),key=lambda t:t[1][0].l):
        assert qq.h-qq.l<=2**17
        vals=squares(xx,qq);groups=[]
        for n,v in enumerate(vals):
            g=[z for z in groups if any(vals[j].hit(v) for j in z)]
            assert len(g)<=1
            if g:g[0].append(n)
            else:groups.append([n])
        print("x-factor",k[0],"x",xx,"q",qq,"label groups",groups)
    return sorted(out.values(),key=lambda t:t[0].l)
from itertools import product
def plus(A,B):return tuple(x+y for x,y in zip(A,B))
def minus(A,B):return tuple(x-y for x,y in zip(A,B))
def scale(k,A):return tuple(k*x for x in A)
def dot(A,B):return sum(a*b for a,b in zip(A,B))
def norm(A):return sum(x.sq() for x in A)
def det(A,B):return A[0]*B[1]-A[1]*B[0]
def cmul(A,B):return (A[0]*B[0]-A[1]*B[1],A[0]*B[1]+A[1]*B[0])
def cis(t):
    k=t.sq();return ((1-k)/(1+k),2*t/(1+k))
def subtest(lam,qq):
    raw=squares(lam,qq)
    ds,a,b,t,A,B,C=raw
    if A.hit(ds):
        assert not A.hit(t)
        # A=d because A>C and A cannot equal t or exceed d; the fourth-place lemma applies.
        assert A.l>C.h and 4*ds.l-C.h>4*t.h and B.h<t.l
        assert lam.l*3>5*W and lam.h*10<19*W
        print("four-label box: one-circle cap and forbidden ratio")
        return
    pal=[]
    for v in raw:
        if not any(v.hit(k) for k in pal):pal.append(v)
    assert len(pal)==5
    # d=1 normalizes the anchor construction. Each group separated from the
    # others supplies one of the five label values on any <=5-label realization.
    pal=[v/ds for v in pal]
    s=(4-lam.sq()).root()
    x=s/(2*qq+lam);y=qq*s/(2+qq*lam)
    z,w=cis(x),cis(y)
    sites=[(iv(1),iv(0)),(iv(0),iv(0)),z];st=z
    for k in [w,z,w]:
        st=scale(-1,cmul(st,k));sites.append(plus(sites[-1],st))
    assert len(sites)==6
    # L3 <=5 L2 <=15 L1 and L3 >= smallest old because at most two labels
    # may precede all five knowns. Least length >= minimum old length/15.
    m=min(v.l for v in pal)//225
    assert m>0
    unit=I(m,W);places=[]
    B0=I(-W,W)
    def save(pt):
        pt=tuple(d.meet(B0) for d in pt)
        if any(d is None for d in pt):return
        dists=[norm(minus(pt,a)).meet(unit) for a in sites]
        if any(d is None for d in dists):return
        unknown=[v for v in dists if not any(v.hit(h) for h in pal)]
        boxes=[(unit,unit)]
        for v in unknown:
            nb=[]
            for U,V in boxes:
                for a,b in ((U.meet(v),V),(U,V.meet(v))):
                    if a is not None and b is not None and a.l<=b.h:
                        nb.append((a,b))
            boxes=nb
            if not boxes:return
        seen=set()
        for U,V in boxes:
            key=(U.l,U.h,V.l,V.h)
            if key not in seen:places.append((pt,U,V));seen.add(key)
    for i,j in combinations(range(6),2):
        dij=minus(sites[j],sites[i]);dd=norm(dij);assert dd.l>0
        for R,S0 in product(pal,repeat=2):
            g=(R-S0+dd)/(2*dd);h=(R/dd-g.sq()).root()
            if h is None:continue
            base=plus(sites[i],scale(g,dij));off=scale(h,(-dij[1],dij[0]))
            save(plus(base,off));save(minus(base,off))
    for i,j,k in combinations(range(6),3):
        u,v=minus(sites[j],sites[i]),minus(sites[k],sites[i])
        dd=2*det(u,v);assert not dd.hit(0)
        a,b=norm(u),norm(v)
        cp=((a*v[1]-b*u[1])/dd,(b*u[0]-a*v[0])/dd)
        save(plus(sites[i],cp))
    def compatible(i,j):
        p,U,V=places[i];r,F0,G=places[j]
        a=U.meet(F0);b=V.meet(G)
        if a is None or b is None or a.l>b.h:return False
        d=norm(minus(p,r))
        return d.h>=m and (d.h>W or any(d.hit(l) for l in [*pal,a,b]))
    n=len(places);neighbors=[set() for _ in places]
    for i,j in combinations(range(n),2):
        if compatible(i,j):neighbors[i].add(j)
    def exists(k,V):
        if k==0:return True
        for jj,i in enumerate(V):
            if len(V)-jj<k:break
            if exists(k-1,[v for v in V[jj+1:] if v in neighbors[i]]):return True
        return False
    maxbelow=next((k-1 for k in range(1,8) if not exists(k,list(range(n)))),7)
    print("five-label box:",n,"formal site/palette descriptions,",sum(map(len,neighbors)),"edges; maximum clique (capped at seven)",maxbelow)
    assert maxbelow<7
for box in enumerate_shapes():subtest(*box)
