#!/usr/bin/env python3
# Exact crossing-profile exclusion for the (a,a,2a) angle shape.
from itertools import combinations,product,chain
from collections import Counter,defaultdict
from functools import lru_cache
import sympy as S
vb=S.symbols('b')
P=lambda x:S.Poly(x,vb,domain=S.ZZ)
z0,z1=P(0),P(1)
b=P(vb)
w=(1+2*b,-4*b*(1+b),2*b*(1+2*b),-z1)
k=2*(1-b)
g=1-b*b
L=(None,2-2*b,4-4*b*b,2-8*b**3+6*b,16*b*b-16*b**4,z1)
# Ground interval overestimate: 24/25<cos(pi/12), e.g. (24/25)^2<(2+sqrt(3))/4.
lo,hi=S.Rational(24,25),S.Integer(1)
@lru_cache(None)
def count(f):return f.count_roots(lo,hi)
def strip(f,ban):
    if not f:return f
    while True:
        r=f.gcd(ban)
        if r.degree()==0:return f.primitive()[1]
        f=f.exquo(r)
def pair(a,d):return a[0]+d[0],a[1]+d[1]
def neg(a):return -a[0],-a[1]
def mul(f,a):return f*a[0],f*a[1]
def sub(a,d):return pair(a,neg(d))
def sq(a):return a[0]*a[0],2*a[0]*a[1],a[1]*a[1]
def quadratic(x,y,e):return tuple(g*a+c-d for a,c,d in zip(sq(x),sq(y),e))
def filt(Q):return tuple(Q[:1+max([i for i,v in enumerate(Q) if v] or [-1])])
def res(F,H):
    if len(F)<len(H):return res(H,F)
    if not H:return z0
    if len(H)==1:return H[0]**(len(F)-1)
    if len(F)==2:return F[1]*H[0]-H[1]*F[0]
    if len(H)==2:return F[0]*H[1]*H[1]-F[1]*H[0]*H[1]+F[2]*H[0]*H[0]
    c,p,a=F;f,q,d=H
    return (a*f-c*d)**2-(a*q-p*d)*(p*f-c*q)
def profiles():
    out=set()
    for positions in combinations(range(7),4):
        row=[]
        aa,nn=1,6
        for j in range(7):
            if j in positions:row.append(aa);aa+=1
            else:row.append(nn);nn+=1
        row.append(5)
        vv=[x for x in combinations(row,4) if 1<=sum(i<6 for i in x)<=2]
        for a in vv:
            for c in vv:
                p=sorted(set(i for i in a+c if i>=6))
                out.add(tuple(i if i<6 else 6+p.index(i) for i in a+c[::-1]))
    assert len(out)==9883
    return sorted(out)
def coeff(row):
    a=(z0,z0,z0);a=list(a); v=z0
    for i,x in enumerate(row):
        if x<6:v-=w[i]*L[x]
        else:a[x-6]=w[i]
    return a,v
def solve(row,details=False):
    x,y=row[:4],row[4:]
    n=max(row)-5
    p,R=coeff(x);q,T=coeff(y)
    Q=[]
    if n==3:
        for i,j in combinations(range(n),2):
            d=p[i]*q[j]-p[j]*q[i]
            # b=1 is outside the physical open interval, so strip that factor.
            if d and count(strip(d,b-1))==0:break
        else:raise ValueError(("no universal minor",row,p,q))
        l=3-i-j
        tau=(z0,d)
        nu=[None]*3
        nu[l]=tau
        nu[i]=(R*q[j]-p[j]*T,p[j]*q[l]-p[l]*q[j])
        nu[j]=(p[i]*T-R*q[i],p[l]*q[i]-p[i]*q[l])
    else:
        assert n==2
        d=p[0]
        assert d and count(strip(d,b-1))==0
        nu=[(R,-p[1]),(z0,d)]
        Q.append(filt((q[0]*R-d*T,-q[0]*p[1]+q[1]*d)))
    vv=lambda c:(d*L[c],z0) if c<6 else nu[c-6]
    def xyz(rr):
        A,B,C,_=map(vv,rr)
        E=sub(pair(A,C),mul(2*b,B))
        pp=sub(E,mul(k,A))
        yy=sub(sub(E,mul(k,B)),mul(b,pp))
        rh=mul(P(2),sub(E,(k*d,z0)))
        return pp,yy,rh
    xp,yp,rp=xyz(x);xq,yq,rq=xyz(y)
    D=2*k*d
    Q.extend(map(filt,(quadratic(xp,yp,(*mul(g*D,rp),z0)),quadratic(xq,yq,(*mul(g*D,rq),z0)),quadratic(sub(xp,xq),sub(yp,yq),(g*D*D,z0,z0)))))
    if details:return Q,(xp,yp,rp,xq,yq,rq,D,d,nu,tuple(map(vv,row)))
    ban=(b-1)*b*(b+1)*d
    conditions=[]
    for f in Q:
        if len(f)==1:conditions.append(f[0])
    for F,H in combinations([x for x in Q if x],2):
        if len(F)==len(H)==1:continue
        r=res(F,H)
        if r:conditions.append(r)
    if not conditions:return "ID",None
    G=None
    for z in conditions:
        z=strip(z,ban)
        G=z if G is None else G.gcd(z)
        if G.degree()==0:return "empty",G
    if not count(G):return 'no roots',G
    return 'phase',G

