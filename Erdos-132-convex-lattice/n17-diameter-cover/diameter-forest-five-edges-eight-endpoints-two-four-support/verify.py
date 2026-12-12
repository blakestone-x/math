#!/usr/bin/env python3
"""Five-edge forest: special two-label / alternative four-label chamber."""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import isqrt
import sympy as S

aa,bb,cc,dd=S.symbols("aa bb cc dd")
R=aa,bb,cc,dd
G=S.Matrix([[2,1+aa-bb,1+cc-dd],[1+aa-bb,2*aa,aa+cc-1],[1+cc-dd,aa+cc-1,2*cc]])
F=S.expand(-G.det()/2)
J=aa+dd-bb-cc
ERR=S.Rational(1,10**12)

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

u,w = S.symbols("u w")
R0=(u,w)
pR=["3u","3w","adj","opp"]
allowed_profile=[(u,u,u,w),(w,w,w,u),(u,u,w,w),(u,w,w,u)]
def types():
    def one(L):
        sub0=dict(zip(R,L)); out=[]
        for f,m in S.factor_list(F.subs(sub0,simultaneous=True))[1]:
            if S.Poly(f,u,w).total_degree()<=1:
                q=[f.subs({u:a,w:b}) for a,b in product((0,1),repeat=2)]
                if (min(q)>=0 and max(q)>0) or (max(q)<=0 and min(q)<0):
                    continue
            out.append(S.Poly(f,u,w).monic().as_expr())
        assert len(out)==1
        return out[0],S.expand(J.subs(sub0,simultaneous=True)**2)
    E=[one(L) for L in allowed_profile]
    assert {one(tuple((u,w)[k] for k in L)) for L in pr2}==set(E)
    return [(name,f) for name,(f,j2) in zip(pR,E,strict=True)]

def proj2(f,e,src,dst):
    q=S.resultant(f,e,dst);assert q!=0
    out=[]
    for h,m in S.factor_list(q)[1]:
        if h in (src,src-1):continue
        for (a,b),n in S.Poly(h,src).intervals(eps=ERR,inf=0,sup=1):
            if b<=0 or a>=1:continue
            out.append(qi(a,b))
    return sorted(out,key=lambda q:(q.l,q.h))
def poly2(f,u0,w0):
    return sum(qq(q)*u0**a*w0**b for (a,b),q in S.Poly(f,u,w).terms())
def box2(f,e):
    A,B=proj2(f,e,u,w),proj2(f,e,w,u)
    return A,B,[(a,b) for a,b in product(A,B) if poly2(f,a,b).zero() and poly2(e,a,b).zero()]
def sq0(u0,w0):
    cu,cv=1-u0/2,1-w0/2
    su=(1-cu**2).root(); sv=(1-cv**2).root()
    return 3-2*(cu+cv-cu*cv+su*sv),(cu,su),(cu*cv-su*sv,su*cv+cu*sv)
pairs=tuple((p,q) for p,q in combinations(range(4),2) if (p,q)!=(0,3))
layouts=[]
for n in (1,2,3):
    for TT in combinations(pairs,n):
        if any(sum(p in e for e in TT)>2 for p in range(4)):continue
        SS=[e for e in pairs if e not in TT]
        layouts.append((TT,SS))
pr2=sorted({p for p in product((0,1),repeat=4) if len(set(p))==2})


def exact_equal_gap_collision(route):
    c0=S.symbols("c0")
    h=8*c0**3-4*c0**2-4*c0+1
    cr=S.CRootOf(h,2)
    assert S.Rational(1,2)<cr<1
    K=S.QQ.algebraic_field(cr)
    C=K.unit; ff=K.one-C*C
    X=2-2*C; Y=(1-X)*(1-X)
    lab=(X,Y)
    assert S.Poly(u**3-5*u**2+6*u-1,u).count_roots(0,1)==1
    assert X**3-5*X**2+6*X-1==K.zero
    one,zero,half=K.one,K.zero,K.convert(S.Rational(1,2))
    P0,P1=(zero,zero),(one,zero)
    U=(C,one); V=(2*C*C-1,2*C)
    P2=sub(P1,U);P3=add(P2,V)
    H={0:(P0,P1),3:(P2,P3)}
    for us,j,p,sg in route:
        assert sorted(p)==[0,1,1,1]
        a,b,c,d=[lab[k] for k in p]
        cos=(b+c-a-d)/2
        q0=4*C*C-1  # positive as C=(2-X)/2>1/2
        assert cos*cos+ff*q0*q0==one
        P,Q=H[us];ve=sub(Q,P);m=mul(add(P,Q),half)
        ve2=add(mul(ve,cos),mul((-ff*ve[1],ve[0]),sg*q0))
        A=(a+c-b-d)/4;B=(c+d-a-b)/4
        dv=det(ve,ve2)
        assert dv!=zero
        dx=(A*ve2[1]-ve[1]*B)/dv
        dy=(ve[0]*B-A*ve2[0])/(ff*dv)
        H[j]=ends(add(m,(dx,dy)),ve2)
    points=[a for P in H.values() for a in P]
    return any(a==b for a,b in combinations(points,2))

