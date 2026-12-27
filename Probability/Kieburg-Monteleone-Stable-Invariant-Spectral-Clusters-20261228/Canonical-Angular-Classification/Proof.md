# All invariant stable Hermitian arrays: complete angular extreme-law classification at the canonical Frobenius Lévy scale

Internally audited companion, not a separate named solution. Depends on the [parent extreme-scale comparison and counterexample](../Proof.md). We give a separate full generalization from fixed-rank symmetric orbital jumps to every sequence of conjugation-invariant classically α-stable Hermitian matrices, possibly nonsymmetric and not strictly stable, at its canonical angular-mass scale. No assertion of a nonzero extreme process on an alternative smaller scale when the angular law degenerates. Finite-dimensional stable measure classification is prior Kieburg–Zhang 2110.14877v3, not new here.

## 1. Statement and exact normalization

Fix 0<α<2. Let M_n be any non-deterministic conjugation-invariant α-stable random Hermitian n×n matrix (orthogonal-invariant real symmetric case likewise). The real vector space of Hermitian matrices uses inner product Tr(AB), Frobenius norm ||A||_F. Stable laws are allowed to have affine shifts; no symmetry, full-dimensional density or nondegeneracy within subspaces is required. By the classical Lévy–Khintchine characterization, its Lévy measure ν_n is a nonzero homogeneous measure of order −α. Its polar decomposition relative to Frobenius norm is

    ν_n(dA) = α u^{−1−α} du m_n(dΘ), A=uΘ, ||Θ||_F=1,

where m_n is finite nonzero and conjugation invariant, and m_n(S)=ν_n{||A||_F>1}. This follows directly from homogeneity on rays. Let

    a_n = [ν_n{||A||_F>1}]^{1/α}.

After dividing M_n by a_n, the polar angular measure is probability measure μ_n=m_n/m_n(S) and radial intensity α u^{−1−α}du. Use the Lévy–Khintchine truncation 1_{||A||_F≤1} for this normalized law. Its deterministic drift is scalar b_n I by conjugation invariance and uniqueness of the triplet (the truncation is invariant). Set X_n=M_n/a_n−b_n I. This exact centering removes the normalized triplet drift, not necessarily the expectation. Thus

    X_n = Σ_{u>1} uΘ_n + ∫_{0<u≤1} uΘ_n (Π−Λ_n)(du,dΘ_n),      (1)

in law, with Π Poisson intensity Λ_n=α u^{−1−α}du μ_n(dΘ_n). There is no Gaussian part for 0<α<2. Formula (1) is valid even at α=1 with asymmetry; no action of classical stable scaling on the drift is presumed.

For Hermitian A let s(A)=(s^+(A),s^−(A)) be its ordered positive eigenvalues and its ordered magnitudes of negative eigenvalues, each nonincreasing and padded forever with zeros. Let K be the compact metric space

    K = { (p,q): p_1≥p_2≥⋯≥0, q_1≥q_2≥⋯≥0,
                  Σ_i(p_i²+q_i²)≤1 },

under the product sup norm on c_0×c_0. Angular spectrum law σ_n is the distribution of s(Θ_n), Θ_n∼μ_n; it is supported on the subset with total squared sum 1 and at most n nonzero entries. Any sequence σ_n has weak subsequential limits σ on K.

**Theorem 1 (complete canonical subsequential classification).** Along any subsequence (still denoted n) for which σ_n⇒σ weakly on K, the padded signed eigenvalue arrays s(X_n) jointly converge in law in c_0×c_0 to the sorted signed arrays of the process

    Ξ_σ = Σ_{atoms (u,p,q)} [ Σ_{i:p_i>0} δ_(u p_i)
                              + Σ_{i:q_i>0} δ_(−u q_i) ],       (2)

where atoms form a Poisson random measure of intensity α u^{−1−α}du σ(dp,dq). The convergence can be realized in probability under one coupling. Ξ_σ is a.s. locally finite on R\{0}, even on tails bounded away from zero, and is the limiting normalized extreme eigenvalue point process on both signs jointly, including ordered maxima. In particular

    P(M_+≤x,M_-≤y)
       = exp{−E_σ max[(p_1/x)^α,(q_1/y)^α]}, x,y>0,            (3)

