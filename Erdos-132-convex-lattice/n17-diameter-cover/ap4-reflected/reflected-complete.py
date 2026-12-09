#!/usr/bin/env python3
"""Exact AP4 reflected all-novel arc certificate."""
from collections import Counter, defaultdict
from itertools import product
from math import comb, isqrt, lcm
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

P,t=ring('t', QQ)
T=(1+t*t)**3
S=2*t*(1+t*t)**2
C=(1-t*t)*(1+t*t)**2
S3=3*S-4*(2*t)**3
C3=4*(1-t*t)**3-3*C
K=C-C3
S2=4*t*(1-t*t)*(1+t*t)
sz=[4*S*S,4*S2*S2,4*S3*S3,T*T]
factors={}
def possible(f):
    """Descartes on t=9*x/(100*(1+x)); overinclusive across the open interval."""
    key=tuple(sorted(f.terms()))
    if key not in factors:
        d=f.degree()
        c=[0]*(d+1)
        for (i,),a in f.items():
            c[i]=a
        l=lcm(*[int(getattr(a,"denominator",1)) for a in c])
        v=[int(a*l)*9**i*100**(d-i) for i,a in enumerate(c)]
        q=[sum(v[i]*comb(d-i,j-i) for i in range(j+1)) for j in range(d+1)]
        factors[key]=min(q)<0<max(q)
    return factors[key]
@lru_cache(maxsize=65536)
def clean(g):
    for p in (t,1+t*t,1-t,1+t):
        while g and not g.rem(p): g=g.exquo(p)
    return g
PRIME_OK=all(65521%i for i in range(2,isqrt(65521)+1))

def could_share(a,b):
    if not a or not b:
        return True
    # Full-degree reduction modulo p preserves a common positive-degree
    # factor (after removal of rational content).
    p=65521
    assert PRIME_OK
    def vec(f):
        a=[0]*(f.degree()+1)
        for (j,),c in f.items():
            if c.denominator%p==0:
                return None
            a[j]=(int(c.numerator)*pow(int(c.denominator),-1,p))%p
        return a if a[-1] else None
    a,b=vec(a),vec(b)
    if a is None or b is None: return True
    while b:
        u=pow(b[-1],-1,p)
        while len(a)>=len(b):
            shift=len(a)-len(b)
            q=a[-1]*u%p
            for i,c in enumerate(b):
                a[i+shift]=(a[i+shift]-q*c)%p
            while a and a[-1]==0: a.pop()
        a,b=b,a
    return len(a)>1

def nonzero_factors(g):
    if not g or g.degree()<=0 or not possible(g): return []
    return [f for f,_ in g.factor_list()[1] if f!=t and f!=1+t*t and possible(f)]

def rational(index):
    U=T+[-S3,-S,S,S3][index]
    V=2*[C3,C,C,C3][index]
    D=4*T*T*V*V
    v=[4*V*V*p for p in sz]
    for ss,cc in zip([-S3,-S,S,S3],[C3,C,C,C3]):
        v.append((5*T+4*ss)*T*V*V+4*T*T*U*U-8*T*U*V*cc)
    return D,v

