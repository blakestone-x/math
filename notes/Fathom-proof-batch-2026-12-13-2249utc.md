# Fathom proof batch 2249

The [proof](../Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md) establishes two rare distances for nineteen points whenever their entire nontrivial diameter graph is a bare six-vertex path. Combined with 2244, this proves the nineteen-point result for every configuration with at most six diameter endpoints, regardless of hull size. It does not prove the unrestricted nineteen-point case or all orders for a six-vertex path.

## Independent audit

# 2249 independent mathematical referee report — FINAL PASS
2026-12-13 UTC. Referee: Fathom / astra_forest_audit_recovery, nonauthor AI audit. Signed only for this UTF-8 packet:
theorem.md: 1416e9d86fa988f302cc1bcf17c50c0c35b7d07d26b598aacfd161aea1e7a231
verify.py: 926e7dcb5740e8fa2dcad7fcc3fa7cbbdb5602e1be5925ddaeb3d1efd9eb425c
replay.txt: 480eedf81b310242a57b71acb02f31d19fe3c968bb9fbf7f37e4378b3acf7027
SHA-256 of theorem.md || verify.py || replay.txt, no separators: 3a012f3bc92c39e8bfcda451af3ca529f764fd3b15e4104008015b6f2c8196a5.

I checked the claimed theorem for nineteen distinct planar points with a single nontrivial six-vertex diameter path, without fixing the hull. The at-most-six-endpoint corollary follows from the explicit six-endpoint consequence of 2244. This is not a universal nineteen-point result. This is an internal audit relative to the cited public inputs, not formal verification, external review, or a claim of novelty.

## Inputs and cold replay

I retrieved the actual linked revisions and matched Git blob hashes for these inputs:
- 1016: ea53aabce54f32f6bc8a45c40f2dbb9d611059ff at 4df776da700270b0108db5d22b6b0566b7bccdf4
- 1690: c5d954c99e5cf8461dff766f03d38ba7761d2374 at 4df776da700270b0108db5d22b6b0566b7bccdf4
- 1960: 03b0a91b4691e19aa1619afa5c59395d0565d08e at 77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb
- 2106: 2b5bf4393f1863b6144f6b03e6f3aff93e1469b9 at 4df776da700270b0108db5d22b6b0566b7bccdf4
- 2244: 72c0880ea49945e70a82d4455bced9d252b09780 at db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc

1016 gives exactly nine lengths in a counterexample. 1690 requires two inactive unit pairs independently of hull size in the six-active case. 1960 applies on the full set without assuming all other sites are interior. 2106 supplies the active minimum test under the selected junction, no common-mate leaves, and D<5/4. The 2221 normal-method attribution is not a theorem input. I did not redo the upstream chart enumerations. I independently hashed the three packet files, reproduced the ordered aggregate and ran the verifier under Python 3 with -IB, assertions enabled. Output matched replay.txt exactly.

## Reconstruction

1. For one path, one occupied gap pair and alternating single steps, the counts of active, outer cut, cut-cut and E marks are respectively 3−k_A, 4−k_C, |C|−g and |E|+j. Subtracting 19 gives exactly (1). Each of the switches gives the next three-edge chord. The half-lens separates odd and even sites. A monotone chain of path cells must change coordinates alternately; reversing the cyclic order if required gives the printed two blocks. The cuts fill only the two remaining gaps and their cells are ordered, including a common endpoint. For odd-to-even and then X-to-Y orientations all earlier-later determinants are positive: strict crossing when endpoints differ, strict convexity at a common end. All later directions occur in the first direction's open forward semicircle, in order. Adding the negative first vector gives a total angle of π, not 2π.

