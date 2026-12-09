#!/usr/bin/env python3
"""Five-edge forest: exact T-three-edge path support verifier."""
from fractions import Fraction as Q
from itertools import combinations, product, permutations
from math import isqrt
import sympy as S

aa,bb,cc,dd,x,y,z,t,v=S.symbols("aa bb cc dd x y z t v")
R=aa,bb,cc,dd
G=S.Matrix([[2,1+aa-bb,1+cc-dd],[1+aa-bb,2*aa,aa+cc-1],[1+cc-dd,aa+cc-1,2*cc]])
F=S.expand(-G.det()/2)
J=aa+dd-bb-cc
K=1+z-x-y
ca=(1-t*t)/(1+t*t)
cb=(1-v*v)/(1+v*v)
sa=2*t/(1+t*t)
sb=2*v/(1+v*v)
mp={x:2-2*ca,y:2-2*cb,z:3-2*(ca+cb-ca*cb+sa*sb)}
HI=S.Rational(577351,1000000)
ERR=S.Rational(1,10**12)
assert 1<3*HI**2 and HI<1

class I:
    def __init__(self,l,h=None):
        self.l,self.h=Q(l),Q(l if h is None else h)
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
def eval_poly(f,t0,v0):
    poly=S.Poly(f,t,v)
    return sum(qq(coef)*t0**a*v0**b for (a,b),coef in poly.terms())
def proj(f,e,src,dst):
    q=S.resultant(f,e,dst)
    assert q!=0
    out=[]
    for h,m in S.factor_list(q)[1]:
        # The two exact endpoints of the allowed physical t,v interval are deleted.
        if h in (src,3*src**2-1):
            continue
        for (a,b),n in S.Poly(h,src).intervals(eps=ERR,inf=0,sup=HI):
            if b<=0 or 3*a*a>=1:continue
            out.append(qi(a,b))
    return sorted(out,key=lambda q:(q.l,q.h))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b,a[1]*b)
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def norm(a):return a[0]**2+a[1]**2
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def ends(m,u):return sub(m,mul(u,Q(1,2))),add(m,mul(u,Q(1,2)))
def crosses(e1,e2):
    A,B=e1;P,Q=e2
    return [norm(sub(A,P)),norm(sub(B,P)),norm(sub(A,Q)),norm(sub(B,Q))]
def solve(m,u,w,labels,j):
    a,b,c,d=[labels[k] for k in j]
    if not (dot(u,w) - (b+c-a-d)/2).zero():return
    s=(a+c-b-d)/4
    t=(c+d-a-b)/4
    d0=det(u,w)
    if d0.zero():raise AssertionError(("unresolved determinant",d0))
    tx,ty=(s*w[1]-u[1]*t)/d0,(u[0]*t-s*w[0])/d0
    E=ends(add(m,(tx,ty)),w)
    if all(first.meet(second) for first,second in zip(crosses(ends(m,u),E),(a,b,c,d))):
        return E
def same_support(A,B):
    return any(all(a.meet(B[j]) for a,j in zip(A,r)) for r in permutations(range(4)))

profiles=sorted({p for k in range(3) for p in permutations((0,1,2,k))})
assert len(profiles)==36

def geometry(l0,l1,j):
    c0=(1-l0*l0)/(1+l0*l0); c1=(1-l1*l1)/(1+l1*l1)
    s0=2*l0/(1+l0*l0); s1=2*l1/(1+l1*l1)
    X,Y,Z=2-2*c0,2-2*c1,3-2*(c0+c1-c0*c1+s0*s1)
    lab=(X,Y,Z)
    ch=c0*c1-s0*s1
    sh=s0*c1+c0*s1
    assert 0<ch.l and ch.h<1 and 0<sh.l and sh.h<=1
    D0=((I(0),I(0)),(I(1),I(0)))
    u0=(I(1),I(0)); u=(c0,s0); u3=(ch,sh)
    C=sub(D0[1],u);D=add(C,u3)
    D3=(D,C); u3=mul(u3,-1)
    m0=mul(add(*D0),Q(1,2))
    m3=mul(add(*D3),Q(1,2))
    jn=sum(int(S.Poly(j,x,y,z).coeff_monomial(zz))*ww for zz,ww in zip((x,y,z),lab))
    ans=[]
    for sign in (-1,1):
        cos2=sign*jn/2
        cs=((1+cos2)/2).root(); sn=((1-cos2)/2).root()
        u1=(cs,-sn); u2=(cos2,-2*cs*sn)
        u3calc=(cs*(4*cs**2-3),-sn*(3-4*sn**2))
        if any(not a0.meet(b0) for a0,b0 in zip(u3,u3calc)):
            ans.append((0,0,0,0));continue
        P1=[p for p0 in profiles if (p:=solve(m3,u3,u1,lab,p0)) is not None]
        P2=[p for p0 in profiles if (p:=solve(m0,u0,u2,lab,p0)) is not None]
        good=0
        for p,q in product(P1,P2):
            A=crosses(D0,p); B=crosses(p,q); Cq=crosses(q,D3)
            if any(u0.l>=1 or u0.h<=0 for L in (A,B,Cq) for u0 in L):continue
            if same_support(A,B) and same_support(A,Cq):good+=1
        ans.append((len(P1),len(P2),len(P1)*len(P2),good))
    return ans


