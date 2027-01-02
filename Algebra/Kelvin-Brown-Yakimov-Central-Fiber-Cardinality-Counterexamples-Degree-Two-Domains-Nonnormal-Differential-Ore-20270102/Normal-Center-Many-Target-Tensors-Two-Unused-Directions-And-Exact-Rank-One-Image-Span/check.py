#!/usr/bin/env python3
"""Exact finite-field polynomial diagnostics for both constructions.
Not a proof of the normal-center necessity, or external novelty.
"""
from random import Random
import json
rng=Random(20270102)

def rank(cols,p):
    if not cols:return 0
    M=[list(row) for row in zip(*cols)]
    d=0
    for j in range(len(cols)):
        i=next((i for i in range(d,len(M)) if M[i][j]%p),None)
        if i is None:continue
        M[d],M[i]=M[i],M[d]
        b=pow(M[d][j]%p,-1,p)
        M[d]=[(v*b)%p for v in M[d]]
        for i in range(d+1,len(M)):
            b=M[i][j]%p
            if b:M[i]=[(x-b*y)%p for x,y in zip(M[i],M[d])]
        d+=1
        if d==len(M):break
    return d

def clean(A,p):return {e:c%p for e,c in A.items() if c%p}
def add(A,B,p,scale=1):
    C=A.copy()
    for e,c in B.items():C[e]=(C.get(e,0)+scale*c)%p
    return clean(C,p)
def mul(A,B,p):
    C={}
    for (x,y),a in A.items():
        for (u,v),b in B.items():
            e=(x+u,y+v);C[e]=(C.get(e,0)+a*b)%p
    return clean(C,p)
def shift(A,x,y):
    C={(i+x,j+y):c for (i,j),c in A.items()}
    assert all(min(k)>=0 for k in C)
    return C
def divs(u,v):return u[0]<=v[0] and u[1]<=v[1]
def antichain(K):return len(set(K))==len(K) and all(not divs(u,v) for i,u in enumerate(K) for j,v in enumerate(K) if i!=j)
def reduce(A,K,p):
    C={}
    for e,c in A.items():
        assert any(divs(k,e) for k in K),(e,K)
        if e in K:C[e]=c
        else:assert any(divs(k,e) and k!=e for k in K)
    return clean(C,p)
def hg(P,d):return {(i,d-i):a for i,a in P.items()}

def construct_tensor(p,w,rs):
    delta=w-3;t=2*delta+1
    maxidx=max(r+s-q-1 for r,s,q in rs)
    a=t*(maxidx+2)+2*delta+4;N=a+t-delta
    assert 2*a>N
    G=[(a+l,a-l) for l in range(delta+1)]
    K=[(N,0),(0,N)]+G
    assert len(K)==w and antichain(K)
    counts=[0,0,0,0]
    for r,s,q in rs:
        assert 0<=q<=min(s,r*(delta+1))
        # Random independent column tensors, with remaining zero columns.
        cols=[]
        while len(cols)<q:
            c=[rng.randrange(p) for _ in range(r*(delta+1))]
            if rank(cols+[c],p)>len(cols):cols.append(c)
        cols += [[0]*(r*(delta+1)) for _ in range(s-q)]
        I=[{(delta+h*t,a-delta-h*t):1} for h in range(r)]
        J=[]
        for j,c in enumerate(cols):
            if j<q:
                Y={}
                for i in range(r):
                    B={G[l]:c[i*(delta+1)+l] for l in range(delta+1) if c[i*(delta+1)+l]}
                    Y=add(Y,shift(B,-delta-i*t,-a+delta+i*t),p)
                J.append(Y)
            else:
                i=r+j-q
                J.append({(a-delta-i*t,delta+i*t):1})
        assert all(A and all(x+y==a and min(x,y)>=0 for x,y in A) for A in I+J)
        mon=sorted({e for P in J for e in P})
        assert rank([[P.get(e,0) for e in mon] for P in J],p)==s
        counts[0]+=1;counts[1]+=r+s+w
        for i,X in enumerate(I):
            for j,Y in enumerate(J):
                actual=reduce(mul(X,Y,p),K,p)
                want={G[l]:cols[j][i*(delta+1)+l] for l in range(delta+1) if cols[j][i*(delta+1)+l]}
                assert actual==want,(p,w,r,s,q,i,j,actual,want)
                counts[2]+=1
                counts[3]+=len(mul(X,Y,p))
    return counts

# Univariate sparse polynomial arithmetic over F_p, used for exact factor corrections.
def uclean(A,p):return {i:a%p for i,a in A.items() if a%p}
def uadd(A,B,p,scale=1):
    C=A.copy()
    for i,b in B.items():C[i]=(C.get(i,0)+scale*b)%p
    return uclean(C,p)
