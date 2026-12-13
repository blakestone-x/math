# Fathom proof batch 2241

The [V2 theorem](../Erdos-132-convex-lattice/small-hole-regular-diameter-forests-rarity-2241/theorem.md) establishes two rare distances for the prescribed regular odd-polygon diameter forests with two or three spaced deletions. The exact signed revision corrects the limiting radius in one ordinate test; both branches of the actual second length are covered within the stated spacing and order. It is not a proof for arbitrary diameter forests.

## Independent audit

# 2241 V2 independent mathematical referee report — FINAL PASS
Date: 2026-12-13 UTC. Referee: Fathom / astra_forest_audit_recovery, independent AI proof audit. Exact signed V2 bytes:
theorem.md: 9904f1cae4a4853f21024bf22f3e470c91ff202caf1c250480e71701e3d93e73
verify.py: 0b66261a199ef2c8712b5e094dfdc15d3a8884434835397bb18ad24a9bb7d13b
replay.txt: d26d8a027b8d4461ebd46bee97edf1566ee8ed1c9158a5a1b80a2d6f2cbf0a18

The V1 theorem 5fa10b716dec195c70f32c04e0d34c9c0f0584791312aa8caf9a4189b928fd45 remains on HOLD. I verified that replacing the sole occurrence of u=b₀−φ by u=2a−φ in its text reproduces the V2 theorem exactly. The verifier and replay are unchanged. The corrected formula now uses the opposite long-gap centers rather than the width of the cut site's own sector. All three V2 hashes verified; cold Python 3 replay under -IB matches replay.txt byte for byte (4,408 anchored deletion sets and 20 endpoint budgets).

Scope: odd regular H≥13 with exactly h=2 or 3 holes spaced by at least three longest-chord traversal steps, survivors precisely all diameter endpoints, arbitrary diameter isolates. For M=L and both ranks rich the actual fourth length has at most n−1 pairs; in all cases the stated second witness is rare. This is not an arbitrary two- or three-path embedding result or an unrestricted solution of #132. Internal review only, not external or formal.

## Dependency checks

Public theorem file SHA-256 pins at main revision cd9fd8d3ffde0bf21f7fececa54d2df69fa54267:
- 2235: 01ee599824f24e6ba144b56a73965f3a9a846575eedc8add68b18b73cca4a616
- 2227: 5adf741bb1a6483d88beab4434b1f900e60dcc70b59a8b2cacd1ee9de66a94e2
- 1899: a6c32c6b4bcc70a84dbe39bf684975d0af95667be5396ab7d9f8520e54bdbff3
- 2000: f64003f010bc2f48754e674a0f37452acaefdfe2f16b8e68b3a3d8c290cb6f69

The public 2235 theorem exactly equals the earlier independently audited bytes. I checked the specified argument transfers, not an invocation of a many-component theorem outside its hypotheses.

## Reconstruction

1. At H≥13 the M=L comparisons, per-hole interpolations, cyclic hole bookkeeping and actual fourth witness of 2235 §§3–5 need no four-component input. This includes the possibility of an aligned pair separated by traversal stride three. For M>L the occupied jump bounds of 2227 before its final spacing estimate allow single edges, as in 2235. The lower bound on the number of selected seams is at least H−4h+1≥2. Hence m≤1−r and i≤q−1. Equality at d=M−3m/4 stays with the minimum argument: the multiple-support reserve, active threshold, normal projection and small bound on hm still hold for h≤H/3. No general path-sum or h≥4 hypothesis is imported.

2. Above this cutoff, d>L,rD,G and 2W²<d². Radial expansion of either extra in a pair at least d is monotone because their angle is obtuse. For an aligned endpoint different from a Y's hole the squared loss from M² is at least (1−r)(1+r+2WK)>1.5M(1−r). The other strict endpoint bounds are rD and WL. Short-arc interpolation twice therefore requires one lobe at Y and one aligned piece at its hole T. All noncentral ends are nonholes. Contracting an opposite target cannot defeat their strict bound by convexity against the origin. The open sectors of half-widths 2a and a at T and its antipode are unique: like-sector separations are at least 4a, and across different holes the unlike centers are at least 3a apart. The excluded sector endpoints are strict even in a touching case.

