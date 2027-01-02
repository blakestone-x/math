# Exact localization and postselected projective universality of every pure odd-prime magic state

January 2, 2027.

## Abstract

For every odd prime p and every pure nonstabilizer vector on any fixed number of p-level systems, a single copy has a nonzero Clifford-and-computational-projection branch yielding a pure nonstabilizer vector on one p-level system. A finite number of copies in turn implements an invertible diagonal filter of unequal singular values, including its projective inverse by a finite Clifford circuit. On an arbitrary fixed output register, the group of accessible invertible projective filters is Zariski dense in PGL over C. In fact it is dense in the ordinary matrix topology as well. Thus postselected state preparation from the resource is dense in every fixed pure-state space. This does not assert a uniform success probability, efficient resource cost, exact preparation of arbitrary targets, deterministic gate synthesis, or universality from mixed-state magic. As a separate conditional application, we remove the gadget-density hypothesis in Rajvardhan's prime-qudit exponential exact stabilizer-rank bridge, retaining the reported OpenAI Euclidean tensor-spectral framework as an explicit hypothesis (and the cited prime-qudit stabilizer normal-form platform). A finite algebraic gadget cover followed by a multilinear feature-space argument gives a uniform prime-dependent exponential lower bound even for heterogeneous products of arbitrary pure nonstabilizer states on varying finite registers. The localization, filter, and density proofs themselves are independent of that framework.

## 1. Setting and statement

Fix an odd prime p, write \(\omega=e^{2\pi i/p}\), and let \(\mathcal H_m=(\mathbb C^p)^{\otimes m}\). A pure stabilizer vector is a nonzero vector on a pure stabilizer ray, where overall scalar is irrelevant. The computational basis is labelled by \(\mathbb F_p^m\). We use Clifford unitaries, computational basis stabilizer ancillas, computational projections with specified outcomes and deletion of the measured systems. This is a subset of finite postselected stabilizer operations. All specified successful branches must have positive probability on the inputs at issue. Equivalently, a branch is a linear map applied before normalization. We freely use affine linear changes of computational coordinates, one-dimensional Fourier Clifford unitaries, and quadratic diagonal phases. These preserve the standard Weyl group; for example an invertible linear map M sends displacement X_h to X_{Mh} and modulation Z_z to Z_{M^{-T}z}; multiplication by the phase \(\omega^{Q(x)}\) with polynomial Q of degree at most two sends every displacement to a displacement times a modulation and scalar.

A single-qudit pure stabilizer ray has either singleton computational support or full support with amplitudes proportional to \(\omega^{a t^2+b t}\). Indeed the stabilizing Weyl line is either the modulation line, giving a computational eigenvector, or contains a Weyl with nonzero displacement, giving a recurrence around the complete prime cycle whose solution is a quadratic phase. Conversely these rays are obtained by diagonal quadratic Clifford unitaries from a uniform vector or are computational basis rays. We will use only this one-qudit characterization in the proof of localization.

**Theorem 1 (single-copy exact localization).** If \(0\ne |\psi\rangle\in\mathcal H_m\) is not a pure stabilizer ray, there exist a Clifford unitary U and a computational outcome on m−1 of the output qudits such that its projected, nonzero one-qudit vector is not a stabilizer ray.

**Theorem 2 (postselected projective universality).** Fix any such \(\psi\). For every r≥1 there is a group G of physically implementable projective invertible filters on \(\mathcal H_r\), using finitely many fresh copies of \(\psi\) per element and positive-probability stabilizer branches, whose Zariski closure in \(\mathrm{PGL}_{p^r}(\mathbb C)\) is the whole projective group. Its ordinary topological closure is also the whole group. In particular, any desired invertible operator can be approximated projectively, and any prescribed pure state on r qudits can be approximated in state norm up to phase.

## 2. Exact localization in every odd prime

Suppose contrariwise that every branch in Theorem 1 is zero or a stabilizer ray. For any Clifford-transformed computational amplitude function f, restriction to any affine line \(x+t h\) with h nonzero is then zero, singleton supported, or a full-support constant-modulus quadratic phase in t. This is because an affine linear invertible coordinate map takes the line to a computational fiber with one free coordinate; postselect the other coordinates. In particular, if any two amplitudes of f are nonzero, the entire line between them is nonzero, and their ratio is a pth root of unity. In the last assertion the ratio may be taken in either order: the common scalar of the one-dimensional stabilizer ray cancels.

Apply this first to the original amplitude function. Its nonempty support S is affine. To check this directly translate a point of S to zero. Every scalar multiple of a nonzero point belongs to S by the line through zero. If x,y∈S are distinct, their midpoint belongs to S and its double belongs to S (p odd); thus x+y∈S. Equality of x,y gives the same conclusion by scalar closure. Hence the translated support is a linear subspace. All nonzero amplitudes have the same magnitude and lie in one fixed scalar multiple of the group of pth roots; this follows by applying the line condition to pairs of nonzero points.