where M_+, M_- are the limiting positive and negative maximum magnitudes (0 if absent). The limit extreme norm is Fréchet with CDF exp[−x^−α E max(p_1,q_1)^α], interpreted as a point mass at zero if σ=δ_0. All possible subsequential laws of the centered normalized extremes are given by (2) from subsequential angular limits; distinct angular laws can map to the same process, so no identifiability of σ from Ξ asserted. If σ_n⇒δ_0, ||X_n||→0 in probability. If ||X_n||→0 in probability, σ_n⇒δ_0. If σ has positive probability of a nonzero positive/negative coordinate, then each fixed corresponding extreme magnitude is strictly positive and finite a.s. There are no other canonical-scale cases: at a degenerate angular limit this scale does not see a nonzero extreme process, and smaller scales may need different analysis.

**Theorem 2 (exact Poisson criterion and attainability).** Ξ_σ is an ordinary (possibly empty) Poisson random measure on the signed punctured line iff σ-a.s. at most one of all positive and negative coordinates is nonzero. Its positive half-line marginal is Poisson iff at most one p_i is nonzero σ-a.s.; likewise q. The criterion holds without finite expectation of the cluster count. The full class of all probability laws σ on K is attainable as a canonical angular limit of conjugation-invariant α-stable arrays. In fact we may realize them by strictly stable arrays whose jumps are traceless, for every 0<α<2 (including α=1), although such arrays need not have full-dimensional densities. Thus (2) gives a complete constructive description of allowable canonical-scale limiting extreme laws for arbitrary stable invariant arrays; no general Poisson conclusion from bulk separation alone. A separately prescribed symmetry of the matrix law restricts σ to the corresponding sign symmetry; the same construction can respect it.

The finite-rank parent equal-sign rank-k counterexample is a particular case, with its stronger full density, explicit physical bulk scale and mean-density unfolded gap theorem; the present result does not claim unfolded convergence without additional expected-count control.

## 2. Compact angular space and representation

For p,q as above, each p_j,q_j≤j^−1/2. The coordinate constraints and the norm bound are closed in the product sup norm by monotonicity and Fatou's lemma for the squared sum. Uniform tails tend to zero. Truncating to finitely many coordinates gives finite-dimensional compact approximations to arbitrary accuracy; K is therefore compact (totally bounded plus closed in complete c_0×c_0). Weak subsequential angular limits thus always exist.

The exact finite-dimensional invariant stable representation is known; explicitly the later Kieburg–Zhang arXiv:2110.14877v3 https://arxiv.org/pdf/2110.14877, Theorem 2 and §4 Eqs.(4.43)–(4.49), Prop.20, classify the invariant spherical stable spectral measures, including orbital and mixture examples. We use this classical measure representation, not claim a new stable-law classification. The uniqueness of the Lévy measure implies its conjugation invariance from that of the law, and the polar measure μ_n shares this invariance. Given the ordered signed eigenvalue array of any invariant direction Θ_n, the conditional matrix distribution is the Haar orbit of a real diagonal matrix with those eigenvalues and zeros. Indeed averaging by an independent Haar unitary preserves the joint law with the array, and constructs exactly that orbit. Even repeated eigenvalues cause no difficulty. Hence each Poisson direction can be sampled with its spectrum and an independent Haar frame/basis.

The spectral shape is independent of the radial amplitude by polar decomposition and stable homogeneity. No independence between positive and negative coordinates or among eigenvalues within the angular shape is needed. The asymmetry and potential α=1 logarithmic location shifts in the finite-dimensional characteristic exponent are all included by using the actual normalized triplet drift b_n explicitly.

## 3. Proof of convergence, with compensation controlled

Couple all n along a subsequence σ_n⇒σ as follows. First draw a Poisson process of amplitudes u with intensity α u^−1−αdu. Its countable atoms are enumerable (e.g. decreasing u; no ties a.s.). For each atom draw an independent copy of a Skorokhod coupling of shape laws σ_n⇒σ on compact metric K, so that the coupled shapes s_{j,n}→s_j almost surely in sup norm for each j. Independently assign Haar bases across atoms in each dimension. Cross-n Haar independence is permitted, not required. By the countable intersection, the shape convergence holds simultaneously for all atoms, a.s. The Poisson marking theorem gives the exact intensity at every n.

