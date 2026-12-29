# Euclidean magnitude is discontinuous under convex flattening and near-isometric smooth graph perturbations (frozen candidate, 2026-12-29)

## Source and status

Mark W. Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, arXiv:1904.08923v2, Mathematika 66 (2020), 343–355, §2 end, Conjecture 10, states magnitude is continuous in Lipschitz distance on all compact negative-type spaces bi-Lipschitz equivalent to a fixed such space. Its surrounding discussion establishes prior continuity for full-dimensional convex bodies in a fixed finite-dimensional positive-definite normed space (Leinster–Meckes 2017, Theorem 4.15), but not when their affine dimensions drop. It also expressly credits Euclidean spherical-shell approximation discontinuity (Gimperlein–Goffeng 2019 and Willerton); that changes topology.

Katsumasa–Roff–Yoshinaga arXiv:2501.08745v1, Question 1.2 asks general Hausdorff continuity of magnitude on compact subspaces of a fixed positive-definite metric space. Their Conjecture 1.3 concerns FINITE subsets, which are not our counterexamples. Pendyala, *Thirteen Results in Magnitude Theory*, arXiv:2610.13958v1, Thm5.2 and 5.4–5.6, already disproves compact-convex continuity in l_1^3; Thm5.7 gives simultaneous Lipschitz/Hausdorff discontinuity in compact negative-type metric spaces with magnitude divergence, thereby already refuting the broader conjectures. No first disproof of either general question, or first Euclidean nonconvex shell example, is claimed here. Our distinct strengthening takes the standard Euclidean distance, and in the Lipschitz case uses a fixed ambient dimension at least five and uniformly near-isometric smooth graphs over a single (n−1)-dimensional closed Euclidean ball. Both examples have explicit uniform positive gaps (in the graph case an asymptotic lower gap). This is neither a fixed-full-dimensional convex counterexample nor a finite-subset counterexample. No optimal dimension or rate claim.

Barceló–Carbery, *On the magnitudes of compact sets in Euclidean spaces*, Amer. J. Math. 140 (2018), 449–494, established the Euclidean Sobolev variational formulation, also in Meckes, *Magnitude, diversity, capacities, and dimensions of metric spaces*, Potential Anal. 42 (2015), 549–572. We use that classical exact formulation, Fourier/trace arguments and Hilbert orthogonality. We prove the formulation directly below for clarity. Source references checked direct current primary HTML.

Own source/title checks BEFORE derivation: GitHub connector both math/science on 2610.13958, Magnitude Theory, Euclidean Magnitude Continuity found only Dec28 first variation/ellipsoid and microscopic-weighting/negative-type papers (not continuity generalizations); exact 2506.21128 and Katsumasa zero. Prior worker provisional external historical/recent clear for Euclidean convex flattening, direct WRS and focused same-dimension graph gate pending. Do not claim priority until final gate, and no external announcement.

## Theorem

Fix integer n≥5, set m=n−1, s=(n+1)/2. Let E be any compact subset of R^m with nonempty Euclidean interior. Embed E as A=E×{0}⊂R^n, with standard Euclidean distance on all sets below.

(a) For every ε>0 let A_ε=E×[−ε,ε]. Then d_H(A_ε,A)=ε, and for some c=c(E,n)>0 independent of ε,
Mag(A_ε) ≥ Mag(A)+c.
In particular, if E is compact convex, these are compact convex sets and there is a strict Hausdorff discontinuity even in Euclidean space. The limit as ε↓0 exists and is finite by inclusion monotonicity, bounded above by the magnitude of any fixed containing compact ball.

