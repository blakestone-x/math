# Infinite-support integral-difference collision operators: exact full and essential spectrum, rigorous truncation condensation

Candidate 27 December 2026. Independent mathematical and priority audits required. No public edits or external acceptance/priority claim.

## 1. Exact source and scope

Yuri B. Melnikov, *Spectral analysis for a class of integral-difference operators: known facts, new results, and open problems*, Discrete Dynamics in Nature and Society 2004:1,221–249, DOI10.1155/S1026022604401022, direct PDF https://pdfs.semanticscholar.org/1ec2/19abb508ee019a946e396c5514b64b22ce30.pdf . Eq(1.1) defines
  K_φ u(x)=∫_R [u(x)φ(y)−u(y)φ(x)]/|x−y| dy
in unweighted L²(dx). φ nonnegative normalized equilibrium distribution. §2 discusses reversible weighted L²(dx/φ). Theorem3.4 establishes positive semiaxis spectrum for compact support φ uniformly positive on its supporting interval: outside support a multiplication continuum, plus discrete restricted interval spectrum. §4 Eq(4.1)–(4.3) uses truncated Gaussian on [-a,a], normalized by erf, and Theorem4.1, with mandatory prior Melnikov JMP42 (2001),1900–1906 DOI10.1063/1.1354643, proves arbitrarily many eigenvalues close to zero as a→∞. §5 pp247–248 lines2811–2824 explicitly raises unknown spectrum of the infinite-support Gaussian collision operator and asks whether truncated discrete spectrum condenses into a continuous one, also asks infinite-support reference-operator approach. We establish exact full and Fredholm-essential spectra in both realizations and divergent multiplicity in every nonempty positive spectral window of truncations. We also supply strong resolvent convergence under the natural reversible unitary embedding. This is **not** a proof of absence of positive embedded eigenvalues, pure absolute continuity, or spectral-type decomposition. Thus answer is exact spectral-set and condensation in interval-count/essential-spectrum sense; source wording about continuous spectral TYPE interpreted strictly remains open.

Further prior: Melnikov 1997 LMP42,379–387 and 1998 erratum; 1999 finite-interval operator spectral comparisons; 2001 truncated near-zero theorem credited as above. Melnikov 2016 *New spectral estimations for a class of integral-difference operators and generalisation to higher dimensions*, JMP abstract explicitly finite-domain quadratic forms and related matrices; no exact infinite-support theorem identified. Direct conventional searches for Gaussian infinite-support essential spectrum, title/DOI and later author papers yielded these, no matching full result. Live repository exact source DOI search returned empty. Indexed specialty-domain queries no matching result, not exhaustive. No bypass of inaccessible full papers. The self-adjoint form, logarithmic Fourier symbol and Weyl criterion are classical mechanisms, not first claims.

## 2. Statement

Let φ∈C^∞(R) be strictly positive, normalized ∫φ=1, with φ, φ' and (√φ)' bounded and φ(x)→0 as |x|→∞. For example all smooth positive Gaussian, exponential-type and many algebraic tails satisfy these hypotheses; bounded φ'' and positive integrable smooth φ imply the needed bounded derivative of sqrt by the usual nonnegative-function derivative inequality when φ'' is globally bounded. Set a=√φ. Work with complex Hilbert spaces.

Define original collision expression on C_c^∞(R) in L²(dx), and also in H_φ=L²(dx/φ) on C_c^∞. Let K be its closure in L²(dx); let K_rev be its closure in H_φ. Then:
1. Both closures exist; K_rev is self-adjoint nonnegative (in fact expression essentially self-adjoint on this core), K closed densely defined. Exact spectra
  σ(K)=σ_ess,Fredholm(K)=[0,∞),
  σ(K_rev)=σ_ess(K_rev)=[0,∞).