An affine linear computational Clifford change therefore reduces the state to a tensor product of fixed computational zero coordinates and a function of the form
\[
                 f(x)=c\,\omega^{g(x)},\qquad x\in\mathbb F_p^s,\qquad c\ne0,               (1)
\]
with g taking values in \(\mathbb F_p\). If s=0 the state is already stabilizer. Otherwise, every affine line restriction of g has degree at most two as a function of its parameter t, since its amplitudes agree with a quadratic phase up to a constant pth root (compare their values at t=0). The same line test remains available after a partial Fourier transform of (1), leaving the fixed coordinates intact.

### 2.1 Degree test for p≥5

Every function on \(\mathbb F_p^s\) has a unique reduced polynomial
\[
 g(x)=\sum_{0\le\alpha_i\le p-1} c_\alpha x^\alpha.
\]
The uniqueness follows from the elementary one-variable root bound for degrees at most p−1, iterated in the coordinates; existence follows by dimension or interpolation. Substitute \(x+t h\) and reduce the power of t in the unique function representative of degree at most p−1 using \(t^p=t\). The coefficient of \(t^3\) must vanish for all x,h, including h=0. It is itself reduced in x,h, because the binomial expansion of a term \(x^\alpha\) uses monomials \(x^{\alpha-\beta}h^\beta\). If some \(c_\alpha\ne0\) with \(|\alpha|\ge3\), select \(\beta\le\alpha\) with \(|\beta|=3\). This produces the monomial
\[
       c_\alpha{\alpha\choose\beta} x^{\alpha-\beta}h^\beta
\]
in that coefficient. It is nonzero modulo p, as every individual \(\alpha_i<p\). No other binomial term can have the same pair of monomial exponents in x and h: those exponents determine both \(\alpha\) and \(\beta\). Reduction of higher powers of t does not affect this uniqueness. As p≥5, t³ is an independent reduced monomial of degree above two. This contradicts the identically zero coefficient and proves that g has total degree at most two.

### 2.2 The exceptional prime p=3

The line-phase test alone cannot control degree here, since every function of a single element of \(\mathbb F_3\) has degree at most two. Fix any nonzero direction h and choose linear coordinates \((t,y)\) along h and complementary directions. In these coordinates uniquely write
\[
                 g(t,y)=a(y)t^2+b(y)t+c(y),\qquad a,b,c:\mathbb F_3^{s-1}\to\mathbb F_3.
\]
Apply the normalized Fourier transform on t, a Clifford. Its entries, up to the original common factor, are
\[
                  3^{-1/2}\sum_{t\in\mathbb F_3}
                    \omega^{a(y)t^2+(b(y)+z)t+c(y)}.
\]
If a=0, exactly one z entry is nonzero, of modulus \(\sqrt3\). If a≠0, completing the square gives
\[
                 i\,\epsilon(a(y))\,
                   \omega^{c(y)-(b(y)+z)^2/(4a(y))},
 \qquad \epsilon(1)=1,\quad \epsilon(-1)=-1.
\]
Indeed \((1+2\omega)/\sqrt3=i\), and its conjugate is \(-i\). Every entry in such a fiber has modulus one. If some y has a(y)=0 while another has nonzero a, two nonzero amplitudes of the transformed state have different moduli, violating the line condition for this Clifford-transformed state. If all a(y)≠0 but a varies between 1 and −1, amplitudes in those fibers have ratio a minus sign times a cube root, not itself a cube root, again contradicting the line condition. Thus a(y) is constant (including the possibility of constant zero).

It follows that the t² coefficient in the reduced polynomial function \(g(x+t h)\) is independent of x, for each nonzero h. Translation of the starting point along the direction changes only the lower terms because a(y) is constant. The assertion also holds for h=0 with coefficient zero. Write the same globally reduced polynomial representation of g as above. If some \(c_\alpha\ne0\) has \(|\alpha|\ge3\), choose \(\beta\le\alpha\) with \(|\beta|=2\). The monomial \(x^{\alpha-\beta}h^\beta\) appears in the reduced t² coefficient with nonzero binomial coefficient and depends nontrivially on x. Exactly as in §2.1, it cannot cancel with another expansion term, even when all higher even t-powers are reduced to t². This contradicts the independence of x. Again g has total degree at most two.

Thus in either prime case the vector (1) is obtained from the uniform stabilizer state by a quadratic diagonal Clifford, with fixed computational zero ancillas. Inverting the earlier Clifford preserves stabilizerness. This proves Theorem 1. Notice that the argument uses only affine-coordinate projection and one-coordinate Fourier transforms after the original support reduction. In particular it has no continuity, genericity or nonzero-amplitude hypotheses on the original state.

## 3. Producing invertible nonunitary filters

By Theorem 1 it is enough to start with a pure single-qudit nonstabilizer vector. First choose a single-qudit stabilizer basis in which the probability distribution is not uniform. Such a basis exists: each of the p+1 one-dimensional Weyl lines furnishes an orthonormal eigenbasis. Their traceless diagonal subspaces are orthogonal and together span the traceless matrices. If all these basis distributions were uniform, the state density would be orthogonal to every traceless Weyl matrix and hence equal to I/p, contradicting purity. Applying the corresponding Clifford gives computational amplitudes \(v_i\) not all of equal modulus. There are at least two nonzero amplitudes, since a computational singleton is stabilizer.

