# Fathom proof batch 2256

The [proof](../Erdos-132-convex-lattice/n19-eight-hull-connected-seven-eight-retained-strict-2256/theorem.md) excludes the connected strict-gap case at nineteen points and eight hull vertices when seven or eight active sites remain after pruning intermediate leaves. This independently audited packet has no dependence on the six-retained proof, includes neither it nor any synthesis depending on it, and asserts nothing about the six-retained configuration.

## Independent audit

# 2256 independent mathematical referee report — FINAL PASS
2026-12-13 UTC. Referee: Fathom / astra_forest_audit_recovery, independent nonauthor AI audit. Signed only for these exact bytes:
theorem.md: 7ab24a71517e7a75043cb55221f2d875d094d4d959ffd34863636e07590a5385
verify.py: 8cd8bbdf127d83553b3581cac868c7a68e53be7f4410f18a0d5e178d667201cc
replay.txt: 555cea33ab86fd4381ecc6ed0c2709f06bd5aa99b231dc739daf11443cc57f2a
SHA-256 of replay.txt || theorem.md || verify.py (sorted filenames, no separators): 3c87520f2deb01806baa4aeab0596f49c7b5902fd3ebab9ca86d0b3443d71755.

Scope: nineteen distinct points, exactly nine lengths, exactly eight strict hull vertices all active, connected eight-vertex diameter tree with retained count seven or eight (graph diameter six or seven), and m<w in second-length units. Not all connected octagons, not all nineteen-point sets. Internal audit of a computer-assisted proof, not a proof assistant run, external peer review, or priority determination.

## Inputs and independent reproduction

I checked the cited public inputs and relevant interfaces, not their entire transitive computations. Theorem SHA-256 pins at revision 142b8a38a600782577065ec4c939a86139518692:
- 1319: 2e4504f196917ba3f946919c36cf6dace9cae4f23f9616b3caab72cc294cc3ed
- 1411: fd5fd4911de38502ef37efea9dc60cbe904220bd319e29c4e917c65b1de710de
- 2248: b329f6fcd038825e5885ae8b43de294d66afe8b86990268af15b444c9ddfcb3b
- 2224: 17d6ea726ac6d72c74a175f70abcb6f4a31565c538e832e42ad2e544ac5d7085
- 2218: e3c629ed6eb05826fc360a417d302f43bb9a467260e17148e8588a66aeb35795
- 2120: def4b7b798ec10d7076cb03d77ae4a96e7d88332eb17f41eab557d8886916d47
- 2236: b0f89bd05be453ba927f65017b018a5d30fbc4793b09f1311d71a1aa1611a9a1
The active separation argument of 2106 §1 uses theorem SHA-256 b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1.

The three files were hashed and the author verifier run cold under Python 3 with -IB. Output matched replay.txt exactly: 1,485 base, 215 sibling and 17 free charts; 1,080 calibrations and 149 auxiliary chords; 464,699 box calls at maximum depth 10, no surviving box.

I separately decoded all 8^6=262,144 labeled Prüfer strings, obtaining 256 crossing trees and 20 classes under the dihedral action. Direct graph distances and exhaustive admissible mark masks gave (graph diameter,mark count) frequencies (6,4):45, (6,5):18, (6,6):3, (7,4):35, (7,5):21, (7,6):7, (7,7):1. I compared the complete chart identities through mode and calibration, not just counts, obtaining exactly the same family.

I then ran another full interval elimination. It reuses only the author chart choices and rule-order hints, whose crossed signs and input sets were checked. It uses a different grid (2^−48), intersects both algebraic radicands, exploits monotonicity for the shift and its affine coefficient, evaluates the two normalized shift formulas by endpoint choices, and checks intervals by propagating from the unit rank DOWN rather than the minimum upward. Result: all 1,717 charts closed, 372,111 boxes (268,599 base, 46,015 sibling, 57,497 free), maximum depth 10. The difference in box count is expected; this is not the author's trace.

## Analytic audit

1. The seven diameters are rare. All eight remaining lengths must then have ≥20 pairs. The 1319 factor-four bound gives m≥1/128, and m<w gives p>m²+√3m>1/75. The 1411 lower bound applies because all eight strict vertices are active and there are exactly nine lengths. The pre-gap arguments of 2248 apply without a weak-gap premise: the retained set is the diameter path with exactly r−2 seams, no seam is marked, and the sole seven-mark mask has all three-step and six-step chords of a path. Its alternating turns, matching six-step chords and regular-nonagon conclusion use no weak minimum hypothesis. 2224 then applies with the eleven isolates. This leaves 4≤e≤6.

