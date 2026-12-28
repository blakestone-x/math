# A fixed connected finite-length counterexample in smooth three-dimensional normed chord geometry

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed; direct specialty priority screening completed. External review and novelty provisional. Distinct negative companion to fixed compact Euclidean host positive rigidity, not a new resolution of the entire general metric source question.

## 1. Source and scope

Adams–Frick–Majhi–McBride, Hausdorff vs Gromov–Hausdorff distances, arXiv:2309.16648v5, https://arxiv.org/html/2309.16648v5 §9 Q4 asks which broader metric hosts beyond manifolds permit Hausdorff/Gromov–Hausdorff comparison for dense samples; Q3 specifically Euclidean embedded manifolds. Their §8 already gives varying Euclidean finite sets with ratio arbitrarily small. Their §9 Q4 does not assert universal positivity for all fixed normed hosts; the following is a precise obstruction to a natural possible extension. The same-program [fixed-Euclidean-host theorem](README.md) establishes dGH(K,X)≥c_K dH(K,X) for every fixed compact Euclidean chord host. This negative companion shows that replacing Euclidean by finite-dimensional normed chord geometry destroys the conclusion, even when the norm is smooth and the host is path-connected and finite length. It concerns intrinsic metric of the subset given by the ambient chord restriction, not the length metric along the embedded curves.

Mandatory priority: Zixuan He WRS-P006794-v1 (Dec10), https://worldresearchstate.com/research/papers/WRS-P006794/v/1/, gives a fixed compact finite-length intrinsic-tree counterexample and a packing modulus for arbitrary compact hosts, as documented by the prior lane's direct inspection in the positive fixed-Euclidean theorem. Thus neither fixed compact metric-space failure nor fixed finite-length host failure is claimed new by itself; distinction is an explicit isometric subset of one fixed three-dimensional normed vector space, even with smooth norm, and connected finite-length chord geometry (bi-Lipschitz onto a Euclidean subset). He WRS-P004111-v1, https://worldresearchstate.com/research/papers/WRS-P004111/v/1/, disproves uniform dimension/reach-only Euclidean boundary comparison across varying hosts, also distinct. WRS-P005649-v1 and Adams et al arXiv2607.18447 give sharp positive Jung bounds for entire finite-dimensional normed vector spaces (and flat normed tori in prior), not arbitrary compact subsets as fixed host; no conflict and no new vector-space whole-host result. Direct primary Q4 and classical current normed Jung paper checked; author Florian Frick's current webpage also describes the latter. Indexed conventional searches for fixed compact normed space GH/Hausdorff obstruction, connected embedded counterexample, and direct registry title aliases yielded previous general metric and whole-space papers but no matching normed chord example. An independent direct WRS check of the cited prior records and the 13,537-paper archive (normed chord, compact normed, GH chord, fixed compact host, spiral cluster) found no matching finite-dimensional normed chord counterexample. Diderot (326 works) six exact/alias queries likewise zero. He’s fixed intrinsic tree is not doubling: for i∈[k,2k], points at teeth height 1/(4k²) have pairwise lower separation 1/(2k²) in a radius O(k^-2) ball, giving unbounded packing. This distinguishes the present fixed doubling normed chord host. Internal exact source family already active; this is a same-program companion only.

## 2. Exact result

There is a norm N on R³, smooth C∞ off the origin, and one fixed compact path-connected K⊂R³ with finite positive one-dimensional Hausdorff measure, such that continuous maps f_j:K→K have compact images Y_j with

d_H(K,Y_j)>0,   d_H(K,Y_j)→0,   d_GH(K,Y_j)/d_H(K,Y_j)→0.

In fact dis(f_j)≤2 r_j/q_j² and d_H(K,Y_j)≥r_j/(2q_j), where q_j=j+2 and r_j=2^(-j-4). Thus no positive linear chord comparison coefficient for this fixed K. As all norms in finite dimension equivalent, K is a metric space bi-Lipschitz embedded in Euclidean R³, doubling, connected and finite length; these alone do not suffice. The same construction works for the explicit nonsmooth product norm max(|x|,||z||₂), and any axially symmetric norm with circular vertical section and a flat axial cap of appropriate positive radius. The smooth norm is not strictly convex, and no strict-convexity or smooth-manifold-host counterexample is claimed.