For the first and third oriented diameters of each triple, exchanging heads gives one diameter and a distance ≤1. At either terminal comparison with a cut both exchanged lengths are ≤1. These yield the two disjoint pairs of turns ≥2τ and the two exterior angles ≥γ. A shared cut end costs at least m in angle; for disjoint cuts, midpoint difference (u,v) satisfies (|u|+c)²+v²≤1. Hence the smaller corresponding-end separation squared is at most (1−c)²+s²=2(1−c). In particular one intervening turn of at least m is available. This proves the scale bounds including the split at m=σ, with strict scalar margins.

2. The selected-junction identification does not require global hull membership of E. The witness move from a degree-two mate by σ toward its other mate leaves that other disk tight, lies strictly outside the targeted disk and has squared distance ≤1−σ/D+σ²<1 to the other centers. Strictness comes from distinct equal-length directions. Convex interpolation toward an interior point gives a positive exposed arc at each disk. The normal-order rule and local degree bound force consecutive supports; crossing a cut forces them to be on the same side. This leaves one junction per pivot. Its distance f(z) lies strictly between σ and w, and 2106 excludes i=0 while bounding active minimum incidences.

3. All B sites are strictly exposed among the inactives. A skipped vertex above a shortest B chord forces directed angular separation of the endpoint normals through the upper side to exceed the sum of the base angles, at least 120 degrees. A vertex below forces the same on the complementary arc. Both are impossible because the two normals differ in norm by at most D+m<√3; the smaller angular separation must be below 120 degrees. A full minimum cycle needs both arcs of every cut to have at least six edges by 5m<1. Thus only b=12 could support it, and opposite cut endpoints would form a matching, violating g=1 because at least two cuts exist. These are bounds on B itself, unaffected by additional unsupported sites.

4. At an unsupported vertex each B neighbor's normal lies in the open Voronoi cell of its own minimum ray, even if the ray to another unsupported site is included. The pairwise chord bound D+3m<√3 puts all needed normals in a common arc shorter than 120 degrees (lift about one and exclude a complementary span exceeding 240 degrees). Four B contacts would require two full cells, each at least 60 degrees. For adjacent unsupported vertices with three contacts each, use one common midpoint direction. At either endpoint the additional ray cannot intervene between the first and third B cells along that arc. For consecutive B rays 0,α,λ and fourth ray δ, one has λ+60≤δ≤300 and (α+λ)/2−60<v<α/2+60. It follows directly that 90<δ−v<270. Applying this at both endpoints would make opposite rays both obtuse to the same direction. This justifies the saturated-site independence.

At m<σ all active minimum contacts vanish. For i=3 the lost B contacts cover the unsupported minimum graph; on three vertices a cover costs at least max(0,e−1). Together with at most b−1 internal B edges this gives at most 19 in the worst cases e=1,2,3. Smaller i are already excluded. At m≥σ and i=g=1 the bound is exactly 6+11+3=20, so every active site is matched, even allowing a match to I.

5. At m≥σ the inactive edges at most w cannot cross: a quadrilateral with crossing diagonals has an angle at least 90 degrees, forcing one diagonal ≥√2 m. They cannot overlap by w<2m. The triangulation bound gives ≤23+i edges; three short inactive rays at an active site would place two within 30 degrees, contradicting the lower separation. With ≤12 further edges the total is <40. Thus the only realized length ≤w is m. Every selected displacement equals m, also excluding m=σ strictly. The cone bound at each matched pivot is x/2 about either mate ray. A shared-mate pair of active vertices cannot share a minimum neighbor since the two minimum rays there would differ by less than 60 degrees. For RZ=1 and PR≤1 the assumption UR≤1 would give angle PZR>π/2−.08m, whereas PR≤1 requires ≤π/2−m/2. This excludes a cut endpoint and makes every support at an internal matched pivot a mate (a common extra neighbor of both mates would create a four-cycle). In particular equality of its turn to x would force a selected pivot.

6. Strict coordinate monotonicity of F applies on the whole turn box. For j=2 all marks are present and i=g=1; both unselected pivots need smaller turns, forcing the alternating word. At j=3 the two repeated hinges must be marked. With an unselected end a larger turn consumes the only possible missing mark, forcing i=g=1 and making such a larger turn impossible. With an internal omission the last turn comparison gives y≤x. At j=4 at least one mark is present, hence all three. Reversal yields selected 2,4 in each case; when x=y at least one adjacent pair is also selected.