def roots(G):
    for F,_ in G.factor_list()[1]:
        for (aa,bb),_ in F.intervals(eps=S.Rational(1,10**9),inf=lo,sup=hi):
            yield F,aa,bb
def sgn(f,G,a,b):
    if not f:return 0
    if a==b:return S.sign(f.eval(a))
    for repeat in range(16):
        if f.eval(a)*f.eval(b)>0 and f.count_roots(a,b)==0:return S.sign(f.eval(a))
        a,b=G.refine_root(a,b,eps=(b-a)/16)
    raise ArithmeticError((f,a,b))
def make_field(G):
    from sympy.polys.polyclasses import ANP
    mod=G.set_domain(S.QQ).rep.to_list()
    def elt(x):
        if not isinstance(x,S.Poly):x=S.Poly(x,vb,domain=S.QQ)
        x=x.set_domain(S.QQ).rem(G)
        return ANP(x.rep.to_list(),mod,S.QQ)
    return elt
class QR:
    e=None; es=None; sf=None; el=None
    @classmethod
    def const(cls,a):
        return cls(a,0)
    def __init__(self,a,b):
        self.a=a if not isinstance(a,(int,S.Rational)) else self.el(a)
        self.b=b if not isinstance(b,(int,S.Rational)) else self.el(b)
    def cast(self,y):
        return y if isinstance(y,QR) else self.const(y)
    def __add__(self,y):
        y=self.cast(y)
        return QR(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return QR(-self.a,-self.b)
    def __sub__(self,y):return self+(-self.cast(y))
    def __rsub__(self,y):return self.cast(y)+(-self)
    def __mul__(self,y):
        y=self.cast(y)
        return QR(self.a*y.a+self.e*self.b*y.b,self.a*y.b+self.b*y.a)
    __rmul__=__mul__
    def __pow__(self,k):
        assert k==2
        return self*self
    def reciprocal(self):
        d=self.a*self.a-self.e*self.b*self.b
        if d:
            return QR(self.a/d,-self.b/d)
        assert self.sign() and self.a
        return self.const(self.el(1)/(2*self.a))
    def __truediv__(self,y):
        return self*self.cast(y).reciprocal()
    def sign(self):
        sa,sb=self.sf(self.a),self.sf(self.b)
        if not sb or not self.es:return sa
        if not sa or sa==sb:return sb
        ss=self.sf(self.a*self.a-self.e*self.b*self.b)
        return sa*ss
    def __eq__(self,y):
        d=self-y
        if not d.b or not d.es:return not d.a
        if not d.a or d.a*d.a!=d.e*d.b*d.b:return False
        return not d.sign()

def unique(L):
    out=[]
    for a in L:
        if a not in out:out.append(a)
    return out
def field_gcd(Q,el):
    f=None
    def trim(h):
        while h and not h[-1]:h.pop()
        return h
    def monic(h):return [a/h[-1] for a in h]
    def rem(u,v):
        r=u[:]
        while len(r)>=len(v) and r:
            tail=r[-1]/v[-1]
            k=len(r)-len(v)
            for i,c in enumerate(v):r[k+i]-=tail*c
            trim(r)
        return r
    for poly in Q:
        v=trim([el(c) for c in poly])
        if not v:continue
        if f is None:f=monic(v);continue
        while v:f,v=v,rem(f,v)
        f=monic(f)
        if len(f)==1:return f
    return f

def extension(V,L,G):
    assert len(L) in (7,8)
    gi=QR.const(G).reciprocal()
    dist=lambda a,c:(a[0]-c[0])**2+(a[1]-c[1])**2*gi
    zero=QR.const(0)
    outs=[]
    # Palette completely fixed: any one noncollinear reference triple suffices.
    # With seven known labels, either three known or three equal unknown.
    triples=[(0,1,2)] if len(L)==8 else combinations(range(7),3)
    for ids in triples:
        U,W,Z=map(V.__getitem__,ids)
        a,b=W[0]-U[0],(W[1]-U[1])*gi
        c,d=Z[0]-U[0],(Z[1]-U[1])*gi
        delta=2*(a*d-b*c)
        if delta==0:continue
        dinv=delta.reciprocal()
        A,B=dist(W,(zero,zero))-dist(U,(zero,zero)),dist(Z,(zero,zero))-dist(U,(zero,zero))
        palette=product(L,repeat=3)
        # Circumcenter: a deliberately overinclusive equal triple.
        if len(L)==7:palette=chain(palette,[(zero,zero,zero)])
        for l0,l1,l2 in palette:
            r=A+l0-l1;s=B+l0-l2
            Q=((r*d-b*s)*dinv,(a*s-r*c)*dinv)
            qdist=dist(Q,U)
            if l0!=0 and qdist!=l0:continue
            if Q in V or Q in outs:continue
            if not 0<dist(Q,(zero,zero)).sign():continue
            # The diameter center has already exactly its four designated neighbors.
            if (1-dist(Q,(zero,zero))).sign()<=0:continue
            dists=[dist(Q,U) for U in V]
            if any((1-e).sign()<0 for e in dists):continue
            if len(unique(e for e in dists if e not in L))>8-len(L):continue
            outs.append(Q)
    return len(outs)
def physical(row,GR):
    Q,ds=solve(row,True)
    xp,yp,rp,xq,yq,rq,D,d,nu,AR=ds
    out=[]; counts=Counter()
    for F,a,c in roots(GR):
        el=make_field(F)
        sgn0=lambda x:sgn(S.Poly.from_list(x.to_list(),vb,domain=S.QQ),F,a,c)
        if sgn0(el(1-L[4]))<=0:continue
        counts['short phase']+=1
        G=el(g)
        QR.el=staticmethod(el); QR.sf=staticmethod(sgn0)
        eq=field_gcd(Q,el)
        assert eq is not None,("free scalar",row,F)
        if len(eq)==1:continue
        counts["scalar equations"]+=1
        if len(eq)==2:
            QR.e=el(0); QR.es=0
            T=[QR.const(-eq[0])]
        else:
            assert len(eq)==3
            disc=eq[1]*eq[1]-4*eq[0]
            QR.e=disc; QR.es=sgn0(disc)
            if QR.es<0:continue
            T=[QR(-eq[1]/2,S.Rational(1,2))]
            if QR.es>0:T.append(QR(-eq[1]/2,S.Rational(-1,2)))
        for lam in T:
            counts['scalar roots']+=1
            ev=lambda v: lam*el(v[1])+el(v[0])
            vals=[ev(v)/el(d) for v in AR]
            R,S1=ev(rp)/el(D),ev(rq)/el(D)
            if R.sign()<=0 or S1.sign()<=0 or (1-R).sign()<=0 or (1-S1).sign()<=0:continue
            if any((vals[j+1]-vals[j]).sign()<=0 for j in (0,1,2)) or any((vals[j]-vals[j+1]).sign()<=0 for j in (4,5,6)):continue
            old=[QR.const(el(x)) for x in L[1:]]
            nv=[ev(v)/el(d) for v in nu]
            if any(x in old or x.sign()<=0 or (1-x).sign()<=0 for x in nv):continue
            if len(unique(nv))!=len(nv):continue
            cp,sp,cq,sq=[ev(v)/el(D) for v in (xp,yp,xq,yq)]
            c4=el(8*b**4-8*b*b+1);s4=el(8*b**3-4*b)
            if sp.sign()>=0 or (sq*c4-cq*(G*s4)).sign()<=0:continue
            PAL=unique(old+nv+[R,S1])
            if len(PAL)>8:continue
            counts['physical']+=1
            anchors=[(QR.const(el(z)),QR.const(el(u*g))) for z,u in [(z1,z0),(b,z1),(2*b*b-1,2*b),(8*b**4-8*b*b+1,8*b**3-4*b)]]
            refs=[(QR.const(0),QR.const(0)),*anchors,(cp,sp),(cq,sq)]
            result=extension(refs,PAL,G)
            out.append((F,a,c,len(PAL),len(nv),result))
    return out,counts
if __name__=='__main__':
    cc=Counter();types=Counter();detail=Counter();extrows=[]
    for ix,row in enumerate(profiles()):
        old=(sum(i<6 for i in row[:4]),sum(i<6 for i in row[4:]))
        status,GR=solve(row)
        cc[status]+=1;types[(old,status)]+=1
        if status=='ID':
            raise AssertionError(('unresolved family',row))
        elif status=='phase':
            val,stats=physical(row,GR);detail.update(stats)
            for F,a,c,nn,nv,ext in val:
                extrows.append((nn,nv,ext))
                print('support',row,'phase factor',F.as_expr(),'interval',a,c,'known labels',nn,'revealed novel',nv,'additional points',ext)
    assert cc=={'empty':8588,'no roots':934,'phase':361},cc
    assert detail=={'short phase':320,'scalar equations':319,'scalar roots':331,'physical':7},detail
    assert extrows==[(8,3,0)]*7,extrows
    for old in ((1,1),(1,2),(2,1),(2,2)):
        print('old counts',old,'constant/no-phase-root/specialized',tuple(types[(old,x)] for x in ('empty','no roots','phase')))
    print('all profiles',sum(cc.values()),'constant/no-phase-root/specialized',tuple(cc[x] for x in ('empty','no roots','phase')))
    print('short phase occurrences / scalar equations / real scalar roots / supports',*(detail[x] for x in ('short phase','scalar equations','scalar roots','physical')))
    print('extension rows',len(extrows),'eligible additional points',sum(a for _,_,a in extrows))