def geometry(u0,w0,case):
    lab=(u0,w0)
    P4v=(u0,u0) if case=="eg" else (u0,w0)
    zf,d,ve3=sq0(*P4v)
    if not zf.meet(lab[1 if case=="eg" else 0]):return None
    A,B=(I(0),I(0)),(I(1),I(0))
    C=sub(B,d);D=add(C,ve3)
    D0,D3=(A,B),(C,D)
    done=[]
    for TT,SS in layouts:
        SSset=set(SS); todo=[({0:D0,3:D3},())]; tried=full=survive=collide=0
        while todo:
            H,route=todo.pop()
            if len(H)==4:
                full+=1
                rs=[crosses(H[j],H[k]) for j,k in TT]
                if any(any(q.l>=1 or q.h<=0 for q in v0) for v0 in rs):continue
                if not all(same_support(rs[0],v0) for v0 in rs[1:]):continue
                survive+=1
                assert case=="eg" and exact_equal_gap_collision(route),(case,TT,route)
                collide+=1
                continue
            us,j=next((r,s) for e in SS for r,s in (e,e[::-1]) if r in H and s not in H)
            A,B=H[us];ve=sub(B,A);m0=mul(add(A,B),Q(1,2)); vp=(-ve[1],ve[0])
            for p in pr2:
                a,b,c,d=[lab[k] for k in p]
                co=(b+c-a-d)/2
                assert (1-co**2).l>0
                sin=(1-co**2).root()
                for sg in (-1,1):
                    ve2=add(mul(ve,co),mul(vp,sg*sin))
                    E=solve(m0,ve,ve2,lab,p)
                    if E is None:continue
                    tried+=1
                    ok=True
                    for k,P in H.items():
                        if k==us:continue
                        q1=crosses(P,E)
                        if any(a.l>=1 or a.h<=0 for a in q1) or (
                          tuple(sorted((k,j))) in SSset and not any(
                            all(a.meet(lab[b]) for a,b in zip(q1,h)) for h in pr2)):
                            ok=False;break
                    if ok:todo.append(({**H,j:E},route+((us,j,p,sg),)))
        if tried or full or survive:done.append((TT,tried,full,survive,collide))
    return done

def main():
    p=types()
    print("ordinary S placements / factor-angle classes:",len(pr2),len(p))
    assert len(layouts)==23
    print("matching layouts with at most three T pairs:", len(layouts))
    ec={("eg","3u"):(0,0,0),("eg","3w"):(1,2,1),
        ("eg","adj"):(0,1,0),("eg","opp"):(0,0,0),
        ("ng","3u"):(1,0,0),("ng","3w"):(2,2,1),
        ("ng","adj"):(3,0,0),("ng","opp"):(1,1,1)}
    gc={("eg","3w"):(((198062264194,198062264196),(643104132107,643104132109)),(632,136,8,8)),
        ("ng","3w"):(((327313691976,327313691977),(568596130417,568596130418)),(344,20,0,0)),
        ("ng","opp"):(((302775637731,302775637733),(697224362267,697224362269)),(172,12,0,0))}
    for case,f in (("eg",w-(1-u)**2),("ng",u*u+u*w*w-3*u*w-2*u+1)):
        for name,e in p:
            A,B,C=box2(f,e)
            counts=(len(A),len(B),len(C))
            assert counts==ec[case,name],(case,name,counts)
            print(case,name,*counts,flush=True)
            for a,b in C:
                z=geometry(a,b,case)
                core=(a.scaled(),b.scaled())
                res=tuple(sum(q[k] for q in z) for k in range(1,5))
                assert (core,res)==gc[case,name],(core,res)
                print("projected core at 10^12:",*core,
                      "reconstructions / full / overlap / exact collisions:",res,flush=True)
    print("special support size two, sole alternative size four: impossible")
if __name__=="__main__":main()