For η∈(0,1), define the finite raw amplitude truncation

    A_{n,η}=Σ_{u>η} uΘ_n.

Its difference from X_n in (1) is the compensated residual R_{n,η} over u≤η, minus the deterministic compensation D_{n,η} for η<u≤1. Specifically X_n=A_{n,η}+R_{n,η}−D_{n,η}. The Poisson L² isometry in the real Hilbert space of matrices gives

    E||R_{n,η}||_F² = α∫_0^η u^{1−α}du
                     = α η^{2−α}/(2−α),                  (4)

since each Θ_n has unit Frobenius norm. This holds with arbitrary asymmetry. For the deterministic compensation,

    D_{n,η} = α ∫_η^1 u^−αdu EΘ_n.

Invariance gives EΘ_n = (E Tr Θ_n/n) I, with |E Tr Θ_n|≤√n by Cauchy–Schwarz. Thus

    ||D_{n,η}||_op ≤ [α∫_η^1 u^−αdu]/√n →0                 (5)

for every FIXED η>0, including α=1. There is no interchange of η↓0 with this bound; take dimension limit first. The shift removed in defining X_n was canonical normalized drift, distinct from (5). Equations (4)–(5) control all discarded small amplitudes in operator norm in the iterated-probability sense.

For a fixed η>0 there are a.s. finitely many atoms u>η. At each such atom retain its K_0 largest positive and K_0 largest negative angular eigenvalues, or all if fewer. The rest have magnitude at most (K_0+1)^−1/2; hence the total operator-norm discrepancy between A_{n,η} and this shape-truncated sum is at most

    (K_0+1)^−1/2 Σ_{u>η}u,                                  (6)

a finite random variable for each η, tending a.s. to zero as K_0→∞ uniformly n. We use K_0 a positive integer, not the space K. For fixed η and K_0, the number of retained columns is at most 2K_0 times the finite Poisson number of large amplitude atoms. Conditional on their shapes and amplitudes, the retained frames across atoms are independent Haar with orthonormal columns. Their concatenated Gram matrix converges in probability to the identity (conditional finite rank; expected squared off-block entries 1/n). If a coordinate is exactly zero, it can be omitted; if a coordinate disappears in the limiting σ shape, its magnitude converges to zero and comparing with a padded list incurs only its small magnitude. Conditional rank bounded independently of n, and the Frobenius/operator-norm estimate or congruence min-max from parent §2 therefore implies that the retained sums' eigenvalue arrays converge to the finite ordered list of retained scalar values of limiting shapes. The sorting of both signed finite padded lists is continuous in their individual entries under sup norm: if two finite lists' matched entries differ by ≤δ, their ordered entries do too by the elementary count-threshold comparison. The magnitude bound for conditional finite amplitudes is finite a.s.; one can integrate conditional convergence by bounded convergence. These arguments do not require a fixed rank across n or absence of ties.

For the limiting ideal list with u>η, discarded shape coordinates have magnitude at most max_{u>η}u/(K_0+1)^{1/2}; adding them changes each padded sorted signed array by at most this quantity, since only values below that bound have been added. Thus for each fixed η, let n→∞ then K_0→∞ in (6). The raw finite-amplitude sum A_{n,η} converges in probability in the joint sup norm to the full sorted signed ideal list with u>η (potentially still countably many shape entries, but tending to zero). Finally adding ideal atoms u≤η changes every padded sorted value by at most η since p_i,q_i≤1. Apply Weyl's bound to the actual R_{n,η}−D_{n,η} error using (4)–(5), and let η↓0 after the n limit. This proves the asserted joint convergence in probability.