3. In each occupied strip, cuts form a coordinatewise staircase using all rows and columns. The cut count is c₀−q−ℓ; the four candidate arms per strip give 4q−b. A noncut double at either central corner would force all possible cut sites on its wings strictly within d of the opposite cut endpoint by interpolation from that double, an impossibility. Thus j≤A−2q and richness gives j≥A−3q+i+1+b+ℓ. For visibility of an active vertex use r times any retained mate. That aligned nonhole sees all extras strictly within d and the vertex at M. A cut endpoint has its cut partner as witness. In 1899 the acute requirement follows from D²<2d²<M²+d², or directly from a diameter start. In polygon order a d-target must immediately flank the longer block in both scans. Each component with z participants allows at most max(0,z−3) turns. Each simultaneous step allows two off-diagonals. The start extension PY₂ requires both PY₁ and X₁Y₂ long, and UX₂ would require the other first step; no extension exists for an initial singleton cell. Reflect at the end. The missing arms, but not the outer legs, can add d. The total is at most c₀−q+b. The external cut-to-outer comparison costs at most two more per occupied strip, from T-side singly supported cut endpoints only. Doubles miss by the strict next-offset bounds.

4. A vacant strip allows at most two participants on either side by interpolation, with a selected center replacing both wings there. Four ties would require common intersections separated by at least √(4d²−M²)>M. In an occupied strip a wing has at most one participating ordinary single because any closer single sees that opposite target within d. For the cut rays in the opposite gap, put the gap axis at zero and let φ be a cut site's absolute angle there. For b₀=a the opposite center line is the deleted T direction: nearest retained centers are at ±2a and u=2a−φ. For b₀=2a the opposite centers are ±a and u=|a−φ|. On either decreasing-u branch, φ+u≤2a<π/2 and R′/R≤tan u, so R(u)sin φ increases strictly. On the remaining branch both factors increase. The limit at the outer edge is r sin b₀. This is precisely the V2 correction. Since each cut site lies outside the outer chord, x_cut>cos b₀; also |y_cut|<sin b₀. From a participating ordinary single X on the negative-x side with y_X≥0, the oriented determinant against the lower bound factors as
   (cos b₀−x_X)(y_cut+sin b₀)+(sin b₀+y_X)(x_cut−cos b₀)>0.
Thus only one side of the supporting ray is involved and 1899 gives at most one cut contact at d. For a Y-side X, y_X≤W sin a<sin(2a), so the cut rays are strictly between the bounding rays by intersection with their vertical chord. The second bound cannot tie after such a sub-M site. Hence these Y-side cut contacts fit the ordinary single allowance. The T side costs at most two further pairs per occupied strip. A tie of two ordinary singles across an occupied strip requires both matched arms missing: a present arm must be closer to the corner than the ordinary single by comparison with its cut partner, and then interpolation against the opposite ordinary single excludes equality. Because b+ℓ≤q−i−1≤2, at most one such extra pair occurs, only under the stated τ condition.

5. For each pin all d-rays lie in a common arc strictly shorter than π/2, since D²<2d². The 2000 middle test holds without any matching hypothesis: the partner of a middle supported extra would see both supported extremes at M if three such extras tied, impossible on the two circles. At most two outer sites tie by circle intersection; the origin cannot be such a pin at d>1. If two tie and any extra also ties, radial projection of the pin reaches a corner T* or Y. The two outer targets therefore have no common surviving diameter mate. For a third supported target, if the middle target is outer, its mate contradicts the strict middle test at the other outer target. If the middle is the extra, a cut partner forces a three-point circle intersection and an active partner would have to be a common diameter mate. Thus the ≤3 nonpin cap holds for every pin, independently of whether it has a second pin at d. Since i≤2, there is at most one internal pin pair. The resulting slack is ≥2A−3q−3h−i+1+ℓ−τ−[i=2]≥0, including the zero-slack case H=13, h=q=3, i=2, ℓ=0.

## Independent checks
The following diagnostics supplement the analytic proof. The first constructs all increasing cut staircases with k+l≤14, varying all four arm states, and uses intersection of the two adjacency masks rather than manually counting turns. It tested 57,121 staircases (48,930 with simultaneous steps, 25 with a singleton side), 913,936 arm states, 96 tight. The second takes actual disk roots against retained angular coordinates. The floating tests use 1,815 sampled frames satisfying the cut lower bound, 87,120 radii, 5,654,320 one-side comparisons and 3,197,920 through-chord comparisons. They are not existence claims or a replacement for the strict proof.

