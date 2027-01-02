"""Bounded exact F2 monomial diagnostics; symbolic paper proves unbounded h."""
import json
from collections import defaultdict

def plus(a,b): return tuple(x+y for x,y in zip(a,b))
def minus(a,b): return tuple(x-y for x,y in zip(a,b))
def deg(a): return sum(a)
def mono_ring(gens,z,cap):
    out={z}; frontier={z}
    while frontier:
        nxt={plus(a,b) for a in frontier for b in gens if deg(plus(a,b))<=cap}-out
        out|=nxt;frontier=nxt
    return out
def rank(vs):
    piv={}
    for v in vs:
        s=set(v)
        while s:
            p=max(s)
            if p in piv:s^=piv[p]
            else:piv[p]=s;break
    return len(piv)
def mulmat(A,B):
    C=set()
    for (i,j,a) in A:
      for (k,l,b) in B:
        if j==k:
          t=(i,l,plus(a,b))
          if t in C:C.remove(t)
          else:C.add(t)
    return C
def shift(v,e): return {(i,j,plus(m,e)) for i,j,m in v}

def case(h,cap=4):
    n=4+h;z=(0,)*n
    def u(i): return tuple(int(j==i) for j in range(n))
    a,b,l,d=map(u,range(4));ts=[u(i) for i in range(4,n)]
    ss=[plus(minus(plus(b,l),a),t) for t in ts]
    d2=plus(d,d);l2=plus(l,l);dl=plus(d,l)
    gens=[a,b,*ts,*ss,d2,l2]
    c0=mono_ring(gens,z,cap+1);R=mono_ring(gens+[d,l],z,cap+1)
    j0={r for r in c0 if plus(minus(a,b),r) in c0}
    C={r for r in c0 if deg(r)<=cap}|{plus(d,r) for r in j0 if deg(plus(d,r))<=cap}
    B=mono_ring(list(C-{z})+[l,dl],z,cap)
    Bd=B|{plus(d,r) for r in B if deg(plus(d,r))<=cap}
    # ar/b has same total degree, so cap membership is exact.
    j1={r for r in B if plus(minus(a,b),r) in Bd}
    D=B|{plus(d,r) for r in j1 if deg(plus(d,r))<=cap}
    def mod_ideal(M,S): return {plus(r,t) for r in M-{z} for t in S if deg(plus(r,t))<=cap}
    cB=mod_ideal(C,B);cD=mod_ideal(C,D)
    coefficient=B-cB
    assert coefficient=={z,l,dl,plus(dl,l)}
    assert d not in D
    assert all(plus(d,s) in D-cD and plus(d,s) not in C for s in ss)
    socle_checks=0
    for q in [plus(d,s) for s in ss]:
        for v in D-{z}:
            if deg(plus(q,v))<=cap:
                assert plus(q,v) in cD
                socle_checks+=1
    # Constant module exact graded dimension counts up to maximum generator degree.
    I={(i,i,z) for i in range(4)};P={(2,2,z)};N={(0,1,z)}
    X=shift(I,d)|shift(N,a);Y=shift(N,b)
    U=shift(P,l)
    vecs=[I,X,Y,shift(Y,d),U,shift(U,l),shift(U,d),shift(U,dl)]
    dims=[]
    for degree in range(4):
        A=[];mA=[]
        for v in vecs:
            vg=deg(next(iter(v))[2])
            for e in c0:
                if deg(e)+vg==degree:A.append(shift(v,e))
            for e in C-{z}:
                if deg(e)+vg==degree:mA.append(shift(v,e))
        assert rank(A)==rank(A+mA)
        dims.append(rank(A)-rank(mA))
    assert sum(dims)==8
    # Complete ordinary constant table: solve products in each homogeneous degree
    # modulo the m0-generated component using exact rank tests.
    nonzero={(0,i):i for i in range(8)}
    nonzero.update({(i,0):i for i in range(8)})
    nonzero.update({(1,2):3,(2,1):3,(1,4):6,(4,1):6,(1,5):7,(5,1):7,(4,4):5,(4,6):7,(6,4):7})
    products=0
    for i,v in enumerate(vecs):
        for j,u0 in enumerate(vecs):
            P0=mulmat(v,u0)
            if (i,j) in nonzero:P0^=vecs[nonzero[i,j]]
            if P0:
                vg=deg(next(iter(P0))[2])
                M=[shift(g,e) for g in vecs for e in c0-{z} if deg(e)+deg(next(iter(g))[2])==vg]
                assert rank(M)==rank(M+[P0])
            products+=1
    pure={z,d,l,dl}
    image=[]
    for v in vecs:
        v={x for x in v if x[2] in pure}
        for e in pure:
            image.append({x for x in shift(v,e) if x[2] in pure})
    assert rank(image)==6
    return {'h':h,'cap':cap,'C0_monomials_bounded':len(c0),'actual_fiber_classes_bounded':len(D-cD),
            'coefficient_classes':len(coefficient),'socle_checks':socle_checks,
            'constant_degree_dimensions':dims,'constant_products':products,
            'ordinary_dimension':sum(dims)+64-rank(image)}
def main():
    rows=[case(h) for h in (1,2,3,4)]
    print(json.dumps({'rows':rows,'scope':'bounded monomial enumeration, exact F2 rank and multiplication checks'},indent=2))
if __name__=='__main__': main()
