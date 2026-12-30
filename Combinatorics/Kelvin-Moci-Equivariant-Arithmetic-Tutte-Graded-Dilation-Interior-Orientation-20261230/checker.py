from fractions import Fraction as Q
from itertools import product, combinations
from functools import lru_cache
from collections import defaultdict
from math import gcd,lcm,floor,ceil
import sympy as s

t=s.Symbol('t')
I2=((1,0),(0,1))
def det2(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def matvec(w,a):return tuple(dot(row,a) for row in w)
def mul(a,b):return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(len(a))) for j in range(len(a))) for i in range(len(a)))
def neg(a):return tuple(-x for x in a)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(n,a):return tuple(n*x for x in a)
def mod1(x):return x-floor(x)
def integral(a):return all(x==int(x) for x in a)
def normalize(a):
    return a if next(x for x in a if x)!=-abs(next(x for x in a if x)) else neg(a)
def span(Y,d):
    return bool(Y) if d==1 else any(det2(a,b) for a,b in combinations(Y,2))
def wfixed(p,w):return all((sum(p[i]*w[i][j] for i in range(len(p)))-p[j]).denominator==1 for j in range(len(p)))
def inv(w):
    m=s.Matrix(w).inv();return tuple(tuple(int(m[i,j]) for j in range(m.cols)) for i in range(m.rows))
def group(gens):
    d=len(gens[0]);I=tuple(tuple(int(i==j) for j in range(d)) for i in range(d))
    seen={I};todo=[I]
    while todo:
        a=todo.pop()
        for b in gens:
            c=mul(a,b)
            if c not in seen:seen.add(c);todo.append(c)
    return tuple(sorted(seen))
def dmat(w):return int(s.Matrix(w).det())
def canon(X):return tuple(sorted(normalize(a) for a in X))
@lru_cache(None)
def P(X):
    d=len(X[0])
    if d==1:return tuple(sorted({(Q(i,abs(a[0])),) for a in X for i in range(abs(a[0]))}))
    pts=set()
    for a,b in set(combinations(X,2)):
        D=det2(a,b)
        if D:
            for u,v in product(range(abs(D)),repeat=2):
                pts.add((mod1(Q(b[1]*u-a[1]*v,D)),mod1(Q(-b[0]*u+a[0]*v,D))))
    return tuple(sorted(pts))
def signed_orbits(X,w):
    slots=defaultdict(list)
    for i,a in enumerate(X):slots[a].append(i)
    perm=[];sg=[]
    for a,inds in slots.items():
        b=matvec(w,a);bb=normalize(b);dest=slots[bb]
        assert len(inds)==len(dest)
        for i,j in zip(inds,dest):
            while len(perm)<=i:perm.append(None);sg.append(None)
            perm[i]=j;sg[i]=1 if b==bb else -1
    assert sorted(perm)==list(range(len(X)))
    seen=set();orbs=[]
    for i in range(len(X)):
        if i in seen:continue
        j=i;ss=1;verts=[]
        while j not in seen:
            seen.add(j);verts.append(X[j]);ss*=sg[j];j=perm[j]
        assert j==i;orbs.append((tuple(verts),ss))
    return orbs
@lru_cache(None)
def dcoeff(Y,w):
    d=len(w)
    if not Y:return (1,) if d==0 else ()
    orbs=signed_orbits(Y,w)
    num=0
    for mask in range(1<<len(orbs)):
        C=tuple(a for j,(ys,ss) in enumerate(orbs) if mask>>j&1 for a in ys)
        if not span(C,d):continue
        a=1
        for j,(ys,ss) in enumerate(orbs):a*=t**len(ys)-ss if mask>>j&1 else ss
        num+=a
    den=s.det(t*s.eye(d)-s.Matrix(w))
    q,rem=s.div(s.expand(num),den,t)
    assert s.expand(rem)==0
    q=s.Poly(q,t)
    return tuple(int(q.nth(i)) for i in range(len(Y)-d+1))
def reduce_phase(terms):
    den=lcm(*(p.denominator for p,co in terms)) if terms else 1
    d=max((len(co) for _,co in terms),default=0)
    cyclo=s.Poly(s.cyclotomic_poly(den,t),t)
    ans=[]
    for i in range(d):
        poli=s.Poly(sum((co[i] if i<len(co) else 0)*t**int(p*den) for p,co in terms),t)
        rr=s.rem(poli,cyclo)
        assert rr.degree()<=0,(den,rr)
        ans.append(int(rr.nth(0)))
    while ans and ans[-1]==0:ans.pop()
    return tuple(ans)
def contribs(X,c,w):
    ww=inv(w);h=add(matvec(ww,c),neg(c))
    assert integral(h),(c,w)
    out=[]
    for p in P(X):
        if not wfixed(p,w):continue
        Y=tuple(a for a in X if dot(a,p).denominator==1)
        assert span(Y,len(w))
        out.append((p,mod1(dot(p,h)),dcoeff(Y,w)))
    return out
def tr(X,c,w):
    return reduce_phase([(phase,co) for p,phase,co in contribs(X,c,w)])
