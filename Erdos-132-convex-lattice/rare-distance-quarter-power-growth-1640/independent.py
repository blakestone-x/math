#!/usr/bin/env python3
"""Exact finite diagnostics for the quarter-power estimate. No external packages.
These are tests of the reductions, not a formal verification of the proof.
"""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import combinations,permutations,product
if not __debug__: raise RuntimeError("Run Python without optimization")
def sub(x,y): return x[0]-y[0],x[1]-y[1]
def add(x,y): return x[0]+y[0],x[1]+y[1]
def sc(n,x): return x[0]*n,x[1]*n
def mult(x,y): return x[0]*y[0]-x[1]*y[1],x[1]*y[0]+x[0]*y[1]
def bar(x): return x[0],-x[1]
def dot(x,y): return x[0]*y[0]+x[1]*y[1]
def sq(x): return dot(x,x)
def div(x,y): return sc(Q(1,sq(y)),mult(x,bar(y)))
def unit():
    return [mult(x,y) for x in [(25,0),(15,20),(15,-20)]
            for y in [(1,0),(0,1),(-1,0),(0,-1)]]

def shells():
    rings={r:[sc(r,u) for u in unit()[:h]]
           for r,h in ((1,12),(2,10),(3,8),(4,9),(6,12),(9,7),(12,8))}
    counts={}
    for i,j in product(rings,repeat=2):
        counts[i,j]=Counter(sq(sub(x,y)) for x,y in product(rings[i],rings[j]))
    total=Counter()
    for z in counts.values(): total.update(z)
    matched=unmatched=singular=0
    signs=Counter()
    for a,b,c,d in product(rings,repeat=4):
        u=counts[a,b]
        v=counts[c,d]
        common={k:u[k]*v[k] for k in u.keys()&v.keys()}
        alpha=Q(a*b,c*d)
        beta=Q(c*c+d*d-a*a-b*b,2*c*d)
        eq=sorted((a,b))==sorted((c,d))
        assert eq==(alpha==1 and beta==0)
        # Numerator of the branch second derivative, after the common
        # positive factor alpha is removed.
        coef=(-alpha*beta,1-alpha*alpha-beta*beta,-alpha*beta)
        assert (not any(coef))==eq
        if eq:
            matched+=sum(common.values())
            assert sum(common.values())<=2*len(rings[a])*len(rings[b])*min(len(rings[c]),len(rings[d]))
            continue
        unmatched+=sum(common.values())
        for k,weight in common.items():
            X=Q(625*(a*a+b*b)-k,1250*a*b)
            Y=Q(625*(c*c+d*d)-k,1250*c*d)
            assert -1<=X<=1 and -1<=Y<=1 and Y==alpha*X+beta
            poly=coef[0]*X*X+coef[1]*X+coef[2]
            assert poly==X*(1-Y*Y)-alpha*(1-X*X)*Y
            if abs(Y)==1: singular+=weight
            signs[(poly>0)-(poly<0)]+=weight
    h=sum(map(len,rings.values()))
    assert sum(total.values())==h*h
    assert sum(t*t for t in total.values())==matched+unmatched
    assert (matched+unmatched)*len(total)>=h**4
    assert matched<=4*max(map(len,rings.values()))*h*h
    assert signs[-1] and signs[1] and singular
    print("Shell quadruples:",len(rings)**4,"matched:",matched,"unmatched:",unmatched,
          "sin(v)=0 unmatched comparisons:",singular)

def median():
    # Nearby repeated displacements need not be rare, even though all
    # displacements with a large index gap have low multiplicity.
    sites=sorted((10000*j+a,16*j*j+b) for j in range(-10,11)
                 for a,b in product((0,2),(-1,1)))
    slopes={}
    bad={x:set() for x in sites}
    checks=ties=0
    for x in sites:
        j=(x[0]+5000)//10000
        witnesses=[(-32*j-d,10000) for d in (-500,-100,0,100,500)]+[(-64*j,20000)]
        assert len(set(witnesses))==6
        a=sorted(Q(-u,v) for u,v in witnesses)
        med=(a[2]+a[3])/2
        slopes[x]=med
        assert abs(med)<=Q(1,10)
        for z in sites:
            if x==z: continue
            d=sub(z,x)
            if d[1]<=med*d[0]:
                bad[x].add(z)
                bad[z].add(x)
                chosen=[w for w in witnesses if (Q(-w[0],w[1])>=med if d[0]>=0
                                                    else Q(-w[0],w[1])<=med)]
                assert len(chosen)*2>=len(witnesses)
                for w in chosen:
                    assert dot(d,w)<=0 and sq(sub(w,d))>sq(w)
                    checks+=1
                    ties+=int(dot(d,w)==0)
    B=4
    assert max(map(len,bad.values()))<=B and ties>0
    g=2*B+2
    peakLong=peakShort=0
    for U in [sites,sites[1::2],sites[::3],[x for x in sites if x[1]%5]]:
        far=Counter()
        near=Counter()
        for i,x in enumerate(U):
            for j,y in enumerate(U):
                d=sub(y,x)
                if abs(j-i)<g:
                    near[d]+=1
                    continue
                far[d]+=1
                if i<j:
                    assert d[0]>0 and slopes[x]<Q(d[1],d[0])<slopes[y]
                    assert any(z not in bad[x] and z not in bad[y] for z in U[i+1:j])
        assert max(far.values())<=g and sum(near.values())<2*g*len(U)
        assert sum(t*t for t in (far+near).values())<=6*g*len(U)**2
        peakLong=max(peakLong,max(far.values()))
        peakShort=max(peakShort,max(near[d] for d in near if d!=(0,0)))
    assert peakLong>=2 and peakShort>g
    print("Median-side checks:",checks,"zero-dot witnesses:",ties,
          "largest nonzero long/short multiplicities:",peakLong,peakShort)

