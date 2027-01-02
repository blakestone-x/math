"""Exact bounded degree-two characteristic-two monomial/matrix diagnostics."""
from collections import defaultdict
from itertools import product
import json

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def sc(a,r): return tuple(x*r for x in a)
def deg(a): return sum(a)
def ring(gens,z,cap):
    out={z};todo={z}
    while todo:
        nxt=set()
        for a in todo:
            for b in gens:
                if deg(a)+deg(b)<=cap:
                    c=add(a,b)
                    if c not in out:nxt.add(c)
        out|=nxt;todo=nxt
    return out
def basis(vs):
    piv={}
    for v in vs:
        s=set(v)
        while s:
            p=max(s)
            if p in piv:s^=piv[p]
            else:piv[p]=s;break
    return piv
def contains(piv,v):
    s=set(v)
    while s:
        p=max(s)
        if p not in piv:return False
        s^=piv[p]
    return True
def rank(vs):return len(basis(vs))
def shift(v,e):return {(i,add(m,e)) for i,m in v}
def mul(U,V):
    out=set()
    for i,a in U:
        for j,b in V:
            if i==j:
                q=(i,add(a,b))
                if q in out:out.remove(q)
                else:out.add(q)
    return out
def tr(U):
    out=set()
    for _,a in U:
        if a in out:out.remove(a)
        else:out.add(a)
    return out
def det(U):
    out=set()
    for i,a in U:
        if i:continue
        for j,b in U:
            if not j:continue
            q=add(a,b)
            if q in out:out.remove(q)
            else:out.add(q)
    return out

def case(h,cap=4):
    dim=4+h;z=(0,)*dim
    unit=lambda i:tuple(int(j==i) for j in range(dim))
    a,b,l,d=map(unit,range(4));ts=[unit(i) for i in range(4,dim)]
    ss=[add(sub(add(b,l),a),t) for t in ts]
    a2,b2,l2,d2=map(lambda x:sc(x,2),(a,b,l,d))
    C0=ring([a,*ts,*ss,b2,l2,d2],z,cap+1)
    S=ring([a,b,l,*ts,*ss],z,cap+1)
    R=ring([a,b,l,d,*ts,*ss],z,cap+1)
    P=lambda e:{(0,e)}
    V=lambda e:{(1,e)}
    I={(0,z),(1,z)}
    X={(0,d),(1,d),(0,a)}
    gens=[I,X]+[P(add(t,sc(d,j))) for t,j in product([a2,b,b2,l2],[0,1])]+[V(add(t,sc(d,j))) for t,j in product([l,l2],[0,1])]
    def component(coefs,g):
        return [shift(v,e) for v in gens for e in coefs if deg(next(iter(v))[1])+deg(e)==g]
    # Derive actual original scalar space independently from matrix span.
    C=set()
    for g in range(cap+1):
        piv=basis(component(C0,g))
        candidates=[q for q in R if deg(q)==g]
        found={q for q in candidates if contains(piv,shift(I,q))}
        # Dimension of scalar intersection guarantees no unseen polynomial mixtures.
        full=component(C0,g)
        assert len(found)==len(piv)+len(candidates)-rank(full+[shift(I,q) for q in candidates])
        C|=found
    B=ring(list(C-{z})+[b,l,add(d,a),add(d,b),add(d,l)],z,cap)
    # Verify coefficient generators (trace, determinant and determinant polarization)
    # of every basis pair belong to the candidate ring, fitting exact char-2 polynomials.
    coef_checks=0
    for u in gens:
        for polynomial in (tr(u),det(u)):
            assert all(q in B for q in polynomial if deg(q)<=cap)
            coef_checks+=1
    for u,v in product(gens,repeat=2):
        p=det(u^v)^det(u)^det(v)
        assert all(q in B for q in p if deg(q)<=cap)
        coef_checks+=1
    # Derive actual trace center independently from matrix span over B.
    D=set()
    for g in range(cap+1):
        piv=basis(component(B,g))
        candidates=[q for q in R if deg(q)==g]
        found={q for q in candidates if contains(piv,shift(I,q))}
        full=component(B,g)
        assert len(found)==len(piv)+len(candidates)-rank(full+[shift(I,q) for q in candidates])
        D|=found
    M={x for x in S if any(sub(x,g) in S for g in (a,b,l))}
    Mp={x for x in S if any(sub(x,g) in S for g in (a,b,l,*ss))}
    predB={x for x in R if deg(x)<=cap and (x[3]%2==0 or sub(x,sc(d,x[3])) in M)}
    predD={x for x in R if deg(x)<=cap and (x[3]%2==0 or sub(x,sc(d,x[3])) in Mp)}
    assert B==predB and D==predD
    positive=C-{z}
    def quotient(H):
        return {x for x in H if not any(deg(e)<=deg(x) and sub(x,e) in H for e in positive)}
    coeff={z,b,l,add(b,l),add(d,b),add(d,l),add(d,add(b,l))}
    extra={add(d,s) for s in ss}
    assert quotient(B)==coeff
    assert quotient(D)==coeff|extra
    # Full finite constant algebra by graded rank and multiplication modulo m A.
    dims=[]
    for g in range(4):
        A=component(C0,g);mA=component(positive,g)
        assert rank(A)==rank(A+mA)
        dims.append(rank(A)-rank(mA))
    assert dims==[1,3,4,2]
    F=[I,X,P(b),V(l),P(add(d,b)),P(b2),P(l2),V(add(d,l)),P(add(d,b2)),P(add(d,l2))]
    nz={(0,j):j for j in range(10)}
    nz.update({(j,0):j for j in range(10)})
    for i,j,r in [(1,2,4),(1,3,7),(1,5,8),(1,6,9),(2,2,5),(2,4,8),(3,3,6),(3,7,9)]:
        nz[i,j]=r;nz[j,i]=r
    # All 100 products verified, including degree-5 and degree-6 products,
    # via the exact pure center formula (pure terms cannot arise from t-positive terms).
    pureC=ring([a,b2,l2,d2,add(d,a),add(d,b2),add(d,l2)],z,6)
    for i,u in enumerate(F):
        for j,v in enumerate(F):
            q=mul(u,v)
            if (i,j) in nz:q^=F[nz[i,j]]
            if q:
                g=deg(next(iter(q))[1])
                assert contains(basis(component(pureC-{z},g)),q)
    Rbar={add(add(sc(b,i),sc(l,j)),sc(d,k)) for i,j,k in product(range(2),repeat=3)}
    image=[{(i,m) for i,m in shift(v,e) if m in Rbar} for v in gens for e in Rbar]
    assert rank(image)==14
    return dict(h=h,cap=cap,scalar_candidates=sum(deg(x)<=cap for x in R),coefficient_polynomial_checks=coef_checks,
                coefficient_length=len(coeff),actual_length=len(quotient(D)),constant_product_checks=100,
                constant_degree_dimensions=dims,ordinary_dimension=sum(dims)+4*len(Rbar)-rank(image))
def main():
    print(json.dumps(dict(rows=[case(h) for h in (1,2,3,4)],scope="bounded exact F2 matrix-span and monomial checks"),indent=2))
if __name__=="__main__":main()