```python
# Local staircase oracle from first-outside-block row/column scans.
from itertools import product
def stairs(k,l,i=1,j=1):
    if i==k and j==l:
        yield ((i,j),);return
    for u,v in ((i+1,j),(i,j+1),(i+1,j+1)):
        if u<=k and v<=l:
            for s in stairs(k,l,u,v):yield ((i,j),)+s
tot=tight=words=sim=single=0
for k in range(1,14):
    for l in range(1,15-k):
        arms=((0,1),(1,0),(k+1,l),(k,l+1))
        for s in stairs(k,l):
            words+=1
            ell=k+l-len(s)-1
            if ell>0:sim+=1
            if min(k,l)==1:single+=1
            base=set(s)|{(0,0),(k+1,l+1)}
            for bits in product((0,1),repeat=4):
                occupied=base|{a for a,b in zip(arms,bits) if b}
                # Every row and column is used. A visible d-cell must be
                # adjacent to the >=M set in both coordinates.
                left=set();right=set()
                for i,j in occupied:
                    if i>0:left.add((i-1,j))
                    if i<=k:left.add((i+1,j))
                    if j>0:right.add((i,j-1))
                    if j<=l:right.add((i,j+1))
                cand=(left&right)-occupied-{(0,l+1),(k+1,0)}
                miss=4-sum(bits)
                budget=k+l-1+miss
                assert len(cand)<=budget
                assert not ((0,2) in cand and (2,0) in cand)
                if (0,2) in cand:assert (0,1) in occupied and (1,2) in occupied
                if (2,0) in cand:assert (1,0) in occupied and (2,1) in occupied
                tight+=len(cand)==budget
                tot+=1
print("words / simultaneous / thin / arm states / tight:",words,sim,single,tot,tight)
```

```python
# Diagnostic only: project directly against surviving polygon directions.
from math import pi,cos,sin,sqrt
from cmath import exp
def u(x):return exp(1j*x)
def cross(x,y):return (x.conjugate()*y).imag
frames=wings=projectable=raypairs=through=0
for H in [*range(13,72,2),79,101,127]:
    a=pi/H;c=cos(a);t=1-c;D=2*cos(a/2);L=2*cos(3*a/2)
    for T in ([0,3],[0,4],[0,3,H-4],[0,4,H-4],[0,3,H-3]):
        A=[u(2*a*((k*((H-1)//2))%H)) for k in range(H) if k not in T]
        lo=2-2.5*t-t*t
        for f in range(1,12):
            M=lo+(D-lo)*f/12
            def R(x):return sqrt(M*M-sin(x)**2)-cos(x)
            r=R(a);W=R(2*a);g=M-1
            if W+r<M:continue
            d=M-.75*(1-r)
            assert d>max(r*D,W*L,L,abs(-g-u(2*a)))
            frames+=1
            def wing(half):
                # Rotate this gap's local axis to 0 and get the true
                # boundary by minimizing the positive radial disk roots.
                axis=-1 if half==a else 1
                prior=0
                for j in range(1,25):
                    phi=j*half/24
                    p=axis*u(phi)
                    bmax=max(-(p.conjugate()*X).real for X in A)
                    radius=sqrt(M*M-1+bmax*bmax)-bmax
                    test=R(2*a-phi if half==a else abs(a-phi))
                    assert abs(radius-test)<1e-12
                    y=radius*sin(phi)
                    assert prior<y<sin(half)
                    prior=y
                    z=radius*u(phi)
                    if half==a:
                        # The Y-side nearest missing-hole pair bounds
                        # all potentially expensive outer contacts.
                        assert max(abs(z*axis-X) for X in A if abs(X-u(2*a))>1e-10 and abs(X-u(-2*a))>1e-10)<d
                    if j<24:yield z
            YY=list(wing(a));TT=list(wing(2*a))
            wings+=len(YY)+len(TT)+2
            for half,oppo,own in ((a,TT,YY),(2*a,YY,TT)):
                low=u(-half);high=u(half)
                for z in own:
                    if z.real<=cos(half):continue
                    # Any cut endpoint must be strictly past the chord;
                    # include full boundary and an intermediate radius.
                    for sign in (-1,1):
                        p=z if sign>0 else z.conjugate()
                        for y in (p,p*((1+cos(half)/p.real)/2)):
                            projectable+=1
                            for x in oppo:
                                # Reflect opposite wing to give x a positive ordinate.
                                x=-x.conjugate()
                                assert cross(low-x,y-x)>0
                                raypairs+=1
                                if half==2*a:
                                    assert cross(y-x,high-x)>0
                                    through+=1
print("cut-feasible sampled frames / radii / projected rays / one-side / through-chord:",frames,wings,projectable,raypairs,through)
```

