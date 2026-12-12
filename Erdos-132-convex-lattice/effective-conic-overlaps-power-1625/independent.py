#!/usr/bin/env python3
"""Independent exact finite diagnostics for the conic-overlap prefix estimate.
No external packages. These examples do not certify the asymptotic proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import combinations, permutations, product

if not __debug__:
    raise RuntimeError("Use Python without optimization: diagnostics rely on assert.")

def sub(x, y): return x[0]-y[0], x[1]-y[1]
def add(x, y): return x[0]+y[0], x[1]+y[1]
def scale(a, x): return a*x[0], a*x[1]
def mul(x, y): return x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0]
def bar(x): return x[0], -x[1]
def dot(x, y): return x[0]*y[0]+x[1]*y[1]
def sq(x): return dot(x, x)
def det(x, y): return x[0]*y[1]-x[1]*y[0]
def sg(t): return (t > 0)-(t < 0)

def graph():
    # The same geometry is used for every induced subgraph, even if original
    # marked witnesses are no longer present.  Both directions have ties.
    X = [(0,100),(0,101),(10,100),(20,100),(30,100),(40,100),(50,101)]
    Y = [(i,1100) for i in range(0,51,10)]
    A = X+Y
    D2 = max(sq(sub(x,y)) for x,y in combinations(A,2))
    cutoff = 1000
    assert (50*20)**2 <= D2 <= (2*cutoff)**2
    E = {x:{y for y in A if sq(sub(x,y))>=cutoff**2} for x in A}
    J = len({sq(sub(x,y)) for x in A for y in E[x]})
    mark = {x:max(E[x],key=lambda y:(sq(sub(x,y)),y)) for x in A if E[x]}
    H = {x:{y for y in E[x] if mark[x]!=y and mark[y]!=x} for x in A}
    rank, ties = {}, [0]
    for side,T,orient in [(X,Y,1),(Y,X,-1)]:
        for x in side:
            def cmp(y,z):
                # -1 means higher at the query or immediately to its right.
                d = orient*(y[1]-z[1])
                if d<0: return -cmp(z,y)
                a = cutoff**2-(x[0]-y[0])**2
                b = cutoff**2-(x[0]-z[0])**2
                assert min(a,b)>0
                e = a-d*d-b
                if e<0: return -1
                diff = e*e-4*d*d*b
                if diff: return sg(diff)
                ties[0] += 1
                return sg(orient*(y[0]-z[0]))
            rank[x] = sorted(T,key=cmp_to_key(cmp))
    tests = holes = 0
    for mask in range(1,1<<len(A)):
        S = {x for i,x in enumerate(A) if mask>>i & 1}
        for side,T in [(X,Y),(Y,X)]:
            source = set(side)&S
            target = {y for x in source for y in E[x]&S}
            assert target <= set(T)&S
            for x in source:
                g,h = E[x]&S, H[x]&S
                assert h<=g and len(h)<=2*J*J
                order = [y for y in rank[x] if y in target]
                assert set(order[:len(g)])==g
                holes += len(h) if mark[x] not in S else 0
                tests += 1
    assert holes>0 and ties[0]>0
    print("Induced strip graphs:", 2**len(A)-1, "degree/order checks:", tests,
          "surviving incidences missing original mark:", holes, "J:", J)

def scales():
    # Sum the *infinite* high-scale allowance after factoring out |S|.
    # u plays the role of JL >= J; each sampled u here is integral.
    count = 0
    for J in range(2,150):
        for u in (J,2*J,7*J,J*J,J*J+1):
            d,one,other = u,Q(),Q()
            while d < J*J:
                one += 2
                other += Q(2*u*u,d)
                d *= 2
            one += Q(4*J*J,d)
            other += Q(8*J*J*u*u,3*d*d)
            assert one <= 2*J.bit_length()+4 and other <= 4*u
            # Weighted selection: sqrt(2) > 7/5, so the sum of square
            # roots over dyadic scales is < 7/2 times its largest term.
            assert Q(7,5)**2 < 2 and Q(1)/(1-Q(5,7)) == Q(7,2)
            count += 1
    for h in range(3,500): assert 5*(h//3)>=h
    print("Hereditary scale envelopes including exact infinite tails:",count)

def shape(t):
    u,v=t
    return sq(u),sq(v),sq(sub(u,v))

def conic(t,t1):
    # Solve 2 det(B) x' = (a.x+h, b.x+k); B has rows u',v'.
    u,v=t
    U,V=t1
    d=2*det(U,V)
    a=scale(2,sub(scale(V[1],u),scale(U[1],v)))
    b=scale(2,sub(scale(U[0],v),scale(V[0],u)))
    h=V[1]*(sq(U)-sq(u))-U[1]*(sq(V)-sq(v))
    k=U[0]*(sq(V)-sq(v))-V[0]*(sq(U)-sq(u))
    c=(a[0]**2+b[0]**2-d*d,a[1]**2+b[1]**2-d*d,
       2*(a[0]*a[1]+b[0]*b[1]),2*(a[0]*h+b[0]*k),
       2*(a[1]*h+b[1]*k),h*h+k*k)
    return d,a,b,h,k,c

def val(c,x):
    a,b=x
    return dot(c[:2],(a*a,b*b))+c[2]*a*b+dot(c[3:5],x)+c[5]

def affine(t):
    u,v=t
    r=Q(dot(u,v),sq(u))
    assert not det(u,v) and r not in (0,1)
    return r,r*(r-1)*sq(u)

def records():
    P = list(product(range(4),range(3)))
    T = sorted({(sub(u,p),sub(v,p)) for p,u,v in permutations(P,3)})
    sites = list(product(range(-3,4),repeat=2))
    R = {}
    for t in T:
        u,v=t
        r=defaultdict(list)
        for x in sites:
            r[sq(x),sq(u)-2*dot(u,x),sq(v)-2*dot(v,x)].append(x)
        assert all(len(z)<=(1 if det(u,v) else 2) for z in r.values())
        R[t]=r
    kinds, hits = Counter(),Counter()
    ratios=set()
    for t,s in combinations(T,2):
        same=shape(t)==shape(s)
        if not det(*t) and det(*s): t,s=s,t
        common=R[t].keys()&R[s].keys()
        if det(*s):
            d,a,b,h,k,c=conic(t,s)
            assert (not any(c))==same
            if same: kind="congruent"
            elif c[0]==c[1]!=0 and not c[2]:
                assert c[3]**2+c[4]**2-4*c[0]*c[5]>0
                kind="circle"
            else: kind="other"
            for token in common:
                x=R[t][token][0]
                y=R[s][token][0]
                assert val(c,x)==0 and scale(d,y)==(dot(a,x)+h,dot(b,x)+k)
        else:
            r,k=affine(s)
            ratios.add(r)
            if det(*t):
                assert sub(t[1],scale(r,t[0]))!=(0,0) and not same
                kind="mixed"
            else:
                z,f=affine(t)
                assert ((z,f)==(r,k))==same
                if not same: assert len({token[1] for token in common})<=1
                kind="collinear"
            for token in common: assert token[2]==r*token[1]+k
        kinds[kind]+=1
        hits[kind]+=len(common)
    assert Q(-1) in ratios and Q(1,3) in ratios and Q(3) in ratios
    assert all(hits[k] for k in ("circle","other","mixed","collinear","congruent"))
    print("Translated ordered triples:",len(T),"pair types:",sorted(kinds.items()))
    print("Shared records:",sorted(hits.items()))

def frames():
    # Exact Gaussian integer model. Each matrix A_i is a unit multiplier
    # times 25. Place two LARGE classes and a small one at w=(25,0).
    # Include test sites giving a common input for every heavy-pair angle.
    w0=(25,0)
    unit=[mul(z,e) for z in [(25,0),(15,20),(15,-20)]
          for e in [(1,0),(0,1),(-1,0),(0,-1)]]
    A,layer={},{}
    centers=[(0,0),(75,0),(200,0)]
    for l,v in enumerate(centers):
        for a in unit[:2] if l==2 else unit:
            i=sub(v,bar(a))
            assert i not in A and sq(sub(v,i))==625
            A[i]=a
            layer[i]=l
    I=list(A)
    v=centers[1]
    for i,j in product(I,repeat=2):
        rot=mul(A[i],bar(A[j]))
        d=mul(sub((625,0),rot),v)
        assert not any(a%625 for a in d)
        x=(d[0]//625,d[1]//625)
        assert x not in A and sq(sub(v,x))==sq(v)
        layer[x]=3
    P=list(layer)
    J,r,m=len(set(layer.values())),len(I),len(P)
    assert r<m
    disp=Counter(scale(625,sub(y,x)) for x,y in product(P,repeat=2))
    energy=sum(z*z for z in disp.values())
    assert energy <= 3*J*J*m*m
    by_layer=Counter((layer[x],sub(y,x)) for x,y in permutations(P,2) if layer[x]==layer[y])
    assert max(by_layer.values())<=2
    def norm(i,z): return mul(A[i],sub(z,i))
    sets={i:{norm(i,z) for j,z in enumerate(P) if (j+I.index(i))%4} for i in I}
    N=[sum(norm(i,z) in sets[i] and norm(i,z) in sets[k] for i in I)
       for z,k in product(P,I)]
    S=sum(t*t for t in N)
    assert sum(N)==sum(len(sets[i]&sets[k]) for i,k in product(I,repeat=2))
    assert S*r*m>=sum(N)**2
    def center(i,j):
        a=sub(A[i],A[j])
        return scale(Q(25,sq(a)),mul(sub(j,i),a))
    W=defaultdict(list)
    trans=0
    for i,j in product(I,repeat=2):
        if A[i]==A[j]:
            trans+=sum(disp[mul(mul(bar(A[k]),A[i]),sub(j,i))] for k in I)
        else: W[center(i,j)].append((i,j))
    assert trans<=3*J*J*r*r*m
    lookup={scale(625,x):x for x in P}
    heavySets=[]
    contributions=[0,0,0]
    active=angles=0
    for w,pairs in W.items():
        assert w!=(0,0)
        v={i:add(i,scale(Q(1,25),mul(bar(A[i]),w))) for i in I}
        cnt=Counter(v.values())
        assert len(pairs)==sum(t*(t-1) for t in cnt.values())
        K=[i for i in I if cnt[v[i]]**2>4*r]
        small=[i for i in I if i not in K]
        for c in set(v[k] for k in K): heavySets.append({k for k in K if v[k]==c})
        heavyPairs=[(i,j) for i,j in pairs if i in K]
        H,e,R=len(K),len(heavyPairs),max(cnt.values())
        assert e<=R*H
        counts=Counter(mul(A[i],bar(A[j])) for i,j in heavyPairs)
        assert sum(n*n for n in counts.values())<=H*e
        # All angles and centers are exact.  The same B acts for each k.
        totalZ=totalError=0
        for i,j in pairs:
            assert v[i]==v[j]
            B=mul(A[i],bar(A[j]))
            C=sub((625,0),B)
            image={x:mul(B,x) for x in P}
            F={}
            for k in I:
                d=add(mul(C,k),mul(mul(bar(A[k]),A[i]),sub(j,i)))
                assert d==mul(C,v[k])
                F[k]={x:lookup[t] for x in P if (t:=add(image[x],d)) in lookup}
            Z=sum(len(F[k]) for k in small)
            assert Z*Z<=m*J*(2*r*r*J+max([cnt[v[k]] for k in small]+[0])*Z)
            contributions[0]+=Z
            Z=sum(len(F[k]) for k in K)
            if i not in K:
                contributions[1]+=Z
                continue
            contributions[2]+=Z
            err=0
            for k,l in permutations(K,2):
                if v[k]==v[l]: continue
                t=mul(C,sub(v[k],v[l]))
                common=F[k].keys()&F[l].keys()
                assert len(common)<=disp[t]
                assert all(scale(625,sub(F[k][x],F[l][x]))==t for x in common)
                if common: active+=1
                err+=disp[t]
            assert Z*Z<=m*(R*Z+err)
            totalZ+=Z
            totalError+=err
        check=0
        for k,l in permutations(K,2):
            if v[k]==v[l]: continue
            delta=sub(v[k],v[l])
            ds={mul(sub((625,0),B),delta):z for B,z in counts.items()}
            assert len(ds)==len(counts)
            angles=max(angles,len(ds))
            term=sum(disp[d]*z for d,z in ds.items())
            assert term**2<=energy*H*e
            check+=term
        assert check==totalError and totalZ*totalZ<=m*e*(R*totalZ+totalError)
    assert all(len(X&Y)<=1 for X,Y in combinations(heavySets,2))
    assert sum(map(len,heavySets))<=2*r
    assert S<=trans+sum(contributions)
    assert w0 in W and active>0 and angles>3 and all(contributions)
    print("Rectangular frames r,m,J:",r,m,J,"centers w:",len(W),"S:",S,
          "upper counts:",[trans]+contributions)
    print("Large-class sizes:",sorted(map(len,heavySets)),
          "active different-center ordered quadruples:",active,"distinct tested angles:",angles)

def powers():
    # Exponents in d, JL and D for q, b and Tq.
    q=(Q(1,2),Q(1,2),-1)
    b=(-1,2,0)
    assert tuple(4*i+2*j for i,j in zip(q,b))==(0,6,-4)
    J,R=Q(1,12),Q(5,6)
    e=[2*J-1,J-Q(1,2),2*R-2,J/2+3*R/4-1]
    assert max(e)==-Q(1,3)
    assert Q(6,4)==Q(3,2) and Q(1,6)/4==Q(1,24)
    assert 1-Q(1,24)==Q(23,24)
    assert -Q(1,24)+Q(3,2)/36==0
    assert -Q(1,24)+J/2==0 and -Q(3,2)+Q(3,2)==0
    print("C8 n exponents at J=n^(1/12):",", ".join(map(str,e)))

if __name__=='__main__':
    graph()
    scales()
    records()
    frames()
    powers()
