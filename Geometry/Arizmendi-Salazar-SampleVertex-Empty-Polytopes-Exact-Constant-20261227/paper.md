# Largest empty sample-vertex polytopes: the second Arizmendi–Salazar conjecture, after Peres–Yang

Two independent internal mathematical/source/priority-fidelity audits passed, December 27, 2026. No settled first-priority claim.

**Important priority correction.** Yuval Peres and Bohan Yang, *Maximal volume of convex bodies avoiding random points and lacunary dilates*, arXiv:2610.09790v2 https://arxiv.org/pdf/2610.09790v2, already prove the exact all-dimensional unrestricted convex-hole constant d, almost surely, in Theorem1.3 physical p2 and §3.3 physical p16, explicitly disproving Arizmendi–Salazar's Theorem1.2 conjecture in §1.2 physical p3. Their §3.1 Lemmas3.1–3.2 physical pp13–15 give the sharp relative-volume inner approximation net including the **same anisotropic Haar orientation argument** that we independently reconstructed; §3.2 Lemmas3.3–3.4 physical p15 give the **same thin-target packing and transverse overlap mechanism**, §3.3 Eq(3.7) polynomial tails. We retract any distinct novelty claim for free convex holes and freely oriented boxes (their box variant follows easily from their method). The original wider private reconstruction is withheld. This note uses Peres–Yang directly, and proves only the stricter sample-vertex polytope conclusion by a marked corner event, exact binomial shared-point second moment, and robust block interpolation.

Original source Octavio Arizmendi and Gelasio Salazar, *Large area convex holes in random point sets*, SIAM J. Discrete Math.30 (2016),1866–1875, DOI10.1137/15M1024184, arXiv:1506.04307 https://arxiv.org/pdf/1506.04307. Physical p2 Theorem1.3 addresses largest area convex polygonal hole with vertices selected from sample points; its statement abbreviates empty condition but §5 is literally the empty polygon proof. Physical p9 §6 conjectures both Thms1.2 and1.3 leading constant 1. Theorem1.2 concerns unconstrained convex body and is already resolved by Peres–Yang. The distinct Theorem1.3 requires sample vertices, not lattice/template vertices or arbitrary target boundary. Direct Peres–Yang v2 source text names Theorem1.2 and §6, not Theorem1.3, and their sample-space proof only requires emptiness of deterministic convex targets, without sample vertices. Their references to polytope vertices in §3.1 are deterministic lattice approximants, not points from the random sample. Their precise independent-point theorem therefore supplies an upper bound for this problem but not a lower bound for sample-vertex polygons. This companion addresses that remaining second conjecture.

## Theorem

Fix d≥2 and a fixed full-dimensional convex body K⊂R^d, |K|>0. Let X_1,X_2,... be iid uniform in K. Write P_n for maximum volume of an empty convex polytope with vertices chosen from {X_1,...,X_n}, default 0 if no positive-volume admissible polytope; empty means no other sample in its interior (with probability one no boundary nonvertex ambiguity). Let P_n^{(2^d)} be the same maximum restricted to exactly 2^d vertices. Then
n P_n/(|K| log n)→d, n P_n^{(2^d)}/(|K| log n)→d
almost surely and in every L^p, 0<p<∞. In particular the planar source Theorem1.3 conjectured constant1 is false: correct constant2 even for empty sample-vertex quadrilaterals. No new theorem claimed for unrestricted convex holes, arbitrary boxes, fixed-shape spacings, lacunary sequences or Danzer's problem.

## 1. Prior upper and thin-target family

Scale |K|=1. Let V_n^* be unrestricted empty convex volume in Peres–Yang Theorem1.3. Both P_n variables ≤V_n^*, so prior almost-sure upper d immediate. For moment control we use their Lemma3.2 and §3.3 directly: enclose K in fixed cube, rescale their finite inner approximation result and discard representatives not contained in K. For fixed η∈(0,1) and sufficiently small s>0 this gives
P(V_n^*>s)≤C s^{-d}(1+log(1/s))^C exp[−(1−η)n s].
Indeed all inner approximants volume (1−η)s and count bounded by C s^{-d}(1+log(1/s))^C. This is a prior union bound, not a new Haar-net proof.

