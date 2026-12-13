"""Exact finite checks of the center-pair argument; Python 3.9+."""
from fractions import Fraction as F
from collections import Counter, defaultdict
from itertools import combinations, product

totals=Counter()


def ledger(A,E,T,tau):
    L=A-2*E
    assert A/2<T<L and E<T<=tau<L+E
    assert L+2*T>1 and 2*L+9*T>4 and 3*L>1+3*E/2
    margin=min(L+2*tau-1,2*L+9*tau-4,L,tau)
    eps=margin/100
    delta=margin/10
    U=E
    stage=0
    while True:
        threshold=L+U/2
        # The common-center invariant propagates even under arbitrary
        # thinning of the center bins. Check both sides, including a tie.
        for c in (threshold-F(1,10**6),threshold,threshold+F(1,10**6),L+U):
            if min(c,tau)>=L+U:
                continue
            if min(c,tau)<threshold:
                for next_c in (F(0),c/2,c):
                    assert min(next_c,tau)<L+U/2
                    totals["propagated labels"]+=1
                continue
            totals["transition labels"]+=1
            totals["transition ties"]+=int(min(c,tau)==threshold)
            for a in (L+2*U,A):
                assert c<=a
                b=c+1-tau
                mult=2*(a-c)+c
                target=2*a+1-U
                raw=[2+2*b+3*(mult-target),1+mult-target,b+mult-target]
                assert raw==[1+3*U-c-2*tau,U-c,U-tau]
                assert raw[0]<=1+3*U/2-3*L
                assert max(raw)<0
        if 9*U<margin/3:
            break
        U/=2
        stage+=1
    totals['maximum stages']=max(totals['maximum stages'],stage)
    for a in (L+2*U,A):
        for c in (F(0),a/2,a):
            Z=a-c
            discarded=3*Z-(Z+U+delta)+2*c+1
            target=2*a+1-U
            assert target-discarded==delta
            R=Z+U+delta+c
            W=2*a+1-tau
            raw=[2+2*W+R-3*target,6+9*W+2*R+33*eps-11*target,
                 1+R-target,W-target]
            upper=[1-L-2*tau+2*U+delta,
                   4-2*L-9*tau+9*U+2*delta+33*eps,delta-L,U-tau]
            assert all(r<=u<0 for r,u in zip(raw,upper))
            totals["terminal ledgers"]+=1


def powers():
    for A in map(F,["0.37","0.49","0.55","0.604","0.70","0.81","0.96","0.99"]):
        top=min(A/4,(A-F(4,11))/2,(6*A-2)/15)
        for frac in (F(0),F(1,2),F(9,10),F(999,1000)):
            E=frac*top
            L=A-2*E
            lo=max(A/2,E,(1-L)/2,(4-2*L)/9)
            assert lo<L
            T=(lo+L)/2
            tests={T,(T+L)/2}
            for j in range(1,13):
                tests.update(L+E*q/2**j for q in (F(999,1000),F(1),F(1001,1000)))
            for tau in tests:
                if T<=tau<L+E:
                    ledger(A,E,T,tau)


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def add(p,q):
    return p[0]+q[0],p[1]+q[1]


def sq(p,q):
    x,y=sub(p,q)
    return x*x+y*y


def rot(p,t):
    x,y=p
    return ((x,y),(-y,x),(-x,-y),(y,-x))[t%4]


def trial(grid,H,depth):
    u=(7,-4)
    raw={add(p,u) for p in grid}
    hist=Counter(sq(p,u) for p in raw if p!=u)
    radii={t for t,v in hist.items() if H<=v<=2*H}
    P={p for p in raw if sq(p,u) in radii}
    assert P and u not in P
    assert len(radii)*H<=len(P)<=len(raw)
    frames={}
    for z in product(range(-2,3),repeat=2):
        # Multiplicities 2 or 3 are in the same dyadic bin.
        for t in range(2+(z[0]+z[1])%2):
            D={add(z,rot(sub(p,u),t)) for p in P if (p[0]+p[1]+t)%7}
            if D:
                frames[z,t]=D
    for _ in range(depth):
        most=Counter(y for S in frames.values() for y in S).most_common(1)[0][0]
        frames={i:D for i,D in frames.items() if most in D}
        counts=Counter(i[0] for i in frames)
        mass=Counter()
        for (z,t),D in frames.items():
            mass[counts[z].bit_length()]+=len(D)
        key=mass.most_common(1)[0][0]
        frames={i:D for i,D in frames.items() if counts[i[0]].bit_length()==key}
    Z=Counter(z for z,t in frames)
    assert max(Z.values())<2*min(Z.values())
    N=Counter(sq(z,w) for z,w in product(Z,repeat=2) if z!=w)
    cutoff=2*len(Z)
    dropped=sum(v for v in N.values() if v>cutoff)
    assert dropped*cutoff<=sum(v*v for v in N.values())
    totals["discarded ordered center pairs"]+=dropped
    K=max(Z.values())
    mass=sum(map(len,frames.values()))
    same=removed=opposite=0
    weights=Counter()
    inv=lambda p,z,t:add(u,rot(sub(p,z),-t))
    for z,w in product(Z,repeat=2):
        first=[i for i in frames if i[0]==z]
        second=[j for j in frames if j[0]==w]
        if z==w:
            same+=sum(len(frames[i]&frames[j]) for i,j in product(first,second))
            continue
        B={inv(w,*i) for i in first}
        assert len(B)==len(first)
        assert all(sq(b,u)==sq(z,w)>0 for b in B)
        pairs=Counter()
        for b,r in product(B,radii):
            sites=sorted(p for p in P if sq(p,b)==r)
            for p,q in combinations(sites,2):
                pairs[p,q]+=1
        assert max(pairs.values(),default=0)<=2
        totals["two-test curve incidences"]+=sum(pairs.values())
        totals["two-test ties"]+=sum(v==2 for v in pairs.values())
        for i,j in product(first,second):
            intersection=frames[i]&frames[j]
            b=inv(w,*i)
            pulled={inv(y,*i) for y in intersection}
            assert len(pulled)==len(intersection) and pulled<=P
            assert all(sq(p,b) in radii for p in pulled)
            if N[sq(z,w)]>cutoff:
                removed+=len(intersection)
            else:
                opposite+=len(intersection)
                for r in radii:
                    weights[b,r]+=1
    assert removed<=dropped*K*K*len(P)
    assert same<=min(2*H,K)*mass
    assert max(weights.values(),default=0)<=K*cutoff
    assert sum(weights.values())<=len(frames)**2*len(radii)
    images=Counter(y for D in frames.values() for y in D)
    assert same+removed+opposite==sum(t*t for t in images.values())
    assert len(images)*(same+removed+opposite)>=mass*mass
    totals["same-center overlap"]+=same
    totals["removed overlap"]+=removed
    totals["retained opposite overlap"]+=opposite
    totals["terminal weights"]+=len(weights)


def main():
    assert __debug__
    powers()
    P=set(product(range(-4,5),repeat=2))
    for grid in (P,P-{(1,-3),(-2,1),(0,1)}):
        for H in (2,4,7):
            for d in (0,1):
                trial(grid,H,d)
    for name in sorted(totals):
        print(name,totals[name])
    assert min(totals.values())>0


if __name__=="__main__":
    main()