Every λ≥0 admits a normalized singular Weyl sequence of compactly supported smooth functions in each realization. There are no isolated spectral points in either. The reversible kernel is exactly span φ. In particular zero is an embedded equilibrium eigenvalue and there is no positive spectral gap. No spectrum-type assertion for λ>0.
2. On [-R,R], let φ_R=φ/M_R, M_R=∫_{−R}^R φ, and define K_R by integrating only over [-R,R], on H_R=L²([-R,R],dx/φ_R), the nonnegative self-adjoint realization by its natural quadratic form. Its spectrum is discrete (compact resolvent). For every nonempty relatively open interval I⊂[0,∞) of positive length,
  N_R(I)=dim 1_I(K_R)H_R →∞ as R→∞.
This applies to the source normalized Gaussian and extends its prior near-zero concentration to EVERY positive window, not merely inclusion of some accumulation points.
3. In common L²(dx), conjugate K_R by multiplication φ_R^{-1/2} and extend by zero operator on the orthogonal outside space. These self-adjoint operators T_R^ext converge to the reversible conjugate T of K_rev in strong resolvent sense. Thus there is a rigorous regular strong-resolvent limit (not an operator-norm or fixed-index spectral convergence claim). This clarifies the topology behind the source's informal statement of no regular limit.
4. In the original unweighted realization, absence of nonreal and negative spectrum is proved despite the unbounded inverse of multiplication a. No inference of similarity by an unbounded inverse.

## 3. Exact reference logarithmic operator and bounded remainders

Let L on L²(dx) be the translation-invariant nonnegative self-adjoint Fourier multiplier with symbol
  m(ξ)=2∫_0^1 (1−cos(ξ t))/t dt.
On C_c^∞, Lf(x)=∫_{|x−y|<1}(f(x)−f(y))/|x−y| dy, by Fubini or symmetric cutoff. m smooth, even, m(0)=0, nondecreasing for ξ>0 since m'(ξ)=2(1−cos ξ)/ξ, strictly increasing overall, and
  m(ξ)=2log|ξ|+O(1) (|ξ|≥2), |m'(ξ)|≤4/|ξ| for ξ≠0.
Indeed substitute t→t/|ξ| and split ∫_0^{|ξ|} at 1, ∫_1^M cos t/t uniformly bounded by integration by parts. In particular m≤C log(2+|ξ|) and unbounded.

Define real diagonal q(x)=∫_{|x−y|<1}(φ(y)−φ(x))/|x−y| dy + ∫_{|x−y|≥1}φ(y)/|x−y|dy. It is bounded since |φ'|≤C in first term and total mass1 in second. Moreover q(x)→0: local integrand tends uniformly in x→∞ at each t≠0 by tail of φ and dominated by ||φ'||∞; far term split |y|≤R (distance→∞) and small φ mass tail, denominator≥1. Let F be integral operator kernel φ(x)1_{|x−y|≥1}/|x−y| and G kernel a(x)a(y)1_{|x−y|≥1}/|x−y|. Both Hilbert–Schmidt: ||F||²_HS=2∫φ²<∞, ||G||²_HS≤(∫φ)²=1. G symmetric selfadjoint. The original expression exactly
  K_0 u=φ L u+q u−F u                         (3.1)
on C_c^∞. No splitting of separately divergent whole-line pieces; local difference cancellation and far integrals each legitimate.

Unitary U:H_φ→L² given Uu=u/a. On C_c^∞ (preserved both ways by positive smooth a), transformed expression
  T_0 g=a L(a g)+q g−G g.                     (3.2)
Check local integral: a L(ag)=∫_{|t|<1}[φ(x)g(x)−a(x)a(y)g(y)]/|t|; adding q_local changes first factor to φ(y). Far q term and G give the remaining collision expression. Both transformed and original maps C_c^∞ into L²: q bounded, L applied smooth compact function in L², far HS. Subtract:
  K_0−T_0 = −a[L,a]+G−F =:C_0.              (3.3)
The local commutator a[L,a] has kernel a(x)(a(x)−a(y))1_{|x−y|<1}/|x−y|. Its square integral at most 2||(a)'||∞²∫a², hence HS. Thus C_0 extends to bounded compact operator on L², not necessarily symmetric. This compact reversible comparison is the key to full unweighted spectrum.

## 4. Self-adjoint domain, core and nonnegativity

Define S as the nonnegative self-adjoint operator associated to closed quadratic form
  s(g)=||L^{1/2}(a g)||², D(s)={g∈L²: ag∈D(L^{1/2})}.