For local finiteness, any point with |x|>t>0 comes from an amplitude u>t, of which there are finitely many a.s. Each fixed shape has finitely many coordinates >t/u by its squared-sum bound. Hence all tails are locally finite including their endpoint at infinity; their maxima are finite because max u finite. For every deterministic t>0, no limiting ideal atom is exactly ±t a.s.: by Campbell for individual nonzero coordinates, continuous radial intensity assigns no atom to t/p_i or t/q_i, and countable union (or nonnegative integral of zero) suffices even when mean tail count is infinite. Sup convergence of c_0 arrays now yields convergence of signed tail counts at every fixed positive threshold, jointly, and hence point-process convergence (or continuous test functions via the same finite truncation). No finite expected count is needed. Equation (3) is Poisson avoidance of atoms for which u p_1>x or u q_1>y; integrate the radial intensity to get exactly the exponent. Nonzero marginal shape implies the parent count of its positive values above t grows as t↓0, hence infinitely many positive values overall a.s. Analogous for negative side. If σ=δ_0, (2) is identically zero; conversely if any nonzero angular law σ occurs subsequentially, its ideal max is positive by (3), so norm collapse impossible. Compactness proves the converse for the whole sequence and gives relative compactness of normalized spectrum array laws by the proved subsequential limits. This completes Theorem 1.

## 4. Poisson criterion even for infinite mean

For A={|x|>t}, or A=(t,∞), or A=(−∞,−t), define the finite integer M_A(u,p,q) counting one atom's eigenvalue entries in A. Each M_A is finite by square summability. Only u>t can contribute, so the number of contributing parent atoms is a finite-rate Poisson process. For z∈[0,1],

    E z^{Ξ_σ(A)} = exp[−∫(1−z^{M_A}) dΛ],                 (7)

where Λ=α u^−1−αdu σ(dp,dq). All integrals here finite, even if the count expectation is infinite. If Ξ_σ(A) were Poisson with parameter λ, its probability at zero implies λ=Λ(M_A≥1). For any 0<z<1, 1−z^{M_A}≥(1−z)1_{M_A≥1}, strict when M_A≥2. Formula (7) agrees with the Poisson PGF only if Λ(M_A≥2)=0. If with positive σ-probability two nonzero signed coordinates occur, take any fixed t>0 and choose u sufficiently large to place both corresponding signed entries in A={|x|>t}; for every such shape the radial intensity of this u range is strictly positive. Hence Λ(M_A≥2)>0. The same argument for positive A detects two positive coordinates; negative analog. Conversely if at most one relevant coordinate occurs σ-a.s., the associated point process is the pushforward of the marked parent Poisson process under that one signed coordinate, ignoring zero; ordinary Poisson follows from its Laplace functional. Intensity of a rank-one pushforward is diffuse by continuous radial measure; degenerate zero process included. These equivalences do not assume finite mean of a multi-entry cluster. Indeed for arbitrary shapes, expected count in positive tail is t^−α EΣ p_i^α (possibly infinite), by Tonelli; almost sure finite tails still hold. Consequently an arbitrary limit angular law need not support source mean-density unfolding at this scale without further uniform-integrability hypotheses.

## 5. Every angular law attainable, even by strictly stable arrays

Fix any probability σ on K. For each draw (p,q) from σ, construct a deterministic Frobenius-unit, trace-zero diagonal angular shape in dimension n approximating it in the signed sup topology. We need to accommodate escaped squared mass as well as a nonzero trace of the visible coordinates, particularly to avoid a possible α=1 location shift.

Take m=⌊√n⌋, n large enough that N=n−2m≥2. Let a be the 2m-vector (p_1,...,p_m,−q_1,...,−q_m), with squared norm A≤1 and sum s. Cauchy gives |s|²≤2m. Choose ε_n=4m/N (for n sufficiently large this <1) and scale retained vector by √(1−ε_n). Its sum becomes s'=√(1−ε_n)s, its remaining squared-mass budget B=1−(1−ε_n)A≥ε_n. Then s'^2/N≤2m/N≤B/2. Fill N remaining signed entries with vector b having

    Σ_j b_j=−s',  Σ_j b_j²=B.