The maps may also be used to yield pairs of finite samples X_j,Z_j⊂K with d_H(K,Z_j)=o(d_H(K,X_j)), d_H(K,X_j)→0 and d_GH(X_j,Z_j)/d_H(K,X_j)→0. Hence even in the regime one sample is far denser than the other, the linear comparison fails for this fixed normed chord host.

## 3. The finite-spiral mechanism

Identify the two-dimensional vertical coordinate plane with C, its usual Euclidean norm. For integer q≥3 let T=q² and

p_q(t)=(1−t/T) exp(2π i t/q),     0≤t≤T.

This is a simple continuous spiral (injective because radius strictly decreases), ending at 0. Its rotation U=exp(2π i/q) acts isometrically on the plane. Define F_q(p_q(t))=p_q(min(t+1,T)). Then F_q continuous, and

||F_q(p_q(t))−U p_q(t)||₂≤1/T.

Indeed for t≤T−1 angles coincide exactly, radii differ by 1/T. For t≥T−1 the image is zero and original radius≤1/T. Hence dis(F_q)≤2/T by triangle and U isometric. Also ||p_q(t)||₂−||F_q(p_q(t))||₂∈[0,1/T] exactly. Image is the terminal spiral p_q([1,T]), omitting initial turn arc.

Quantify its missing starting point p_q(0)=1. If t≥q/2, radial deficit t/q²≥1/(2q), so distance≥1/(2q). If 1≤t≤q/2, angle θ=2πt/q∈[2π/q,π], radius r=1−t/q²≥1−1/(2q)>1/2. Then
|1−r e^(iθ)|²=(1−r)²+4r sin²(θ/2)≥2 sin²(π/q).
As sin(π/q)≥2/q for q≥2, this distance exceeds 1/(2q). Thus every image point is at least 1/(2q) from 1. Conversely image includes p_q(q)=1−1/q, so missing starting point distance≤1/q (no exact d_H value needed). The spiral length is at most q²(1/q²+2π/q)=1+2πq by the derivative norm bound. This is an explicit varying Euclidean gadget with one-sided map distortion much smaller than missing radius. It does not contradict positive fixed-host Euclidean comparison because q varies.

## 4. Fixed connected host in a product norm

Write R³=R×R² with N_0(x,z)=max(|x|,||z||₂). For j≥1 set
x_j=2^-j, r_j=x_j/16, q_j=j+2, T_j=q_j².
Let C_j={(x_j,r_j p_(q_j)(t)):0≤t≤T_j}. Its endpoint (x_j,0) lies on the baseline I=[0,1]×{0}; all other points have nonzero vertical coordinate. Define
K=I ∪ ⋃_{j≥1} C_j.
Each C_j compact; C_j lies within O(x_j) of origin, sole possible limiting point of infinitely many distinct-index clusters, and origin in I. Thus K compact. Every spiral joins baseline, hence path-connected. Its one-dimensional Hausdorff measure in N_0 is at most baseline length plus sum of spiral lengths,
H¹(K)≤1+Σ_j r_j (1+2π q_j)<∞,
and ≥1 because of baseline. Also euclidean length finite, and the two metrics bi-Lipschitz globally; doubling follows since finite-dimensional normed spaces are doubling and all subsets inherit doubling with adjusted constant.

For i<j, x_j≤x_i/2, so |x_i−x_j|≥x_i/2 while ||z_i−z_j||₂≤r_i+r_j≤3x_i/32, and relative gap ≤3/16. In particular cross-cluster distances are exactly |x_i−x_j|, independent of spiral locations. Define f_j on C_j by its scaled F_q, identity elsewhere. This agrees at its baseline endpoint (center fixed), is continuous on C_j and baseline, and each fixed j spiral is separated from all other off-baseline spirals; at their sole accumulation point origin f_j is identity in a neighborhood. More formally the piecewise prescription is continuous by continuity on each compact branch, matching intersection point, and the tail branches tending uniformly to origin. So f_j continuous on K.

