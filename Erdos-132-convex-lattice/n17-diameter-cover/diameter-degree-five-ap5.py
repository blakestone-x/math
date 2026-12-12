from itertools import combinations
from functools import lru_cache
from sympy import ZZ, Poly, Symbol, Rational
from sympy.polys.factortools import dup_zz_factor,dup_zz_cyclotomic_poly
from sympy.polys.densearith import dup_mul,dup_rem,dup_quo
from sympy.polys.euclidtools import dup_gcd

# Laurent polynomials as dictionaries of integer coefficients.
def es(*A):
    r={}
    for a in A:
        for k,x in a.items():r[k]=r.get(k,0)+x
    return {k:x for k,x in r.items() if x}
def ez(n):return {} if n==0 else {0:n}
def esc(a,f):return {k:v*f for k,v in a.items() if v*f}
def em(a,b):
    r={}
    for i,x in a.items():
        for j,y in b.items():r[i+j]=r.get(i+j,0)+x*y
    return {k:x for k,x in r.items() if x}
def dense(a):return [] if not a else [a.get(k,0) for k in range(min(a),max(a)+1)]
@lru_cache(maxsize=None)
def small_orders(n):
    out=set()
    for i in range(1,6*n+1):
        f=dup_zz_cyclotomic_poly(i,ZZ)
        assert not dup_rem([1]+[0]*(i-1)+[-1],f,ZZ)
        out.add(tuple(f))
    return out

def shift(p,n):return {i+n:a for i,a in p.items()}
def cut(A,F):
    F=list(reversed(dense(F)))
    if not F:return [1]
    while len(A)>1:
        G=dup_gcd(A,F,ZZ)
        if len(G)<=1:return A
        A=dup_quo(A,G,ZZ)
    return A
def univariate(A):return list(reversed(dense(A)))
def recon(idx,vals):
    i,j,k=idx
    aj=es(ez(0),{j:1},{i:-1});bj=es({-j:1},{-i:-1})
    ak=es({k:1},{i:-1});bk=es({-k:1},{-i:-1})
    da=es(vals[0],esc(vals[1],-1));db=es(vals[0],esc(vals[2],-1))
    D=es(em(bj,ak),esc(em(aj,bk),-1))
    U=es(em(da,ak),esc(em(aj,db),-1))
    V=es(em(bj,db),esc(em(da,bk),-1))
    R=es(em(es(vals[0],ez(-1)),D),shift(U,-i),shift(V,i))
    N=es(em(U,V),esc(em(R,D),-1))
    circle=es(em(U,V),esc(em(D,D),-1))
    return D,U,V,N,circle
def extra(idx,D,U,V,squarebase,other):
    i,k=idx
    return es(em(es(squarebase,esc(other,-1)),D),
       esc(em(es({-k:1},{-i:-1}),U),-1),
       esc(em(es({k:1},{i:-1}),V),-1))
def exact_after_filters(p,n):
    c,FF=dup_zz_factor(p,ZZ)
    rec=[c];good=[1];bad=small_orders(n)
    for f,j in FF:
        for _ in range(j):
            rec=dup_mul(rec,f,ZZ)
            if tuple(f) not in bad:good=dup_mul(good,f,ZZ)
    assert rec==p
    return good

from sympy import Poly, Symbol, Rational
from sympy.polys.euclidtools import dup_gcd
from collections import Counter
x=Symbol("x")
@lru_cache(maxsize=None)
def stripArc(f,n):
    f=list(f)
    if f==f[::-1]:
        if len(f)%2==0:return False
        d=(len(f)-1)//2
        if d==0:return True
        u,z0=2,x
        E=f[d]+f[d-1]*z0
        for k in range(2,d+1):
            u,z0=z0,(x*z0-u).expand()
            E+=f[d-k]*z0
        return Poly(E,x).count_roots(Rational(2)-Rational(10,9*n*n),2)==0
    # A nonzero unit-circle root is also a root of the reversed polynomial.
    return len(dup_gcd(f,f[::-1],ZZ))==1


from collections import Counter
from itertools import product
from sympy import QQ,CRootOf,nextprime
from collections import Counter
B=list(range(5));L=[ez(1)]+[{0:2,j:-1,-j:-1} for j in range(1,5)]
def delta(A,B,C,D):return es(em(A,D),esc(em(B,C),-1))
def solvem(A,B,C,D,x,y):
    return delta(A,B,C,D),delta(x,B,y,D),delta(A,x,C,y)