(b) Pick any real exponent a with 1<a<n/4, which exists since n≥5. For integer j≥1 set ε_j=j^(−a). For x=(x_1,...,x_m) define
B_j = {(x, ε_j cos(j x_1)): x∈E}.
Then d_H(B_j,A)≤ε_j and the bijections A→B_j given by this graph map satisfy
1 ≤ |(x,ε_j cos(jx_1))−(x',ε_j cos(jx'_1))|/|x−x'|
≤ sqrt(1+ε_j² j²) → 1.
Thus their Lipschitz distance tends to zero; they are all bi-Lipschitz equivalent, in the same Euclidean host, with exactly the same topology and Hausdorff dimension. If E is a closed ball, B_j are smooth embedded compact manifolds with boundary (graphs of globally smooth functions), as is A. They are not claimed convex. Nevertheless
liminf_{j→∞} Mag(B_j) ≥ Mag(A)+c
with the SAME positive lower gap c as in (a), defined explicitly below. In particular the Euclidean subclass of the general Lipschitz continuity conjecture is false, even for smooth embedded ball-shaped sets and near-isometric graph parametrizations. This is a finite jump, not divergence; all B_j are contained in a fixed compact Euclidean ball.

We now prove both claims.

## 1. Exact RKHS normalization and magnitude variational formula

Use the unitary Fourier transform in every dimension: fhat(ξ)=(2π)^(-D/2)∫ exp(−iξ·x)f(x) dx in R^D. Put C_n=n! ω_n, where ω_n is volume of the n-dimensional unit Euclidean ball. For K(x)=exp(−|x|) in R^n, its transform is
Khat(ζ)=(2π)^(-n/2) C_n (1+|ζ|²)^(-s).
This follows, e.g., by the classical Laplace mixture exp(−r)=(2√π)^(-1)∫_0^∞ t^(−3/2) exp(−1/(4t)−t r²)dt and Gaussian Fourier transform followed by Gamma substitution; the value at zero is (2π)^(-n/2) ∫ exp(−|x|)dx = (2π)^(-n/2) C_n. In particular the spectral density is strictly positive.

Let H be the real Hilbert space H^s(R^n) with inner product and norm
||f||_H² = C_n^(-1) ∫(1+|ζ|²)^s |fhat(ζ)|² dζ.
It embeds continuously into bounded continuous functions because s>n/2: Cauchy–Schwarz gives fhat∈L^1. Fourier inversion and the displayed transform of K show that the representer of evaluation at q is K_q(x)=exp(−|x−q|), with ||K_q||²=1 and <K_q,K_p>=K(q−p). More explicitly the inner-product Fourier multiplier cancels (1+|ζ|²)^(-s), leaving the unitary inverse Fourier value. For any finite distinct q_i the Gram matrix Z_ij=exp(−|q_i−q_j|) is strictly positive: the energy of a nonzero vector is the integral of the strictly positive spectral density times |∑ a_i exp(−iζ·q_i)|², positive because the discrete Fourier transform is not identically zero (or use Fourier uniqueness). Therefore the minimum H norm squared among f(q_i)=1 is 1^T Z^(-1)1: the unique solution in span K_qi has coefficients Z^(-1)1, and arbitrary feasible perturbations are orthogonal to it. This is finite magnitude.

For an arbitrary nonempty compact Q⊂R^n, define the closed nonempty affine set A_Q={f∈H: f|_Q=1}; it contains a compactly supported smooth bump identically one near Q. Its unique minimum-norm element u_Q exists by Hilbert projection. Then
Mag(Q)=||u_Q||_H²=min{||f||_H²:f|_Q=1}.
Indeed compact magnitude is the supremum over finite subspaces. Every finite minimum ≤ this minimum. To prove reverse, choose increasing finite sets Q_k with dense union in Q, let f_k be their minimizers. They are uniformly H-bounded by a single smooth bump. Along a weakly convergent subsequence with norms squared tending to the nondecreasing supremum, evaluation continuity shows weak limit f=1 at every chosen point, hence on Q by continuity. Lower semicontinuity gives ||u_Q||²≤||f||²≤lim||f_k||². The supremum over arbitrary finite sets equals this dense-sequence bound, since every such finite minimum ≤||u_Q||². This also proves all compact Euclidean magnitudes finite, inclusion monotonicity, and the orthogonality identity
||f||_H²=||u_Q||_H²+||f−u_Q||_H² whenever f∈A_Q.
The identity follows from minimization on the affine space; f−u_Q vanishes on Q and is orthogonal to u_Q by differentiating the norm along the affine line.

