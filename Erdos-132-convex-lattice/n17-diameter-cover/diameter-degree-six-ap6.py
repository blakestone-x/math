from itertools import combinations
from functools import lru_cache
from sympy import ZZ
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

def solve_case(endpoint):
    labels=[{0:2,j:-1,-j:-1} for j in range(1,6)]
    trial=ident=ident_circle=norm_rows=four_rows=prestrip=survive=0
    if endpoint:
        choices=[((0,)+ijk,(ez(1),labels[a],labels[b]),[(k,labels[c]) for k in range(1,6) if k not in ijk for c in range(5) if (k<ijk[0] and c>a) or (ijk[0]<k<ijk[1] and a>c>b) or (k>ijk[1] and b>c)])
         for ijk in combinations(range(1,6),2) for b,a in combinations(range(5),2)]
    else:
        choices=[(ijk[:3],tuple(labels[t] for t in reversed(abc[1:])),[(ijk[3],labels[abc[0]])]) for ijk in combinations(range(6),4) for abc in combinations(range(5),4)]
    for idx,vals,tests in choices:
        trial+=1
        D,U,V,N,C=recon(idx,vals)
        if not N:
            ident+=1
            if not C:ident_circle+=1;continue
            A=None
        else:
            A=exact_after_filters(univariate(N),5)
            if len(A)<=1:continue
        norm_rows+=1
        any_four=any_good=False
        for k,d in tests:
            E=extra((idx[0],k),D,U,V,vals[0],d)
            if A is None:
                assert E, ('unrestricted outside candidate',idx,k)
                G=exact_after_filters(univariate(E),5)
            else:G=dup_gcd(A,univariate(E),ZZ)
            if len(G)<=1:continue
            any_four=True
            prestrip+=1
            H=cut(G,C)
            if len(H)<=1:continue
            H=exact_after_filters(H,5)
            if len(H)>1:
                any_good=True
        if any_four:four_rows+=1
        if any_good:survive+=1
    print('contact' if endpoint else 'crossing',trial,ident,ident_circle,norm_rows,four_rows,prestrip,survive,flush=True)
    assert survive==0
for endpoint in (True,False):solve_case(endpoint)