Explicitly b_j=−s'/N + t w_j, where w=(w_1,...,w_N) has sum 0, norm1 and max |w_j|≤√(2/N); one can take equal positive/negative entries on N if N even, or on N−1 coordinates and a zero if odd. Set t=√(B−s'^2/N), which is real. Then ||b||_∞≤√(2m)/N+√(2/N)→0 uniformly over K. The full vector has squared norm exactly1 and sum0, and its sorted positive and negative magnitude arrays converge uniformly to (p,q): the omitted original coordinates ≤(m+1)^−1/2, the retained scale change tends to zero, and inserting the filler coordinates changes any sorted value by at most their max magnitude. The map is measurable (finite coordinate operations and sorting).

Use the resultant random normalized trace-zero diagonal shape, independently Haar-conjugated, as angular probability μ_n. By construction its signed angular law σ_n⇒σ (in fact use the same parent draw for uniform deterministic sup error). Invariance and tracezero give EΘ_n=0. Define the stable matrix via (1) with zero drift. Despite arbitrary asymmetry, its logarithmic characteristic exponent can be written without a linear compensation term after angular averaging:

    ψ_n(T)=α∫_0^∞ u^−1−α [E exp(iu Tr(TΘ_n))−1]du.

Near zero the bracket is O(u²) because EΘ_n=0 and Θ_n bounded; at infinity bounded. A positive scale t in T is removed by substituting v=tu, giving ψ_n(tT)=t^α ψ_n(T), for ALL 0<α<2, including exactly α=1. Hence the matrix is strictly α-stable, not merely stable modulo a shift. The Lévy measure's angular mass is 1, so canonical Frobenius scale a_n=1, and drift zero in (1). Deterministic rescalings realize any desired a_n>0 if wanted, with canonical drift then chosen correctly. If σ is sign-symmetric, choose the above approximate shape law, then independently apply a fair common sign; its limiting law stays σ, the finite law becomes symmetric, and tracezero and Frobenius norm are unaltered. For finitely many small n choose any nonzero traceless shape when n≥2 (n=1 can simply choose a symmetric scalar stable variable). This establishes attainability in every case.

The theorem describes the image class of laws (2), not a one-to-one parametrization: radial multiplication and angular scale may be indistinguishable from the limit. It does not assert all such processes are nondegenerate in both signs, nor that every stable array has a unique angular limit. It says every limit at this precisely defined scale is of this form, and every such form occurs, including stable arrays for which all extremes vanish at the canonical scale.

## 6. Source scope and priority

Kieburg–Monteleone arXiv:2103.00817v1 https://arxiv.org/pdf/2103.00817 §5 Conj.2 p27 states the universal Poisson prediction for invariant stable matrices when extreme scale is separated from bulk, with actual finite-dimensional stability discussed in §4. This general classification explains why a rank-one condition on the *limiting Lévy angular extremal shape* rather than invariance and stability alone suffices at the canonical normalization; the parent supplies the explicit smooth separated-bulk negative example and source-unfolded gaps. The present note does not replace source fine mesoscopic questions or claim arbitrary actual eigenvalue scaling can be identified from canonical norm when the angular law collapses. The arbitrary-angular constructive converse extends beyond the finite-rank examples, including signed and asymmetric cluster shapes and limiting angular squared norm <1.

Direct Kieburg–Zhang arXiv:2110.14877v3 (2024), Theorem 2 and §4 Single-orbital Eqs.(4.43)–(4.48), mixtures Eq.(4.49) and Prop.20, already classify finite-dimensional invariant stable laws via spectral measures and domains of attraction; this article does not claim novelty for that representation. Their introduction explicitly identifies large-dimension double scaling as complicating local tail classification. Classical Bercovici–Pata invariant matrix models via rank-one Lévy orbits (arXiv:math/0406082, Cabanal-Duvillard) and standard finite-rank deformation asymptotics are prior as credited in parent. Our precise additional theorem is the complete normalized extreme spectral limit and possible cluster laws for arbitrary angular arrays, derived from compactness, finite visible rank, and the vanishing scalar compensation. A conventional indexed and specialist-title/author screen at parent found no matching extreme classification; this larger scope remains provisionally novel after two independent cold mathematical and source audits. No external peer review.
