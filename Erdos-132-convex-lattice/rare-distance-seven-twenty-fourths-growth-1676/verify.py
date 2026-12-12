"""Exact finite diagnostics of the frame trimming, overlap graph and exponents.
These calculations are not a proof of the geometric or incidence estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random


if not __debug__:
    raise RuntimeError("Use python3 without -O")


def plus(x,y):
    return x[0]+y[0],x[1]+y[1]


def minus(x,y):
    return x[0]-y[0],x[1]-y[1]


def times(x,y):
    return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]


def norm(x):
    return x[0]*x[0]+x[1]*x[1]


def inv(x):
    return x[0]/norm(x), -x[1]/norm(x)


def unit(t):
    return Q(1-t*t,1+t*t),Q(2*t,1+t*t)


def circles():
    zero=(Q(0),Q(0))
    second=(Q(9),Q(2))
    orbit=[unit(t) for t in range(-7,7)]
    P=orbit+[plus(x,second) for x in orbit]
    # Any other circle meets these two circles in at most four sites.
    t=12
    assert t*t>=4*len(P) and t>=4
    P_v={zero:set(orbit),second:set(P)-set(orbit)}
    assert sum(map(len,P_v.values()))<=2*len(P)
    # h_i^(-1)(w)=p_i+beta_i*w.  At w=(1,0), fourteen frames
    # have v_i=zero, but a separate class of three has v_i=second.
    beta=[(-x[0],-x[1]) for x in orbit+orbit[:3]]
    r=len(beta)
    def pre(i,w):
        return plus(P[i],times(beta[i],w))
    def h(i,z):
        return times(inv(beta[i]),minus(z,P[i]))
    ws=set()
    for i,j in combinations(range(r),2):
        u=minus(beta[i],beta[j])
        if norm(u):
            w=times(minus(P[j],P[i]),inv(u))
            assert pre(i,w)==pre(j,w)
            ws.add(w)
    classes={}
    for w in ws:
        C=defaultdict(list)
        for i in range(r):
            C[pre(i,w)].append(i)
        classes[w]=C
    special=classes[(1,0)]
    assert len(special[zero])==14 and len(special[second])==3
    assert len(special[zero])**2>4*r>=len(special[second])**2
    D=[{h(i,z) for z in P} for i in range(r)]
    W=0
    for w,C in classes.items():
        for v,indices in C.items():
            if len(indices)**2>4*r:
                W+=len(indices)
                for i in indices:
                    D[i].difference_update(h(i,z) for z in P_v.get(v,()))
    assert W<=2*r
    checks=0
    for w,C in classes.items():
        small_mass=0
        for v,indices in C.items():
            bad=P_v.get(v,set())
            if len(indices)**2>4*r:
                for i in indices:
                    assert not D[i].intersection(h(i,z) for z in bad)
            else:
                small_mass+=len(indices)*len(bad)
            for i in indices:
                assert all(pre(i,h(i,z))==z for z in P)
                for z in P:
                    if h(i,z)==w:
                        continue
                    images={h(j,z) for j in indices}
                    assert len(images)==len(indices)
                    assert len({norm(minus(y,w)) for y in images})==1
                    checks+=1
        assert small_mass**2<=16*len(P)**2*r
    # The three-member class at w=1 is not trimmed there merely because
    # the other class at that same input is large.
    assert all(len(D[i])==28 for i in special[second])
    assert all(len(D[i])==14 for i in special[zero])
    print("Frozen inverse classes:",len(ws),"inputs;",W,
          "large memberships;",checks,"distinct-angle orbits")


def scale(x):
    assert x>0
    return 1 << (x.bit_length()-1)


def partitions(p):
    # Affine plane over a prime field; split selected fibers so that
    # two different class sizes occur at the same w. Each distinct pair
    # belongs to a common class at most once across the entire system.
    r=p*p
    C=[]
    seen=set()
    us=set()
    for w in range(p+1):
        parts=[]
        for y in range(p):
            line=([i*p+(w*i+y)%p for i in range(p)] if w<p
                  else [y*p+i for i in range(p)])
            if (y+w)%2:
                parts.extend([line[:2],line[2:]])
            else:
                parts.append(line)
        assert sorted(i for A in parts for i in A)==list(range(r))
        for A in parts:
            assert len(A)**2<=4*r
            if len(A)>1:
                us.add(scale(len(A)))
            for pair in combinations(sorted(A),2):
                assert pair not in seen
                seen.add(pair)
        C.append(parts)
    assert len(us)>1
    return C


def graphs():
    rng=Random(12397)
    layers=cycles=mixed=0
    for p,reps in [(5,20),(7,8)]:
        r=p*p
        m=3*r
        C=partitions(p)
        pair_count=Counter()
        for parts in C:
            for A in parts:
                if len(A)>=2:
                    pair_count[scale(len(A))]+=len(A)*(len(A)-1)
        for rep in range(reps):
            # D is fixed across the co-occurrence calculation, layer
            # selection, and both directions of the four-cycle count.
            labels=list(range(m+rep+1))
            D=[set(rng.sample(labels,rng.randrange(m//4,m+1))) for i in range(r)]
            if rep%4==0:
                D[0]=set()
            mass=sum(len(A)**2 for A in D)
            co=Counter((i,j) for A in D for i in A for j in A)
            overlap=[[len(x&y) for x in D] for y in D]
            total=sum(a*a for row in overlap for a in row)
            assert total==sum(a*a for a in co.values())
            assert mass*mass<=total*len(co)
            classes=defaultdict(lambda: defaultdict(set))
            for k,row in enumerate(overlap):
                for i,a in enumerate(row):
                    if a:
                        classes[scale(a)][k].add(i)
            all_mass=0
            for size,cols in classes.items():
                for d in sorted({scale(len(N)) for N in cols.values()}):
                    G={k:N for k,N in cols.items() if d<=len(N)<2*d}
                    b=len(G)
                    tau=Q(size,m)
                    assert all(0<len(D[k]) for k in G)
                    weight=sum(overlap[k][i]**2 for k,N in G.items() for i in N)
                    assert b*d*size*size<=weight<=8*b*d*size*size
                    all_mass+=weight
                    # Use the fixed increasing bijection from [0,|D_i|)
                    # to D_i for the W8 Cauchy lower-bound diagnostic.
                    S=0
                    for k,N in G.items():
                        counts=Counter(z for i in N
                                       for z,x in enumerate(sorted(D[i])) if x in D[k])
                        S+=sum(c*c for c in counts.values())
                    assert S>=b*d*d*tau*tau*m
                    row_first=Counter()
                    col_first=Counter()
                    for parts in C:
                        for A in parts:
                            if len(A)<2:
                                continue
                            u=scale(len(A))
                            for i,j in combinations(A,2):
                                I={k for k,N in G.items() if i in N and j in N}
                                for F in parts:
                                    f=len(I.intersection(F))
                                    if f>=2:
                                        row_first[u,scale(len(F))]+=2*f*(f-1)
                        for F in parts:
                            if len(F)<2:
                                continue
                            v=scale(len(F))
                            for k,l in combinations(set(F)&G.keys(),2):
                                J=G[k]&G[l]
                                for A in parts:
                                    a=len(J.intersection(A))
                                    if a>=2:
                                        col_first[scale(len(A)),v]+=2*a*(a-1)
                    assert row_first==col_first
                    for (u,v),value in row_first.items():
                        assert value<=8*v*b*d*d
                        assert value<=4*d*u*pair_count[v]
                        cycles+=value
                        mixed+=value*(u!=v)
                    layers+=1
            assert all_mass==total
    assert mixed>0
    print("Post-trim dyadic graph layers:",layers,"ordered four-cycles:",cycles,
          "cross-scale cycles:",mixed)


def ledger():
    a=Q(7,24)
    gamma=Q(29,48)
    assert 1-a/4==Q(89,96)
    assert a/4<Q(1,12)
    assert Q(7,120)*Q(5,4)==a/4
    assert a-Q(1,3)==-Q(1,24)
    assert 2*(1-gamma)+a*(Q(1,5)+Q(1,2))-1==-Q(1,240)
    # Each ratio is B^u A0^v r^w n^p. Substitute B=X/q^4;
    # A0=eta^(3/2) q^(1/2) L^(5/2); r >= c n eta/X.
    rows=[(1,2,-1,0),(0,1,-1,gamma),(0,2,-Q(3,2),Q(2,3)),
          (0,1,-Q(1,2),0),(Q(1,2),Q(5,4),-Q(1,2),0)]
    bounds=[]
    for u,v,w,p in rows:
        assert w<=0
        ex=u-w
        eta=v*Q(3,2)+w
        q=v*Q(1,2)-4*u
        power=ex+eta*Q(1,2)+max(0,q)*Q(1,5)
        assert eta>=0
        bounds.append((power,p+w,v*Q(5,2)))
    assert bounds==[(3,-1,5),(Q(27,20),-Q(19,48),Q(5,2)),
                    (Q(49,20),-Q(5,6),5),(Q(11,10),-Q(1,2),Q(5,2)),
                    (Q(27,16),-Q(1,2),Q(25,8))]
    net=[x*a+y for x,y,z in bounds]
    assert net==[-Q(1,8),-Q(1,480),-Q(19,160),-Q(43,240),-Q(1,128)]
    assert all(x<0 for x in net)
    print("Secondary concentric branch: -1/24, -1/240")
    print("Residual branch net powers:",", ".join(map(str,net)))
    print("Residual log powers:",", ".join(str(z) for x,y,z in bounds))
    print("Prefix exponent 89/96; short prefix 7/120; global 7/24")


if __name__=="__main__":
    circles()
    graphs()
    ledger()