For every integer N≥1, using N copies we can produce the nonzero vector with amplitudes \(v_i^N\). Start with one data qudit and N−1 further copies; subtract the data's computational coordinate from each other coordinate by controlled SUM gates and postselect each other coordinate to zero. This exact branch leaves the entrywise power, and its probability is positive as some \(v_i\ne0\). More generally entrywise products of several already produced vectors use exactly the same primitive.

Write \(M_0=\max_i|v_i|>0\), \(S=\{i:|v_i|=M_0\}\). This is a nonempty proper subset. There exists a sequence of arbitrarily large positive integers N along which the arguments of all nonzero \(v_i^N\) converge modulo \(2\pi\) to zero simultaneously. To see this, view the finitely many unit-modulus factors as one point in a compact torus, and take positive differences of powers approaching one another; for an infinite-order point arbitrarily close returns have unbounded exponents, while a finite-order point admits exact arbitrarily large returns. Equivalently the same fact follows by pigeonhole subdivision of the torus. Along this sequence the vectors \(M_0^{-N}(v_i^N)_i\) converge to the indicator of S, with all nonzero components of the prelimit powers having eventually pairwise arguments differing by less than \(\pi/2\).

The Fourier transform of the indicator of any nonempty proper subset of \(\mathbb F_p\) is nonzero at every frequency. At frequency zero it counts S; at nonzero frequency this follows from the minimal polynomial \(1+x+\cdots+x^{p-1}\) of a primitive pth root: the polynomial with 0/1 indicator coefficients and degree at most p−1 cannot be its scalar multiple, since S is nonempty proper. Therefore the Fourier transform of the produced entrywise powers eventually has all entries nonzero.

These entries do not all have equal modulus. In fact for all sufficiently large chosen N the real parts of the pair products of the original nonzero powered amplitudes are strictly positive. Since there are at least two such amplitudes,
\[
             \left|\sum_i v_i^N\right|^2>\sum_i |v_i^N|^2.
\]
By Parseval the squared modulus of the normalized Fourier coefficient at zero strictly exceeds the average squared modulus over all p Fourier coefficients. Select one such finite N, and call the resulting full-support unequal-modulus vector w.

Given any data vector \(\sum_i a_i |i\rangle\), take a fresh ancilla w, subtract the data coordinate from the ancilla coordinate, and postselect the ancilla to zero. The resulting unnormalized data vector is \(\sum_i w_i a_i |i\rangle\). Thus the diagonal operator \(D=\operatorname{diag}(w_i)\) is exactly implemented up to a nonzero common scalar. On a larger register the same local filter works on every entangled data vector by linearity. It is invertible (hence success is positive on every nonzero data vector) and is not proportional to a unitary.

Let X be the cyclic shift. Its cyclically conjugated filters satisfy
\[
                   \prod_{j=0}^{p-1} X^j D X^{-j}=
                                    \left(\prod_i w_i\right)I\ne0.
\]
Consequently the projective inverse of D is exactly implemented by the product of the remaining p−1 cyclic conjugates. The implementation uses finitely many copies of the original resource; no inverse amplitude preparation is required.

## 4. Zariski density and ordinary topological density

Fix a register with r qudits, N=p^r. Use one local filter D from §3 tensored with identities and all Clifford unitaries on the register. All their projective inverses are exactly accessible, so they generate a subgroup G of \(\mathrm{PGL}_N(\mathbb C)\) each of whose individual elements is an accessible filter of nonzero success on any nonzero data. The group is infinite: \(D^k\) has infinite projective order, since the ratio of two distinct singular-value magnitudes of this diagonal is not one and therefore no positive power can be scalar.

The conjugation action of the Clifford group on \(\mathfrak{sl}_N(\mathbb C)\) is irreducible. Here is the direct proof, without any classification of finite groups. Centered tensor Weyl matrices \(T_u\) have labels \(u\in\mathbb F_p^{2r}\) and multiplication \(T_uT_v=\omega^{[u,v]/2}T_{u+v}\) for the nondegenerate alternating form. The nontrivial labels form a basis of the complex traceless matrices. Conjugation by \(T_h\) multiplies \(T_u\) by \(\omega^{[h,u]}\), giving distinct characters for every label. Any complex invariant subspace for all Weyl conjugations decomposes into the character axes, by the Fourier projectors of the finite label group. The Clifford group induces all symplectic maps on labels (realizable by Clifford Fourier, quadratic-phase and linear-coordinate generators), and the symplectic action is transitive on nonzero labels by extension to a symplectic basis. A nonzero Clifford-invariant complex subspace therefore contains every nontrivial character axis.

The Zariski closure H of a subgroup of an algebraic group is an algebraic subgroup; multiplication and inversion are regular maps, and translating the closure first by original group elements and then by closure elements proves this property. Because G is infinite, H cannot be zero dimensional (a zero-dimensional complex algebraic variety of finite type is finite). Its Lie algebra is therefore nonzero in characteristic zero and is invariant under the Clifford adjoint action. By irreducibility it equals all \(\mathfrak{sl}_N(\mathbb C)\). Since PGL is connected, smooth and irreducible, an algebraic subgroup of full dimension is the entire PGL. This proves Zariski density.