def twoknown(i,j,d,e,k=None,R=None):
    if R is not None:
        return solvem({-i:1},{i:1},{-j:1},{j:1},es(ez(1),R,esc(d,-1)),es(ez(1),R,esc(e,-1)))
    assert k is not None
    return solvem({-k:1},{k:1},es({-j:1},{-i:-1}),es({j:1},{i:-1}),ez(1),es(d,esc(e,-1)))
def raw():
    for contact in (True,False):
        # Two known arc labels: radius is known or equals a missing arc incidence.
        for inds in combinations(B[1:] if contact else B,1 if contact else 2):
            for abc in combinations(range(1,5),1 if contact else 2):
                ii=((0,)+inds) if contact else inds
                d,e=[L[k] for k in ((0,)+abc if contact else abc[::-1])]
                i,j=ii
                for R in L[1:]:
                    D,U,V=twoknown(i,j,d,e,R=R)
                    N=es(em(U,V),esc(em(R,em(D,D)),-1))
                    yield contact,2,D,U,V,N
                for k in B:
                    if k in ii:continue
                    D,U,V=twoknown(i,j,d,e,k=k)
                    Rnum=es(em(es(d,ez(-1)),D),shift(U,-i),shift(V,i))
                    N=es(em(U,V),esc(em(Rnum,D),-1))
                    yield contact,2,D,U,V,N
        # If more known arc lengths occur, any three suffice.
        for inds in combinations(B[1:] if contact else B,2 if contact else 3):
            for abc in combinations(range(1,5),2 if contact else 3):
                ii=((0,)+inds) if contact else inds
                v=[L[k] for k in ((0,)+abc[::-1] if contact else abc[::-1])]
                D,U,V,N,C=recon(ii,v)
                yield contact,3,D,U,V,N

def getfields():
    out={};H=Counter();I=Counter()
    for contact,q,D,U,V,N in raw():
        H[contact,q,'raw']+=1
        C=es(em(U,V),esc(em(D,D),-1))
        if not C or not U or not V:continue
        assert N,('generic non-unit candidate',contact,q,D,U,V)
        P0=cut(univariate(N),C);P0=cut(P0,D);P0=cut(P0,U);P0=cut(P0,V)
        if len(P0)<=1:continue
        c,FF=dup_zz_factor(P0,ZZ);bad=small_orders(4)
        replay=[c]
        for f,j in FF:
            for _ in range(j):replay=dup_mul(replay,f,ZZ)
        assert replay==P0
        for f,k in FF:
            if tuple(f) not in bad and not stripArc(tuple(f),4):
                H[contact,q,'phase']+=1
                out.setdefault(tuple(f),[]).append((contact,q,D,U,V))
                I[len(f)-1]+=1
    for con in (True,False):
        for q in (2,3):print('contact' if con else 'crossing',q,H[con,q,'raw'],H[con,q,'phase'],flush=True)
    print('fields',len(out),flush=True)
    return out

def eval0(F,w,K):
    return sum((K(c)*w**j for j,c in F.items()),K.zero)
def candidate_pairs():
    out=getfields(); total=Counter(); groups=[]
    for f,rows in sorted(out.items()):
        t=Symbol('t');K=QQ.algebraic_field(CRootOf(Poly.from_list(f,t),0));w=K.unit
        A=[w**j for j in B]+[K.zero];B0=[w**-j for j in B]+[K.zero]
        L0=[eval0(x,w,K) for x in L]
        uniq={}
        for contact,q,D,U,V in rows:
            delta0=eval0(D,w,K);assert delta0
            p=eval0(U,w,K)/delta0;r=eval0(V,w,K)/delta0
            arr=[(p-a)*(r-b) for a,b in zip(A,B0)]
            # For an actual phase unit-contact precedes all others, or none is unit;
            # the number of known incidences matches the chosen branch minimum.
            if contact!=(arr[0]==K.one) or (not contact and any(d==K.one for d in arr[:5])):continue
            if any(not d for d in arr) or len(set(arr[:5]))!=5:continue
            C=sum(d in L0 for d in arr[:5])
            if C!=q:continue
            S=set(arr+L0)
            if not 6<=len(S)<=8:continue
            uniq[(p,r)]=len(S)
        for p,q in uniq:
            total[uniq[p,q]]+=1
            groups.append((f,K,w,A,B0,L0,p,q,uniq[p,q]))
    print('known spectrum sizes',sorted(total.items()),flush=True)
    assert total=={8:184}
    return groups