The map L^{1/2} M_a is densely defined (contains C_c^∞), closed because M_a bounded and L^{1/2} closed. Thus form closed and S=(L^{1/2} M_a)^*(L^{1/2} M_a). On C_c^∞, Sg=a L(ag). Define T=S+q−G (bounded self-adjoint perturbation), self-adjoint D(T)=D(S).

We prove C_c^∞ is an OPERATOR core of S (hence T), not merely a form core. For bounded smooth cutoff θ with bounded gradient, multiplication θ preserves D(L^{1/2}) by the local difference form of L:
  ||L^{1/2}h||²=(1/2)∫∫_{|x−y|<1}|h(x)−h(y)|²/|x−y| dxdy.
This equality follows by Fourier Plancherel and Tonelli, all h∈L² allowing ∞; difference of θh estimate via product rule. Commutator [L,θ] bounded by Schur: kernel (θ(x)−θ(y))1_|t|<1/|t|, sign as defined, absolute integrals ≤2||θ'||∞. By polarization of local difference form (or distribution identity and density) we have for g,v in D(s)
  s(θg,v)−s(g,θv)=〈a[L,θ]a g,v〉
for real θ, using consistent complex inner product. To justify density needed for kernel calculation, smooth compact approximation in D(L^{1/2}) follows by first cutoff θ_R→1 with ||θ'_R||∞→0 and dominated convergence in difference energy, then convolution commuting Fourier multiplier, preserving compact support. Alternatively the difference integral gives the identity directly because its commutator kernel is bounded. Thus for g∈D(S), θg∈D(S) and S(θg)=θ Sg+a[L,θ]a g. Choose θ_R=1 on [-R,R], supported [-2R,2R], derivative O(1/R); then θ_R g→g and Sθ_R g→Sg in L².

For compactly supported g∈D(S), h=ag compactly supported in D(L^{1/2}); distribution Sg=a Lh (test against smooth compact functions in defining form). Since L is local-range integral, distribution Lh supported in support(h)+[-1,1]. On that compact interval a positive smooth bounded away from zero, so Lh∈L² by dividing Sg there. More formally Fourier symbol defines tempered distribution Lh and testing outside expanded support gives zero from form/local kernel. Hence h∈D(L) by Fourier criterion. Approximate h by compact smooth convolutions h_j with h_j→h and Lh_j→Lh in L²; supports in one fixed compact. Then g_j=h_j/a∈C_c^∞, and g_j→g, Sg_j=a Lh_j→Sg. Combining cutoffs and convolutions proves graph core.

For g∈C_c^∞ write f=g/a, then exact symmetrization of original integral gives
 <Tg,g> = (1/2)∫∫ φ(x)φ(y)|f(x)−f(y)|²/|x−y| dxdy ≥0.    (4.1)
Local cancellation by smooth compact g and a>0 on compact, far integrability, or positive-form Tonelli. Since operator core, T≥0. T_0 closure equals T, so K_rev=U^{-1}TU is self-adjoint nonnegative essentially self-adjoint on prescribed core. K_0=T_0+C_0 closes to K=T+C_0 on same domain, by equivalence of graph norms under bounded perturbation. This identifies actual original unweighted closure, not an arbitrary operator extension.

Reversible simple zero: approximate a by a θ_R∈C_c^∞. Form (4.1) becomes energy of θ_R, bounded by C/R since |θ_R(x)−θ_R(y)|²/|x−y|≤C/R using min(1,|x−y|/R). These approximate a in L², and energies→0. Closed nonnegative form of T (operator core is form core) implies a in form domain with zero energy, hence T a=0 (spectral theorem). Conversely any g∈ker T approximated in graph norm by g_j∈C_c^∞, energies→0; subsequence pointwise almost everywhere and Fatou in (4.1) shows g/a is constant a.e. on φ>0 because positive pair kernel. Thus ker T=span a and ker K_rev=span φ.

## 5. Singular Weyl sequences for every λ≥0

Let P=φ L+q (unclosed expression on smooth compact vectors); both K and T differ from φ L+q by bounded compact operators from §3. We build the same normalized smooth compact g_j in L² with weak g_j→0 and ||(φ L+q−λ)g_j||→0.