For the stronger ordinary density claim enlarge the subgroup of generated filters to include every local diagonal produced by the same finite-copy construction and their inverses. The enlarged group retains every property above. We first construct a sequence of nonidentity elements approaching the identity. Take w from §3 and shift a maximal-modulus coordinate to zero. Form the full-support vector
\[
                           u_x=\prod_{a\in\mathbb F_p^\times} w_{a x}.
\]
This is exactly accessible by coordinate-scaling Clifford permutations of copies of w and entrywise multiplications. Its modulus has a unique maximum at x=0: there \(|u_0|=|w_0|^{p-1}\), whereas at any x≠0 the factors run over all nonzero indices, at least one of which has strictly smaller modulus. Use the preceding phase-return power construction on u; since the maximal set is now the singleton zero and the vector has full support, the normalized powered vector approaches \(|0\rangle\), and its Fourier transform approaches the uniform vector. The actual Fourier vectors have nonzero entries and unequal moduli for all sufficiently large chosen powers, by the same strict pair-product argument. Their injected diagonal filters therefore converge projectively to the identity, but are never the identity. Their inverses are also exact by the cyclic product identity.

Let \(H_{\mathrm{top}}\) denote the ordinary closure of the enlarged subgroup, a closed real Lie subgroup of \(\mathrm{PGL}_N(\mathbb C)\) by the closed subgroup theorem. It is not discrete, by the sequence just constructed, and hence has a nonzero real Lie algebra L in \(\mathfrak{sl}_N(\mathbb C)\). The Clifford adjoint action leaves L invariant. Let \(\mathcal V\) be the real vector space of traceless Hermitian matrices. Its complexification is the above irreducible complex Clifford module. Consequently \(\mathcal V\) is real irreducible, and its real commuting linear endomorphisms are exactly real scalars: a commuting endomorphism complexifies to a scalar by complex Schur's lemma, and that scalar must be real to preserve \(\mathcal V\).

As a real Clifford module \(\mathfrak{sl}_N(\mathbb C)=\mathcal V\oplus i\mathcal V\), a sum of two copies of this real irreducible. If L is nonzero proper, project it onto \(\mathcal V\) along \(i\mathcal V\). Either the projection is zero, giving \(L=i\mathcal V\), or its image is all \(\mathcal V\); its kernel is then either all \(i\mathcal V\), giving the entire space contrary to properness, or zero. In the latter case L is the graph of a commuting real map, hence \(L=c\mathcal V\) for some nonzero complex number c. Thus all nonzero proper possibilities have this form, including \(c=i\).

Because L is a real Lie algebra, \([cA,cB]=i c^2 C\) with \(C=-i[A,B]\) Hermitian traceless must lie in \(c\mathcal V\) for every Hermitian A,B. There are A,B with C≠0 when N≥2, so \(ic\) must be real. This forces \(c\mathcal V=i\mathcal V=\mathfrak{su}_N\). But L is invariant also under conjugation by the original invertible diagonal D which was not proportional to a unitary. Conjugation by such a matrix cannot preserve \(\mathfrak{su}_N\): if \(DAD^{-1}\) is skew-Hermitian for every traceless skew-Hermitian A, taking adjoints gives \(A D^*D=D^*D A\). The commutant of all these matrices is scalars (their complex span is the traceless matrices), implying \(D^*D\) scalar, a contradiction. The same argument applies when D is tensored with identities. Therefore L must be the entire real Lie algebra. A closed subgroup with full Lie algebra contains an open identity neighborhood, and PGL is connected as an ordinary Lie group, so \(H_{\mathrm{top}}=\mathrm{PGL}_N(\mathbb C)\).

Every element of the enlarged generating group is still a finite sequence of actual invertible filters with exactly accessible projective inverses. Its closure statement does not require a countably infinite circuit; for any finite desired precision one takes one finite word, with power preparations using finitely many copies. No efficiency or uniform success bound follows.

Projective invertible maps act transitively on nonzero rays, with a continuous orbit map in the ordinary topology. Thus applying accessible filters to a fixed computational zero state gives norm-dense projective state preparation. The corresponding ray set is also Zariski dense, either by ordinary density or by the morphism of algebraic varieties given by the orbit map. This completes Theorem 2.

## 5. Conditional application to exact stabilizer rank

For an unnormalized pure vector T, write \(\chi(T)\) for its exact stabilizer rank, the minimum number of scalar weighted stabilizer vectors summing to T; set \(\chi(0)=0\). The branch maps used here do not increase this rank: a Clifford sends each stabilizer vector to another, stabilizer ancillas preserve it, and a computational projection sends a stabilizer vector to zero or an unnormalized stabilizer vector on the retained sites. The last standard property follows directly by measuring its Pauli stabilizer: a commuting measured Pauli already has fixed eigenvalue if in the maximal stabilizer, and otherwise one replaces an anticommuting stabilizer generator by the observed Pauli, multiplying the others by appropriate powers to make them commute; the fixed measured factor then separates. Repeating yields the asserted monotonicity.

Rajvardhan [R] gives an explicit prime-p stabilizer-rank bridge assuming the reported Euclidean tensor spectral framework [O], its prime-qudit normal-form platform, and density of finite-copy postselected Clifford+magic gadgets; [R], §[T3] Star Gap and Proposition, proves density for selected qutrit orbits and the three-qubit W state. Theorem 2 discharges the density hypothesis for every fixed pure odd-prime multiqudit nonstabilizer resource, without requiring any generic position or algebraic restriction on that vector. The following corollary retains exactly the spectral and normal-form assumptions; we do not independently certify the reported spectral theorem.

