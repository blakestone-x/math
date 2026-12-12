#!/usr/bin/env python3
# Exact phase projection: long middle, k3 shared one, balanced 2+2, zero contact.
from itertools import product,combinations
from collections import Counter
from pathlib import Path
import hashlib, json, subprocess
import sympy as S
lv,mv=S.symbols('l m')
p=lambda x:S.Poly(x,lv,mv,domain=S.ZZ)
l,m=p(lv),p(mv)
ZERO=p(0); ONE=p(1)
D=l*l-m*m
T=1-m*m
S1=l*l-1
h=2*(1-m)
L=(None,2*(D-m*S1-l*T),4*T,2*(D-m*S1+l*T),4*l*l*T,D)
W=(ONE,-l,l,-ONE)
U=(ONE,-m,-m,ONE)
def profiles():
    raw=subprocess.check_output(["node", str(Path(__file__).with_name("profiles.js")), "json"]).strip()
    assert hashlib.sha256(raw).hexdigest()=="793e0616179f856207a37e87f5f5007ccb6c87adef77b104b5ba811dbc2e9a2a"
    return json.loads(raw)
LO=S.Integer(1)
HI=S.Integer(3)
def row(arc,w,rad=0):
    C=[ZERO]*3
    B=ZERO
    for j,i in enumerate(arc):
        if i<6:B-=w[j]*L[i]
        else:C[i-6]+=w[j]
    if rad:
        B+=h*D
        if rad<6:B+=h*L[rad]
        else:C[rad-6]-=h
    return (C,B)
