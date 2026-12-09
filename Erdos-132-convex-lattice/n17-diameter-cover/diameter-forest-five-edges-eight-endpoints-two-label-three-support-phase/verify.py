#!/usr/bin/env python3
from itertools import combinations,product
from collections import Counter
import sympy as S

class L:
    def __init__(self,d=0):
        self.d={k:v for k,v in (d.items() if isinstance(d,dict) else [((0,0),d)]) if v}
    def __add__(self,o):
        q=self.d.copy()
        for k,v in lc(o).d.items():q[k]=q.get(k,0)+v
        return L(q)
    __radd__=__add__
    def __neg__(self):return L({k:-v for k,v in self.d.items()})
    def __sub__(self,o):return self+(-lc(o))
    def __rsub__(self,o):return lc(o)+(-self)
    def __mul__(self,o):
        out={}
        for (n,i),x in self.d.items():
            for (m,j),y in lc(o).d.items():
                for k,t in ([(0,-1),(1,1)] if i+j==2 else [(i+j,1)]):
                    key=(m+n,k);out[key]=out.get(key,0)+x*y*t
        return L(out)
    __rmul__=__mul__
    def b(self):
        out={}
        for (n,i),x in self.d.items():
            for j,t in ([(0,1),(1,-1)] if i else [(0,1)]):
                k=(-n,j);out[k]=out.get(k,0)+t*x
        return L(out)
    def __eq__(self,o):return self.d==lc(o).d
    def __bool__(self):return bool(self.d)
    def __hash__(self):return hash(tuple(sorted(self.d.items())))
    def __repr__(self):return str(sorted(self.d.items()))
def lc(x):return x if isinstance(x,L) else L(x)
def mon(n,i=0):return L({(n,i):1})
Z=L(0);O=L(1); om=mon(0,1); om2=om*om
def add(A,B):return tuple(x+y for x,y in zip(A,B))
def sub(A,B):return tuple(x-y for x,y in zip(A,B))
def comp(L0,L1):
    a,b=L0;c,d=L1
    return (a*c+b*d.b(),a*d+b*c.b())
def trans(ref,target,dirs):
    out=set()
    for sw,s,t in product((0,1),(-1,1),(-1,1)):
        u,v=(dirs[j] for j in (ref[::-1] if sw else ref))
        u=s*u;v=t*v
        x,y=(dirs[j] for j in target)
        sg=(-1 if sw else 1)
        a=x*u.b();b=x*u
        if a*v==y:out.add((sg*a,Z))
        if b*v.b()==y:out.add((Z,sg*b))
    assert len(out)==4,(ref,target,out)
    return sorted(out,key=str)