def subgroup_n_torsion(w,n):
    # Enumerate n-torsion via fixed residues r mod n; t=(w−1)r/n.
    d=len(w);out=[]
    for r in product(range(n),repeat=d):
        z=add(matvec(w,r),neg(r))
        if all(v%n==0 for v in z):out.append(tuple(v//n for v in z))
    return out

def trpred(X,c,w,n):
    K=subgroup_n_torsion(w,n);terms=[]
    for p,phase,co in contribs(X,c,w):
        if all(dot(p,z).denominator==1 for z in K):
            terms.append((phase,tuple(len(K)*v for v in co)))
    return reduce_phase(terms)
def tr1(X,c,w):return sum(tr(X,c,w))
def bezout(a,b):
    g,x,y=s.gcdex(a,b)[:]
    # sympy gcdex returns (s,t,g)
    return int(g),int(x),int(y)
def flat_trace(X,c,w):
    d=len(w);r=0;details=[]
    if d==1:
        flat_list=[(),X]
    else:
        flats={tuple(a for a in X if det2(a,v)==0) for v in X}
        flat_list=[(),*sorted(flats),X]
    for F in flat_list:
        FF=set(F);U=tuple(a for a in X if a not in FF)
        if F and len(F)<len(X):
            if not all(normalize(matvec(w,a)) in FF for a in F):continue
        sig=1
        for a in U:
            b=matvec(w,a);sig*=1 if b==normalize(b) else -1
        dd=tuple(c[i]+Q(sum(a[i] for a in U),2) for i in range(d))
        if not F:
            if not integral(dd):continue
            rk=0;trf=1;df=1
        elif len(F)==len(X):
            rk=d;trf=tr1(F,c,w);df=dmat(w)
        else:
            rk=1
            v=F[0];g=gcd(abs(v[0]),abs(v[1]));v=tuple(x//g for x in v)
            aa,bb,gg=bezout(v[0],v[1]);assert gg==1 and aa*v[0]+bb*v[1]==1
            cf=mod1(aa*dd[0]+bb*dd[1])
            if not integral(add(scale(cf,v),neg(dd))):continue
            FF1=canon(tuple((aa*a[0]+bb*a[1],) for a in F))
            wv=matvec(w,v);df=1 if wv==v else -1;assert wv==scale(df,v)
            trf=tr1(FF1,(cf,),((df,),))
        eps=dmat(w)*df
        term=(-1)**(d-rk)*sig*eps*trf
        r+=term
        details.append((rk,term))
    return r,details

def interior_count(X,c,w):
    d=len(w);n=0
    ranges=[range(ceil(-Q(sum(abs(a[i]) for a in X),2)-c[i]),floor(Q(sum(abs(a[i]) for a in X),2)-c[i])+1) for i in range(d)]
    for m in product(*ranges):
        x=add(c,m)
        if matvec(w,x)!=x:continue
        if d==1:
            inside=abs(x[0])<Q(sum(abs(a[0]) for a in X),2)
        else:
            inside=all(abs(det2(a,x))<Q(sum(abs(det2(a,b)) for b in X),2) for a in X)
        n+=inside
    return n

minus1=(((-1,),),)
minus2=(((-1,0),(0,-1)),)
d4=group((((0,-1),(1,0)),((1,0),(0,-1))))
a2=group((((-1,1),(0,1)),((1,0),(1,-1))))
swap=group((((0,1),(1,0)),))
fixtures=[
 ('rank1_single',((1,),),group(minus1),[(Q(0),),(Q(1,2),)]),
 ('rank1_weighted',((1,),(2,),(3,)),group(minus1),[(Q(0),),(Q(1,2),)]),
 ('central',((1,0),(0,2),(1,1)),group(minus2),[(Q(0),Q(0)),(Q(1,2),Q(0)),(Q(1,2),Q(1,2))]),
 ('square',((1,0),(0,1)),d4,[(Q(0),Q(0)),(Q(1,2),Q(1,2))]),
 ('square_diagonal',((1,0),(0,1),(1,1),(1,-1)),d4,[(Q(0),Q(0)),(Q(1,2),Q(1,2))]),
 ('square_weighted',((2,0),(0,2),(1,1),(1,-1)),d4,[(Q(0),Q(0)),(Q(1,2),Q(1,2))]),
 ('A2',((1,0),(0,1),(1,1)),a2,[(Q(0),Q(0)),(Q(2,3),Q(1,3)),(Q(1,3),Q(2,3))]),
 ('A2_double',((1,0),(0,1),(1,1))*2,a2,[(Q(0),Q(0)),(Q(2,3),Q(1,3))]),
 ('A2_weighted',((2,0),(0,2),(2,2)),a2,[(Q(0),Q(0)),(Q(2,3),Q(1,3))]),
 ('swap',((1,0),(0,1),(2,2)),swap,[(Q(0),Q(0)),(Q(1,3),Q(1,3)),(Q(1,2),Q(1,2))]),
]
scale_checks=interior_checks=torus_pts=0
for name,X,W,cs in fixtures:
    X=canon(X)
    for c in cs:
        for w in W:
            assert integral(add(matvec(w,c),neg(c)))
            for n in (1,2,3):
                XX=tuple(scale(n,a) for a in X)
                actual=tr(XX,scale(n,c),w);pred=trpred(X,c,w,n)
                assert actual==pred,(name,c,w,n,actual,pred)
                scale_checks+=1;torus_pts+=len(P(XX))
            ft,detail=flat_trace(X,c,w);actual=interior_count(X,c,w)
            assert ft==actual,(name,c,w,actual,ft,detail)
            interior_checks+=1
    print(name,'PASS')
print(dict(fixtures=len(fixtures),graded_dilations=scale_checks,interior_chars=interior_checks,torus_points_accumulated=torus_pts))