For precise clarity let \(F\) be the reported Euclidean spectral point on equilateral tripartite tensors, normalized at the shared label of dimension 2 by F=2, on arbitrary local dimensions. We assume the following exact consequences of [O] and [R, §T3, Star Gap]:
* F is invariant under invertible local transformations and scalar factors, multiplicative under tensor products, unchanged by zero padding, and satisfies the ordinary sum inequality \(F(\sum_j T_j)\le\sum_jF(T_j)\).
* In the balanced tripartite space with h qudits per party every pure stabilizer tensor \(\sigma\) has \(F(\sigma)\le p^h\). This is the prime-qudit BFG normal-form consequence used in [R]. We retain the cited normal-form platform in this conditional application rather than claiming a new proof of that platform.
* For some finite h, there exists a tensor in that balanced space with F>p^h (the positive star gap transferred to prime dimensions by tensor powers and zero padding in [R]). The sublevel \(\{T:F(T)\le p^h\}\) is Zariski closed (equivalently the corresponding spectral-price sublevel).

These are stated precisely as hypotheses so that the deduction below is elementary and independent of interpretations of numerical evidence. No claim concerning approximate stabilizer rank is made.

**Corollary 3 (conditional exponential exact rank).** Under the three preceding spectral and normal-form consequences, for every fixed pure nonstabilizer \(\psi\in\mathcal H_m\) at every odd prime p,
\[
                       \chi(\psi^{\otimes k}) \ge p^{c_\psi k}
\]
for some \(c_\psi>0\) and all sufficiently large k. Together with the computational-basis upper bound this gives \(p^{\Theta(k)}\), with constants allowed to depend on the fixed resource.

Proof. In the balanced 3h-qudit register, Theorem 2 gives Zariski-dense projective preparation from arbitrary finite copies of \(\psi\), including stabilizer ancillas and computational postselection. Since F is scalar invariant and its sublevel is proper Zariski closed, there exists a fixed accessible vector \(T_0=G_0(\psi^{\otimes c_0})\) outside the sublevel, with finite positive integer c_0. If the preparation used no resource we could append a nonzero computational projection of one copy, but indeed the F inequality already rules out a stabilizer preparation. Ancillas and all branches may be included in the notation G_0. Set \(\alpha=F(T_0)/p^h>1\). A stabilizer decomposition of \(T_0^{\otimes M}\), grouped as balanced parties, consists of \(\chi(T_0^{\otimes M})\) stabilizer vectors each satisfying F≤p^{Mh}. By scalar invariance, subadditivity and multiplicativity,
\[
                 F(T_0)^M \le
                        \chi(T_0^{\otimes M})\,p^{Mh}.
\]
The tensor product branch \(G_0^{\otimes M}\) gives
\[
                  \chi(\psi^{\otimes M c_0})\ge
                        \chi(T_0^{\otimes M})\ge \alpha^M .
\]
For k not a multiple of c_0, project each excess resource factor onto any computational basis entry of \(\psi\) that is nonzero. This exact branch yields a scalar times \(\psi^{\otimes c_0 \lfloor k/c_0\rfloor}\). The same monotonicity gives \(\chi(\psi^{\otimes k})\ge\alpha^{\lfloor k/c_0\rfloor}\). E.g. for k≥2c_0 take \(c_\psi=(\log_p\alpha)/(2c_0)>0\). The upper bound \(p^{mk}\) follows by the computational-basis expansion. QED.

The only gadget-specific hypothesis of [R] has now been eliminated for odd primes. Corollary 3 remains conditional on the stated reported spectral and normal-form inputs, not a standalone unconditional rank result. For the qubit case, Liu–Zhou [LZ] already use this recently reported tensor geometry and cover even arbitrary heterogeneous pure nonstabilizer products, with single-copy localization credited there to Reichardt [Rei]. We do not claim novelty there. Our unconditional theorems apply only to p odd.

## References and scope

[R] Gemini 4 Hydrogen and Rajvardhan, *Exponential Exact Stabilizer Rank Lower Bounds for Prime-Dimensional Qudits and All Four Qutrit Magic Orbits*, November 2026 manuscript, immutable source https://raw.githubusercontent.com/rajvardhan270/qudit-stabilizer-rank/196b5314ca274c8240afba81e77c3255455433bd/release/paper.tex , actual §[T3], Theorem (Prime-Qudit Stabilizer Ceiling and Star Gap), Proposition (Postselected Clifford Zariski Density for selected qutrit orbits and W3), and Corollary. In that source the density and spectral axioms are explicitly distinguished from the Lean-formalized algebraic components. We credit the bridge and the selected-state gadget constructions.

[O] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, reported November 24, 2026 preprint, actual primary PDF https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf ; directly checked Lemma 2.1 (p. 9, arbitrary fixed threshold), and references to Theorem 1.1, Eq. (2.3), Lemma 2.1, Theorem 3.1(2), Corollary 3.4, and Theorem 5.3 are as given by [R]. We use only their stated consequences above as conditional hypotheses.

