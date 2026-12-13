"""Independent combinatorial stress test of 2008, no geometric search claims.
Take subsets of regular 2m-gons with labels 0 and m both present, m<=9,
retaining >=4 antipodal pairs and all three longest ranks. Membership in
each length class is *exactly* cyclic step, so no distance tolerances.
The strict deficit follows from cos(2 theta)/cos(theta), theta=pi/(2m).
"""
from itertools import product
from collections import Counter, defaultdict
assert __debug__
counts=Counter()
def run(m,S):
    N=2*m
    def delta(P,Q):
        return abs(m-abs(P-Q))  # 0=D, 1=1, 2=d
    def cyc(T):
        return set(zip(T,T[1:]+T[:1]))
    def key(P,Q):
        return (min(P,Q),max(P,Q))
    def interior(P,Q,T):
        return sorted((x for x in T if 0<(x-P)%N<(Q-P)%N), key=lambda x:(x-P)%N)
    A={x for x in S if (x+m)%N in S}
    h=len(A)//2
    if h<4:return

    Fset=set(S)-A
    u={x:{y for y in ((x+m-1)%N,(x+m+1)%N) if y in S} for x in S}
    cuts={key(x,y) for x in Fset for y in u[x]&Fset}
    C={x for e in cuts for x in e}
    E={x for x in Fset-C if u[x]}
    I=Fset-C-E
    H=A|C
    adj=defaultdict(set)
    for x,y in cyc(sorted(H)):
        adj[x].add(y);adj[y].add(x)
    d={key(x,y) for x in S for y in ((x+m-2)%N,(x+m+2)%N) if y in S}
    mu=sum(map(len,u.values()))//2
    if not d or not mu:return
    nf=sum(len(u[x]&A) for x in A)//2
    j=sum(len(u[x])==2 for x in E)
    ell=a=v=eta=internal_upper=legs=B0=0
    simple=set()
    inside=set()
    for t in sorted(A)[:h]:
        p=t
        q=next((p+i)%N for i in range(1,N) if (p+i)%N in A)
        z=(p+m)%N
        w=(q+m)%N
        X=interior(p,q,C);Y=interior(z,w,C)
        assert bool(X)==bool(Y)
        f=(delta(p,w)==1)+(delta(z,q)==1)
        b=(delta(p,w)==2)+(delta(z,q)==2)
        legs+=f
        internal={key(x,y) for x in [p]+X+[q] for y in [z]+Y+[w] if delta(x,y)==2}
        assert not internal&inside
        inside|=internal
        if X:
            assert not f
            within={key(x,y) for x in X for y in Y if delta(x,y)==1}
            assert {x for e in within for x in e}==set(X+Y)
            simple|=within
            e=len(X)+len(Y)-len(within)-1
            assert e>=0
            ell+=e
            misses=[delta(a,b) for a,b in ((p,Y[0]),(z,X[0]),(q,Y[-1]),(w,X[-1]))]
            local=sum(r>1 for r in misses)
            losses=sum(r>2 for r in misses)
            a+=local;eta+=losses
            assert len(internal)<=len(X)+len(Y)-1+local-losses
            internal_upper+=len(X)+len(Y)-1+local-losses
        else:
            v+=1
            assert len(internal)==b
            B0+=b
    assert legs==nf and simple==cuts
    assert mu==len(C)+len(E)+3*(h-v)-ell-a+j+nf
    assert mu+len(d)<=2*len(S)-ell
    slots={}
    active_pairs=0
    for x,y in d-inside:
        if x in I or y in I or (x in E and y in E):continue
        for X,Z in ((x,y),(y,x)):
            if X not in H:continue
            support=adj[X]&A&u[Z]
            assert len(support)==1
            p=next(iter(support))
            assert (p,X) not in slots
            slots[p,X]=Z
            if Z in A:active_pairs+=1
    D=sum(X in A and Z in E for (p,X),Z in slots.items())-(4*h-len(slots))
    zsum=sum(2-sum(key(x,y) in d for y in C|E) for x in E)
    assert 2*(len(d)-sum(x in I or y in I for x,y in d)-len(inside))==4*h+2*len(E)+D-zsum
    assert D-zsum-2*eta<=2*(2*v-j-nf-B0)
    counts['inputs']+=1
    counts['with-active-units']+=bool(nf)
    counts['with-cuts']+=bool(cuts)
    counts['both']+=bool(nf and cuts)
    counts['active-slot-uses']+=active_pairs
    counts['with-holes']+=len(S)<N
    counts['with-isolated-I']+=bool(I)
    counts['tight']+=mu+len(d)==2*len(S)-ell
for m in range(4,10):
    for w in product(range(4),repeat=m-1):
        if w.count(3)<3:continue
        S={0,m}
        for x,t in enumerate(w,1):
            if t&1:S.add(x)
            if t&2:S.add(x+m)
        run(m,S)
print(sorted(counts.items()))