## 2. Hyperplane trace and minimum-energy extension

Write ambient coordinates (x,y)∈R^m×R, frequencies (ξ,η), A(ξ)=sqrt(1+|ξ|²). For r=0,1,2, define
T_r f = (∂_y^r f)(·,0)
as a continuous trace operator H^s(R^n)→H^{s−r−1/2}(R^m)=H^{n/2−r}(R^m). Here n≥5 gives s>r+1/2 for all r≤2, in particular the second trace regularity n/2−2 is strictly positive. To see the estimate directly for Schwartz functions,
(T_r f)hat(ξ)=(2π)^(-1/2)∫(iη)^r fhat(ξ,η)dη.
Cauchy–Schwarz in η with weight (A²+η²)^s gives
|(T_r f)hat(ξ)|² ≤ (2π)^(-1) I_{2r}(A) ∫(A²+η²)^s |fhat(ξ,η)|²dη,
where I_{2r}(A)=∫η^{2r}(A²+η²)^(-s)dη
= A^{2r+1−2s} I_{2r}(1).
The constant is finite since s>r+1/2. Multiplication by A^{2(s−r−1/2)} makes the power of A vanish; integration in ξ proves boundedness and extension by density. T_0 is the actual pointwise restriction by continuous embedding; later, T_1,T_2 also agree a.e. with vertical fiber derivatives by density and the next section's fiber estimate.

Let u=u_A be the minimum potential for A=E×{0}, and g=T_0u. Then g∈H^{n/2}(R^m), continuous and g=1 on E. For any fixed g in that trace space, the unique minimum H norm extension with trace g has Fourier transform
F_g(ξ,η)=sqrt(2π) ghat(ξ) (A²+η²)^(-s)/I_0(A).
Indeed the η integral is sqrt(2π) ghat, so its trace is g; Cauchy–Schwarz shows exact minimum pointwise in ξ, and this formula gives finite norm because I_0(A)=A^(1−2s)I_0(1). Real g yields Hermitian symmetry and real f. Uniqueness follows either equality in Cauchy–Schwarz or the Hilbert norm strict convexity. Since every extension of g remains feasible for A, u must be this minimum extension. Its second normal trace therefore satisfies
(T_2 u)hat(ξ) = − [I_2(A)/I_0(A)] ghat(ξ)
= − A²/(n−2) ghat(ξ).
For the last equality, scale η by A and integrate derivative of z(1+z²)^{1−s} over R. Boundary terms vanish (s>3/2) and
0=I_0(1)+(3−2s)I_2(1).
Thus in distributions and in H^{n/2−2},
T_2 u = − (1−Δ_x)g/(n−2).
On the interior of E, g=1 and all distributional derivatives in x vanish, so the right side is exactly −1/(n−2) there. This key identity needs NO explicit formula for g or magnitude of E.

Choose any nonzero nonnegative ψ∈C_c^∞(int E), with Mψ=∫ψ>0. Define the continuous real functional
L(f)=∫ψ(x) T_2 f(x)dx.
In Fourier coordinates, L(f)=(2π)^(-1/2)∫∫ overline(ψhat(ξ)) (−η²) fhat(ξ,η)dηdξ. Its exact squared dual H norm is
Dψ=||L||² = C_n/(2π) ∫ |ψhat(ξ)|² I_4(A(ξ))dξ.
Cauchy–Schwarz in the Hilbert inner product proves ≤; the Riesz representer proportional to −η² ψhat(ξ)(A²+η²)^(-s) is Hermitian and in H, so equality holds. Dψ finite positive (I_4 finite precisely s>5/2, n>4). Define the explicit gap
c = Mψ²/[(n−2)² Dψ] >0.
We have L(u)=−Mψ/(n−2). If f∈A_A and additionally L(f)=0, the orthogonality identity and dual norm bound give
||f||_H² ≥ Mag(A)+||f−u||_H² ≥ Mag(A)+c.       (*)
This gap depends only on n and the chosen ψ in E, not on perturbation thickness or frequency.