[LZ] Yinchen Liu and Huanyi Zhou, *Exponential lower bounds on exact stabilizer rank of magic states*, arXiv:2612.02236 (2026), https://arxiv.org/abs/2612.02236 . Actual Appendix A Proposition A.1 proves a stronger numerical heterogeneous qubit bound and explicitly credits single-copy localization to Reichardt's Appendix B. This earlier conditional qubit result motivates the exact distinction in our scope.

[Rei] Ben W. Reichardt, *Quantum universality from magic states distillation applied to CSS codes*, 2005, Appendix B, arXiv:quant-ph/0411036, https://arxiv.org/abs/quant-ph/0411036 (actual Appendix B directly read: qubit single-copy localization and pure-magic universality, also cited in [LZ, App. A]). No new qubit localization or universality claim.

[LR] F. Labib and V. Russo, *Stabilizer rank bounds for magic-state orbits*, arXiv:2605.28586, https://arxiv.org/abs/2605.28586 . Earlier qutrit orbit-specific injection constructions and lower/upper rank bounds.

[BFG] S. Bravyi, D. Fattal, and D. Gottesman, *GHZ extraction yield for multipartite stabilizer states*, J. Math. Phys. 47, 062106 (2006). The prime-qudit normal-form platform is used in [R]'s bridge.

[CAB] E. T. Campbell, H. Anwar, and D. E. Browne, *Magic-state distillation in all prime dimensions using quantum Reed–Muller codes*, Phys. Rev. X 2, 041021 (2012). Standard qudit state injection and universal gate constructions, not claimed here as original.

[SK] A. Sawicki and K. Karnas, *Universality of single-qudit gates*, Ann. Henri Poincaré 18, 3515–3552 (2017). General Lie-group universality criteria; the concrete Clifford irreducibility argument and existence of invertible accessible filters above are proved directly.

The ordinary-topology conclusion is about projectively normalized conditioned maps, not a trace-preserving universal channel with bounded failure probability. A finite gate that approximates a unitary projectively can be normalized on its successful branch; its success probability can nevertheless be very small and is not estimated. The distinction from mixed-state or noisy-resource distillation is essential.


## 6. Conditional exponent uniform over the entire odd-prime pure-magic class

The arbitrary-sublevel form of the cited spectral closure input [O, Lemma 2.1, as stated in R] also yields a uniform exponent. Here assume that \(\{T:F(T)\le B\}\), including 0, is Zariski closed for every fixed real B>0 in each finite tensor space, not merely at the particular stabilizer ceiling. This is the form quoted in [R, §T3]. For a fixed odd prime p, choose one balanced witness size h from §5 and a constant
\[
                       p^h<B<F(T_{\star})
\]
using the same star-gap witness. Put \(\alpha=B/p^h>1\).

**Corollary 4 (conditional uniform exact-rank exponent).** Under these spectral and normal-form hypotheses there exist constants \(\gamma_p>0\) and \(k_p<\infty\), depending only on the prime (and on the fixed spectral witness), such that for every finite m≥1, every pure nonstabilizer \(\psi\in\mathcal H_m\), and every k≥k_p,
\[
                         \chi(\psi^{\otimes k})\ge p^{\gamma_p k}.
\]
In particular the exponent and lower cutoff are independent of the state and even of the number of qudits in a resource copy; proximity of the resource to the finite stabilizer-ray set does not weaken this exact-rank conclusion. This is not an approximate-rank or bounded-success statement.

Proof. It suffices by Theorem 1 to obtain the uniform estimate for single-qudit nonstabilizer inputs v: the localization branch applied to each of k independent copies gives \(v^{\otimes k}\) from \(\psi^{\otimes k}\) without increasing rank. Work on the projective variety \(\mathbb P^{p-1}(\mathbb C)\) of single-qudit input rays. The subset M of nonstabilizer rays is open in the Zariski topology, since its complement is a finite set of closed points.

For each finite postselected stabilizer branch G from c≥1 input qudits to the fixed 3h output qudits (including fixed stabilizer ancillas as necessary), consider the homogeneous polynomial map
\[
                  v\longmapsto G(v^{\otimes c}).
\]
Because the F-sublevel at B is a Zariski-closed cone, including zero, its preimage is a Zariski-closed homogeneous cone. Its projectivization is closed in \(\mathbb P^{p-1}\). Therefore the set \(U_G=\{[v]: F(G(v^{\otimes c}))>B\}\) is Zariski open. It is contained in M by stabilizer branch preservation and the ceiling \(p^h<B\). The union of all these \(U_G\) equals M, because Theorem 2 gives Zariski-dense accessible preparations from each v∈M and the sublevel at B is proper. The possibility of the polynomial map vanishing on some input is harmless: such inputs belong to the closed bad set.