def charts(types):
    out={}
    for name,L in types.items():
        sub0=dict(zip(R,L)); j=S.expand(J.subs(sub0,simultaneous=True))
        f0=S.factor_list(F.subs(sub0,simultaneous=True))[1]
        ff=[q for q,m in f0 if S.Poly(q,x,y,z).total_degree()>1]
        assert len(ff)==1
        f1=S.fraction(S.factor(ff[0].subs(mp,simultaneous=True)))[0]
        fs=[q for q,m in S.factor_list(f1)[1]]
        allowed=(3*t*t-1,3*v*v-1,1+t*t*v*v-3*t*t-3*v*v+8*t*v)
        fp=[q for q in fs if q not in allowed]
        assert len(fp)==1,(name,fs)
        out[name]=(fp[0],j)
    return out

def phase_boxes(f,e,condition):
    u0,u1=proj(f,e,t,v),proj(f,e,v,t)
    pairs=[];live=[]
    for l0,l1 in product(u0,u1):
        if not (eval_poly(f,l0,l1).zero() and eval_poly(e,l0,l1).zero()):continue
        pairs.append((l0,l1))
        nh=(1-l0*l0)*(1-l1*l1)-4*l0*l1
        dh=(1+l0*l0)*(1+l1*l1)
        if condition in ("T3","S3") and nh.h<=0:continue  # h < pi/2
        if condition in ("S3","two") and (2*nh-dh).l>=0:continue  # h > pi/3
        live.append((l0,l1))
    return (len(u0),len(u1),len(pairs),len(live)),live

def main():
    types={"xr":(x,x,y,z),"yr":(y,y,x,z),"xo":(x,y,z,x),
           "yo":(y,x,z,y),"zr":(z,z,x,y),"zo":(z,x,y,z)}
    def variant(v0):
        sub0=dict(zip(R,v0))
        fs=[S.Poly(q,x,y,z).monic().as_expr() for q,m in
            S.factor_list(F.subs(sub0,simultaneous=True))[1]
            if S.Poly(q,x,y,z).total_degree()>1]
        assert len(fs)==1
        return fs[0],S.expand(J.subs(sub0,simultaneous=True)**2)
    assert {variant(tuple((x,y,z)[k] for k in w)) for w in profiles} == {
           variant(v0) for v0 in types.values()}
    print("ordinary S placements / factor-angle classes:",len(profiles),len(types))
    types.pop("zo")
    p=charts(types)
    A0,B0,C0=S.symbols("A0 B0 C0")
    for name in ("xr","xo","zr"):
        f,j=p[name]
        p0=S.Poly(f,t,v); d0=p0.total_degree()
        assert d0==8 and all((a0+b0)%2==0 for (a0,b0),q0 in p0.terms())
        H0=S.Poly(sum(q0/3**((a0+b0)//2)*A0**a0*B0**b0
                      *(A0+B0+C0)**(d0-a0-b0) for (a0,b0),q0 in p0.terms()),
                  A0,B0,C0)
        cs=H0.coeffs()
        assert len(cs)=={"xr":44,"xo":41,"zr":43}[name] and (
            all(c0>0 for c0 in cs) or all(c0<0 for c0 in cs))
        print(name,"simplex nonzero / zero coefficients:",len(cs),45-len(cs))
    t3={("xr",-1):(2,2,0,0),("xr",1):(4,4,0,0),
        ("xo",-1):(8,6,2,1),("xo",1):(4,4,0,0),
        ("zr",-1):(2,2,0,0),("zr",1):(2,2,0,0)}
    for name in ("xr","xo","zr"):
        f,j=p[name]
        for sign in (-1,1):
            ep=K*K-2+sign*(j*j*j-3*j)
            e=S.fraction(S.factor(ep.subs(mp,simultaneous=True)))[0]
            counts,live=phase_boxes(f,e,"T3")
            assert counts==t3[name,sign],(name,sign,counts)
            print("T3",name,sign,*counts)
            for l0,l1 in live:
                box=l0.scaled(),l1.scaled();res=geometry(l0,l1,j)
                assert box==((460300137702,460300137703),(274930877095,274930877096)),box
                assert res==[(0,0,0,0),(2,2,4,0)],res
                print("T3 box at scale 10^12:",*box,"; completions:",res)
    s3={("xr",-1):(2,2,0,0),("xr",1):(4,4,0,0),
        ("xo",-1):(4,4,0,0),("xo",1):(4,4,0,0),
        ("zr",-1):(2,2,0,0),("zr",1):(2,2,0,0)}
    for name in ("xr","xo","zr"):
        f,j=p[name]
        for sign in (-1,1):
            ep=K+sign*(j*j*j-3*j)
            e=S.fraction(S.factor(ep.subs(mp,simultaneous=True)))[0]
            counts,live=phase_boxes(f,e,"S3")
            assert counts==s3[name,sign] and not live,(name,sign,counts)
            print("S3",name,sign,*counts)
    pair_projections=[(1,1),(2,1),(1,1),(3,2),(1,1),(1,2),(2,3),(1,1),(1,1),(1,1)]
    for ((n0,(f,j)),(n1,(e,k))),expected in zip(combinations(p.items(),2),pair_projections,strict=True):
        assert S.gcd(f,e)==1,(n0,n1)
        counts,live=phase_boxes(f,e,"two")
        assert counts[:2]==expected and not live,(n0,n1,counts,live)
        print("two S factors",n0,n1,*counts)
    print("special support size three, sole alternative size four: impossible")

if __name__=="__main__":main()