def umul(A,B,p):
    C={}
    for i,a in A.items():
        for j,b in B.items():C[i+j]=(C.get(i+j,0)+a*b)%p
    return uclean(C,p)
def udiv(A,B,p):
    assert B
    Q={};R=A.copy();d=max(B);b=pow(B[d],-1,p)
    while R and max(R)>=d:
        j=max(R)-d;c=R[max(R)]*b%p
        Q[j]=(Q.get(j,0)+c)%p
        R=uadd(R,{i+j:v for i,v in B.items()},p,-c)
    return uclean(Q,p),R
def ugcd(A,B,p):
    while B:_,R=udiv(A,B,p);A,B=B,R
    if A:
        c=pow(A[max(A)],-1,p);A={i:c*v%p for i,v in A.items()}
    return A
def invmod(A,B,p):
    oldr,r=A,B;olds,s={0:1},{}
    while r:
        q,rem=udiv(oldr,r,p)
        oldr,r=r,rem
        olds,s=s,uadd(olds,umul(q,s,p),p,-1)
    assert set(oldr)=={0}
    return udiv({i:v*pow(oldr[0],-1,p)%p for i,v in olds.items()},B,p)[1]

def degree(A):return min(x+y for x,y in A)
def initial(A):
    d=degree(A);return {e:c for e,c in A.items() if sum(e)==d},d

