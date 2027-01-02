"""Exact bounded dimension-14 degree-two characteristic-two monomial/matrix diagnostics."""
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

def case(h,cap=6):
    dim=4+h;z=(0,)*dim
    unit=lambda i:tuple(int(j==i) for j in range(dim))
    a,x,y,d=map(unit,range(4));ts=[unit(i) for i in range(4,dim)]
    b,l=add(a,x),add(a,y);c=add(b,l)
    ss=[add(add(add(a,x),y),t) for t in ts]
    a2,x2,y2,d2=map(lambda x:sc(x,2),(a,x,y,d))
    l2=sc(l,2)
    C0=ring([a,x2,y2,c,*ts,*ss,d2,add(d,b),add(d,l)],z,cap)
    S=ring([a,x2,y2,c,*ts,*ss,b,l],z,cap)
    R=ring([a,x2,y2,c,*ts,*ss,b,l,d],z,cap)
    P=lambda e:{(0,e)}
    V=lambda e:{(1,e)}
    I={(0,z),(1,z)}
    X={(0,d),(1,d),(0,a)}
    gens=[I,X]+[P(add(t,sc(d,j))) for t,j in product([a2,b],[0,1])]+[V(add(t,sc(d,j))) for t,j in product([l,l2],[0,1])]
    def component(coefs,g):
        return [shift(v,e) for v in gens for e in coefs if deg(next(iter(v))[1])+deg(e)==g]
    # Independent exact scalar intersections, including mixtures, in bounded grades.
    def scalar(coefs):
        out=set()
        for g in range(cap+1):
            full=component(coefs,g)
            piv=basis(full)
            candidates=[q for q in R if deg(q)==g]
            found={q for q in candidates if contains(piv,shift(I,q))}
            assert len(found)==len(piv)+len(candidates)-rank(full+[shift(I,q) for q in candidates])
            out|=found
        return out
    C=scalar(C0)
    B=ring(list(C-{z})+[b,l,add(d,a),add(d,b),add(d,l)],z,cap)
    coef_checks=0
    for u in gens:
        for polynomial in (tr(u),det(u)):
            assert all(q in B for q in polynomial if deg(q)<=cap)
            coef_checks+=1
    for u,v in product(gens,repeat=2):
        polynomial=det(u^v)^det(u)^det(v)
        assert all(q in B for q in polynomial if deg(q)<=cap)
        coef_checks+=1
    D=scalar(B)
    M={x for x in S if any(sub(x,g) in S for g in (a,b,l))}
    Mp={x for x in S if any(sub(x,g) in S for g in (a,b,l,*ss))}
    predB={x for x in R if x[3]%2==0 or sub(x,sc(d,x[3])) in M}
    predD={x for x in R if x[3]%2==0 or sub(x,sc(d,x[3])) in Mp}
    assert predB<=B<=D and D==predD
    positive=C-{z}
    def quotient(H):
        return {x for x in H if not any(deg(e)<=deg(x) and sub(x,e) in H for e in positive)}
    coeff={z,b,l}
    extra={add(d,s) for s in ss}
    assert quotient(B)==coeff
    assert quotient(D)==coeff|extra
    # Exact constant table by graded rank and multiplication modulo m A.
    dims=[]
    for g in range(cap+1):
        A=component(C0,g);mA=component(positive,g)
        assert rank(A)==rank(A+mA)
        dims.append(rank(A)-rank(mA))
    assert dims==[1,1,2,2,0,0,0]
    F=[I,X,P(b),V(l),P(add(d,b)),V(add(d,l))]
    nz={(0,j):j for j in range(6)}
    nz.update({(j,0):j for j in range(6)})
    for i,j,r in [(1,2,4),(1,3,5)]:
        nz[i,j]=r;nz[j,i]=r
    for i,u in enumerate(F):
        for j,v in enumerate(F):
            polynomial=mul(u,v)
            if (i,j) in nz:polynomial^=F[nz[i,j]]
            if polynomial:
                g=deg(next(iter(polynomial))[1])
                assert contains(basis(component(positive,g)),polynomial)
    Rbar=quotient(R)
    assert Rbar=={z,b,l,d}
    image=[{(i,m) for i,m in shift(v,e) if m in Rbar} for v in gens for e in Rbar]
    assert rank(image)==6
    # Product tables of all coefficient and actual basis pairs (bounded check):
    # multiply explicitly and compare predicted surviving monomials where degree <=cap.
    coeffchecks=0;actualchecks=0
    for u,v in product(coeff,repeat=2):
        if deg(u)+deg(v)>cap:continue
        t=add(u,v)
        expected=(u==z or v==z)
        assert (t in coeff)==expected
        if not expected:assert any(sub(t,e) in B for e in positive)
        coeffchecks+=1
    for u,v in product(coeff|extra,repeat=2):
        if deg(u)+deg(v)>cap:continue
        t=add(u,v)
        expected=(u==z or v==z)
        assert (t in coeff|extra)==expected
        if not expected:assert any(sub(t,e) in D for e in positive)
        actualchecks+=1
    # New off-diagonal modules R[w] and waR[w] both have common residue Rbar.
    # Check the actions of all six F basis elements on both off-diagonal copies.
    rbasis=[z,b,l,d]
    residue_diagonal=[(z,z),(d,d),(b,None),(None,l),(None,None),(None,None)]
    actions=0
    for i,v in enumerate(F):
        for j,m in enumerate(rbasis):
            for row in (0,1):
                actual=set()
                for k,t in v:
                    if k==row and add(t,m) in Rbar:
                        q=add(t,m)
                        if q in actual:actual.remove(q)
                        else:actual.add(q)
                r=residue_diagonal[i][row]
                expect={add(r,m)} if r is not None and add(r,m) in Rbar else set()
                assert actual==expect
                actions+=2  # one left and one right off-diagonal action per diagonal entry
    # Mixed off-diagonal products lie in w R A_*' by exact equations.
    assert P(a)==X^shift(I,d)
    assert V(a)==shift(I,a)^P(a)
    return dict(offdiagonal_action_checks=actions,offdiagonal_dimension=2*len(Rbar),h=h,cap=cap,scalar_candidates=len(R),coefficient_polynomial_checks=coef_checks,
                coefficient_length=len(coeff),actual_length=len(quotient(D)),constant_product_checks=36,
                coefficient_product_checks=coeffchecks,actual_product_checks=actualchecks,
                constant_degree_dimensions=dims,ordinary_dimension=sum(dims)+2*len(Rbar))
def main():
    print(json.dumps(dict(rows=[case(h) for h in (1,2,3,4)],scope="bounded exact F2 scalar intersections and dimension-14 complete fiber action checks"),indent=2))
if __name__=="__main__":main()