Two points both in C_j have distance distortion ≤2 r_j/q_j² from §3. Two points both outside C_j unchanged. One in C_j and one in distinct C_i preserves distance exactly by axial separation (including centers). One in C_j and one on baseline (x,0) has distance max(|x_j−x|,r_j||p(t)||₂); radius change≤r_j/q_j², so this distance changes by at most that amount. Thus dis(f_j)≤2 r_j/q_j² and f_j(K)=Y_j=K except C_j replaced by its terminal spiral. Surjectivity onto Y_j is by definition, the graph correspondence gives d_GH(K,Y_j)≤r_j/q_j².

Starting point (x_j,r_j) of the jth spiral is distance≥r_j/(2q_j) from its terminal spiral by §3; distance from baseline is ≥r_j, and from any other spiral is ≥x_j/2=8r_j (nearest possible smaller index separation also ≥x_j). Hence d_H(K,Y_j)≥r_j/(2q_j)>0. It is at most 2r_j because only points in jth spiral can be missing and center remains (indeed ≤r_j). Consequently h_j→0 and ratio≤2/q_j→0. This proves the fixed compact counterexample. Continuity of f_j is stronger than needed for graph correspondence.

## 5. Smooth norm refinement

Construct a rotationally invariant smooth convex body on R×R². Take a smooth convex nondecreasing g:[0,∞)→[0,∞) with g(r)=0 for r≤1/2, strictly increasing on r>1/2, and g(1)=1. An explicit choice for r>1/2 is

g(r)=C ∫_(1/2)^r exp(−1/(u−1/2)) du,

with C>0 chosen for g(1)=1, and zero on the lower interval. All derivatives match at 1/2; derivative C exp(−1/(r−1/2)) increasing (strict positive derivative for r>1/2), so convex. It tends to∞ linearly. Define
B={ (x,z): x²+g(||z||₂)≤1 }.
This is centrally symmetric convex compact with interior, since x² convex, radial g∘norm convex nondecreasing and B bounded by |x|≤1, ||z||≤1. Boundary is smooth: g(||z||) constant near z=0 and smooth elsewhere; gradient of F=x²+g(||z||) nonzero on F=1 since either x≠0 or ||z||=1 and g'(1)>0. Radial derivative ∇F·(x,z)=2x²+||z||g'(||z||)>0 on boundary for same reason. Thus Minkowski functional N of B is a norm smooth C∞ off origin by implicit function on unique radial boundary intersection.

Three exact features:
(i) N(0,z)=||z||₂ (vertical disk section unit radius);
(ii) N(x,z)=|x| whenever ||z||₂≤|x|/2, because normalized point (±1,z/|x|) is on axial cap, and all points of B have |x|≤1, so globally N(x,z)≥|x|;
(iii) N(x,z) depends only on x and ||z||₂ by rotational symmetry, and for any fixed x the difference when radius changes from r to r' is bounded by |r−r'|: rotate z,z' to same direction, apply reverse triangle inequality and property (i).

All calculations in §4 remain exact: cross-cluster ratio ≤3/16<1/2 gives (ii), same-plane spiral distances (i), baseline pair changes (iii), baseline hole lower from (i) is justified by monotonicity of N in |x| or directly B⊂{|z|≤1} giving N(x,z)≥||z||₂. Length estimates use vertical Euclidean and baseline exact. Thus the same fixed K satisfies identical distortion and hole estimates in this smooth norm. The cap includes a nontrivial flat disk, so strict convexity is deliberately absent.

## 6. Finite samples and precise limits

Let ε_j=r_j/q_j³. Choose finite ε_j-nets X_j of Y_j and Z_j of K, with all points taken in those compact sets, respectively. Then d_H(K,Z_j)≤ε_j and d_H(K,X_j)≥d_H(K,Y_j)≥r_j/(2q_j), while d_H(K,X_j)≤r_j+ε_j. Triangle inequality and same-space GH≤Hausdorff give
d_GH(X_j,Z_j)≤ε_j+d_GH(Y_j,K)+ε_j≤r_j/q_j²+2ε_j.
Therefore d_GH(X_j,Z_j)/d_H(K,X_j)≤2/q_j+4/q_j²→0, and d_H(K,Z_j)/d_H(K,X_j)≤2/q_j²→0. This addresses finite dense sampling explicitly.

No claim for a smooth embedded manifold, strictly convex ambient norm, intrinsic length metric, or whole normed vector space as host. General fixed-metric-space obstruction already prior; distinct point is fixed finite-dimensional smooth normed chord embedding and connected finite-length set. No external submission or peer-review claim.