def exclude_four():
    for contact in (True,False):
        hits=trials=0
        if contact:
            choices=[((0,)+u,[L[i] for i in (0,)+v[::-1]]) for u in combinations(B[1:],3) for v in combinations(range(1,5),3)]
        else:
            choices=[(u,[L[i] for i in v[::-1]]) for u in combinations(B,4) for v in combinations(range(1,5),4)]
        for J,s0 in choices:
            trials+=1
            D,U,V,N,C=recon(J[:3],s0[:3])
            if not C:continue
            E=extra((J[0],J[3]),D,U,V,s0[0],s0[3])
            F=dup_gcd(univariate(N),univariate(E),ZZ)
            assert F
            if len(F)<=1:continue
            F=cut(F,C)
            if len(F)<=1:continue
            c,Q=dup_zz_factor(F,ZZ);bad=small_orders(4)
            for q,k in Q:
                if tuple(q) not in bad and not stripArc(tuple(q),4):hits+=1
        print('at least four known', 'contact' if contact else 'crossing',trials,hits,flush=True)
        assert not hits
exclude_four()
result=candidate_pairs()
def solve3(a,b,c,d,inv):
    A,B=a[1]-a[0],b[1]-b[0]
    U,V=a[2]-a[0],b[2]-b[0]
    Q=inv(B*U-A*V)
    return (c*U-A*d)*Q,(B*d-c*V)*Q
def normpoly(f,z,p):
    u=0
    for c in f:u=(u*z+c)%p
    return u
def search(f,values,offset):
    prime=1009
    for _ in range(200):
        if f[0]%prime==0:prime=int(nextprime(prime));continue
        bad=any(int(c.denominator)%prime==0 for V in values for c in V.to_list())
        if bad:prime=int(nextprime(prime));continue
        for t in range(1,prime):
            if normpoly(f,t,prime):continue
            def ev(x):
                out=0
                for c in x.to_list():
                    out=(out*t+int(c.numerator)*pow(int(c.denominator),-1,prime))%prime
                return out
            rs=list(map(ev,values))
            if len(set(rs[offset:]+[0]))!=9:continue
            a=rs[:7];b=rs[7:14]
            if ((b[1]-b[0])*(a[2]-a[0])-(a[1]-a[0])*(b[2]-b[0]))%prime==0:continue
            return prime,rs
        prime=int(nextprime(prime))
    raise Exception(('no suitable prime',f))

def dist(x,y,a,b):return (x-a)*(y-b)
def extend(f,K,w,A,B,L,p,q,sz):
    a=A+[p];b=B+[q];assert len(a)==7
    S=list(set(L+[dist(p,q,h,k) for h,k in zip(A,B)]));assert len(S)==8
    prime,vals=search(f,a+b+S,14);aa,bb,X=vals[:7],vals[7:14],vals[14:]
    rr=set(X+[0]);W=set(S+[K.zero]);keep=set();modhits=0
    old=set(zip(a,b))
    di=pow(((bb[1]-bb[0])*(aa[2]-aa[0])-(aa[1]-aa[0])*(bb[2]-bb[0]))%prime,-1,prime)
    for i,j,k in product(range(8),repeat=3):
        x,y=solve3(aa,bb,X[i]-X[j],X[i]-X[k],lambda v:di);x%=prime;y%=prime
        if (dist(x,y,aa[0],bb[0])-X[i])%prime:continue
        if any(dist(x,y,u,v)%prime not in rr for u,v in zip(aa,bb)):continue
        modhits+=1
        r,s=solve3(a,b,S[i]-S[j],S[i]-S[k],lambda z:K.one/z)
        if dist(r,s,a[0],b[0])!=S[i]:continue
        if any(dist(r,s,u,v) not in W for u,v in zip(a,b)):continue
        if (r,s) not in old:keep.add((r,s))
    return len(keep),modhits,prime
H=Counter();bad=[];prmax=0;hits=0
for i, row in enumerate(result):
 n,h,p=extend(*row);H[n]+=1;prmax=max(p,prmax);hits+=h
 if n>=10:bad.append((i,n,row[0]));print('large',i,n,row[0],flush=True)
print('additional point counts',sorted(H.items()),flush=True)
print('modular passes',hits,'largest reduction prime',prmax,flush=True)
assert not bad and max(H)<=3