def ordinary(D,v,ops,branch,arc,pr,hnum,hden):
    add,sub,scale,mul,norm,zero=ops
    pair=[(add(a,b),sub(a,b)) for a,b in product(v,repeat=2)]
    cnt=Counter()
    generics=[]
    roots=defaultdict(set)
    for i,j,k,l in product(range(8),repeat=4):
        q=(i,j,k,l)
        qr=q[::-1]
        if q>qr or q==arc or qr==arc or max(map(q.count,q))>2: continue
        a,c=pair[8*i+l]
        b,d=pair[8*j+k]
        g=sub(scale(c,S),scale(d,S3))
        ng=norm(g)
        ng=clean(ng)
        if ng and (ng.degree()<=0 or not possible(ng)):
            continue
        cnt['angular']+=1
        A=sub(a,b)
        B=d
        N=add(scale(sub(b, D),K),scale(A,C))
        M1=add(scale(mul(A,A),S*S),scale(mul(B,B),K*K))
        M2=mul(D,N)
        F=sub(scale(M1,T*T),scale(M2,4*K*S*S))
        nf=norm(F)
        nf=clean(nf)
        if not could_share(ng,nf): continue
        h=ng.gcd(nf)
        if h and h.degree()<=0:
            continue
        preserve=nonzero_factors(h)
        if h and not preserve:
            continue
        cnt['norm']+=1
        for m in range(8):
            G=sub(N,scale(v[m],2*K))
            ng2=norm(G)
            if zero(g) and zero(F) and zero(G):
                generics.append((i,j,k,l,m))
            elif not h:
                for f in nonzero_factors(clean(ng2)):
                    roots[f].add((i,j,k,l,m))
            else:
                for f in preserve:
                    if not ng2.rem(f):
                        roots[f].add((i,j,k,l,m))
    def survive(f,qs):
        # No two of the eight specified labels can coincide.
        for i in range(8):
            for j in range(i):
                d=sub(v[i],v[j])
                if norm(d).rem(f):
                    continue
                # In a quadratic field retain possible one-sheet coincidences.
                if isinstance(d,tuple):
                    if any(a.rem(f) for a in d): continue
                return set()
        ans=set()
        for i,j,k,l,m in qs:
            q=(i,j,k,l)
            a,c=pair[8*i+l]
            b,B=pair[8*j+k]
            A=sub(a,b)
            Z=sub(scale(add(v[m],v[pr]),4*K*S*hden),
                  scale(mul(hnum,A),2*S))
            Y=scale(B,hden*T*K)
            if not all(any(not norm(sub(sign,scale(w,4*K*S*hden))).rem(f) for w in v)
                       for sign in (add(Z,Y),sub(Z,Y))):
                continue
            ans.add(q)
            ans.add(q[::-1])
        return ans
    ge={q for i,j,k,l,m in generics for q in ((i,j,k,l),(l,k,j,i))}
    left={f:survive(f,qs) for f,qs in roots.items()}
    counts=Counter(map(len,left.values()))
    print(branch,tuple(cnt[k] for k in ('angular','norm')),
          'generic',len(ge),'factors',len(roots),'extra',sorted(counts.items()),flush=True)
    overall=max((len(ge|x) for x in left.values()),default=len(ge))
    if overall>4:
        print("OVER",overall,[(f.as_expr(),sorted(x)) for f,x in left.items() if len(ge|x)>9],flush=True)
    assert overall<=4
    return overall

def solve_rational(i):
    D,v=rational(i)
    U=T+[-S3,-S,S,S3][i]
    V=2*[C3,C,C,C3][i]
    return ordinary(2*D,v,(lambda a,b:a+b,lambda a,b:a-b,lambda a,b:a*b,
             lambda a,b:a*b,lambda a:a,lambda a:not a),f"novel radial {i}",
             (4,5,6,7),4+i,T*U,V)

def quadratic(H,center,old_slot,old_value,pr,tag):
    # Work in z=h*T-center, with z^2=H.
    def add(a,b): return (a[0]+b[0],a[1]+b[1])
    def sub(a,b): return (a[0]-b[0],a[1]-b[1])
    def scale(a,s): return (a[0]*s,a[1]*s)
    def mul(a,b): return (a[0]*b[0]+H*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    def norm(a):
        n=a[0]*a[0]-H*a[1]*a[1]
        assert n or zero(a)
        return n
    def zero(a): return not a[0] and not a[1]
    D=T*T
    v=[(p,P.zero) for p in sz]
    arc=[]
    for k,(ss,cc) in enumerate(zip([-S3,-S,S,S3],[C3,C,C,C3])):
        if k==old_slot:
            arc.append(old_value)
        else:
            arc.append(len(v))
            v.append((H+center*center+5*D/4+ss*T-2*cc*center,2*(center-cc)))
    if old_slot!=-1:
        v.append((H+center*center+D/4,2*center))
    return ordinary((2*D,P.zero),v,(add,sub,scale,mul,norm,zero),tag,
               tuple(arc),pr,(center,P.one),P.one)

def solve_old(i):
    return quadratic(sz[i]-T*T/4,P.zero,-1,-1,i,f"old radial {i}")

def solve_hit(k,j):
    ss=[-S3,-S,S,S3][k]
    cc=[C3,C,C,C3][k]
    H=cc*cc-5*T*T/4-ss*T+sz[j]
    return quadratic(H,cc,k,j,7,f"old arc hit {(k,j)}")

if __name__=='__main__':
    import sys
    flag=sys.argv[1] if len(sys.argv)>1 else "all"
    if flag in ("all","arc"):
        for i in range(4): print("cap",solve_rational(i),flush=True)
        for i in (1,2): print("cap",solve_old(i),flush=True)
    if flag in ("all","radial"):
        for k,j in [(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,1),(2,2),(3,3)]:
            print("cap",solve_hit(k,j),flush=True)