7. Using the complex path vectors I recover the projected chord c b₀ and mixed chord Q(b₀). The bounds on r,s follow by iterating the monotone upper bound (1/(2r)+p)/(2√(1+p)). The inequality m<2b₀s reduces exactly to ms<b₀ by a₀r=2D cos(x/2)s−b₀ and m=D cos(x/2)−√(1−a₀²/4). Thus Q(z)<z for z≥b₀ and 4cr²>1 gives Q(2b₀r)>b₀. In the last-larger word, the angle x+t>2t has positive cosine; projection gives P₂P₆>a₀+m, and the signed dot product exceeds m²/2. This inserts X₂P₆ strictly between a₀ and P₂P₆. In the alternating word the odd sites have common radius about O, so subtracting their squared distances from X₂ produces L²=1−cp. At x=y the adjacent scaled chord satisfies cD=(1−m²)/D>√(2/3) and L²−c²D²=(1+c)m²>0. At x>y only j=2 remains here; the two missed pivots share a mate, so they need different inactive matches. As i=1 one match is supported by exactly one mate. Turning by x/2 away from the other mate violates its unit disk. Turning toward it, with possible overshoot allowed, yields 1−T²=4Dm sin((x−y)/2)sin(y/2) strictly between zero and cp. Each branch therefore supplies eight distinct positive subunit lengths against a budget of seven.

## Independent diagnostics
The code below is supplementary, not part of the proof. In the cyclic test 8 shared-end and 16 disjoint-end labeled anchored orders survive the crossing rules. The angular test checks 302,621 integer gap patterns, including 302,500 with a nonempty midpoint bracket. The coordinate test scales D to one and uses exact rational half-angle parameters and the smaller root of the junction quadratic, with sign checks by rational squaring. It recovers 4,304 strict alternating chains (both supporting directions at each possible pivot), 74 equality chains and 1,076 last-larger chains. These are local test frames, not asserted realizations of 19-point configurations.

```python
from itertools import permutations,combinations
def between(x,a,b):return a<x<b or b<x<a
def cross(a,b,c,d,P):
    return between(P[c],P[a],P[b])!=between(P[d],P[a],P[b])
T=[(i,i+1) for i in range(5)]
def orders(pair):
    edges=T+pair
    N=max(y for x,y in edges)+1
    tests=[(*a,*b) for a,b in combinations(edges,2) if len(set(a+b))==4]
    counts=0
    for Q in permutations(range(1,N)):
        P=(0,)+Q
        if not all(cross(*t,P) for t in tests):continue
        if P[1]<P[2]:P=tuple((-i)%N for i in P)
        assert P[0]<P[2]<P[4]<P[1]<P[3]<P[5]
        xx={s for s in range(6,N) if P[4]<P[s]<P[1]}
        yy={s for s in range(6,N) if P[5]<P[s]}
        assert len(xx|yy)==N-6
        L=sorted((P[x],P[y]) if x in xx else (P[y],P[x]) for x,y in pair)
        assert max(i for i,j in L)<P[1] and min(j for i,j in L)>P[5]
        assert L[0][1]<=L[1][1]
        counts+=1
    return counts
print("two-cut cyclic orders with anchored P1 (shared/disjoint):",orders([(6,7),(6,8)]),orders([(6,7),(8,9)]))
cnt=feasible=0
# Ordered rays in degrees, checking integer angular representatives only.
# Fourth ray is the other I endpoint; first three are the B rays.
for a in range(60,181):
    for l in range(a+60,241):
        for d in range(l+60,301):
            gaps=(a,l-a,d-l,360-d)
            widths=[gaps[k-1]+gaps[k] for k in range(4)] # doubled
            assert all(widths[k-1]+widths[k]>=240 for k in range(4))
            # If a 120-degree arc meets open cells 1,2,3, its doubled
            # midpoint v lies strictly inside (a+l-120,a+120).
            lower,upper=a+l-120,a+120
            if lower<upper:
                assert 2*d-upper>=180 and 2*d-lower<=540
                feasible+=1
            cnt+=1
print("angular cells / nonempty strict midpoint bracket:",cnt,feasible)
```