def project(A):
    # h_i^-1(w)=i+conj(A_i)w/25. Distinct inverse images of zero.
    intersections=defaultdict(set)
    for i,j in combinations(A,2):
        if A[i]==A[j]: continue
        w=div(sc(25,sub(j,i)),bar(sub(A[i],A[j])))
        v=add(i,sc(Q(1,25),mult(bar(A[i]),w)))
        assert v==add(j,sc(Q(1,25),mult(bar(A[j]),w)))
        intersections[w,v].update((i,j))
    phase=(Q(5,13),Q(12,13))
    assert sq(phase)==1
    lines={}
    for i,b in A.items():
        z=mult(phase,sc(Q(1,25),bar(b)))
        assert z!=(-1,0)
        slope=mult((0,-1),div(sub(z,(1,0)),add(z,(1,0))))
        assert slope[1]==0
        intercept=mult((0,-2),div(mult(phase,i),add(z,(1,0))))
        lines[i]=slope[0],intercept
    def transform(w,v):
        v=mult(phase,v)
        return add(v,w),mult((0,-1),sub(v,w))
    for weight in range(10000):
        L=lambda z:z[0]+weight*z[1]
        real={i:(a,L(b)) for i,(a,b) in lines.items()}
        points={k:tuple(map(L,transform(*k))) for k in intersections}
        if (len(set(real.values()))==len(real) and
            len(set(points.values()))==len(points)): break
    else: raise AssertionError("projection failed")
    for k,(s,t) in points.items():
        assert {i for i,(a,b) in real.items() if t==a*s+b}==intersections[k]
    r=len(A)
    hist=Counter(map(len,intersections.values()))
    small=Counter()
    mass=0
    for (w,v),G in intersections.items():
        if len(G)**2>4*r: mass+=len(G)
        else: small[w]+=len(G)*(len(G)-1)
    assert mass<=2*r and sum(small.values())<=r*(r-1)
    for w in small:
        sizes=[len(C) for (u,v),C in intersections.items() if u==w and len(C)**2<=4*r]
        # Holder's step after an additional Cauchy:
        # (sum a(a-1))^3 <= r (sum a^(5/2))^2 <= r (sum a^2) (sum a^3)
        assert small[w]**3<=r*sum(a*a for a in sizes)*sum(a**3 for a in sizes)
    print("Projected lines:",r,"finite intersection sizes:",sorted(hist.items()),
          "chosen functional: real +",weight,"* imag")
    return intersections