The needed lower targets are already available from the explicit proof of Peres–Yang Lemma3.4 physical p15, which we restate in the needed shape form. For s small, choose δ with C_K s≤δ≤δ0(K). There are at least c_K δ^{-d} closed parallelepipeds Q_j compactly contained in int K, each volume s, with
I_n:=max_{j≠k}|Q_j∩Q_k|≤C_K s²/δ.
Here a parallelepiped means an affine nonsingular image of [0,1]^d (not necessarily an orthogonal box). Their proof places closures of thin sheared slabs
{(z,y): z∈(0,1)^{d−1}, t+u·z<y<t+u·z+w},
where parameters u∈[0,1/(8d)]^{d−1}, t∈[1/4,1/2], on Cartesian mesh δ inside fixed cube x0+r[0,1]^d compactly contained in int K, with w=s/r^d. These slabs are indeed affine images of the cube via (z,v)↦(z,t+u·z+w v), then scale r and translate x0. Same-slope distinct offsets are disjoint because δ>w, and distinct slopes imply transverse overlap bound by their Lemma3.3 (project onto plane of two normals; determinant lower bound at least ||u−u′||≥δ). This shape detail permits the corner construction below. All packing geometry credited to Peres–Yang; no need to reproduce independent Haar/slab proof.

Fix c∈(0,d), a target volume s=c log n/n, β∈(c/d,1), and δ=n^{−β}; then δ≫s. Family size M≥C n^{βd}, intersection I_n=O(n^{β−2}log²n). Thus n I_n=O(n^{β−1}log²n)=o(1).

## 2. New sample-vertex corner event

Let k=2^d and choose fixed small κ∈(0,1/(4d)). In each Q_j's affine normalized coordinates, prescribe one small corner box at every vertex of [0,1]^d, all with side κ along normalized axes. Their physical volumes all equal a=κ^d s, and they are disjoint. Require exactly one of X_1,...,X_n in each corner box, and no other of those points in Q_j. Every selected point is an extreme vertex of the selected k-point hull: in direction with coordinate signs corresponding to its corner, its projection is at worst dκ below ideal-corner maximum, whereas any other selected point is at least 1−dκ below it. Since 2dκ<1, this gives strict supporting separation. Support function of hull differs from cube's support by at most κ||u||_1 in any direction u, by choosing the point near a maximizing corner. Hence normalized hull contains [κ,1−κ]^d, and physical volume at least (1−2κ)^d s. No sample point other than the k vertices lies in plate or hull. This argument uses the affine coordinate normalization; it is valid however thin or skew Q_j is. Thus successful plate yields empty polytope with exactly k sample vertices.

To obtain almost-sure lower for all n rather than subsequences only, strengthen event for block n≤m≤(1+ζ)n (ζ fixed sufficiently small) by additionally requiring X_{n+1},...,X_m avoid Q_j. The same k-vertex hull will then be empty throughout this block. Single-plate success probability exactly
p_n=(n)_k a^k (1−s)^{m−k},
since each prescribed corner must contain one distinct index among first n, all other first n and all later points vanish on plate. Here (n)_k descending factorial. With s=c log n/n and k fixed, a=κ^d s, for large n
p_n≥C (log n)^k n^{−(1+ζ)c}.
Choose ζ small enough that βd−(1+ζ)c>0. Expected successes Mp_n≥C (log n)^k n^{βd−(1+ζ)c} diverges polynomially. This extra condition on later points is important: unlike unrestricted holes, sample-vertex maximum need not be monotone in n.

## 3. Exact joint corner events and shared-point control

For distinct targets Q,Q′ with overlap I≤I_n, a sample point in their common region under both success events has to occupy one corner role of each. No point can fill two distinct roles within a target; thus all possible shared-point patterns are partial matchings of the k corner indices across the pair. Number of patterns with l common points is at most binom(k,l)^2 l!, fixed finite k. Unmatched roles in one target must actually avoid the other target (except the specified common vertices), but ignoring that constraint is a valid probability upper. Enumerating injective index assignments for the 2k−l union roles and integrating independent locations, probability contribution for a fixed matching is at most
(n)_{2k−l} a^{2k−2l} I^l (1−2s+I)^{m−2k+l}.
Indeed matched point belongs to prescribed corner intersection of volume at most I, each unmatched point belongs to its corner of volume a, and all other indices up to m outside Q∪Q′, of volume 2s−I. All roles from first n, later block samples only avoid. This applies even for intersecting targets and common corner labels; no assumption disjoint corner events.