2. The midpoint of any two inactives is strict in every unit disk about an active site. The discarded center disks are strict by fan clipping; the retained witnesses in 2248 §2 use D(D−1)<1, which follows already from the three disjoint edges. All retained arcs are positive in cyclic order, without triple contacts. A unit pair of inactives would give strict hull vertices, impossible. Thus j counts distinct selected gaps with at most two ordinary. From e+11−i+j≥20 and j≤11−i one gets i≤4. Any selected seam has unique internal double at shift x=F(z) strictly between σ and w. The external intersection is outside the pivot's unit disk.

3. The disjoint path edges 12,34,67 give the stated projective bound. Neither exchange against the last has a diameter link, and the first exchange has at most one by acyclicity. The two lower cosine comparisons force D<1.20. Only a common pair of leaves can evade 2106 §1's active separation bound; with at most one discarded leaf and at most one retained leaf at each pivot, the possible sibling pair is unique. In a size-three fan the discarded leaf is the middle member, so any such pair is adjacent in the fan and hence found by the verifier.

4. If m<σ there are no mixed minimum contacts. I checked the exact transfer of 2218 §§2–3 through its equation (3) only for i≤3. For every retained diameter removing its endpoints and their path neighbors leaves ≥3 letters in at most two intervals, hence another edge with both endpoints within one of both diameter ends. A discarded leaf has only its own pivot as mate, so erasing that pivot and both path neighbors suffices. This supplies the independent witness for the contraction at a common unit-circle point J: the endpoints enter the three-disk cap of 2120 §1 and give JZ≥σ for every point Z in the inactive convex hull. The opposite-support chord argument of 2218 therefore applies to any two B neighbors at distance ≤2m. Their support distance is ≤1, and each cluster's normals have width <90 degrees. The joint two-cluster argument uses the sharper bound D+3m<2sin(60°+arcsin(m/2)) as well as <1.8, not the unjustified D+3m<√3. The angular cells force no adjacent saturated I sites. Hence for i≤3 the nonsaturated sites cover the internal minimum edges with loss ≥E_I−1. The resulting 20−r+2i≤19 contradicts richness. I found no use of a strict unsupported hull vertex.

At i=4 the count forces e=6, b=j=7, at least five selected seams. The first r−6 seams in cyclic gap order must include at least one selected seam. There is one such chart for r=7 or two for r=8 per admissible mask. Here the realized shift F(z)>σ>m is **not** a lower bound on other low levels. The code gives it a separate interval from the actual minimum, enforcing only [1/16384,σ²] for that minimum in squared units, and uses 1/16384 as the general low floor. One seed cannot activate a two-seam calibration.

5. If σ≤m<w, all inactive directions to short neighbors of an active site lie strictly within 30 degrees of any chosen mate ray. Three such neighbors are impossible by the 30-degree chord estimate. At a selected seam's pivot, the actual double is itself a short neighbor on the bisector. Any other short neighbor must be in the two mate cones and thus within 30 degrees of that bisector, impossible by the same strict inequality. This proves the one-unit saving to at most 15 mixed short edges. The inactive short graph is planar (no crossing or intervening vertex because w<√2m), with b strict vertices by exposure, so ≤30−b edges. One possible sibling short edge leaves at most 39 total. Two short labels would require at least 40; therefore F(z)=m for each selected seam, all spans coincide, and m=σ is impossible.

For i≥1 at least 8−e seams are selected, so the base subsets suffice. For i=0, all eleven inactives are in B. The three-minimum-neighbor normal test in §3 forces maximum internal degree two: the middle neighbor normal and the reversed center normal are <60 degrees apart, contrary to the direct bound D+m<1.431 on their unreversed chord. The active cone allows at most eight mixed minimum edges. Hence all twenty require a sibling minimum, possible only at r=7. Such a sibling cannot already be marked; the code seeds it at m together with 7−e equal spans. No acyclicity assumption on the internal B graph is used.