M=O+mon(6)+mon(-6)
class K:
    def __init__(self,a=0,b=0): self.a,self.b=lc(a),lc(b)
    def __add__(self,o):
        o=kc(o);return K(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __sub__(self,o):
        o=kc(o);return K(self.a-o.a,self.b-o.b)
    def __rsub__(self,o):return kc(o)-self
    def __mul__(self,o):
        o=kc(o);return K(self.a*o.a-self.b*o.b,self.a*o.b+self.b*o.a+M*self.b*o.b)
    __rmul__=__mul__
    def bbar(self):return K(self.a.b()+M*self.b.b(),-self.b.b())
    def normr(self):return self.a*self.a+M*self.a*self.b+self.b*self.b
    def __eq__(self,o):
        o=kc(o);return self.a==o.a and self.b==o.b
    def __bool__(self):return bool(self.a) or bool(self.b)
    def __hash__(self):return hash((self.a,self.b))
    def __repr__(self): return f"({self.a},{self.b})"
def kc(a):return a if isinstance(a,K) else K(a)

def geometry(case):
    if case==1:
        return (O,om*mon(4),om2*mon(2),mon(6)),(0,2,1,3),(0,1),(2,3)
    return (O,om*mon(2),om2*mon(4),mon(6)),(0,1,2,3),(0,2),(1,3)

def core(kind):
    if kind=="equal":
        beta=mid=K(mon(3))
    else:
        beta=K(0,O)
        mid=K(mon(6)) * beta.bbar()
    tau=1-2*mid+mon(6)
    early=1-mid
    late=1-mid+mon(6)
    x=early*early.bbar()
    y=(1-late)*(1-late).bbar()
    z=late*late.bbar()
    assert (x==y and x!=z) if kind=="equal" else (x==z and x!=y)
    return tau,(x,y,z)

def numerators(d,L0,Md,dirs,sc):
    den=L0*L0.b(); C=den*den
    bd=d*L0.b()
    cc={j:bd*a+bd.bbar()*b for j,(a,b) in Md.items()}
    out=[]
    for i,j in ((0,1),(0,2),(1,2),(1,3),(2,3)):
        e=cc[j]-cc[i]
        for a,b in product((-1,1),repeat=2):
            p=e+den*(a*dirs[i]+b*dirs[j])
            out.append(p*p.bbar())
    return out+[x*(4*C) for x in sc],4*C

def registrar(x,wit):
    q=kc(x).normr()
    assert q and x
    n=min(j for j,k in q.d)
    q=q*mon(-n)
    wit.add(q)


def anchor_constraints(eq,D,out):
    assert all(not kc(a).b for a in eq)
    ee=[kc(a).a for a in eq]; special=2-mon(3)-mon(-3)
    t=special*(4-special)
    identity=0
    for A,B in product(ee,repeat=2):
        Q=A-B+D
        K0=2*A+2*special*D-special*Q
        H0=t*(4*A*D-Q*Q)
        for C in ee:
            v=K0-2*C; f=v*v-H0
            if not f:
                identity+=1;continue
            n=min(i for i,j in f.d)
            out.add(f*mon(-n))
    return identity
def build(case,kind):
    dirs,p,e,f=geometry(case)
    P=[(i,j) for i,j in zip(p,p[1:])]
    tau,sc=core(kind)
    stat=Counter();out=set(); generic=Counter()
    for g,h,k in product(trans(P[0],P[1],dirs),trans(P[0],P[2],dirs),trans(e,f,dirs)):
        Md={p[0]:(Z,Z),p[1]:(O,Z),p[2]:add((O,Z),g),p[3]:add(add((O,Z),g),h)}
        a,b=Md[3]
        x,y=sub(sub(Md[f[1]],Md[f[0]]),comp(k,sub(Md[e[1]],Md[e[0]])))
        dm=x*x.b()-y*y.b()
        if dm:
            stat['detmatch']+=1
            registrar(dm,out);continue
        if x or y:
            L0=a*y-b*x
            if not L0:
                assert y
                stat['degenerate matching relation']+=1
                registrar(y,out);continue
            c=tau*x*L0.b()+tau.bbar()*y.b()*L0
            if c:
                stat['compat']+=1
                registrar(c,out);continue
            stat['rank-one match solution']+=1
            d=tau*y
        else:
            L0=a*a.b()-b*b.b()
            d=tau*a.b()-tau.bbar()*b
            if not L0:
                assert d
                stat['degenerate path']+=1
                registrar(d,out);continue
            stat['full path solution']+=1
        registrar(L0,out)
        sq,D=numerators(d,L0,Md,dirs,sc)
        if any((not e or e==D) for e in sq[:20]):
            generic['zero or extra unit ordinary']+=1
            continue
        eq=list(sorted(set(sq),key=str))
        generic[len(eq)]+=1
        if len(eq)<8:
            assert len(eq)==7 and kind=="equal"
            for A,B in combinations(eq,2):
                registrar(A-B,out)
            generic["identity anchor triples"]+=anchor_constraints(eq,D,out)
            continue
        for A,B in combinations(eq[:8],2):
            registrar(A-B,out)
    print("case",case,kind,sorted(stat.items()),"generic",sorted(generic.items(),key=str),
          "polys",len(out),"maxdeg",max(max(j for j,k in P.d) for P in out),flush=True)
    return out

def angle_charts():
    h,p,q,a,b=S.symbols("h p q a b")
    forms=(p,q,q-p,p-h,q-h)
    result={}
    for word in product((0,1),repeat=5):
        if word[0] or len(set(word))==1:continue
        for sign in product((0,1),repeat=5):
            eq=[(v if not s else 1-v)-(a,b)[k] for v,s,k in zip(forms,sign,word)]
            sol=S.linsolve(eq,(p,q,a,b,h))
            if not sol:continue
            r,=sol
            P,Q,A,B,H=r
            free=set.union(set(),*(j.free_symbols for j in r))
            vl=(H,S.Rational(2,3)-H,P-H,Q-P,1-Q,A,B,
                S.Rational(1,2)-A,S.Rational(1,2)-B)
            if not free:
                if all(v>0 for v in vl[:7]) and all(v>=0 for v in vl[7:]) and A!=B:
                    result[(r,word)]=None
                continue
            if free!={h}:
                assert H==0
                continue
            if A==B:continue
            lo,hi=0,S.Rational(2,3)
            admissible=True
            for i,v in enumerate(vl):
                c=S.Poly(v,h)
                assert c.degree()<=1
                d,m=c.nth(0),c.nth(1)
                if not m:
                    if d<0 or (d==0 and i<7):admissible=False
                    continue
                if m>0:lo=max(lo,-d/m)
                else:hi=min(hi,-d/m)
            if admissible and lo==hi:
                assert not (all(v.subs(h,lo)>0 for v in vl[:7])
                            and all(v.subs(h,lo)>=0 for v in vl[7:])
                            and A.subs(h,lo)!=B.subs(h,lo)),(word,r,lo)
            if admissible and lo<hi:result[(r,word)]=(lo,hi)
    assert len(result)==6
    variable=[(r,w,L) for (r,w),L in result.items() if L is not None]
    assert len(variable)==3
    isolated=[(r,w) for (r,w),L in result.items() if L is None]
    assert {r[4] for r,w in isolated}=={S.Rational(1,5),S.Rational(1,4)}
    for r,w,lim in sorted(variable,key=str):
        if w==(0,1,1,1,0):
            assert r[:2]==(S.Rational(1,3)+2*h/3,S.Rational(2,3)+h/3)
            assert lim in ((0,S.Rational(1,4)),(S.Rational(1,4),S.Rational(2,3)))
        else:
            assert w==(0,1,0,1,0)
            assert r[:2]==(S.Rational(1,3)+h/3,S.Rational(2,3)+2*h/3)
            assert lim==(0,S.Rational(1,2))
    print("angle systems / isolated charts / affine charts:",480,len(isolated),len(variable))
    print("exceptional h/pi:", "1/5,1/4")

def main():
    angle_charts()
    z=S.symbols("z")
    # D=z^(-12)*(z^12-z^6+1)*(z^12+3 z^6+1) has a simple zero.
    P=z**12-z**6+1; Q=z**12+3*z**6+1
    assert S.gcd(P,S.diff(P,z))==1 and S.gcd(P,Q)==1
    for case,kind in product((1,2),("equal","nonedge")):
        out=build(case,kind)
    print("finite phase projection for both S2 cores, no ordinary S reuse")

if __name__=="__main__":main()
