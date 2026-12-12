#!/usr/bin/env python3
"""Exact stress tests of the low-crossing prefix bound, not a formal proof."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations,product
if not __debug__:
    raise RuntimeError("Use Python without -O.")

def norm(x): return x[0]**2+x[1]**2
def sub(x,y): return x[0]-y[0],x[1]-y[1]
def dot(x,y): return x[0]*y[0]+x[1]*y[1]
def dist(x,y): return norm(sub(x,y))
def turn(x,y,z): return (y[0]-x[0])*(z[1]-x[1])-(z[0]-x[0])*(y[1]-x[1])

def peel(A):
    rem=sorted(A)
    layers={}
    t=0
    while rem:
        t+=1
        vertices=set()
        for order in (rem,rem[::-1]):
            chain=[]
            for p in order:
                while len(chain)>=2 and turn(chain[-2],chain[-1],p)<=0:
                    chain.pop()
                chain.append(p)
            vertices.update(chain)
        for p in vertices: layers[p]=t
        rem=[p for p in rem if p not in vertices]
    return layers

def lift():
    base=list(product(range(4),range(3)))
    thresholds=orders=ties=0
    for mask in range(1,1<<len(base)):
        A=[x for i,x in enumerate(base) if mask>>i&1]
        layers=peel(A)
        ranks=sorted({dist(x,y) for x,y in combinations(A,2)},reverse=True)
        for J,d in enumerate(ranks,1):
            thresholds+=1
            for x in A:
                for y in A:
                    half=norm(x)-2*dot(y,x)+norm(y)
                    # original closed halfspace, then a translation by 1/2
                    assert (half>=d)==(2*half>2*d-1)==(dist(x,y)>=d)
                    if half>=d:
                        assert x!=y and max(layers[x],layers[y])<=J
                        orders+=1
                        ties+=int(half==d)
    print("Lifted threshold graphs:",thresholds,"ordered incidences:",orders,"boundary incidences:",ties)

def inversion(words,B):
    # 0 inside, 1 outside, 2 omitted. Count only sites after exclusion.
    first=next((i for i,c in enumerate(words) if c==1),len(words))
    last=next((i for i in range(len(words)-1,-1,-1) if words[i]==0),-1)
    mixed=[i for i in range(0,len(words),B) if {0,1}<=set(words[i:i+B])]
    if first<last:
        assert last-first+1<=3*B+2
        assert all(i<=last and i+B>first for i in mixed)
    else:
        assert len(mixed)<=1
    assert len(mixed)<=5
    return len(mixed)

def mixed_words():
    B=4
    valid=0
    maxmix=0
    for w in product(range(3),repeat=12):
        if w.count(2)>B: continue
        f=w.index(1) if 1 in w else len(w)
        l=len(w)-1-w[::-1].index(0) if 0 in w else -1
        if w[f:].count(0)>B or w[:l+1].count(1)>B: continue
        valid+=1
        maxmix=max(maxmix,inversion(w,B))
    w=(0,0,0,1, 0,1,2,2, 0,1,2,2, 0,1,1,1)
    assert w.count(2)==B and w[3:].count(0)<=B and w[:13].count(1)<=B
    assert inversion(w,B)==4
    print("Admissible 12-site inversion words:",valid,"maximum mixed blocks:",maxmix,
          "additional four-block example: PASS")

def pairings(T):
    if not T:
        yield ()
        return
    for j in range(1,len(T)):
        for rest in pairings(T[1:j]+T[j+1:]):
            yield ((T[0],T[j]),)+rest

def crossed(M,U):
    return sum((x in U)!=(y in U) for x,y in M)

def best(T,ranges):
    return min(pairings(tuple(T)),key=lambda M:max(crossed(M,U) for U in ranges))

def hierarchy():
    # In each quadruple normalize the first two pairs to (0,1),(2,3).
    # Test every choice of representatives, omitted site and trace.
    tests=0
    for a,b,o,mask in product((0,1),(2,3),range(4),range(16)):
        T=set(range(4))-{o}
        U={i for i in range(4) if mask>>i&1}
        assert int(bool(T&U and T-U))<=crossed([(0,1),(2,3),(a,b)],U)
        tests+=1
    print("Two-level split implications:",tests)

def steep(x,y):
    return 10*abs(x[1]-y[1])>abs(x[0]-y[0])

def ranks():
    B=8
    # Small clusters with repeated horizontal coordinates and radial
    # inversions, but all inter-cluster secants stay within the 1/10 cone.
    offsets=[(0,32),(0,23),(1,18),(1,7),(2,0)]
    A=[(1000*j+a,60*j+b) for j in range(24) for a,b in offsets]
    assert len(A)%B==0 and all(A[i][0]<=A[i+1][0] for i in range(len(A)-1))
    assert max(sum(steep(x,y) for y in A) for x in A)<=B
    blocks=[A[i:i+B] for i in range(0,len(A),B)]
    location={x:k for k,T in enumerate(blocks) for x in T}
    labels=sorted({dist(x,y) for x,y in product(A,repeat=2)})
    rank={r:i for i,r in enumerate(labels)}
    triples=[]
    caps=[]
    for k,T in enumerate(blocks):
        ranges={frozenset(x for x in T if dist(x,z)<=h)
                for z in A for h in {dist(x,z) for x in T}}
        M=best(T,ranges)
        reps=[e[(k+j)%2] for j,e in enumerate(M)]
        R=best(reps,ranges)
        caps.append(max(crossed(M,U)+crossed(R,U) for U in ranges))
        mates={x:y for e in M for x,y in (e,e[::-1])}
        for j,(x,y) in enumerate(R):
            quad=[x,mates[x],y,mates[y]]
            quad.pop((k+j)%4)
            triples.append(tuple(quad))
    P=[t[0] for t in triples]
    m=len(P)
    assert len(set(x for t in triples for x in t))==3*m
    spans=[]
    split=0
    valid=0
    strict=0
    peak=0
    for z in P:
        loc=location[z]
        W=[T for T in triples if not any(steep(x,z) for x in T)]
        assert m-len(W)<=B
        valid+=len(W)
        radial=[tuple(rank[dist(x,z)] for x in T) for T in W]
        spans.extend((max(t)-min(t),t) for t in radial)
        for k,h in enumerate(labels[:-1]):
            mixed={loc}
            for side in (A[(loc+1)*B:],A[:loc*B][::-1]):
                status=[2 if steep(x,z) else int(dist(x,z)>h) for x in side]
                inversion(status,B)
                for i in range(0,len(side),B):
                    if {0,1}<=set(status[i:i+B]): mixed.add(location[side[i]])
                if 1 in status and 0 in status[status.index(1):]: strict+=1
            assert len(mixed)<=11
            cuts=Counter(location[T[0]] for T,t in zip(W,radial) if min(t)<=k<max(t))
            assert set(cuts)<=mixed and all(v<=caps[i] for i,v in cuts.items())
            split+=sum(cuts.values())
            peak=max(peak,sum(cuts.values()))
    assert sum(w for w,t in spans)==split and strict>0
    # Use the actual ambient number of ranks here, not an asymptotic assumption.
    t0=4*split//(m*m)
    retained=[t for w,t in spans if w<=t0]
    assert m*m-valid<=m*B and (valid-len(retained))*4<=m*m
    assert len(set(retained))<=len(labels)*(2*t0+1)**2
    print("Rank transport: owners",m,"usable",valid,"distance ranks",len(labels),
          "span sum = disk splits",split,"peak",peak,"inverted side queries",strict)

def circles():
    grid=list(product(range(-4,5),range(-3,4)))
    cases=active=0
    for P in [grid,[x for x in grid if (x[0]+2*x[1])%3!=1],
              [x for x in grid if norm(x) in (0,1,5,10,13,25)]]:
        m=len(P)
        disp=Counter(sub(y,x) for x,y in product(P,repeat=2))
        for a in product(range(-8,9),repeat=2):
            if a==(0,0): continue
            count={v:c for v,c in disp.items() if norm(sub(a,v))==norm(a)}
            s=sum(count.values())
            degree=[sum(norm(sub(sub(y,x),a))==norm(a) for x in P) for y in P]
            assert s==sum(degree) and sum(t*(t-1) for t in degree)<=2*m*(m-1)
            assert s*s<=m*(2*m*(m-1)+s)
            # Rotation taking a to a-v, represented by its cosine and
            # sine numerators over the fixed positive denominator |a|^2.
            angles={}
            for v,c in count.items():
                b=sub(a,v)
                z=dot(a,b),a[0]*b[1]-a[1]*b[0]
                assert norm(z)==norm(a)**2 and z not in angles
                angles[z]=c
            # Zero is allowed in the circle count, although excluded from
            # the unequal-rotation contributions.
            active=max(active,len(angles)-1)
            cases+=1
    print("Displacement-circle tests:",cases,"maximum nonidentity angles:",active)

def powers():
    q=(Q(1,2),Q(1,2),-1)
    B=(-1,2,0)
    assert tuple(x+4*y for x,y in zip(B,q))==(1,4,-4)
    J,R=Q(1,6),Q(5,6)
    u=(2*J-1,J-Q(1,2),2*R-2,R/2-Q(3,4))
    assert max(u)==-Q(1,3)
    assert 5*Q(1,4)==Q(5,4) and 1-J/4==Q(23,24)
    assert Q(5,4)/30==J/4 and Q(1,4)*5==Q(5,4)
    print("C8 exponents:",", ".join(map(str,u)))

if __name__=="__main__":
    lift()
    mixed_words()
    hierarchy()
    ranks()
    circles()
    powers()
