# Singular radial AKNS: exact negative answer for closed range at (0,2), all finite same-parity angular measurements

Status: two independent internal cold mathematical audits passed; no external acceptance or first historical priority claim. Source Gobin–Grébert–Helffer–Nicoleau, *Inverse Spectral Analysis of Singular Radial AKNS Operators*, arXiv:2603.21961v1, https://arxiv.org/html/2603.21961v1 (also direct author PDF https://www.math.sciences.univ-nantes.fr/~nicoleau/ArXiv230326.pdf). Theorem 1.2, Section 6.2, and Remark 7.3 explicitly separate injectivity of the differential for angular momenta (0,2) (established there) from its closed-range property (unresolved). Their Remark 7.3 already recognizes a missing trigonometric family. The answer is negative, not simply a missing proof method.

## 1. Statement

In precisely their fixed boundary-condition, nonnegative integer angular momentum and real L²(0,1)^2 potential model, let S_F denote the map collecting the renormalized eigenvalues, indexed by Z, for a nonempty finite set F of angular momenta. Its target is the corresponding finite product of real ℓ²(Z). Write D_F for the Fréchet derivative at the zero potential.

If every member of F has the same parity, then D_F fails to be bounded below. More strongly, for every 0<a<1/2 there is a fixed infinite-dimensional closed subspace of perturbations supported in [a,1−a] on which the derivative is Hilbert–Schmidt. For F all even, this is the first potential component v1 symmetric about x=1/2 with v2=0; for F all odd it is the first component antisymmetric about x=1/2 with v2=0.

In particular, for F={0,2}, D_F is injective by the original source's established Theorem 6.2 and has **nonclosed range**. The same conclusion holds for every finite all-even F containing {0,2}, or more generally whenever a same-parity family's derivative is injective. Finite repeated angular measurements do not restore a uniform linear inverse bound.

The nonlinear spectral map does not admit a local Lipschitz inverse at zero, even in the one-base-point sense. In fact, on any L² neighborhood of zero there is no uniform two-point inverse Hölder estimate with exponent σ>1/3; there is no one-base-point inverse Hölder estimate with exponent σ>1/2. These are negative stability assertions, not a claim of nonlinear nonuniqueness or a sharp positive Hölder threshold.

## 2. Exact derivative and normalization

Use the source's equations (3.3), (3.4) and §7.1. Put ν=κ+1/2 and let j_{ν,n}, n≥1, denote the strictly positive zeros of J_ν. Set

A_{κ,n}(v)=∫₀¹ 2 j_{ν,n} x J_{ν−1}(j_{ν,n}x) J_ν(j_{ν,n}x) v(x) dx.

For v2=0 the zero-eigenvalue derivative vanishes identically, by (3.4). For n≠0 the derivative is exactly −sgn(n)c_{κ,|n|}² A_{κ,|n|}(v1), with the sign convention of (3.3). Its sign is irrelevant for the squared norm. The c factors are bounded above and away from zero by the source's §3.3 bounded target isomorphism. In particular, for two momenta the source exhibits an isomorphism U mapping the whole derivative to the direct product of the A rows, B rows, and zero-mode moments of v2, as written in §7.1 immediately following (7.4). For any finite F the same fixed-κ isomorphisms apply coordinatewise. Subtraction of the explicit free asymptotic eigenvalue normalization does not change differentiation (source §3.2).

## 3. Interior compactness and the parity obstruction

Fix a in (0,1/2) and I=[a,1−a]. The standard fixed-order positive-real Bessel asymptotic is

J_{κ−1/2}(z)=(2/(πz))^{1/2}[cos(z−κπ/2)+O(z^{-1})],
J_{κ+1/2}(z)=(2/(πz))^{1/2}[sin(z−κπ/2)+O(z^{-1})].

