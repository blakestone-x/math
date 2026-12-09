#!/usr/bin/env python3
"""Exact pair-profile guard for six-anchor perpendicular antipodal triple."""
from itertools import combinations, product
from collections import Counter
from math import gcd
from functools import reduce
import sympy as sp

zero=()
one=(1,)
A=(1,0,1)
C=(1,0,-1)
D=(0,2)
def trim(L):
    while L and not L[-1]: L.pop()
    return tuple(L)
def add(a,b):
    return trim([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b)))])
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    if not a or not b:return zero
    w=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):w[i+j]+=c*d
    return trim(w)
def sc(a,c):return tuple(c*x for x in a) if c else zero
def canon(p):
    if not p:return p
    d=reduce(gcd,p)*(-1 if p[-1]<0 else 1)
    return tuple(x//d for x in p)
def va(a,b):return tuple(add(x,y) for x,y in zip(a,b))
def vs(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def vm(a,k):return tuple(mul(x,k) for x in a)
def det2(a,b,c,d):return sub(mul(a,d),mul(b,c))
def det3(a,b,c):
    return add(sub(mul(a[0],det2(b[1],b[2],c[1],c[2])),
                   mul(a[1],det2(b[0],b[2],c[0],c[2]))),
               mul(a[2],det2(b[0],b[1],c[0],c[1])))
L=((zero,zero,zero),(C,zero,zero),(neg(C),zero,zero),(D,zero,zero),
   (neg(D),zero,zero),(zero,one,zero),(zero,zero,one))
pairs=list((i,j) for i in range(7) for j in range(i,7))
def pair_profiles(T=()):
    if len(T)==3:
        yield T
        return
    for P in pairs:
        same=T.count(P)
        if same>=2 or (same and P[0]==P[1]):continue
        if any(Q!=P and set(P)&set(Q) for Q in T):continue
        yield from pair_profiles(T+(P,))

def ledger():
    counts=Counter()
    exceptional,denoms=set(),set()
    total=0
    for T in pair_profiles():
        total+=1
        early=next((i for i,(a,b) in enumerate(T) if a!=b),None)
        if early is None:continue
        used=[i for i in (1,2) if i+4 in sum(T,())]
        k=len(used)
        sums=[va(L[a],L[b]) for a,b in T]
        for mask in range(8):
            if mask>>early&1 or any(a==b and mask>>i&1 for i,(a,b) in enumerate(T)):continue
            dif=[vs(L[a],L[b]) if mask>>i&1 else vs(L[b],L[a]) for i,(a,b) in enumerate(T)]
            eq=[vs(sums[1],sums[0]),vs(sums[2],sums[0]),
                vs(vs(vm(dif[2],A),vm(dif[0],C)),vm(dif[1],D))]
            M=[[*(R[i] for i in used),neg(R[0])] for R in eq]
            rank=arank=0
            pivot=obs=pair=None
            for (i,j),(a,b) in product(combinations(range(3),2),combinations(range(k+1),2)):
                p=det2(M[i][a],M[i][b],M[j][a],M[j][b])
                if p:
                    arank=2
                    if b<k:rank=2;pair=i,j,p
                    elif not obs:obs=p
            if k==2:
                p=det3(*M)
                if p:arank=3;obs=p
            for i,a in product(range(3),range(k)):
                if M[i][a]:
                    rank=max(rank,1)
                    if not pivot:pivot=i,a,M[i][a]
            if not arank:
                if rank:arank=rank
                else:
                    obs=next((R[0] for R in eq if R[0]),None)
                    if obs:arank=1
            base=(k,rank)
            if arank>rank:
                assert obs
                exceptional.add(canon(obs))
                counts[(*base,"inconsistent")]+=1
                continue
            assert k==rank  # no generic rank-deficient consistent row
            N=[];den=one
            if k==1:
                i,a,den=pivot
                N=[M[i][1]]
            if k==2:
                i,j,den=pair
                N=[det2(M[i][2],M[i][1],M[j][2],M[j][1]),
                   det2(M[i][0],M[i][2],M[j][0],M[j][2])]
            def subst(R):
                return reduce(add,(mul(R[i],n) for i,n in zip(used,N)),mul(R[0],den))
            S,x,y=subst(sums[0]),subst(dif[0]),subst(dif[1])
            denoms.add(canon(den))
            norm=sub(sub(add(mul(x,x),mul(y,y)),sc(mul(mul(A,A),mul(den,den)),4)),
                     sc(mul(A,mul(S,den)),4))
            if norm:
                exceptional.add(canon(norm))
                counts[(*base,"norm")]+=1
            else:
                assert not S  # every generic norm identity has radius one
                counts[(*base,"identity")]+=1
    expected={(0,0,"inconsistent"):899,(1,1,"inconsistent"):5026,
              (2,2,"inconsistent"):3880,(2,2,"norm"):842,
              (2,2,"identity"):48,(0,0,"identity"):1,(1,1,"identity"):14}
    assert total==4935 and counts==expected
    assert (len(exceptional),len(denoms))==(953,14)
    print("pair profiles",total,"oriented",sum(counts.values()),"rows",sorted(counts.items()))
    t=sp.symbols("t")
    polys=set()
    for p in exceptional|denoms:
        f=sp.Poly.from_list(p[::-1],t,domain=sp.QQ)
        polys.update(g.monic() for g,e in f.factor_list()[1])
    factors=sorted((h for h in polys if h.as_expr() not in [t,t*t+2*t-1]
                    and h.count_roots(0,sp.Rational(5,12))),
                   key=lambda p:sp.default_sort_key(p.as_expr()))
    assert len(polys)==474 and len(factors)==102
    degrees=Counter(h.degree() for h in factors)
    assert degrees=={1:2,2:10,3:27,4:52,6:11}
    print("obstruction polynomials",len(exceptional),"denominators",len(denoms),
          "irreducible factors",len(polys))
    print("retained factors",len(factors),"degrees",sorted(degrees.items()))
    return factors



from itertools import permutations
class Mod:
    def __init__(self,p):
        self.p=p
        self.add=lambda a,b:(a+b)%p
        self.sub=lambda a,b:(a-b)%p
        self.mul=lambda a,b:(a*b)%p
        self.div=lambda a,b:a*pow(b%p,-1,p)%p
        self.z=0
        self.one=1
        self.is_zero=lambda a:a%p==0

def pins(ops,c,d):
    a,s,m,f=ops.add,ops.sub,ops.mul,ops.div
    o,z=ops.one,ops.z
    two=a(o,o);four=a(two,two)
    ns=lambda x:s(z,x)
    v=[(o,z),(z,o),(c,d)]
    centers=[P for w in v for P in [w,tuple(ns(x) for x in w)]]
    old=[two,a(two,m(two,c)),s(two,m(two,c)),a(two,m(two,d)),s(two,m(two,d))]
    def d2(P,Q):
        x=s(P[0],Q[0]);y=s(P[1],Q[1])
        return a(m(x,x),m(y,y))
    def mats(x,y):
        det=s(m(x[0],y[1]),m(x[1],y[0]))
        if ops.is_zero(det):raise ZeroDivisionError
        return tuple(tuple(f(j,det) for j in w) for w in [(y[1],ns(x[1])),(ns(y[0]),x[0])])
    trs={}
    for i,j,k in combinations(range(6),3):
        x=tuple(m(two,s(y,z0)) for y,z0 in zip(centers[j],centers[i]))
        y=tuple(m(two,s(w,z0)) for w,z0 in zip(centers[k],centers[i]))
        trs[i,j,k]=mats(x,y)
    ps={}
    for k in range(3):
        i,j=[h for h in range(3) if h!=k]
        for flip in (0,1):
            x=tuple((a if flip else s)(r,t) for r,t in zip(v[i],v[j]))
            ps[k,flip]=mats(x,v[k])
    def eval_pin(pin):
        if pin[0]==0:
            h=pin[1:4];r0,r1,r2=[old[j] for j in pin[4:]]
            rr,ss=s(r0,r1),s(r0,r2)
            W=trs[h]
        else:
            k,g,i,j=pin[1:];W=ps[k,g]
            rr=z;ss=f(s(old[j],old[i]),four)
        return tuple(a(m(r,rr),m(t,ss)) for r,t in W)
    def pin_ids():
        for H in trs:
            for M in product(range(5),repeat=3):
                yield (0,*H,*M)
        for k,g in ps:
            for i,j in permutations(range(5),2):
                yield (1,k,g,i,j)
    def fit(pin,P):
        if pin[0]==0:
            return d2(P,centers[pin[1]])==old[pin[4]]
        return d2(P,centers[2*pin[1]])==old[pin[3]]
    return centers,old,d2,eval_pin,pin_ids,fit
PR=(101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263)
def modchart(h):
    L=[int(x) for x in h.clear_denoms(convert=True)[1].all_coeffs()]
    for p in PR:
        if L[0]%p==0:continue
        O=Mod(p)
        for t0 in range(p):
            if sum(a*pow(t0,len(L)-1-i,p) for i,a in enumerate(L))%p:continue
            den=(1+t0*t0)%p
            if not den:continue
            c=O.div(1-t0*t0,den);d=O.div(2*t0,den)
            try: E,old,d2,P,ids,fit=pins(O,c,d)
            except ZeroDivisionError:continue
            if len(set(old+[0,4]))!=7:continue
            return p,t0,E,old,d2,P,ids,fit
    raise AssertionError("no usable small prime",h)
def modpairs(h):
    p,t0,E,old,d2,P,ids,fit=modchart(h)
    tested={}
    valid={}
    for pin in ids():
        q=P(pin)
        if not fit(pin,q):continue
        if q not in tested:
            extra={d2(q,w) for w in E}-set(old)
            tested[q]=extra if len(extra)<=2 else None
        extra=tested[q]
        if extra is not None:valid.setdefault(q,[]).append(pin)
    K=list(valid)
    accepted=[(i,j) for i,j in combinations(K,2)
              if d2(i,j)==4 and len(tested[i]|tested[j])<=2]
    involved={a for pair in accepted for a in pair}
    return p,t0,[(i,j) for i,j in accepted],{x:valid[x] for x in involved},len(valid)

from sympy.polys.polyclasses import ANP
class Field:
    def __init__(self,h):
        self.h=h
        mod=[sp.QQ.convert(x) for x in h.all_coeffs()]
        self.el=lambda L:ANP([sp.QQ.convert(x) for x in L],mod,sp.QQ)
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.add=lambda a,b:a+b
        self.sub=lambda a,b:a-b
        self.mul=lambda a,b:a*b
        self.div=lambda a,b:a/b
        self.is_zero=lambda a:not a
        self.intervals=[I for I,e in h.intervals()]
        self.cache={}
    def sign(self,p,i):
        if not p:return 0
        K=tuple(p.to_list()),i
        if K in self.cache:return self.cache[K]
        C=[sp.Rational(x) for x in K[0]]
        while True:
            a,b=self.intervals[i]
            A=B=sp.Integer(0)
            for c in C:
                V=(A*a,A*b,B*a,B*b)
                A,B=min(V)+c,max(V)+c
            if A>0:self.cache[K]=1;return 1
            if B<0:self.cache[K]=-1;return -1
            assert a<b
            self.intervals[i]=self.h.refine_root(a,b,steps=8)

def key(x):return tuple(x.to_list())
def pkey(P):return tuple(key(x) for x in P)
def exact_pairs(h, modinfo):
    p,t0,MP,md,sz=modinfo
    if not MP:return [],0
    F=Field(h)
    z,o,t=F.z,F.one,F.v
    c=(o-t*t)/(o+t*t);d=(2*t)/(o+t*t)
    E,old,d2,P,ids,fit=pins(F,c,d)
    oldkeys={key(x) for x in old}
    real=[i for i in range(len(F.intervals)) if all(F.sign(a,i)>0 for a in [t,c-d,d])]
    assert real
    tested={}
    valid={}
    for a,IDs in md.items():
        cand={}
        for pin in IDs:
            w=P(pin)
            if not fit(pin,w):continue
            k=pkey(w)
            if k not in tested:
                ds=[d2(w,z) for z in E]
                H={key(d) for d in ds}-oldkeys
                types=[]
                if len(H)<=2:
                    for i in real:
                        if all(F.sign(q,i)>0 and F.sign(4*o-q,i)>0 for q in ds):
                            types.append(i)
                tested[k]=(w,H,types)
            if tested[k][2]:cand[k]=tested[k]
        valid[a]=list(cand.values())
    final={}
    for a,b in MP:
        for (x,I,r),(y,J,s) in product(valid[a],valid[b]):
            if d2(x,y)!=4*o or len(I|J)>2:continue
            for j in set(r)&set(s):
                if all(F.sign(P0[0]*P0[0]+P0[1]*P0[1]-o,j)<=0 for P0 in (x,y)):
                    continue
                k=(j,*sorted((pkey(x),pkey(y))))
                final[k]=(F,E,x,y,j)
    return list(final.values()),len(tested)

ans=Counter()
total_tested=0
prime_max=0
physical=0
for i,h in enumerate(ledger()):
    rows=modpairs(h)
    a,b=exact_pairs(h,rows)
    ans[len(rows[2])]+=1
    total_tested+=b
    prime_max=max(prime_max,rows[0])
    physical+=len(a)
assert ans=={6:100,8:1,10:1} and physical==0
print("modular pair counts by angle factor",sorted(ans.items()))
print("exact reconstructed point occurrences",total_tested,"maximum chosen prime",prime_max)
print("physical displaced diameters",physical)