Every open subset of a Noetherian topological space is quasi-compact, and complex projective space is Noetherian by the Hilbert basis theorem. Thus there are a finite number of gadgets \(G_1,\ldots,G_J\) whose open sets cover M. Let C≥1 be the maximum of their finite copy counts. For any v∈M, at least one selected gadget produces a nonzero tensor \(T_v\) with \(F(T_v)>B\), using some \(1\le c(v)\le C\). Repeating the rank argument of §5 yields
\[
                  \chi(v^{\otimes k})\ge
                        \alpha^{\lfloor k/c(v)\rfloor}
                        \ge\alpha^{\lfloor k/C\rfloor}.
\]
For k≥2C take \(\gamma_p=(\log_p\alpha)/(2C)>0\) and \(k_p=2C\). The same proof gives the result for arbitrary finite m by the exact localization already noted. The proof provides no computable numerical value of C from the stated spectral hypotheses, and no guarantee that a specific gadget works with a success probability bounded below over M. QED.

The uniformity is possible precisely because exact tensor rank concerns algebraic decompositions: a Zariski-open cover can be finite even though states can approach stabilizer rays in norm. No corresponding assertion about the number of near-stabilizer approximate resources is implied. The following separate section supplies the additional argument necessary for products of different resources; the finite cover alone does not establish that conclusion.

## 7. Conditional heterogeneous products with one copy per resource

The same hypotheses imply a uniform rank exponent even when all resource states differ. This follows from an elementary finite-dimensional multilinearity argument, rather than a repeated-state preparation hypothesis.

**Theorem 5 (conditional heterogeneous exponential exact rank).** Under the spectral and normal-form hypotheses of §§5–6, for each odd prime p there are constants \(\delta_p>0\) and \(n_p<\infty\), depending only on p and the chosen spectral witness, such that for any n≥n_p and any pure nonstabilizer vectors \(\psi_1,\ldots,\psi_n\), each on an arbitrary finite positive number of p-level systems,
\[
                      \chi\left(\bigotimes_{j=1}^n\psi_j\right)\ge p^{\delta_p n}.
\]
No two resources need coincide. The constants are not numerical because the spectral inputs and the finite homogeneous polynomial tests below are not quantified.

Proof. Apply Theorem 1 separately to each input, obtaining single-qudit pure nonstabilizer vectors \(v_1,\ldots,v_n\). This is a tensor product of nonzero rank-nonincreasing branches. We now work only with these localized resources. Fix all constants from §6: h, the threshold \(B>p^h\), finite gadgets \(G_i:(\mathbb C^p)^{\otimes c_i}\to(\mathbb C^{p^h})^{\otimes3}\) with \(1\le c_i\le C\), and \(\alpha=B/p^h>1\). Their defining property is that for every single-qudit pure magic ray [v], at least one of \(G_i(v^{\otimes c_i})\) lies outside the bad cone \(\mathcal C=\{T:F(T)\le B\}\).

This bad cone, including zero, is algebraic and invariant under nonzero scalar multiplication by the precise closure and scale hypotheses. Its vanishing ideal is homogeneous: if any polynomial P vanishes on the cone, substituting \(\lambda T\) for every complex scalar \(\lambda\) shows each homogeneous component separately vanishes. The Hilbert basis theorem gives finitely many homogeneous polynomials \(P_1,\ldots,P_s\) whose common zero locus is exactly \(\mathcal C\). They may be taken of positive degrees \(d_1,\ldots,d_s\), as the cone contains zero and is proper. In particular s≥1. These polynomial tests are fixed once and for all, independent of resource states and their count.

Introduce the finite-dimensional complex feature space and vector
\[
             \mathcal E=\bigoplus_{\ell=1}^{s}(\mathbb C^p)^{\otimes d_\ell},
       \qquad e(v)=\bigoplus_{\ell=1}^{s}v^{\otimes d_\ell},
       \qquad R=\dim\mathcal E=\sum_{\ell=1}^{s}p^{d_\ell}.
\]
Choose a nonzero representative of each ray; the feature vector is nonzero for every such representative. For each i and \(\ell\), the function of \(c_i\) separate inputs
\[
                 (w_1,\ldots,w_{c_i})\mapsto
                 P_\ell\bigl(G_i(w_1\otimes\cdots\otimes w_{c_i})\bigr)
\]
is a multihomogeneous polynomial of degree \(d_\ell\) in each \(w_b\), because G_i is linear on the tensor product. Consequently there is a complex multilinear form \(L_{i,\ell}\) on \(\mathcal E^{c_i}\) satisfying
\[
            L_{i,\ell}(e(w_1),\ldots,e(w_{c_i}))
            =P_\ell\bigl(G_i(w_1\otimes\cdots\otimes w_{c_i})\bigr).          (2)
\]
This is just the monomial expansion: a term of \(P_\ell\) after composition with the multilinear tensor map uses \(d_\ell\) scalar coordinates of each argument, so is a product of one coordinate from each \(w_b^{\otimes d_\ell}\); sum those elementary multilinear forms, with projections onto the \(\ell\)-th feature summand. No conjugation or polynomial assumption on the actual input values is needed.

We prove that a block of
\[
                               N_0=R^2 C+R+1                                      (3)
\]
arbitrary single-qudit pure magic vectors contains a subset of at most C distinct inputs, in a specified order, which can be fed to one of the fixed gadgets to produce a tensor with F>B. List the nonzero features of the block with multiplicity and perform the following removal process. From the span \(S_0\) of all features take an indexed subset \(B_0\) of features forming a basis of \(S_0\), remove those indices, and call the span of the remaining features \(S_1\). Repeat, forming disjoint indexed basis subsets \(B_t\) for the current span \(S_t\), and nested spans \(S_{t+1}\subseteq S_t\). Each step removes at most R indices. With \(L=RC\) steps, (3) leaves at least \(R+1\) features, so every span \(S_t\) for \(0\le t\le L\) is nonzero.