def frames():
    # Two large and two small concurrence classes at the same w, plus
    # parallel inverse lines. Nonconjugating test sites outnumber frames.
    A={}
    for c,h in [(0,12),(75,12),(200,2),(250,4)]:
        for a in unit()[:h]:
            i=sub((c,0),bar(a))
            assert i not in A
            A[i]=a
    classes=project(A)
    w=(25,0)
    assert sorted(len(t) for (u,v),t in classes.items() if u==w)==[2,4,12,12]
    I=list(A)
    v={i:add(i,bar(A[i])) for i in I}
    sizes=Counter(v.values())
    r=len(I)
    heavy=[i for i in I if sizes[v[i]]**2>4*r]
    pairs=[(i,j) for i,j in permutations(heavy,2) if v[i]==v[j]]
    W=len(heavy)
    P=set(I)
    for i,j in pairs:
        b=mult(A[i],bar(A[j]))
        z=mult(sub((625,0),b),(75,0))
        assert all(t%625==0 for t in z)
        P.add((z[0]//625,z[1]//625))
    P=sorted(P)
    m=len(P)
    assert r<m
    # Coordinates in the ambient set are scaled by 25. All anchor triples
    # are collinear and congruent to (0,1,2), with distinct labels.
    base={i:[add(sc(25,i),sc(t,bar(A[i]))) for t in range(3)] for i in I}
    ambient={sc(25,p) for p in P}|{x for row in base.values() for x in row}
    assert len(ambient)==m+2*r
    ds=sorted({sq(sub(x,y)) for x,y in product(ambient,repeat=2)})
    rank={a:k for k,a in enumerate(ds)}
    rows={(i,p):tuple(rank[sq(sub(x,sc(25,p)))] for x in base[i])
          for i,p in product(I,P)}
    widths=sorted(max(a)-min(a) for a in rows.values())
    width=widths[len(widths)//2]
    narrow={k:a for k,a in rows.items() if max(a)-min(a)<=width}
    assert 2*len(narrow)>=r*m
    D={i:set() for i in I}
    first=defaultdict(set)
    norm=lambda i,p:mult(A[i],sub(p,i))
    for (i,p),a in narrow.items():
        t=norm(i,p)
        first[a[:2]].add(t)
        D[i].add(t)
    union=set().union(*D.values())
    assert max(map(len,first.values()))<=2
    assert len(union)<=2*len(first)<=2*len(set(narrow.values()))
    assert len(first)<=len(ds)*(2*width+1)
    N=[sum(norm(i,z) in D[i] and norm(i,z) in D[k] for i in I)
       for z,k in product(P,I)]
    S=sum(a*a for a in N)
    assert S*r*m*len(union)**2>=sum(map(len,D.values()))**4
    print("Two-center support r,m:",r,m,"narrow pairs:",len(narrow),
          "distinct triples/pairs/vectors:",len(set(narrow.values())),len(first),len(union),"S:",S)
    # The same normalized test vectors with a noncollinear second partner:
    # the third distance distinguishes some reflected solutions, but the
    # first two still imply a common bound of two across all frames.
    third={t:(sq(t),sq(sub(t,(25,0))),sq(sub(t,(0,25)))) for t in union}
    multiplicity=Counter(x[:2] for x in third.values())
    assert len(set(third.values()))==len(union) and max(multiplicity.values())==2
    print("Noncollinear triples versus two-distance supports:",len(union),len(multiplicity))
    # C7, including every conjugating k, not merely the large classes.
    disp=Counter(sc(625,sub(x,y)) for x,y in product(P,repeat=2))
    lookup={sc(625,x):x for x in P}
    angles=Counter(mult(A[i],bar(A[j])) for i,j in pairs)
    assert max(angles.values())<=W
    R=max(sizes.values())
    error=Z=probes=out=active=0
    for b,frequency in angles.items():
        C=sub((625,0),b)
        F={}
        for k in I:
            F[k]={x:lookup[t] for x in P if (t:=add(mult(b,x),mult(C,v[k]))) in lookup}
        z=sum(map(len,F.values()))
        term=0
        for k,l in permutations(I,2):
            if v[k]==v[l]: continue
            a=sub(v[k],v[l])
            t=mult(C,a)
            common=F[k].keys()&F[l].keys()
            assert len(common)<=disp[t]
            assert all(sc(625,sub(F[k][x],F[l][x]))==t for x in common)
            term+=disp[t]
            probes+=frequency
            if k not in heavy or l not in heavy:
                out+=frequency
                active+=frequency*bool(common)
        assert z*z<=m*(R*z+term)
        error+=term*frequency
        Z+=z*frequency
    assert Z*Z<=m*len(pairs)*(R*Z+error)
    agg=0
    for k,l in permutations(I,2):
        if v[k]==v[l]: continue
        a=sub(v[k],v[l])
        coords={mult(sub((625,0),b),a):f for b,f in angles.items()}
        assert len(coords)==len(angles)
        origin=sc(625,a)
        assert all(sq(sub(origin,t))==sq(origin) for t in coords)
        mass=sum(d for t,d in disp.items() if sq(sub(t,origin))==sq(origin))
        value=sum(f*disp[t] for t,f in coords.items())
        assert value<=W*mass
        agg+=value
    assert agg==error and 0<active<=out<probes
    print("C7 different-center ordered checks:",probes,"using at least one small conjugator:",out,
          "nonempty of those:",active,"rotation angles:",len(angles),"displacement sum:",error)

def powers():
    # Exponents of B, q, n, lambda in C8, including K^2 interpolation.
    adj=lambda t:(2-Q(t,2),6-t,0)
    raw=[(1,1,-1,1),(Q(1,2),Q(1,2),Q(-1,2),Q(3,2)),
         (0,2,Q(-1,2),0),(0,Q(5,6),Q(-11,24),1)]
    got=[]
    for b,q,n,t in raw:
        assert 0<=t<=2
        got.append(tuple(a+c for a,c in zip((b,q,n),adj(t))))
    assert got==[(Q(5,2),6,-1),(Q(7,4),5,Q(-1,2)),(2,8,Q(-1,2)),
                 (Q(3,2),Q(35,6),Q(-11,24))]
    assert tuple(a-Q(3,4)*c for a,c in zip(got[-1],got[2]))==(0,Q(-1,6),Q(-1,12))
    for beta,q,r,m in product(range(1,9),range(1,9),range(1,11),range(1,17)):
        if r>m: continue
        L=Q(r,m)
        B=beta*beta
        K=B*q**3*min(1,1/(L*q*beta))
        for twice in range(5):
            assert K**4*(L*q*beta)**twice<=(B*q**3)**4
    assert 1-Q(1,16)==Q(15,16) and Q(5,4)/20==Q(1,16)
    assert Q(1,4)/4==Q(1,16) and Q(5,4)-5*Q(1,4)==0
    assert Q(15,16)>Q(11,12)
    print("K interpolation, four exponent triples and final rates: PASS")

if __name__=="__main__":
    shells()
    median()
    frames()
    powers()