## 3. Convex flattening discontinuity

For every ε>0, the potential f_ε=u_{A_ε} equals one throughout int(E)×(−ε,ε); hence its second normal derivative trace is zero on int E (either usual local distribution argument or the fiber trace identification below). Therefore f_ε∈A_A and L(f_ε)=0. Apply (*) directly to get Mag(A_ε)≥Mag(A)+c, all ε. Since E compact, all A_ε with ε≤1 are contained in a fixed compact Euclidean ball, so magnitudes bounded above finitely; the nondecreasing-in-ε set inclusions imply existence of their limit as ε↓0. The exact Hausdorff distance is ε since for (x,y) in the slab the point (x,0) is closest in A. Convexity of E gives convexity of both sets; A lies in a lower-dimensional affine hyperplane, so prior fixed-full-dimensional convex continuity is not contradicted.

## 4. Uniform vertical Taylor formula for bounded-energy graph potentials

For f∈H, Fubini and partial Plancherel give
∫_{R^m} ||f(x,·)||_{H^s(R)}² dx
= ∫∫(1+η²)^s |fhat(ξ,η)|²dηdξ ≤ C_n ||f||_H².
One can establish this first for Schwartz functions then use completion in L²_x(H^s_y). Since s>5/2, pick 0<γ<min(1,s−5/2). In one dimension the embedding H^s(R)→C^{2,γ}(R) is bounded: Fourier Cauchy–Schwarz and |e^{iηy}−e^{iηz}|≤2|η|^γ|y−z|^γ imply the second-derivative Hölder bound using ∫ |η|^{4+2γ}(1+η²)^(-s)dη<∞, and the lower-derivative supnorms follow similarly. For almost every x the vertical fiber therefore has a C^{2,γ} representative. This agrees with the continuous ambient representative for every y at almost every such x: Fubini gives equality for almost every y and both are continuous in y. The fiber's derivatives at 0 agree in L²_x with T_r f, because both are bounded operators on H (fiber estimate plus the trace bounds above), agree on Schwartz functions, and extend by density. For any measurable h(x) with sup|h|≤ε, one-dimensional Taylor with integral remainder therefore gives for a.e. x
f(x,h(x)) = T_0 f(x)+h(x)T_1 f(x)+(h(x)²/2)T_2 f(x)+R_f(x)
where
||R_f||_{L²_x} ≤ C_{s,γ,n} ε^{2+γ} ||f||_H.
This remains valid for sign-changing h since Taylor's remainder bound only uses |h|. In particular no unproved restriction of high-order derivatives to a rough variable graph is needed.

## 5. Oscillatory pairing estimate

For every b≥0, χ∈C_c^∞(R^m), nonzero fixed integer k, and integer j≥1,
||χ(x)e^{ikj x_1}||_{H^{-b}(R^m)} ≤ C_{χ,b,k} j^{-b}.
Indeed its squared norm is ∫(1+|ξ|²)^(-b)|χhat(ξ−kj e_1)|²dξ. Substitute ζ=ξ−kj e_1; on |ζ|≤|k|j/2 the weight is O(j^(−2b)), while the complementary Schwartz tail is O_N(j^(−N)) for every N. Taking square roots proves the claim. By duality, any bounded sequence v_j∈H^b pairs against χ cos(kj x_1) at O(j^(−b)). Also ∫ χ cos(kj x_1)=O_N(j^(−N)) for every N by integration by parts. These estimates do not presume v_j strongly converges.

## 6. Near-isometric graph discontinuity

