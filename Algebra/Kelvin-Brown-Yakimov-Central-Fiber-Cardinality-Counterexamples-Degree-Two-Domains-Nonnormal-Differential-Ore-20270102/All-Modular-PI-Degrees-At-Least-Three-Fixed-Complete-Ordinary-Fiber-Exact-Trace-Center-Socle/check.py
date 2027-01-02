"""Exact bounded modular monomial and ordinary-table diagnostics."""
import itertools as it,json

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def sc(a,r):return tuple(x*r for x in a)
def degree(a):return sum(a)
def ring(gens,z,cap):
    out={z};todo={z}
    while todo:
        nxt=set()
        for x in todo:
            for y in gens:
                if degree(x)+degree(y)<=cap:
                    t=add(x,y)
                    if t not in out:nxt.add(t)
        out|=nxt;todo=nxt
    return out
def case(p,n,h):
    dim=4+h;z=(0,)*dim
    unit=lambda i:tuple(int(j==i) for j in range(dim))
    a,b,l,d=map(unit,range(4));ts=[unit(i) for i in range(4,dim)]
    ss=[add(sub(add(b,l),a),t) for t in ts]
    cap=2*p
    S0=ring([a,b,*ts,*ss,sc(l,p)],z,cap)
    S=ring([a,b,l,*ts,*ss],z,cap)
    R=ring([a,b,l,d,*ts,*ss],z,cap)
    J={x for x in S0 if add(sub(a,b),x) in S0}
    M={x for x in S if sub(x,l) in S or any(sub(x,j) in S for j in J if degree(j)<=degree(x))}
    C={x for x in R if x[3]%p==0 and sub(x,sc(d,x[3])) in S0 or
                            x[3]%p!=0 and sub(x,sc(d,x[3])) in J}
    B={x for x in R if x[3]%p==0 or sub(x,sc(d,x[3])) in M}
    D={x for x in R if x in B or x[1]>0}
    # Independent scalarity test: list each allowed exponent j in d^j B.
    # If outside B only one index can act, and derivative shift must lie in R.
    for f in R:
        inds=[j for j in range(p) if sub(f,sc(d,j)) in B]
        assert inds
        if f not in B: assert len(inds)==1 and inds[0]!=0
        scalar=0 in inds or len(inds)>1 or add(sub(a,b),sub(f,d)) in R
        assert scalar==(f in D)
    cpure={x for x in C if x[0]==x[1]==0 and not any(x[4:])}
    assert cpure=={add(sc(d,r),sc(l,k)) for r in range(0,cap+1,p) for k in range(0,cap-r+1,p)}
    coeff_expected={z}|{add(sc(d,r),sc(l,e)) for r in range(p) for e in range(1,p)}|{add(sc(d,r),sc(l,p)) for r in range(1,p)}
    extra={add(sc(d,r),s) for r in range(1,p) for s in ss}
    # Test membership in the monomial ideal at each degree, not truncation of multiplication.
    Cpos=sorted(C-{z},key=degree)
    def quotient(X):
        return {x for x in X if not any(sub(x,c) in X for c in Cpos if degree(c)<=degree(x))}
    assert quotient(B)==coeff_expected
    assert quotient(D)==coeff_expected|extra
    # Exact multiplication of the finite ordinary algebra, against symbolic generator products.
    E=[('E',r,0) for r in range(p)]
    Y=[('Y',r,0) for r in range(p)]
    P=[('P',r,k) for r in range(p) for k in range(1,p+1)]
    labels=E+Y+P
    def times(x,y):
        if x[0]=='Y' and y[0]!='E' or y[0]=='Y' and x[0]!='E':return None
        kind='P' if 'P' in (x[0],y[0]) else ('Y' if 'Y' in (x[0],y[0]) else 'E')
        r=x[1]+y[1];k=x[2]+y[2]
        return (kind,r,k) if r<p and k<=p else None
    # Matrix polynomials over F_p, sparse dictionary of (row,col,monomial)->coefficient.
    def matrix(label):
        kind,r,k=label;v={}
        if kind=='E':
            v={(i,i,sc(d,r)):1 for i in range(n)}
            if r:v[0,1,add(sc(d,r-1),a)]=r
        elif kind=='Y':v[0,1,add(sc(d,r),b)]=1
        else:v[2,2,add(sc(d,r),sc(l,k))]=1
        return v
    def multiply(U,V):
        W={}
        for (i,j,x),c in U.items():
            for (q,k,y),e in V.items():
                if j==q:
                    t=(i,k,add(x,y));W[t]=(W.get(t,0)+c*e)%p
        return {x:c for x,c in W.items() if c}
    # Exact lifted table includes d^p and lambda^p scalar overflow factors.
    def exact(x,y):
        if x[0]=='Y' and y[0]!='E' or y[0]=='Y' and x[0]!='E':return {}
        kind='P' if 'P' in (x[0],y[0]) else ('Y' if 'Y' in (x[0],y[0]) else 'E')
        r=x[1]+y[1];k=x[2]+y[2];rd=(r//p)*p;r%=p
        kl=((k-1)//p)*p if kind=='P' else 0;k-=kl
        sh=add(sc(d,rd),sc(l,kl))
        return {(i,j,add(e,sh)):c for (i,j,e),c in matrix((kind,r,k)).items()}
    for x,y in it.product(labels,repeat=2):
        assert multiply(matrix(x),matrix(y))==exact(x,y)
    return {'p':p,'degree':n,'h':h,'cap':cap,'R_monomials':len(R),'scalar_membership_checks':len(R),'coefficient_length':len(coeff_expected),'actual_length':len(quotient(D)),'constant_product_checks':len(labels)**2,'ordinary_dimension':(n*n-1)*p*p+3*p}

def main():
    rows=[case(p,n,h) for p,n,h in ((2,4,1),(3,3,1),(3,6,2),(5,5,1))]
    print(json.dumps({'rows':rows,'method':'exact Laurent exponents, modular matrix products, bounded scalar/quotient enumeration'},indent=2))
if __name__=='__main__':main()
