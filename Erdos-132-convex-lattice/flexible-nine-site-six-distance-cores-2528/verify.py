"""Verify flexible nine-point families at nineteen and more sites.
Python 3.10+, SymPy; run with assertions enabled. See theorem.md.
"""

from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import json
edges=list(combinations(range(9),2))
def anchors(I,s):
    if I==124:return [(0,0),(3-s,-3-s),(-2*s-6,s+9),(-s-3,3-s),(-2*s,s+3),(-s-3,-s-3),(6,0),(-2*s-6,s+3),(0,6)]
    return [(s+1,1-s),(1-s,1+s),(s+1,0),(0,1-s),(1-s,0),(0,1+s),(0,0),(2,0),(0,2)]
def g(x,y):return x*x+x*y+y*y
def d(a,b):return g(a[0]-b[0],a[1]-b[1])

from math import gcd,isqrt
import hashlib
import sympy as sp

class P(tuple):
    def __new__(cls,x):
        y=list(x) if not isinstance(x,int) else [x]
        while y and not y[-1]:y.pop()
        return tuple.__new__(cls,y)
    def __add__(x,y):
        y=P(y) if not isinstance(y,P) else y
        if len(x)<len(y):return y+x
        z=list(x)
        for i,v in enumerate(y):z[i]+=v
        return P(z)
    __radd__=__add__
    def __neg__(x):return P(-a for a in x)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,P):return P(a*y for a in x)
        if not x or not y:return P(0)
        z=[0]*(len(x)+len(y)-1)
        for i,v in enumerate(x):
            for j,w in enumerate(y):z[i+j]+=v*w
        return P(z)
    __rmul__=__mul__