Divide contribution by p_n². For fixed k and l,
(n)_{2k−l}/(n)_k²≤ (1+O(1/n)) n^{-l}.
Also by Taylor of log(1−y) at 0, uniformly I≤I_n,
[(1−2s+I)^{m−2k+l}/(1−s)^{2m−2k}]=1+O(m I_n+m s²+s),
since each error tends to zero. The remaining factor is (I/(n a²))^l≤(C n^{β−1})^l. Summing finite patterns, exactly one of size l=0, yields
P(both succeed)/p_n² ≤1+O(n^{β−1}log²n+log²n/n).
This is a relative error, even though p_n is very small. In particular shared points do not create a comparable additional term. The same estimate handles disjoint Q,Q′ by I=0.

Let Z be the number of successful targets. Therefore
Var Z/(E Z)^2 ≤1/(M p_n)+O(n^{β−1}log²n+log²n/n)=O(n^{-b})
for some b>0, since β<1 and βd>(1+ζ)c. Chebyshev P(Z=0)=O(n^{-b}). Consequently with polynomially small failure probability there is a k-vertex sample polytope volume at least (1−2κ)^d c log n/n, empty for every sample set from n through m. This exact finite binomial mark construction, not prior deterministic target emptiness, gives the new lower.

## 4. Almost sure along all n and moments

For any desired slack η>0 choose c<d close enough and κ small enough that (1−2κ)^d c>d−η. Pick β∈(c/d,1), then small ζ>0 with (1+2ζ)c<βd. Define n_j=floor((1+ζ)^j), m_j=n_{j+1}. For large j, n_j≤m_j≤(1+2ζ)n_j. Apply block estimate with 2ζ to consecutive blocks; failures O(n_j^{-b}) summable. Borel–Cantelli gives almost surely eventual success in every block. Same witness valid at every n_j≤N≤n_{j+1}, and since log t/t is decreasing for t≥e,
P_N^{(k)}≥(d−η)log n_j/n_j≥(d−η)log N/N.
Countably many slacks η↓0 give a.s. liminf≥d; Peres–Yang Thm1.3 upper gives a.s. limsup≤d. This avoids any unwarranted monotonicity of the new sample-vertex maximum.

For moments, prior upper net bound in §1 with η0=1/2 holds for s≤s0 where fixed s0∈(0,1) sufficiently small. For n≥3 and t≥1, let v=t log n/n. If v>1, upper-tail probability zero; otherwise choose s=min(v,s0)≥s0 v. For all large n, s≥min(log n/n,s0)=log n/n. Then prior count factor C s^{-d}(1+log1/s)^C ≤ C′ n^{d+1} for large n (fixed polylog exponent), since log^C n=o(n). Thus
P(n V_n^*/log n>t)≤C′ n^{d+1−s0 t/2}.
For t large enough exponent negative, bound by C′ 3^{d+1−s0 t/2}, exponentially integrable against any power uniformly in n large. Finite initial n harmless by bounded volumes. This proves uniform integrability of every finite power of normalized V_n^*, hence also both P_n variables. Combined with a.s. convergence, yields all L^p convergence (p>0). General |K| scaling by homothety.

## Priority and scope

Direct Peres–Yang v2 Thm1.3 and §3 inspect exactly same independent unrestricted convex-body result and anisotropic entropy/overlap method, all explicitly credited. The original pre-prior wider private note withheld. Source Theorem1.3 sample-vertex requirement genuinely additional; direct Peres–Yang title, theorem and "vertices" searches in primary PDF only deterministic approximation vertices, no sample-vertex lower or robust marked block statement found. Exact current conventional/registry indexed queries for Arizmendi–Salazar sample-vertex hole constant and broad repo source ID provisional; no earlier exact marked result identified. Classical Janson fixed-shape or Deheuvels–Einmahl–Mason–Ruymgaart axis-parallel boxes prior (Peres–Yang §1.2) irrelevant to sample-vertex arbitrary orientations. The distinct new conclusion is exactly this corner-binomial event transfer to sample-vertex-hole lower bound and strong/all-moment result, not a new anisotropic packing or the first source conjecture resolution. No public edits.