Let f_j=u_{B_j}. The graph sets lie in E×[−1,1], hence all f_j are uniformly H bounded using a single compactly supported smooth competitor identically 1 on a neighborhood of that compact slab. Consider any weakly convergent subsequence f_j⇀f in H. It is enough to prove f∈A_A and L(f)=0. The first follows from evaluation continuity and the graph displacement even without a Sobolev modulus proof: the RKHS evaluation vectors obey
||K_p−K_q||_H² = 2(1−exp(−|p−q|)).
For fixed x∈E, f_j(x,ε_j cos(jx_1))=1, hence
|f_j(x,0)−1| ≤ ||f_j||_H sqrt(2(1−exp(−ε_j)))→0.
Weak convergence gives f(x,0)=1. Thus f∈A_A.

Apply the Taylor formula with h_j(x)=ε_j cos(jx_1), noting f_j(x,h_j(x))=1 on E. Let g_j=T_0 f_j, v_j=T_1 f_j, z_j=T_2 f_j. Pair the identity
1=g_j + ε_j cos(jx_1) v_j + (ε_j²/2) cos²(jx_1) z_j + R_j
on E with ψ(x)cos(2jx_1), integrate over x, and divide by ε_j². Its left side tends to zero (arbitrarily rapid decay of ∫ψ cos(2jx_1)). The first term tends to zero because g_j bounded in H^{n/2} and j^(−n/2)/ε_j²=j^{2a−n/2}→0. The second tends to zero since v_j bounded in H^{n/2−1} and cos(2t)cos(t)=(cos(3t)+cos(t))/2 has no constant part; its bound is O(j^{a−(n/2−1)}), tending to zero because a<n/4<n/2−1 for n>4. The remainder term is O(ε_j^γ) by the uniform L²_x Taylor estimate and ||ψ cos(2j·)||_2≤||ψ||_2.

The remaining term is exactly (1/2)∫ψ cos(2jx_1)cos²(jx_1)z_j. The trigonometric identity
cos(2t)cos²(t)=1/4+(1/2)cos(2t)+(1/4)cos(4t)
shows that its nonconstant parts tend to zero by the oscillatory pairing estimate with b=n/2−2>0, since the z_j trace norms are uniformly bounded. Its constant part is (1/8)L(f_j). Hence L(f_j)→0 along the entire sequence, not merely the chosen weak subsequence. Continuity of L in H gives L(f)=0.

Now choose a subsequence whose magnitudes approach liminf, and within it a weakly convergent H subsequence (uniform boundedness; real Hilbert weak compactness and separability). The limit f has both constraints and satisfies (*). Weak lower semicontinuity therefore yields
liminf_j Mag(B_j)=liminf_j ||f_j||_H² ≥ ||f||_H² ≥ Mag(A)+c.
All magnitudes bounded above by the common competitor, so this is a strictly positive and finite uniform lower jump in the limit.

The graph parametrization is injective because its first m coordinates are x. The projection back is 1-Lipschitz. The forward Lipschitz constant ≤sqrt(1+ε_j²j²) follows from mean-value |cos(jx_1)−cos(jx'_1)|≤j|x−x'|. The image is a compact graph; its topology and Hausdorff dimension agree with E by bi-Lipschitz equivalence, and the Euclidean Hausdorff distance ≤ε_j. If E is the closed unit m-ball, the graph embedding extends smoothly to all R^m and restricts to a smooth manifold with boundary; no convexity of the perturbed graph is asserted. All sets are isometrically embedded in R^n with ordinary Euclidean distances, hence negative type and indeed positive definite as above. In particular these are not abstract deformation metrics or changing ambient dimension.

## 7. Scope

The proof holds for every n≥5, every compact E with nonempty relative interior in its containing hyperplane, and every 1<a<n/4. The first result gives all ε>0 and the second an explicit lower bound on the limiting infimum. No claim about n≤4, optimal n, exact limiting magnitude, or rates of convergence of magnitudes. The graph family changes no topological or Hausdorff dimension; the convex family intentionally loses affine dimension. Both strengthen known negative general continuity results rather than claiming first disproof. All source and classical variational antecedents credited. No publication before two independent hard audits and exact prior gate.