6. Calibration uses two *degree-two* adjacent pivots with equal seeded spans and a marked end chord. The alternating directions have the same turn sign by crossing, giving p=2z²−z⁴/D². The branch z<1<D fixes z²=D(D−1), so the extra free chord when requested is genuinely low. Any order of valid quadrilateral rules is safe. The signed height sum applies precisely when opposite vertices lie on opposite sides of the base. In the determinant one may swap the two squared distances because 4tu−(t+u−v)² is symmetric in u,v. The extra consistency intersections only constrain equal physical quantities.

At each junction the double is on the segment from its pivot toward the seam midpoint, at fractional step α=x/√(D²−z²/4). Expanding gives (4) with the negative D² term. Computing X-to-active distances first and then applying the very same internal shift at the other seeded pivot correctly computes the distance between actual doubles. Distinct gaps give distinct doubles; no reflected position is used. Even when a pivot is a support of the other double, the known dictionary entries are exactly 1 or the squared shift as appropriate. Outside its two supports every active target is low, as is each double-to-double target.

7. I checked integer interval operations, especially division with signed numerator endpoints, clipping straddling radicands and intersecting repeated enclosures. Every denominator in the certificate was asserted positive. Both input ranges cover their data; rounding .441 down leaves slack above .44. The low-rank loop is sound: in increasing upper-end order the largest actual processed rank q has its value bounded by the newest upper endpoint, so clipping is allowed. The invariant in §5 accounts even for skipped ranks. The code's case l≤last need not clip again since previous last≤previous upper≤current upper. Closed bisections cover every parent, including split boundaries.

For the alternative reverse check below, after processing in decreasing lower-end order let q be the smallest actual processed rank. Maintain q≤k and value(q)≥L/4^(k−q), initialized with k=7,L=1/4 from rank eight. The next minimum rank q′≤q has value ≥L/4^(k−q′), and also ≤the new interval's upper endpoint. Thus the number of divisions by four cannot drive k below q′ in a real chart. Every processed interval has lower endpoint at least the newest lower endpoint, so raising L to that endpoint remains safe. Integer flooring relaxes this necessary condition only. An empty interval or k<1 is therefore a valid rejection.

## Supplemental independent checker
Place beside the pinned verify.py and run under Python 3 with assertions enabled. Chart-selection and rule-order hints are imported, not the author's interval implementation.