def primitive(x):
    if not x:return P(0)
    k=gcd(*x)*(1 if x[-1]>0 else -1)
    return P(v//k for v in x)
v=sp.Symbol('s')
def poly(x):return sp.Poly.from_list(x[::-1],v,domain=sp.ZZ)
@lru_cache(None)
def factors0(x):
    if len(x)<2:return ()
    if len(x)==2:return (x,)
    return tuple(P(map(int,g.all_coeffs()[::-1])) for g,_ in sp.factor_list(poly(x))[1])
def factors(x):
    assert x
    return factors0(primitive(P(x)))
@lru_cache(None)
def square(x):
    if not x:return P(0)
    if x[-1]<0 or len(x)%2==0 or isqrt(x[-1])**2!=x[-1]:return None
    k=(len(x)-1)//2
    v=[0]*k+[isqrt(x[-1])]
    for j in range(k-1,-1,-1):
        z=x[k+j]-sum(v[a]*v[k+j-a] for a in range(j+1,k))
        if z%(2*v[k]):return None
        v[j]=z//(2*v[k])
    y=P(v)
    if y*y==x:return y
def vec(a,b):return a[0]-b[0],a[1]-b[1]
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return a[0]*(2*b[0]+b[1])+a[1]*(b[0]+2*b[1])
def J(a):return -a[0]-2*a[1],2*a[0]+a[1]
def orbit(T):
    def extend(I):
        if len(I)==9:yield tuple(I);return
        for i in range(9):
            if i in I:continue
            if all(d(T[j],T[len(I)])==d(T[k],T[i]) for j,k in enumerate(I)):
                yield from extend(I+[i])
    return list(extend([]))

def gen(T,O,G):
    # yield a common denominator, two coordinate numerators, radical numerators and H.
    N=range(9);Z=P(0)
    for triple in combinations(N,3):
        if triple!=min(tuple(sorted(a[i] for i in triple)) for a in G):continue
        i,j,k=triple
        a,b,c=[T[t] for t in triple]
        e=vec(b,a);f=vec(c,a)
        den=3*det(e,f)
        if not den:continue
        U=J(e);V=J(f)
        L=d(a,b);M=d(a,c)
        yield den,tuple(den*x+M*r-L*t for x,r,t in zip(a,U,V)),(Z,Z),Z
    for i,j in edges:
        if (i,j)!=min(tuple(sorted((a[i],a[j]))) for a in G):continue
        a,b=T[i],T[j]
        for r,s0 in product(O,repeat=2):
            yield from quadr(a,a,b,r,r-s0)
        if len(O)==5:
            for k in N:
                if k in (i,j):continue
                for r in O:yield from quadr(T[k],a,b,r,Z)

def quadr(a,b,c,r,off):
    L=d(b,c);e=vec(c,b)
    H=off+d(a,c)-d(a,b)
    rad=3*(4*L*r-H*H)
    yield 6*L,tuple(6*L*x+3*H*u for x,u in zip(a,e)),J(e),rad

def contacts(T,F):
    D,W,V,H=F
    for k in T:
        n=vec(W,(k[0]*D,k[1]*D))
        yield g(*n)+g(*V)*H,dot(n,V)
def split(F):
    D,W,V,H=F
    y=square(H)
    if y is None:yield F;return
    for h in sorted({y,-y}):yield (D,tuple(a+h*b for a,b in zip(W,V)),(P(0),P(0)),P(0))

def tally(I):
    T=[tuple(map(P,p)) for p in anchors(I,P([0,1]))]
    O=sorted({d(T[i],T[j]) for i,j in edges})
    b=9-len(O)
    G=orbit(T)
    t=P([0,1]);t2=t*t
    labels=([3*(t2+3),3*(t2+6*t+21),3*(t2+6*t+9),P(36),3*(t2+12*t+39)] if I==124 else
            [4*t2,t2-2*t+1,t2+2*t+1,1+3*t2,3+t2,P(4)])
    pattern=[[0,1,0,0,2,3,2,3,4,3,2,3,2,1,1,2,3,4,4,3,2,0,3,1,0,2,1,2,3,0,4,2,4,4,3,1],[0,1,2,3,3,4,1,2,3,3,2,1,4,2,1,3,0,2,2,1,4,1,0,1,4,2,3,1,2,4,2,4,1,5,5,5]][int(I==520)]
    assert all(d(T[i],T[j])==labels[h] for (i,j),h in zip(edges,pattern))
    assert sorted(labels)==O
    print('group',I,len(G),O,flush=True)
    oldbad=set(f for x,y in combinations(O+[P(0)],2) for f in factors(x-y))
    cnt=Counter()
    genr=[];exc=Counter()
    for F in gen(T,O,G):
        for part in split(F):
            D,W,V,H=part
            vals=sorted(set(contacts(T,part))-{(D*D*x,P(0)) for x in O})
            number=len(vals)
            cnt[number,bool(H)]+=1
            if number<=b:
                if (P(0),P(0)) not in vals:genr.append(part)
                continue
            denbad=set(factors(D))
            tests=Counter()
            for t in vals:
                x,y=t
                for z in O:
                    h=x-D*D*z
                    tests.update(set(factors(h*h-H*y*y if H else h))-oldbad-denbad)
            for (a,c),(r,u) in combinations(vals,2):
                h=a-r;z=c-u
                tests.update(set(factors(h*h-H*z*z if H else h))-oldbad-denbad)
            exc.update([t for t,n in tests.items() if n>=number-b])
    print('tested forms',sorted(cnt.items()),'generic',len(genr),'initial factors',len(exc),flush=True)
    return T,O,genr,exc


def clean(t):
    h=sp.gcd_list([poly(a).as_expr() for a in t])
    h=sp.Poly(h,v,domain=sp.ZZ)
    vals=tuple(P(map(int,poly(a).exquo(h).all_coeffs()[::-1])) for a in t)
    return vals if vals[-1][-1]>0 else tuple(-z for z in vals)
def generic(I,T,O,genr,exc):
    G=orbit(T);idx=0 if I==124 else 6;scale=6 if I==124 else 2
    A=set()
    for D,W,V,H in genr:
        assert not H
        for perm in G:
            a=T[perm[idx]]
            b=vec(T[perm[idx+1 if idx else 6]],a)
            c=vec(T[perm[idx+2 if idx else 8]],a)
            A.add(clean(tuple(scale*D*x + W[0]*y + W[1]*z for x,y,z in zip(a,b,c))+(scale*D,)))
    old={(u,P(1)) for u in O}
    assert all(x not in A for x in (tuple(t)+(P(1),) for t in T))
    E={x:{clean((g(x[0]-t[0]*x[2],x[1]-t[1]*x[2]),x[2]*x[2])) for t in T}-old for x in A}
    allcontacts=set.union(*E.values())|old
    def count():
        h=Counter()
        def dfs(L,M):
            h[len(L)]+=1
            for j,t in enumerate(M):
                R=L+[t]
                if len(set.union(*(E[x] for x in R)))<=9-len(O):dfs(R,M[j+1:])
        dfs([],sorted(A))
        return h
    cnt=count()
    assert max(cnt)==6 and all(0<len(t)<=9-len(O) for t in E.values())
    print('generic',I,len(A),len(allcontacts),sorted(cnt.items()),flush=True)
    avoid={f for a,b in combinations(O+[P(0)],2) for f in factors(a-b)}
    for (x,y),(u,w) in combinations(allcontacts,2):
        exc.update(set(factors(x*w-y*u))-avoid)
    print('exceptional factors',I,len(exc),sorted(Counter(len(x)-1 for x in exc).items()),hashlib.sha256(json.dumps(sorted(exc)).encode()).hexdigest(),flush=True)
    assert len(exc)==(162 if I==124 else 180) and max(len(x)-1 for x in exc)==4
    return sorted(exc)

from collections import defaultdict
classified=defaultdict(set)
def canonical(points):
    def orbit(k):
        for _ in range(6):
            a=min(k)
            yield tuple(sorted((x-a[0],y-a[1]) for x,y in k))
            k=[(-y,x+y) for x,y in k]
    return min(*orbit(points),*orbit([(y,x) for x,y in points]))


counts=Counter();hist=Counter();nodes=Counter()
@lru_cache(None)
def root(poly):
    for p in range(100003,150000,4):
        if any(p%i==0 for i in range(3,400,2)):continue
        P=[F(x).numerator*pow(F(x).denominator,-1,p)%p for x in poly]
        if P==[0,1]:return p,0
        for a in range(p):
            t=0
            for b in reversed(P):t=(t*a+b)%p
            if not t:return p,a
    raise ValueError

def functions(sol,p,a):
    # Arithmetic in Q[theta]/f (f monic, ascending coefficients).
    f=list(map(F,sol["f"] or ["0","1"]))
    n=len(f)-1
    assert f[n]==1 and n
    class K(tuple):
        def __new__(cls,co):
            return super().__new__(cls,(co,) + (F(0),)*(n-1) if isinstance(co,(int,F)) else co)
        def __add__(x,y):
            if not isinstance(y,K):y=K(F(y))
            return K(a+b for a,b in zip(x,y))
        __radd__=__add__
        def __neg__(x):return K(-a for a in x)
        def __sub__(x,y):return x+-y
        def __rsub__(x,y):return -x+y
        def __mul__(x,y):
            if not isinstance(y,K):return K(a*y for a in x)
            return mul(x,y)
        __rmul__=__mul__
        def __truediv__(x,y):
            return x*inverse(y) if isinstance(y,K) else x*F(1,y)
    @lru_cache(None)
    def mul(x,y):
        z=[F(0)]*(2*n-1)
        for i,u in enumerate(x):
            if u:
                for j,v in enumerate(y):
                    if v:z[i+j]+=u*v
        for i in range(2*n-2,n-1,-1):
            if z[i]:
                for j,c in enumerate(f[:-1]):z[i+j-n]-=z[i]*c
        return K(z[:n])
    @lru_cache(None)
    def inverse(x):
        M=[list(r) for r in zip(*[x*K(F(i==j) for j in range(n)) for i in range(n)],K(F(1)))]
        for i in range(n):
            j=next(j for j in range(i,n) if M[j][i])
            M[i],M[j]=M[j],M[i]
            M[i]=[t/M[i][i] for t in M[i]]
            for j in range(n):
                if i!=j:M[j]=[t-M[j][i]*r for t,r in zip(M[j],M[i])]
        val=K(row[-1] for row in M)
        assert val*x==K(1)
        return val
    def reduce(x):
        assert len(x)==n
        return sum(t.numerator*pow(t.denominator,-1,p)*pow(a,k,p) for k,t in enumerate(x))%p
    return [K(F(x)) if isinstance(x,str) else K(map(F,x)) for x in sol['lengths']],reduce,K(0)

def lift(sol,p,a,pat,u,v):
    old,reduce,zero=functions(sol,p,a)
    vals={(reduce(x),0):x for x in old+[zero]}
    assert len(vals)==len(old)+1
    D=[[zero]*9 for _ in range(9)]
    for (i,j),h in zip(edges,pat):D[i][j]=D[j][i]=old[h]
    G=[[(D[0][i]+D[0][j]-D[i][j])/2 for j in range(9)] for i in range(9)]
    A,B,C=G[u][u],G[u][v],G[v][v]
    delta=A*C-B*B
    assert reduce(delta)
    T=[((C*x-B*y)/delta,(A*y-B*x)/delta) for x,y in zip(G[u],G[v])]
    def g(x,y):return A*x*x+2*B*x*y+C*y*y
    def d(X,Y):return g(X[0]-Y[0],X[1]-Y[1])
    assert all(d(T[i],T[j])==D[i][j] for i,j in edges)
    # Guard circumcenters and two-old-radius tangencies.
    for r,s,L in product(old,repeat=3):
        test=4*L*r-(r-s+L)*(r-s+L)
        if not reduce(test):assert test==zero
    if len(old)<=5:
        for i,j in edges:
            L=D[i][j]
            for k in range(9):
                if k in (i,j):continue
                off=D[k][j]-D[k][i]
                for r in old:
                    test=4*L*r-off*off
                    if not reduce(test):assert test==zero
    def check(Y,D0):
        # Lift the contact equations certified by the residue Y.
        cells=sorted({t for t in D0})
        hits=[i for i,t in enumerate(D0) if t in vals]
        rows=[]
        for i,j in edges:
            if D0[i]==D0[j]:diff=zero
            elif i in hits and j in hits:diff=vals[D0[i]]-vals[D0[j]]
            else:continue
            x=T[j][0]-T[i][0];y=T[j][1]-T[i][1]
            rows.append((2*(A*x+B*y),2*(B*x+C*y),diff+D[0][j]-D[0][i]))
        x,y,h=rows[0]
        for U,V,k in rows[1:]:
            det=x*V-y*U
            if not reduce(det): continue
            z=((h*V-k*y)/det,(k*x-h*U)/det)
            assert (reduce(z[0]),reduce(z[1]),0,0)==Y
            rr=[d(z,t) for t in T]
            assert len(set(rr))==len(cells)
            assert all(reduce(e)==t[0] and t[1]==0 for e,t in zip(rr,D0))
            assert all(rr[i]==vals[D0[i]] for i in hits)
            return z
        assert hits
        assert all(x*V==y*U for U,V,k in rows)
        # An old hit and the first tentative row.
        k=hits[0];r=vals[D0[k]]
        a,b=T[k]
        u=(C*x-B*y)/(2*delta)
        v=(A*y-B*x)/(2*delta)
        L=g(u,v)
        t=(h-x*a-y*b)/(2*L)
        z=(a+t*u,b+t*v)
        J=(-B*u-C*v,A*u+B*v)
        h2=(r/L-t*t)/delta
        # P=z+sqrt(h2)J. Express each squared contact as constant & linear term.
        rr=[(d(z,t)+h2*g(*J),zero if h2==zero else 2*delta*(u*(z[1]-t[1])-v*(z[0]-t[0]))) for t in T]
        assert all(rr[i]==(vals[D0[i]],zero) for i in hits)
        assert all(rr[i]==rr[j] for i,j in edges if D0[i]==D0[j])
        assert all(u*(T[k][1]-b)==v*(T[k][0]-a) for k in hits)
        if h2==zero:
            assert (reduce(z[0]),reduce(z[1]),0,0)==Y
            return z
        if len(h2)==1 and h2[0]>0:
            a,b=h2[0].as_integer_ratio()
            from math import isqrt
            if isqrt(a)**2==a and isqrt(b)**2==b:
                for h in (-F(isqrt(a),isqrt(b)),F(isqrt(a),isqrt(b))):
                    zz=(z[0]+h*J[0],z[1]+h*J[1])
                    if (reduce(zz[0]),reduce(zz[1]),0,0)==Y:return zz
        return None
    return check,T,d

def field(j,pat,sol):
    p,a=root(tuple(sol['f'] or ('0','1')))
    def el(z):
        if type(z)==str:z=[z]
        return sum(F(x).numerator*pow(F(x).denominator,-1,p)*pow(a,i,p) for i,x in enumerate(z))%p
    O=list(map(el,sol['lengths']))
    assert len(set(O)-{0})==len(O)
    D=[[0]*9 for _ in range(9)]
    for (i,k),h in zip(edges,pat):
        D[i][k]=D[k][i]=O[h]
    r2=(p+1)//2
    G=[[(D[0][i]+D[0][k]-D[i][k])*r2%p for k in range(9)] for i in range(9)]
    u,v=next((i,k) for i,k in edges if (G[i][i]*G[k][k]-G[i][k]**2)%p)
    A,B,C=G[u][u],G[u][v],G[v][v]
    delta=(A*C-B*B)%p
    inv=pow(delta,-1,p)
    T=[((C*x-B*y)*inv%p,(A*y-B*x)*inv%p) for x,y in zip(G[u],G[v])]
    def g(x,y):return (A*x*x+2*B*x*y+C*y*y)%p
    def d(z,w):return g(z[0]-w[0],z[1]-w[1])
    assert all(d(T[i],T[k])==D[i][k] for i,k in edges)
    return p,T,A,B,C,delta,d,set(O),a,u,v
def probe(j,pat,sol):
    p,T,A,B,C,delta,d,O,a,u,v=field(j,pat,sol)
    check,T0,d0=lift(sol,p,a,pat,u,v)
    ia,ib=u,v
    r2=(p+1)//2
    bmax=9-len(O)
    pts=set()
    for a,b,c in combinations(T,3):
        x,y=a;u,v=b;w,z=c
        X=(A*(u-x)+B*(v-y))*2%p;Y=(B*(u-x)+C*(v-y))*2%p
        U=(A*(w-x)+B*(z-y))*2%p;V=(B*(w-x)+C*(z-y))*2%p
        den=(X*V-Y*U)%p
        if den==0:continue
        f=pow(den,-1,p)
        h=d(a,b);k=d(a,c)
        pts.add(((x+(h*V-k*Y)*f)%p,(y+(k*X-h*U)*f)%p,0,0))
    def D2(z,w):
        x,y,a,b=((q-r)%p for q,r in zip(z,w))
        return (A*(x*x-a*a)+2*B*(x*y-a*b)+C*(y*y-b*b))%p,2*(A*x*a+B*(x*b+y*a)+C*y*b)%p
    for a,b in combinations(T,2):
        u,v=(b[0]-a[0])%p,(b[1]-a[1])%p
        L=d(a,b)
        inv=pow(L,-1,p)
        assignments=[(a,r,r-s+L) for r,s in product(O,repeat=2)]
        if len(O)<=5:assignments.extend((c,r,d(c,b)-d(c,a)) for c in T if c!=a and c!=b for r in O)
        for c,r,H in assignments:
            x=H*r2*inv%p
            Z=((c[0]+x*u)%p,(c[1]+x*v)%p)
            h2=(r*inv-x*x)*pow(delta,-1,p)%p
            e=pow(h2,(p+1)//4,p)
            if (e*e-h2)%p:
                for t in (e,-e):
                    pts.add((*Z,-t*(B*u+C*v)%p,t*(A*u+B*v)%p))
            else:
                for t in (e,-e):
                    pts.add(((Z[0]-t*(B*u+C*v))%p,(Z[1]+t*(A*u+B*v))%p,0,0))
    T=[(*a,0,0) for a in T]
    O={(x,0) for x in O}
    counts['positions']+=len(pts)
    E={}
    lifts=dict(zip(T,T0))
    for x in sorted(pts):
        S=set()
        for y in T:
            ds=D2(x,y)
            if ds not in O:S.add(ds)
            if len(S)>bmax:break
        if len(S)>bmax:continue
        q=check(x,[D2(x,y) for y in T])
        counts['checked']+=1
        if x in T:
            counts['anchors']+=1
            assert lifts[x]==q
            continue
        assert (0,0) not in S
        if q is None:counts['binary']+=1
        lifts[x]=q
        E[x]=S
    counts['usable']+=len(E)
    I=sorted(E)
    D={(x,y):{D2(x,y)}-O for x,y in combinations(I,2)}
    out=Counter()
    def rec(V,R,L):
        nodes[len(V)]+=1
        if len(V)>=10:
            Q=T+V
            c=Counter(D2(x,y) for x,y in combinations(Q,2))
            assert (0,0) not in c and len(c)==9
            assert all(lifts[x] is not None and len(lifts[x][0])==1 for x in Q)
            I0,ff=j
            ss=F(-ff[0],ff[1])
            AA=anchors(I0,ss)
            def to_point(x):
                (r,),(s,)=lifts[x]
                return tuple(u+r*(a-u)+s*(b-u) for u,a,b in zip(AA[0],AA[ia],AA[ib]))
            R0=list(map(to_point,Q))
            assert R0[:9]==AA
            c0=Counter(g(*vec(x,y)) for x,y in combinations(R0,2))
            assert 0 not in c0 and len(c0)==len(c)
            assert sum(v<=len(Q) for v in c0.values())==5
            length=min(c0)
            x,y=next((x,y) for x,y in combinations(R0,2) if g(*vec(x,y))==length)
            u,v=vec(y,x)
            L0=[(((u+v)*a+v*b)/length,(-v*a+u*b)/length) for a,b in (vec(t,x) for t in R0)]
            assert all(c.denominator==1 for pt in L0 for c in pt)
            key=canonical([(int(a),int(b)) for a,b in L0])
            classified[I0,len(Q),len(c)].add(key)
            out[len(Q),len(c)]+=1
            hist[len(Q),len(c)]+=1
        for i,x in enumerate(R):
            if len(V)+len(R)-i<10:break
            U=L|E[x]
            if len(U)>bmax:continue
            for y in V:U|=D[y,x]
            if len(U)<=bmax:rec(V+[x],R[i+1:],U)
    rec([],I,set())
    if out:print(j,'positions',len(E),'extensions',sorted(out.items()),flush=True)
    return out


def spec(I,exc):
    T=[tuple(map(P,p)) for p in anchors(I,P([0,1]))]
    O=sorted({d(T[i],T[j]) for i,j in edges})
    idx=[O.index(d(T[i],T[j])) for i,j in edges]
    nu=0;good=[]
    counts.clear();nodes.clear();hist.clear()
    for x in sorted(exc):
        if not poly(x).count_roots(-sp.oo,sp.oo):continue
        nu+=1
        vals=[]
        for y in O:
            q=poly(y).set_domain(sp.QQ).rem(poly(x).set_domain(sp.QQ))
            vals.append([str(q.nth(i)) for i in range(len(x)-1)])
        sol={'f':[str(F(z,x[-1])) for z in x],'lengths':vals}
        out=probe((I,x),idx,sol)
        if out:
            assert out=={(19,9):99 if I==124 else 66,(20,9):15 if I==124 else 12,(21,9):1}
            assert len(x)==2
            good.append(F(-x[0],x[1]))
    assert sorted(good)==([-7,-6,0,1] if I==124 else [-2,F(-1,2),F(1,2),2])
    print("tested",I,nu,"counts",sorted(counts.items()),"nodes",sorted(nodes.items()),flush=True)

for I in (124,520):
    spec(I,generic(I,*tally(I)))
print("unmarked",sorted((k,len(v)) for k,v in classified.items()))
for n,expected in ((19,47),(20,6),(21,1)):
    actual=len(classified[124,n,9]|classified[520,n,9])
    assert actual==expected
    print("union",n,actual)