At most R−1 of the L transitions \(S_t\to S_{t+1}\) can be strict dimension drops. Hence there is a run of at least C−1 equal transitions, giving C consecutive basis subsets for the same nonzero span. To check the count even when C=1, a single basis suffices. For C≥2, if every equal-transition run had length at most C−2, then at most R runs and R−1 strict drops would give at most \(R(C-2)+(R-1)=R(C-1)-1<RC=L\) transitions, a contradiction. Equivalently the L basis subsets themselves fall into at most R contiguous nonempty spans; at least one run has at least C subsets. Choose C of these disjoint basis subsets \(B_{t_1},\ldots,B_{t_C}\) all spanning the same S. Choose a feature e(v*) in the first selected basis, whose underlying resource is necessarily magic. This feature belongs to S and is a linear combination of the features in each other selected basis as well. Since the uniform finite gadget property applies to v*, choose i such that \(G_i((v*)^{\otimes c_i})\) lies outside \(\mathcal C\), and choose \(\ell\) for which \(P_\ell\) is nonzero there. Thus
\[
                          L_{i,\ell}(e(v*),\ldots,e(v*))\ne0 .
\]
Express its b-th argument in the b-th chosen indexed basis subset for b=1,…,c_i. By complex multilinearity at least one term of the expansion is nonzero. That term chooses one actual feature from each indexed basis subset, so the indices are distinct. By (2) the gadget applied to those corresponding distinct original resources (in the order chosen) has \(P_\ell\ne0\) and therefore F>B. This proves the block assertion, without using the formal repeated input v* as a physical resource for the successful gadget; v* only witnesses the nonzero multilinear form. All selected inputs occur once.

Partition the n actual localized input factors into \(\lfloor n/N_0\rfloor=M\) disjoint complete blocks, leaving a remainder if necessary. From each block choose the above gadget and subset, producing a nonzero tensor \(T_b\) in the balanced 3h-qudit format with \(F(T_b)>B\). All unused input qudits can be projected individually onto any nonzero computational entry and removed, a nonzero scalar on their state vector. These projections and the selected gadgets form one finite rank-nonincreasing branch on the original tensor product, producing the tensor product of all \(T_b\) up to nonzero scalar. The fact that the choices may depend on the known input vectors is harmless for an existential exact-rank lower bound; no universal device for unknown resources is asserted. Each chosen branch has positive success on its selected tuple because its output is nonzero.

Grouping the output parties and using multiplicativity and the balanced stabilizer ceiling for Mh qudits per party,
\[
                  \chi\left(\bigotimes_{j=1}^n v_j\right)
                      \ge \chi\left(\bigotimes_{b=1}^M T_b\right)
                      \ge p^{-Mh}\prod_{b=1}^M F(T_b)
                      \ge \alpha^M .
\]
For \(n\ge2N_0\), this is at least \(p^{\delta_p n}\) with
\(\delta_p=\log_p(\alpha)/(2N_0)>0\). Combining with localization proves the theorem. QED.

This extends the exact-rank conclusion in the spirit of Liu–Zhou's prior qubit-specific heterogeneous theorem, but remains conditional on the reported tensor spectral framework and the same quoted prime stabilizer normal-form platform. The much stronger numerical qubit bound in [LZ] Appendix A is not attained or reproved here. The heterogeneous block argument above is independent of the detailed form of the magic resources once the finite algebraic gadget cover is established, and says nothing about approximate rank or deterministic success.

## Verification and scoped current-source receipt

January 2, 2027. Three independent cold mathematical reconstructions (director, prior-art auditor, discovery auditor) verified the unconditional localization, filter and ordinary/Zariski projective density arguments, and the conditional finite gadget cover and heterogeneous feature-space argument, including the exact block bound (3). The audited mathematical version was 40,939 bytes; subsequent changes were editorial scope and citation clarifications. The spectral and normal-form inputs remain explicitly conditional. The actual OpenAI primary PDF was downloaded and Lemma 2.1 (p. 9) directly checked for arbitrary fixed threshold, with SHA-256 7800f8d812fefb03a080baf10662fa905cb932aaa3da94c8897eb8477fc385e5. The actual immutable Rajvardhan/Gemini source Section [T3], the actual Liu–Zhou arXiv:2612.02236v1 Appendix A, and Reichardt's actual Appendix B were checked and are credited. Focused current searches distinguish selected odd-prime state injection and earlier qubit pure-magic universality, not a matching arbitrary odd-prime pure-resource postselected projective theorem or the heterogeneous conditional rank bound. A fresh 10:20 UTC broad title-and-abstract raw registry screen (WRS 14,045 records, AIRR 5,372 records) found no exact matching theorem; adjacent eight-copy concentration, selected-state and mixed bound-magic papers are distinct. The canonical repository tree at 06042344 contained no matching localization, projective universality, or heterogeneous stabilizer-rank density theorem. These are scoped independent checks, not external peer review or proof of absolute priority.