def check_low(p,w,r,s,kind):
    # N=64 is prime-to-257, and all Nth roots of unity lie in F_257.
    N=64;delta=w-3;t=2*delta+1;a=N-t+delta
    assert 4*a-N>2*N-2 and 2*a>N and N%p
    G=[(a+l,a-l) for l in range(delta+1)];K=[(N,0),(0,N)]+G
    assert antichain(K)
    gint={g:rng.randrange(1,p) for g in G}
    d1=N//2;d2=N-d1
    if kind=='both':
        zeta=next(z for z in range(2,p) if pow(z,N,p)==1 and pow(z,N//2,p)!=1)
        c=rng.randrange(1,p)
        roots=[c*pow(zeta,j,p)%p for j in range(N)]
        h1={0:1};h2={0:1}
        for j,x in enumerate(roots):
            if j<d1:h1=umul(h1,{1:1,0:-x%p},p)
            else:h2=umul(h2,{1:1,0:-x%p},p)
        h0=umul(h1,h2,p)
        assert h0=={N:1,0:-pow(c,N,p)%p}
        b={x:v for (x,y),v in gint.items()}
        u=udiv(umul(b,invmod(h2,h1,p),p),h1,p)[1]
        v,rem=udiv(uadd(b,umul(h2,u,p),p,-1),h1,p);assert not rem
        H1=add(hg(h1,d1),hg(u,2*a-d2),p)
        H2=add(hg(h2,d2),hg(v,2*a-d1),p)
        z={(N,0):1} # pure x is coprime to h0 with both coeffs nonzero
        target=add(hg(h0,N),gint,p)
    elif kind=='x':
        coeff=rng.randrange(1,p)
        H1={(d1,0):1};H2=add({(d2,0):coeff},shift(gint,-d1,0),p)
        z={(0,N):1};target=add({(N,0):coeff},gint,p)
    else:
        coeff=rng.randrange(1,p)
        H1={(0,d1):1};H2=add({(0,d2):coeff},shift(gint,0,-d1),p)
        z={(N,0):1};target=add({(0,N):coeff},gint,p)
    I=[H1]+[shift(z,i,r-2-i) for i in range(r-1)]
    J=[H2]+[shift(z,i,s-2-i) for i in range(s-1)]
    for Gs,e in [(I,r-2),(J,s-2)]:
        h,d=initial(Gs[0]);assert d>e
        # Homogeneous coprimality of initial factor and axis z:
        # dehomogeneous gcd plus check common y factor.
        zd=degree(z)
        assert ugcd({x:v for (x,y),v in h.items()},{x:v for (x,y),v in z.items()},p)=={0:1}
        assert max(x for x,y in h)==d or max(x for x,y in z)==zd
        assert len(Gs)==e+2
    checks=0
    for i,X in enumerate(I):
        for j,Y in enumerate(J):
            assert reduce(mul(X,Y,p),K,p)==(target if i==j==0 else {})
            checks+=1
    return checks

total=[0,0,0,0];sim=0
for p in (2,3,5):
    for w in range(3,11):
        for r in range(1,9):
            for s in range(1,8):
                qs=sorted({0,1,min(s,r*(w-2)),min(s,r*(w-2))//2})
                for q in qs:
                    if q>min(s,r*(w-2)):continue
                    counts=construct_tensor(p,w,[(r,s,q)])
                    total=[x+y for x,y in zip(total,counts)]
        # Shared target, differing ranks and source shapes.
        for n in range(2,8):
            rs=[]
            for b in range(n):
                r=1+(b*3)%8;s=1+(b*5)%7;q=(b*7)% (min(s,r*(w-2))+1)
                rs.append((r,s,q))
            counts=construct_tensor(p,w,rs)
            total=[x+y for x,y in zip(total,counts)];sim+=1

lowfixtures=lowproducts=0
for w in range(3,9):
    for r,s in [(1,1),(1,4),(3,1),(4,5),(6,6)]:
        for kind in ('both','x','y'):
            lowproducts+=check_low(257,w,r,s,kind);lowfixtures+=1
# Multiple endpoint pairs: source ideals shared across rows/columns.
def construct_many(p,na,nb,nc):
    w=[[rng.randrange(1,10) for _ in range(nc)] for _ in range(na)]
    r=[[rng.randrange(1,8) for _ in range(nb)] for _ in range(na)]
    s=[[rng.randrange(1,8) for _ in range(nc)] for _ in range(nb)]
    delta=max(0,max(x-3 for row in w for x in row))
    t=2*delta+1
    maxidx=max(sum(r[a][b] for a in range(na))+s[b][c]-1
               for b in range(nb) for c in range(nc))
    A=t*(maxidx+3)+2*delta+4;N=A+t-delta
    assert 2*A>N
    G=[(A+l,A-l) for l in range(delta+1)]
    K=[[([(0,0)] if w[a][c]==1 else [(N,0),(0,N)]+G[:w[a][c]-2]) for c in range(nc)] for a in range(na)]
    assert all(antichain(k) and len(k)==w[a][c] for a,row in enumerate(K) for c,k in enumerate(row))
    gens=sum(len(k) for row in K for k in row)
    products=monterms=0
    for b in range(nb):
        labels=[];idx=0
        for a in range(na):
            labels.append(list(range(idx,idx+r[a][b])))
            idx+=r[a][b]
        R=idx
        I=[{(delta+i*t,A-delta-i*t):1} for i in range(R)]
        assert all(min(next(iter(P)))>=0 for P in I)
        gens+=R
        for c in range(nc):
            # Joint column vector has a separate coordinate block for every shared source vector.
            coords=[(a,i,l) for a in range(na) for i in labels[a] for l in range(max(0,w[a][c]-2))]
            d=len(coords)
            q=rng.randrange(min(s[b][c],d)+1)
            cols=[]
            while len(cols)<q:
                col=[rng.randrange(p) for _ in range(d)]
                if rank(cols+[col],p)>len(cols):cols.append(col)
            cols += [[0]*d for _ in range(s[b][c]-q)]
            J=[]
            for j,col in enumerate(cols):
                if j<q:
                    Y={}
                    for (a,i,l),coef in zip(coords,col):
                        if coef:
                            Y=add(Y,shift({G[l]:coef},-delta-i*t,-A+delta+i*t),p)
                    J.append(Y)
                else:
                    k=R+j-q
                    J.append({(A-delta-k*t,delta+k*t):1})
            assert len(J)==s[b][c] and all(P and all(min(e)>=0 and sum(e)==A for e in P) for P in J)
            mon=sorted({e for P in J for e in P})
            assert rank([[P.get(e,0) for e in mon] for P in J],p)==s[b][c]
            gens+=len(J)
            for a in range(na):
                for h in labels[a]:
                    for j,Y in enumerate(J):
                        actual=reduce(mul(I[h],Y,p),K[a][c],p)
                        expect={G[l]:coef for (aa,i,l),coef in zip(coords,cols[j]) if aa==a and i==h and coef}
                        assert actual==expect,(p,na,nb,nc,a,b,c,h,j,actual,expect)
                        products+=1
                        monterms+=len(mul(I[h],Y,p))
    return gens,products,monterms,sum(w[a][c]==2 for a in range(na) for c in range(nc)),sum(w[a][c]==1 for a in range(na) for c in range(nc))
manyfixtures=0;manytot=[0,0,0,0,0]
for p in (2,3,5):
    for na in range(2,5):
        for nb in range(1,4):
            for nc in range(2,5):
                for _ in range(3):
                    out=construct_many(p,na,nb,nc)
                    manytot=[x+y for x,y in zip(manytot,out)]
                    manyfixtures+=1
print(json.dumps(dict(status="PASS",tensor_fields=[2,3,5],component_fixtures=total[0],
    generator_entries=total[1],tensor_products=total[2],product_monomial_terms=total[3],
    simultaneous_fixtures=sim,axis_factor_correction_field=257,
    axis_factor_fixtures=lowfixtures,axis_factor_products=lowproducts,
    multiple_endpoint_fixtures=manyfixtures,multiple_endpoint_generators=manytot[0],
    multiple_endpoint_products=manytot[1],multiple_endpoint_monomial_terms=manytot[2],
    multiple_endpoint_two_dimensional_targets=manytot[3],
    multiple_endpoint_one_dimensional_zero_targets=manytot[4]),indent=2))