For λ=0 take translate of fixed normalized ψ∈C_c^∞ to x_j→+∞. L commutes translations and has finite range1 on compact test, so ||φ Lg_j||→0 by φ vanishing uniformly outside large intervals; q→0 similarly. For λ>0 take x_j→+∞, a_j=φ(x_j)>0→0 (here a_j is value of φ, not sqrt). Choose width δ_j=a_j² for j large and normalized ψ supported [-1,1]. Let k_j>0 uniquely with m(k_j)=λ/a_j; m monotone continuous and unbounded. Since m(ξ)=2log ξ+O(1), k_j grows exponentially in 1/a_j, so k_jδ_j→∞. Define
 g_j(x)=δ_j^−1/2 ψ((x−x_j)/δ_j) exp(i k_j x).
Unit norms, supports escape, weak→0. Lipschitz φ yields on support |φ(x)−a_j|≤||φ'||∞δ_j, so
 ||(φ m(k_j)−λ)g_j||≤λ||φ'||∞ δ_j/a_j→0.
Key normalized error, Fourier Plancherel:
 ||L g_j−m(k_j)g_j||² = ∫|m(k_j+ζ/δ_j)−m(k_j)|² |ψhat(ζ)|² dζ .
For |ζ|≤k_jδ_j/2, derivative bound gives difference ≤8|ζ|/(k_jδ_j)→0 in L² against rapidly decaying ψhat. For larger |ζ|, both symbols bounded in sum by C[log(2+k_j)+log(2+δ_j^−1)+log(2+|ζ|)]. Tail integral tends0 by rapid polynomial decay of ψhat and k_jδ_j exponentially large, log k_j=O(a_j^−1), log δ_j^−1=O(|log a_j|). Thus error→0. Multiplication φ bounded and q→0 on support, proving residual for φL+q. All compact remainders send weakly null g_j to norm0. Therefore T and K singular Weyl sequences same g_j (under U^-1, weighted packet a g_j∈C_c^∞). For selfadjoint T≥0, Weyl criterion gives σ(T)=σ_ess(T)=[0,∞). For closed K, these sequences imply K−λ cannot be Fredholm: on complement finite-dimensional kernel a closed range operator bounded below in graph norm (closed range and inverse bounded); weak-null unit sequence cannot retain component in finite kernel, contradiction. Alternatively compact perturbation invariance of Fredholm essential spectrum directly from K=T+C_0. Thus σ_ess,Fredholm(K)=[0,∞), no inference yet about nonreal or negative isolated spectrum.

## 6. Exact original unweighted spectrum: eliminate possible nonreal/negative eigenvalues by adjoint intertwining

For z∉[0,∞), T−z invertible and
 K−z=[I+C_0(T−z)^−1](T−z)
is Fredholm index0 because C_0 compact. Need to exclude its adjoint kernel; cannot simply invoke unbounded similarity. The bounded multiplication M_a has dense range and zero kernel, and on core C_c^∞, exact collision expressions give
 K(M_a g)=M_a T g.                            (6.1)
Here M_a g lies in C_c^∞ and T g∈L²; identity pointwise/in L². Let v∈D(K*) satisfy K*v=bar z v. For every compact smooth g, pairing (6.1) with v gives
 〈Tg,M_a v〉=〈K(M_ag),v〉=〈g,bar z M_a v〉
with inner product linear in first variable (equivalently translate conventions). Since C_c^∞ is an operator core of T, this relation extends all g∈D(T), hence M_a v∈D(T*)=D(T) and T(M_a v)=bar z M_a v. Nonnegative T has no such eigenvalue, so M_a v=0; strict positivity a implies v=0. Fredholm index0 then both kernel and cokernel vanish, closed range all, bounded inverse by closed graph. Thus z in resolvent of K. This argument also establishes bounded intertwining on full T domain via core and closedness of K if needed; no inverse multiplier needed. Together with §5, full σ(K)=[0,∞) exactly. Zero original equilibrium eigenvector φ follows by taking g=a in extended intertwining, but claim only weighted simplicity. All λ essential, no discrete isolated spectrum. No claim on embedded positive eigenvalues or absolutely continuous density.