```python
import runpy
auth=runpy.run_path("verify.py", run_name="audit")
# Independent unpruned combinatorial pass via all 8^6 Pruefer strings.
import itertools,collections
T=range(8)
def pair(a,b):return tuple(sorted((a,b)))
def decode(word):
    deg=[1]*8
    for x in word:deg[x]+=1
    edges=[]
    for x in word:
        low=deg.index(1);deg[low]-=1;deg[x]-=1
        edges.append(pair(low,x))
    edges.append(tuple(j for j in T if deg[j]))
    return tuple(sorted(edges))
def crosses(e,f):
    if set(e)&set(f):return True
    # Are their endpoints alternating in convex order?
    return set(sorted(e+f)[::2]) in (set(e),set(f))
def unique(tree):
    return min(tuple(sorted(pair((x*a+b)%8,(x*c+b)%8) for a,c in tree)) for x in (-1,1) for b in T)
def B(e,f):
    a,b,c,d=sorted(e+f)
    return {(a,c),(b,d)}
def allmarks(D):
    F=set(D)
    pool=[e for e in itertools.combinations(T,2) if e not in F and all(crosses(e,f) or B(e,f)<=F for f in D)]
    for n in range(1<<len(pool)):
        M=tuple(e for j,e in enumerate(pool) if n>>j&1)
        if len(M)>=4 and all(crosses(e,f) or bool(F&B(e,f)) for e,f in itertools.combinations(M,2)):yield M
unlabeled=set();labeled=0
for word in itertools.product(T,repeat=6):
    D=decode(word)
    if all(crosses(e,f) for e,f in itertools.combinations(D,2)):
        unlabeled.add(unique(D));labeled+=1
expected=set();columns=collections.Counter();special=0
for D in sorted(unlabeled):
    N=[{b if a==i else a for a,b in D if i==a or i==b} for i in T]
    def bfs(s):
        found={s};front={s};depth=0
        while len(found)<8:
            front=set.union(*(N[x] for x in front))-found
            assert front;found|=front;depth+=1
        return depth
    diam=max(bfs(s) for s in T)
    if diam<6:continue
    hidden=set()
    for i in T:
        r=sorted((j-i)%8 for j in N[i])
        hidden.update((i+k)%8 for k in r[1:-1])
    W=sorted(set(T)-hidden)
    assert len(W)==diam+1
    assert all(len(N[x])==1 for x in hidden)
    seams=[pair(x,y) for x,y in zip(W,W[1:]+W[:1]) if N[x]&N[y]]
    assert len(seams)==diam-1
    sibs=tuple(pair(x,y) for x,y in itertools.combinations(T,2) if len(N[x])==len(N[y])==1 and N[x]==N[y])
    assert len(sibs)<=1
    for M in allmarks(D):
        assert set(seams).isdisjoint(set(D+M))
        e=len(M);columns[diam,e]+=1
        if e>6:
            assert diam==7 and e==7
            seq=[i for i in T if len(N[i])==1][:1]
            while len(seq)<8:seq.append(next(iter(N[seq[-1]]-set(seq))))
            assert set(M)=={pair(seq[i],seq[j]) for i,j in itertools.combinations(T,2) if j-i in (3,6)}
            special+=1;continue
        if e==6:
            for uv in seams[:diam-5]:expected.add((D,M,(uv,),(),True,False))
        for u in [()]+([sibs] if sibs and not set(sibs)&set(M) else []):
            for s in itertools.combinations(seams,8-e-len(u)):
                calibrated=False
                for (a,b),(c,d) in itertools.combinations(s,2):
                    p,=N[a]&N[b];q,=N[c]&N[d]
                    if len(N[p])==len(N[q])==2 and q in N[p]:
                        x,=N[p]-{q};y,=N[q]-{p}
                        if pair(x,y) in M:calibrated=True
                expected.add((D,M,s,u,False,calibrated))
actual={(D,M,s,u,free,auth['trigger'](D,M,s)) for D,M,s,u,h,free in auth['charts']()}
assert expected==actual and special==1
print("labeled crossing trees / all dihedral classes / masks by diameter and marks:",labeled,len(unlabeled),columns)
print("independent chart count / calibrated / free / sibling:",len(actual),sum(x[-1] for x in actual),sum(x[4] for x in actual),sum(bool(x[3]) for x in actual))
# Independent fixed-point arithmetic and a reverse rank test, using
# supplied chart/ordering hints only. auth is the unmodified verify.py
# imported as a module dictionary. No author interval operations used.
import math,itertools,collections
R=1<<48;ONE=(R,R);MIN=R//16384;V=range(8)
class Reject(Exception):pass
def edge(x,y):return (x,y) if x<y else (y,x)
def cut(v,w):
    l=max(v[0],w[0]);h=min(v[1],w[1])
    if l>h:raise Reject
    return (l,h)
def sm(a,b):return (0 if a<=0<=b else min(a*a,b*b),max(a*a,b*b))
def root(t,x,y):
    # Intersect both equivalent radicands before taking integer roots.
    v,w=sm(t[0]+x[0]-y[1],t[1]+x[1]-y[0])
    hi=4*t[1]*x[1]-v;lo=4*t[0]*x[0]-w
    v,w=sm(t[0]+y[0]-x[1],t[1]+y[1]-x[0])
    hi=min(hi,4*t[1]*y[1]-v);lo=max(lo,4*t[0]*y[0]-w)
    if hi<max(0,lo):raise Reject
    return math.isqrt(max(0,lo)),math.isqrt(hi)+1
def quad(t,x,y,v,w,op):
    g,h=root(t,x,y);i,j=root(t,v,w)
    a,b=sm(g+i,h+j) if op else sm(g-j,h-i)
    c,d=sm(x[0]+w[0]-y[1]-v[1],x[1]+w[1]-y[0]-v[0])
    assert t[0]>0
    return ((a+c)//(4*t[1]),-(-(b+d)//(4*t[0])))
def palette(values):
    # Track a necessary lower bound from unit rank 8 DOWNWARD.
    k,L=7,R//4
    for lo,hi in sorted(values,reverse=True):
        while hi<L:
            k-=1
            if k<=0:raise Reject
            L//=4
        if lo>L:L=lo
def aux_shift(p,z2,upper):
    # Monotone in both arguments, so combine matched corners.
    A=math.isqrt(((R+p)*4-z2)*R)//2
    B=math.isqrt((4*R-z2)*R)//2
    if upper:return A+1-B,R-(B*R)//(A+1)
    return A-B-1,R+(-(B+1)*R//A)
def shift(data,p,u,v,low,m,D,alpha):
    # (1-alpha)*r + alpha*(mid-D) +m.
    # Range extrema for independent variables occur at the endpoint pairs.
    r=data[p];f=data[u];g=data[v];a,b=alpha
    assert 0<=a<=b<=R
    hi=f[1]+g[1]-2*(r[1]+D[0]);lo=f[0]+g[0]-2*(r[0]+D[1])
    h=r[1]+m[1]-((-max(a*hi,b*hi))//(2*R))
    l=r[0]+m[0]+min(a*lo,b*lo)//(2*R)
    return cut(low,(l,h))
def sq(l,h):return (l*l//R,-(-h*h//R))
def midpoint(r):return (r[0]+r[1])//2
def split(r):
    x=midpoint(r)
    return ((r[0],x),(x,r[1]))
def audit(chart):
    D0,U,S,T,h,free=chart
    fixed=auth['trigger'](D0,U,S)
    program,extra,_=auth['prepare'](D0,U,S,T,h)
    for e,base,op in program+extra:
        a,b=base[0]
        assert set(base)=={edge(x,y) for x,y in itertools.combinations(e+base[0],2)}-{e}
        assert op==((a<e[0]<b)!=(a<e[1]<b))
        assert base[1:]==tuple(edge(i,j) for i in e for j in base[0])
    dd=set(D0);ss=set(U)
    pivots={}
    for j,k in S:
        P,=[i for i in V if edge(i,j) in dd and edge(i,k) in dd]
        pivots[j,k]=P
    def test(p,z):
        D=R+p[0],R+p[1]
        Dl=math.isqrt(D[0]*R);Dh=math.isqrt(D[1]*R)+1
        if fixed:
            # z^2=D^2-D is increasing.
            z2=D[0]-Dl-1,D[1]-Dh+1
        else:z2=sq(*z)
        x,a=aux_shift(p[0],z2[0],False)
        y,b=aux_shift(p[1],z2[1],True)
        assert 0<x<=y
        m=sq(x,y)
        low=(MIN if free else max(MIN,m[0]),R)
        m=cut(m,low);z2=cut(z2,low)
        vals=dict.fromkeys(D0,D);vals.update(dict.fromkeys(U,ONE))
        vals.update(dict.fromkeys(T,m));vals.update(dict.fromkeys(S,z2))
        if h:vals[h]=cut(sq(*z),low)
        pre=[m]
        if free:pre.append(cut(low,sq(0,Dh-R)))
        for layer in (program,extra):
            for e,base,op in layer:
                t,x,y,u,v=base
                ans=quad(vals[t],vals[x],vals[y],vals[u],vals[v],op)
                vals[e]=cut(vals.get(e,low),ans)
            lows=pre+[value for e,value in vals.items() if e not in dd and e not in ss]
            palette(lows)
        for (j,k),piv in pivots.items():
            inp={j:ONE,k:ONE,piv:m}
            for w in V:
                if w in inp:continue
                r,u,v=edge(piv,w),edge(j,w),edge(k,w)
                if r in vals and u in vals and v in vals:
                    ans=shift(vals,r,u,v,low,m,D,(a,b))
                    lows.append(ans);inp[w]=ans
            for (J,K),P in pivots.items():
                if (j,k)==(J,K):continue
                if P in inp and J in inp and K in inp:
                    lows.append(shift(inp,P,J,K,low,m,D,(a,b)))
        palette(lows)
    todo=[((R//75,(11*R+24)//25),(R//128,R),0)]
    boxes=depth=0
    while todo:
        p,z,level=todo.pop();boxes+=1;depth=max(level,depth)
        try:test(p,z)
        except Reject:continue
        assert level<17,(chart,p,z)
        for pl in split(p):
            for zl in (split(z) if h or not fixed else (z,)):todo.append((pl,zl,level+1))
    return boxes,depth
stats=collections.Counter();hmax=0;total=0
for number,ch in enumerate(auth['charts'](),1):
    count,h=audit(ch)
    stats['free' if ch[-1] else 'sibling' if ch[3] else 'base']+=count
    hmax=max(hmax,h);total+=count
    if number%250==0:print('charts',number,'boxes',total,flush=True)
print('independent reverse interval audit',number,total,hmax,stats)
```