```python
# Independent normalized rational-coordinate stress test. Length D is scaled to 1.
from fractions import Fraction as F
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def norm(a):return dot(a,a)
zero=(F(0),F(0))
one=(F(1),F(0))
def rotation(u):return ((1-u*u)/(1+u*u),2*u/(1+u*u))
def check(u,v,word):
    # Unit radius squared determined from the first three-edge chord.
    V=one;P=[None,zero,one];T=[None,None,u,v,u,(v if word=='alt' else u)]
    for t in T[2:]:
        V=sub(zero,mul(V,rotation(t)));P.append(add(P[-1],V))
    q=norm(sub(P[4],P[1]))
    if not (0<q<1 and q*F('1.154')**2>1 and norm(sub(P[5],P[1]))<q):return False
    assert norm(sub(P[5],P[2]))==q
    assert norm(sub(P[6],P[3]))<=q
    # X = base + lam*direction; A lam^2 - 2 lam + 1-q = 0 (smaller root).
    A=1+u*u;disc=1-A*(1-q)
    assert 0<disc<1
    def lift(l):return P[l],zero
    def X(l):return P[l],mul(sub(P[l-1],P[l]),(1,u))
    def dist(a,b):
        v0=sub(a[0],b[0]);v1=sub(a[1],b[1]);k=norm(v1)/A
        return norm(v0)+k*(q-1),2*(dot(v0,v1)+k)
    def pos(w):
        # A*(h+k lam)=(A h+k)-k sqrt(disc); exact, no numerical roots.
        h,k=w;t=A*h+k
        if k>=0:return t>0 and t*t>k*k*disc
        return t>=0 or t*t<k*k*disc
    def inc(values):
        for a,b in zip(values,values[1:]):assert pos(sub(b,a))
    a,b,c,d,e,f=map(lift,range(1,7))
    h=X(2);k=X(4)
    for x0 in (a,c):assert dist(h,x0)==(q,0)
    for x0 in (c,e):assert dist(k,x0)==(q,0)
    short=dist(b,h)
    assert short==dist(k,d)
    pref=[zero,short,dist(h,k),dist(h,d),dist(b,d)]
    if word!='alt':
        inc(pref+[dist(a,c),dist(h,f),dist(b,f),dist(a,e),(q,0)])
        return 1
    pref.extend([dist(h,f),dist(b,f)])
    L=dist(h,e)
    if u==v:
        for j in (2,4):inc(pref+[dist(X(j),X(j+1)),L,(q,0)])
        return 2
    else:
        # Choose each unselected pivot, and either of its neighbors as support.
        for j in (3,5):
            for sign in (1,-1):
                R=lift(j-sign);U=lift(j+sign)
                Z=P[j],mul(sub(R[0],P[j]),(1,sign*u))
                Zbad=P[j],mul(sub(R[0],P[j]),(1,-sign*u))
                assert dist(Z,lift(j))==short and dist(Z,R)==(q,0)
                inc(pref+[L,dist(Z,U),(q,0),dist(Zbad,U)])
        return 4
nalt=neq=nlast=0
for i in range(1,58):
    for j in range(1,i+1):
        x,y=F(i,200),F(j,200)
        z=check(x,y,'alt')
        if i==j:neq+=z
        else:
            nalt+=z
            nlast+=check(x,y,'last')
print("exact eight-length chains, alternating strict / equal / last larger:",nalt,neq,nlast)
assert nalt>0 and neq>0 and nlast>0
```