## 7. Every positive truncation window diverges; strong resolvent convergence

For source's finite interval let φ_R=φ/M_R, M_R→1. Conjugated finite T_R on L²([-R,R]) via U_Ru=u/√φ_R nonnegative by corresponding pair form. The compact-resolvent assertion follows from source Theorem3.4 (φ_R smooth positive bounded away from zero on interval) or directly: on [-R,R], weighted form in f=u/φ_R is comparable from below to constant-density pair-energy on finite interval, and weighted norm equivalent to L². Constant-density interval logarithmic difference form has Legendre eigenfunctions, eigenvalues growing like log n, source §3.1 known; hence compact form embedding and compact resolvent. We use this only for fixed R, no uniform positive φ_R lower bound as R∞. Smooth compact supported interior functions g belong to T_R operator domain: pair form integration yields explicit L² expression against all domain tests by Fubini/cutoff, local cancellation for g/a and far integrability, or the fixed interval source result on smooth functions. Truncation endpoints not crossed by test.

For fixed compact test g⊂[-R,R] and R large with dist(supp g, outside)>1, transformed expressions yield exact relation on [-R,R]:
 T_R g= M_R^−1[(Tg)|_{[-R,R]}−q_R^out g], 
 q_R^out(x)=∫_{|y|>R}φ(y)/|x−y|dy on support.
Because g vanishes outside and density normalization scales both local/far terms by 1/M_R, no offdiagonal missing component inside. q_R^out sup on fixed compact→0 (distance and mass). Extending T_R by zero operator on outside L² gives T_R^ext g→Tg in L²(R): coefficient M_R→1, projection of Tg tails vanish, q_out term→0. All operators nonnegative selfadjoint. For every core g∈C_c^∞, resolvent identity at i applied to (T+i)g and T_R^ext g→Tg, uniformly bounded resolvents, gives (T_R^ext+i)^−1(T+i)g→g. The set (T+i)C_c^∞ dense by graph core, so strong resolvent convergence. This is a legitimate strong-resolvent topology on common reversible space with outside zero extension; does not assert operator-norm or unweighted strong resolvent.

To prove divergent eigenvalue counts, let I be any nonempty relatively open interval of positive length in [0,∞); select λ>0 with [λ−η,λ+η]⊂I for η>0. Given any integer N, choose N pairwise disjointly supported normalized g_i from §5 for λ so that ||(T−λ)g_i||≤η/(4√N), their supports all compact. Disjoint supports possible because packets escape. For any vector g=Σc_i g_i, orthonormality and Cauchy–Schwarz give ||(T−λ)g||≤η||g||/4. For all sufficiently large R containing these finite supports, convergence of T_R^ext g_i→Tg_i permits each residual ≤η/(2√N); thus uniformly on their N-dimensional span
 ||(T_R−λ)g||≤η||g||/2.
If spectral subspace of T_R for I had dimension<N, choose nonzero g in span orthogonal to it. Spectral theorem implies ||(T_R−λ)g||≥η||g||, contradiction. Therefore N_R(I)≥N for every sufficiently large R, proving divergence (finite counts for bounded I by compact resolvent, for unbounded trivial infinite). This is stronger than source prior zero-concentration and gives rigorous all-window spectral condensation. It is not pointwise convergence of each kth eigenvalue to λ>0, nor assertion no nonzero atomic spectral mass in limiting operator.

## 8. Limitations

Reference operator L is the finite-range logarithmic nonlocal Fourier multiplier, with local degenerating coefficient; using it plus compact Hilbert–Schmidt corrections gives the precise all-spectrum result for all smooth positive decaying densities as specified, including Gaussian. Domain/core and Fredholm proof explicit. Spectral membership/essential spectral set and interval counts proved, but positive spectral-type classification (pure continuous versus embedded point/mixed) remains unresolved and must NOT be credited as solved. No result for discontinuous φ or zeros of φ in support, infinite measure, original Prigogine microscopic full dynamics, or hardware. Direct primary already credited 2001 truncation and compact support, priority provisional.