The standard Bessel zero asymptotic is j_{κ+1/2,n}=π(n+κ/2)+O_κ(1/n), for n→∞. Both are classical, e.g. DLMF §§10.17,10.21 (https://dlmf.nist.gov/10.17, https://dlmf.nist.gov/10.21). For half-integer orders these expansions also follow directly by the elementary sin/cos recurrence from J_{±1/2}.

Multiplication at z=j_{ν,n}x gives, uniformly on I,

2 j_{ν,n}x J_{ν−1}(j_{ν,n}x)J_ν(j_{ν,n}x)
 = (2/π)(−1)^κ sin((2n+κ)πx)+r_{κ,n}(x),

where sup_{x∈I}|r_{κ,n}(x)|≤C_{κ,a}/n. Enlarging the constant handles finitely many small n. To see the phase sign, write 2 cos(z−κπ/2) sin(z−κπ/2)=sin(2z−κπ)=(−1)^κ sin(2z). The error from replacing j by π(n+κ/2) is at most 2x|j−π(n+κ/2)| by the Lipschitz property of sine, uniformly on I.

For any integer m,
sin(mπ(1−x))=(−1)^{m+1}sin(mπx).
Thus each displayed leading sine has parity (−1)^{κ+1} under reflection. For a fixed parity ε∈{+1,−1}, choose the closed infinite-dimensional Hilbert space

E_a^ε={v∈L²(0,1): v=0 a.e. outside I, v(1−x)=εv(x) a.e.}.

If (−1)^κ=ε then every leading sine term is orthogonal to E_a^ε. Therefore on this space A_{κ,n}(v)=∫_I r_{κ,n}v. It follows that

∑_{n≥1}||A_{κ,n}|_{E_a^ε}||² ≤ |I| C_{κ,a}² ∑_{n≥1}n^{-2}<∞.

A bounded row family whose row norms are square-summable is a Hilbert–Schmidt operator into ℓ², by Parseval/Tonelli in an orthonormal basis of E_a^ε. Finite products retain that property. The bounded target conjugation from §2, and the identically zero second-component and zero-mode rows, prove the full derivative's restriction is Hilbert–Schmidt. This argument does not require global Bessel asymptotics uniform down to the singular endpoint; the fixed support is essential and completely legitimate inside the source L² model.

Choose an orthonormal sequence v_j∈E_a^ε, for example by reflecting an orthonormal basis of L²([a,1/2]) evenly or oddly and normalizing. Then v_j⇀0, ||v_j||₂=1, and compactness implies ||D_F(v_j,0)||→0. Consequently D_F cannot be bounded below. In the (0,2) case the source's Theorem 6.2 gives zero kernel. A bounded injective map between Banach spaces with closed range is bounded below (apply bounded inverse theorem to its range), contradiction. This proves the literal negative closed-range question. For a finite same-parity extension that contains this pair, inclusion of those coordinates preserves injectivity. No inference about closedness is made for a noninjective family.

One may, if useful, quantify the compact subspace approximation: discarding every row n>N in each fixed κ leaves a finite rank operator of rank≤|F|N in the decoupled A target, with operator norm error at most C N^{-1/2} from the squared row tail. There is no assertion that this is the optimal singular-value rate.

## 4. Nonlinear stability consequences

The full sequence-valued map has the needed regularity, not just coordinatewise analyticity. Direct prior Serier, *Inverse spectral problem for singular AKNS operator on [0,1]*, arXiv:math/0601495v1 https://arxiv.org/pdf/math/0601495, Theorem 3.3 PDF p20 (lines2541–2567), proves the combined renormalized spectrum and norming constant map is real analytic from L²_R×L²_R into ℓ²(Z)×ℓ²(Z), for each nonnegative integer angular momentum. Theorem 3.1 Eq(37) gives precisely the sequence asymptotic with boundary angle β. Here β is the source's fixed angle zero. The source itself invokes Serier for spectral gradients. Projection to eigenvalues and finite product thus gives S_F real analytic on its real Hilbert domain. Even if the source labeling or renormalization uses the free exact eigenvalue rather than the asymptotic center, the two zero-boundary normalizations differ by a fixed ℓ² sequence, and derivatives/differences coincide.

By analyticity the first three Fréchet derivatives exist continuously near zero. Choose a ball around zero on which the second and third derivatives' operator norms are bounded; continuity at zero suffices, no compactness of balls is being invoked. Taylor's integral remainder gives uniformly for ||h||≤r small:

S_F(h)−S_F(0)=D_F h+O(||h||²),
S_F(h)−S_F(−h)=2D_F h+O(||h||³).

Take a sequence t_k↓0 and choose unit w_k=(v_{j(k)},0) from §3 with ||D_F w_k||≤t_k². This is possible by the proved compactness. Then

||S_F(t_k w_k)−S_F(0)||=O(t_k²),
||S_F(t_k w_k)−S_F(−t_k w_k)||=O(t_k³).

The potential distances are respectively t_k and 2t_k. An estimate ||V−W||≤C||S_F(V)−S_F(W)||^σ uniformly in any neighborhood of zero with σ>1/3 would imply 2t_k≤C' t_k^{3σ}, impossible. With W=0, σ>1/2 is impossible by the first bound. These conclusions remain valid if actual spectral coincidences happen, but no such coincidences are asserted. In particular, the negative answer does not logically settle local injectivity of the nonlinear map by other methods.

## 5. Source and priority scope

Original source arXiv:2603.21961v1, abstract, Theorem 1.2 and Remark 7.3 explicitly leave (0,2) closed range open. We use its own proven injectivity theorem and exact derivative block. The classical Bessel asymptotics, compactness of square-summable coefficient rows, and Serier's analytic spectral map are mandatory prior ingredients. The source already explains why the full trigonometric coercivity method is missing a parity family; this note supplies the rigorous negative obstruction to *any* linear coercivity via a compact restriction, rather than merely repeating the source's observation.

Conventional direct search exact arXiv ID and closed range, radial AKNS same parity, found the original paper and older Serier/Reconstruction of Radial Dirac literature, no exact negative (0,2) answer found in this pass. Repo exact source ID search returned no match in this research turn. Direct current WRS exact source ID and AKNS terms, conventional/current author pages and Diderot/related registries yielded no matching negative answer; recent same authors' MIT bag boundary is a distinct model. Historical priority remains provisional. No first analytical mechanism claim or comprehensive literature exhaustion claim. In particular, no extension to infinitely many same-parity angular momenta, noninteger κ, arbitrary boundary angle, nonlinear nonuniqueness, noisy pointwise potential recovery, or unrestricted Dirac inverse problem.

Potential applied relevance: finite same-parity angular spectral data may be infinitesimally unique yet catastrophically unstable on interior perturbations. This is a mathematical restriction on L² potential recovery, not a hardware or physical inverse measurement validation.