def co(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def rhs(X,Y,Z,A,B,C):
    a=co(Y,Z);b=co(Z,X);c=co(X,Y)
    return [x*A+y*B+z*C for x,y,z in zip(a,b,c)],dot(X,a)
def strip(f,ban):
    if not f:return f
    while 1:
        g=f.gcd(ban)
        if g.total_degree()==0:return f.primitive()[1]
        f=f.exquo(g)
def solve(ap,aq,r,s,branch):
    w,A=row(ap,W);x,B=row(aq,W)
    y,C=row(ap,U,r);z,E=row(aq,U,s)
    if branch:y,z=z,y;C,E=E,C
    N,Delta=rhs(w,x,y,A,B,C)
    if not Delta:return None
    K=D*Delta
    def val(j):return L[j]*Delta if j<6 else N[j-6]
    def xy(arc):
        a,b,c,d=map(val,arc)
        return a+d-b-c,a-d
    xp,yp=xy(ap);xq,yq=xy(aq)
    F=dot(z,N)-E*Delta
    Bx=D*l*l*T
    By=D*(1-m)**2*S1
    Bs=16*l*l*(1-m)**2*T*S1*K
    def norm(x,y,r):return Bx*x*x+By*y*y-Bs*r
    ban=l*m*D*T*S1*Delta

    out=[strip(pp,ban) for pp in (F,norm(xp,yp,val(r)),norm(xq,yq,val(s)),norm(xp-xq,yp-yq,K)) if pp]
    return out,Delta,(K,N,xp,yp,xq,yq,tuple(val(j) for j in ap+aq),val(r),val(s))

def proj(Q):
    L=[f for f in Q if f.total_degree()]
    if len(Q)!=len(L):return [],[]
    assert L
    L.sort(key=lambda f:(f.degree(mv),f.total_degree()))
    if not L[0].degree(mv):return L[0].factor_list()[1],[]
    checks=[]; curves=[]
    for f,e in L[0].factor_list()[1]:
        rr=None
        for g in L[1:]:
            if f.total_degree()==0:continue
            if g.rem(f).is_zero:continue
            tr=lambda p0:S.Poly.from_dict({(a,b):v for (b,a),v in p0.as_dict().items()},(mv,lv),domain=S.ZZ)
            R=tr(f).resultant(tr(g))
            if not R:continue
            rr=R if rr is None else rr.gcd(R)
            if rr.degree()==0:break
        if rr is None:curves.append(f)
        elif rr.degree()>0:checks+=rr.factor_list()[1]
    return checks,curves

def roots(G):
    for (aa,bb),_ in G.intervals(eps=S.Rational(1,10**9),inf=LO,sup=HI):
        if aa!=bb or aa not in (LO,HI):yield aa,bb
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
        if not isinstance(x,S.Poly):x=S.Poly(x,lv,domain=S.QQ)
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


def mu_coeff(p,el):
    LL=[el(0)]*(p.degree(mv)+1) if p else []
    for (i,j),c in p.as_dict().items():LL[j]+=el(S.Poly(c*lv**i,lv,domain=S.QQ))
    return LL

def extension(lam,mu,H,P,Q,tags):
    # Coordinates are scaled (x cos d, y sin d).  O,A0,A1 suffice.
    zero=QR.const(0); one=QR.const(1)
    V=[(zero,zero),(mu*(1-H),-lam*H),(1-H,-H),(1-H,H),(mu*(1-H),lam*H),P,Q]
    Ih=H.reciprocal(); Ic=(1-H).reciprocal(); inv=(lam-mu).reciprocal()
    def ds(A,B):return (A[0]-B[0])**2*Ic+(A[1]-B[1])**2*Ih
    opts=[]
    for r0,r1,r2 in product(tags,repeat=3):
        if r0==one:continue   # O already has four neighbors
        e=(1+r0-r1)/2;f=(1+r0-r2)/2
        y=(mu*f-e)*inv;x=f+y
        U0=(x,y)
        if ds(U0,V[0])!=r0:continue
        if any(ds(U0,v) not in tags for v in V[3:]):continue
        if U0 not in opts:opts.append(U0)
    return len(opts)
def exact(ap,aq,order_sign,r,s,branch,Q,delta,data,G):
    E=make_field(G); F=E(lv)
    def trim(T):
        while T and not T[-1]:T.pop()
        return T
    # Each specialized polynomial is stored in ascending mu order.
    rel=field_gcd([tuple(mu_coeff(f,E)) for f in Q],lambda z:z)
    assert rel is not None
    while len(rel)>1 and not rel[0]:rel=rel[1:] # mu is strictly positive
    if len(rel)==1:return ('inconsistent',0)
    if len(rel)>3:
        # The unique cubic is (mu-2)(3 mu^2+2 mu-4)/3 at lambda=2.
        # A physical lambda=2 has mu^2>4/5 and mu>4/5, ruling out both factors.
        assert G.degree()==1 and G.monic().as_expr()==lv-2
        assert rel==[E(x) for x in (S.Rational(8,3),S.Rational(-8,3),S.Rational(-4,3),S.Integer(1))]
        return ('forbidden cubic',0)
    K,N,xp,yp,xq,yq,AR,R1,R2=data
    val1=lambda f,root:sum(QR.const(c)*root_pow(root,j) for j,c in enumerate(mu_coeff(f,E)))
    def root_pow(root,j):
        ans=QR.const(1)
        for _ in range(j):ans*=root
        return ans
    pts=0; vmax=0
    for a,c in roots(G):
        SG=lambda x:sgn(S.Poly.from_list(x.to_list(),lv,domain=S.QQ),G,a,c)
        QR.el=staticmethod(E)
        QR.sf=staticmethod(SG)
        if len(rel)==2:
            QR.e=E(0);QR.es=0;sol=[QR.const(-rel[0])]
        else:
            QR.e=rel[1]*rel[1]-4*rel[0];QR.es=SG(QR.e)
            if QR.es<0:continue
            sol=[QR(-rel[1]/2,S.Rational(1,2))]
            if QR.es:sol.append(QR(-rel[1]/2,S.Rational(-1,2)))
        for u in sol:
            if u.sign()<=0 or (1-u).sign()<=0:continue
            lm=QR.const(F)
            Hv=(1-u*u)/(lm*lm-u*u)
            if (1-4*lm*lm*Hv).sign()<=0 or (3-lm-4*Hv).sign()<=0:continue
            dh=val1(delta,u)
            if dh==0:continue
            Kv=val1(K,u)
            vals=[val1(f,u)/Kv for f in AR]
            rho1,rho2=(val1(f,u)/Kv for f in (R1,R2))
            if any(x.sign()<=0 or (1-x).sign()<=0 for x in (rho1,rho2)):continue
            if any((vals[j+1]-vals[j]).sign()<=0 for j in (0,1,2)) or any((vals[j]-vals[j+1]).sign()<=0 for j in (4,5,6)):continue
            novel=[val1(f,u)/Kv for f in N]
            olds=[val1(f,u)/(lm*lm-u*u) for f in L[1:]]
            if len(unique(novel))!=3 or any((1-x).sign()<=0 or x.sign()<=0 or x in olds for x in novel):continue
            tags=olds+novel
            use=[i for i,O,sg in order_sign if all((tags[b-1]-tags[a-1]).sign()>0 for a,b in zip(O,O[1:])) and (rho1-rho2).sign()==sg]
            if not use:continue
            Xp=val1(xp,u)/(4*(1-u)*Kv);Yp=val1(yp,u)/(4*lm*Kv)
            Xq=val1(xq,u)/(4*(1-u)*Kv);Yq=val1(yq,u)/(4*lm*Kv)
            if (u*(1-Hv)*Yp+lm*Hv*Xp).sign()>=0 or (u*(1-Hv)*Yq-lm*Hv*Xq).sign()<=0:continue
            pts+=1
            ex=extension(lm,u,Hv,(Xp,Yp),(Xq,Yq),tags)
            vmax=max(vmax,ex)
            print('physical',use,ap,aq,r,s,branch,G.as_expr(),a,c,'extensions',ex,flush=True)
    return ('mu',(pts,vmax))
def main(a=0,b=221):
    cnt=Counter();phase=Counter();res=Counter()
    for i,(ap,aq,order_sign) in enumerate(profiles()):
        if not a<=i<b:continue
        for r,s in product((1,2,3,4,6,7,8),repeat=2):
            if not any(O.index(r)<O.index(s) and sg<0 or O.index(r)>O.index(s) and sg>0 or r==s and sg==0 for _,O,sg in order_sign):continue
            cnt['radial pairs']+=1
            for branch in (0,1):
                cnt['charts']+=1
                v=solve(ap,aq,r,s,branch)
                if v is None:
                    cnt['zero minors']+=1
                    continue
                Q,delta,data=v
                cf,curves=proj(Q)
                if curves:
                    cnt['curve charts']+=1
                    for f in curves:
                        assert f in (2*l*m-l+m-2,-(2*l*m-l+m-2)),(i,ap,aq,r,s,branch,f)
                        # f = (lambda-mu)*(1-S_(a+b)) > 0 in the short arc.
                        res['forbidden curve factors']+=1
                cand={S.Poly(f.as_expr(),lv,domain=S.ZZ) for f,j in cf}
                filt=sorted([f for f in cand if f.eval(LO)!=0 and f.eval(HI)!=0 and f.count_roots(LO,HI)],key=str)
                if filt:
                    cnt['phase charts']+=1
                    for f in filt:
                        phase[f]+=1
                        st,num=exact(ap,aq,order_sign,r,s,branch,Q,delta,data,f)
                        cnt[st]+=1
                        if st=='high mu':print('unresolved',ap,aq,r,s,branch,f.as_expr(),num,flush=True)
                        if st=='mu':
                            n,ex=num
                            cnt['physical supports']+=n
                            cnt['maximum extensions']=max(ex,cnt['maximum extensions'])
    vals=tuple(cnt[x] for x in ('radial pairs','charts','phase charts','inconsistent','mu'))+(len(phase),cnt['curve charts'],res['forbidden curve factors'],cnt['forbidden cubic'])
    expected={(0,56):(1648,3296,1304,222,1104,48,0,0,1),(56,112):(1450,2900,657,276,386,45,2,2,0),(112,168):(1542,3084,670,335,344,49,2,2,0),(168,221):(1025,2050,578,342,250,44,0,0,0)}
    assert (a,b) not in expected or vals==expected[a,b],(a,b,vals)
    assert all(cnt[x]==0 for x in ('zero minors','physical supports','maximum extensions')),cnt
    print("profiles",a,b,"radial pairs/charts/phase charts/specialized units/scalar equations/distinct factors",*vals[:6])
    print("forbidden curve charts/factors, forbidden cubics, physical supports",*vals[6:],0)
if __name__=='__main__':
    import sys
    shards=[(0,56),(56,112),(112,168),(168,221)]
    if len(sys.argv)>1:main(*(int(v) for v in sys.argv[1:]))
    else:
        for a,b in shards:main(a,b)
