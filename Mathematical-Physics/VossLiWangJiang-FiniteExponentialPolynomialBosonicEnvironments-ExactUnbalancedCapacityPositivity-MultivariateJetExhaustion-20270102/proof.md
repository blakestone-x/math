# Exact quantum-capacity positivity for finite exponential-polynomial bosonic environments with distinct displacement centers

## Abstract

We extend the two-use coherent-superposition positivity theorem to arbitrary finite sums of displaced finite-photon-support vectors with at least two distinct displacement centers with nonzero polynomial coefficients. Their Bargmann functions are finite exponential polynomials with arbitrary polynomial coefficients, in any finite number of modes. At every strictly positive unbalanced transmissivity a fixed such pure environment has a strictly positive two-use coherent-information witness; arbitrary positive signal-energy budgets are accommodated by padding. One use suffices for pairwise-equidistant displacement centers, including two arbitrary centers with arbitrary nonzero polynomial coefficients, and for general centers outside a finite explicit set of collision parameters. The proof combines the preceding shortest/longest-difference passive rotation with a new exact multivariate polynomial-row exhaustion lemma: a sufficiently high product number input, displaced to an allowed shift, forces every prescribed finite complementary polynomial jet to belong to the output's support at an isolated receiver center. This resolves exact derivative-jet collisions without assuming different environmental polynomials have comparable degrees or divisibility. The theorem includes a common Gaussian transform of the stated class. It does not classify arbitrary multimode finite-Fock vectors at a single center or arbitrary infinite pure environments; the prior one-mode finite-Fock and arbitrary-normal pure balanced results are expressly retained.

## 1. Setting

Use the same bosonic conventions as our two-use finite coherent-superposition theorem [1]. We recall the needed earlier ingredients and state the exact new scope. Let \(\mathcal H_s\) consist of \(s\) oscillator modes, and let a fixed pure environment be the unit vector
\[
 |\psi\rangle=\sum_{a\in S}D(a)|P_a\rangle,\qquad
 S\subset\mathbb C^s\ \text{finite},\quad |S|\ge2,\quad P_a\ne0.
 \tag{1}
\]
Here each \(P_a\) is a nonzero complex polynomial in \(s\) Bargmann variables, \(|P_a\rangle\) is its (possibly unnormalized) finite-Fock vector, and \(D(a)\) is the standard displacement. Scalar coefficients are incorporated in \(P_a\). The state is normalized after summation; no Fock-degree bound is imposed except finiteness. All centers in \(S\) are distinct.

In the Bargmann representation, \(D(a)|P\rangle\) is the function
\[
 \exp(-\|a\|^2/2+a\cdot z)\,P(z-\overline a).
 \tag{2}
\]
We use \(a\cdot z=\sum_i a_i z_i\) without conjugation. The uniqueness of a nontrivial representation by distinct exponential centers is proved in Section 2, so the condition \(|S|\ge2\) is intrinsic within this class, not an artificial choice of decomposition.

Let \(T=\sqrt{\tau},R=\sqrt{1-\tau}\), with \(0<\tau<1\). The beam splitter applies the real mixing with outgoing coherent amplitudes \(T\beta+Ra\) and \(-R\beta+Ta\) from signal \(\beta\) and environment \(a\). All mode pairs have the same transmissivity. The first defines the channel \(\Phi_{\tau,\psi}\), the second its complement. Uses have independent identical environments \(\psi\). Unassisted quantum capacity with block-average mean signal photon budget \(E>0\) is denoted \(Q_E\).

**Theorem 1.** If \(|S|\ge2\) in (1), then every \(\tau\in(0,1)\setminus\{1/2\}\) admits strictly positive coherent information on two independent uses of \(\Phi_{\tau,\psi}\), witnessed by a finite mixture of two pure signals of finite mean energy. In particular \(Q_E(\Phi_{\tau,\psi})>0\) for every \(E>0\). A finite-photon-support signal witness also exists. No measurement of the environment, heralding, or classical assistance is used.

**Theorem 2.** A one-use witness exists at every unbalanced transmissivity when the distinct centers in \(S\) are pairwise equidistant (in particular when \(|S|=2\)); for general \(S\), a one-use witness exists outside the finite exceptional collision list of [1]:
\[
 \kappa=\tau/(1-\tau)\notin
 \{\kappa>0:\ \kappa(\delta-\delta')=a'-a
 \text{ for }a,a'\in S,\delta,\delta'\in S-S,(a,\delta)\ne(a',\delta')\}.
 \tag{3}
\]
This list is solely a sufficient exception list for this one-use construction. Theorem 1 handles all its unbalanced members.

**Corollary 3.** The same positivity statements hold after any common fixed multimode Gaussian unitary has transformed the pure environment (1), since Gaussian-unitarily transformed inputs have finite mean energy in the active finite-dimensional code subspace. At balance, the previously established general normal-pure-environment displaced-parity criterion [2] supplies the exact zero/positive classification of quantum and private capacities. In particular a finite algebraic-coefficient comparison of the displaced polynomials characterizes balance in the class (1), as described in Section 7. For one mode, the prior complete finite-Fock theorem [3] and its one-use single-photon companion [4] also address the single-center case (up to harmless displacement and Gaussian preprocessing). Thus every non-Gaussian one-mode pure environment whose Bargmann function is a finite exponential polynomial, or a common Gaussian transform of one, has positive capacity at every strictly positive unbalanced transmissivity. In any number of modes, a constant polynomial at one center is a coherent state and reduces to ordinary pure loss. The new proof makes no assertion for general nonconstant multimode polynomials at a single center.

As in [1], positive quantum capacity implies positive private capacity. Endpoints \(\tau=0,1\) are respectively replacement and identity. Exact positive rates or their uniformity, additive coherent information, and arbitrary non-Gaussian pure states are not claimed. All energy budgets refer to the actual signal energy and not to an environment budget.

## 2. Independent displaced polynomial jets

We first extend the support-coordinate lemma of [1].

**Lemma 1.** If \(A\subset\mathbb C^m\) is finite and its labels are distinct, the subspaces of functions
\[
 \{e^{a\cdot z}P(z): P \text{ polynomial}\},\qquad a\in A,
\]
are algebraically linearly independent. In particular every finite collection of displaced monomial jets
\[
 e^{-\|a\|^2/2+a\cdot z}(z-\overline a)^\nu
\]
with distinct pairs \((a,\nu)\) is linearly independent, and each vector in their finite span has unique coefficients.

Proof. Suppose \(\sum_{a\in A}e^{a\cdot z}P_a(z)=0\); omit zero polynomials. Choose \(v\in\mathbb C^m\) for which the numbers \(a\cdot v\) are pairwise distinct and every nonzero \(P_a(tv)\) is not identically zero in \(t\). Such \(v\) exists: exclude the zeros of one nonzero homogeneous component of each polynomial as well as the finitely many proper hyperplanes from the centers; the product of these nonzero polynomials is nonzero. Restrict to \(z=tv\). A univariate exponential polynomial identity \(\sum_a e^{\lambda_a t}p_a(t)=0\) with distinct \(\lambda_a\) and every \(p_a\ne0\) is impossible. Indeed, for fixed \(a\), apply
\(\prod_{b\ne a}(\partial_t-\lambda_b)^{1+\deg p_b}\).
All terms but the \(a\)-term vanish. The latter is \(e^{\lambda_a t}\prod_{b\ne a}(\partial_t+\lambda_a-\lambda_b)^{1+\deg p_b}p_a\ne0\), because each differential operator \(\partial_t+c\), \(c\ne0\), is invertible on every finite-degree polynomial space (it is triangular with nonzero diagonal). This contradiction proves the claim. At a fixed center the displaced monomials themselves form an independent polynomial basis. Factors independent of \(z\) are nonzero constants and do not change independence.

If a bipartite finite expansion is written in such independent finite coefficient families on the first and second side, the support of the reduced state on either side is the column or row span, respectively, of the coefficient matrix interpreted in the actual Hilbert-space vectors. This is precisely [1, Lemma 1]; its proof uses the dual functionals of the finite independent families, which are realized by vectors through the inner product. No orthogonality of centers is assumed. The same argument permits row contractions extracting the coefficient of any particular monomial at any particular center. It is valid even when many terms coalesce at one center.

For later use, if a pure bipartite probe has outputs supported inside the joint finite spans and satisfies complementary-support inclusion but fails receiver-support inclusion relative to a pure reference input, its rare mixture with that reference has positive coherent information. In fact \([1,\text{Lemma 2}]\) gives the expansion
\[
 S((1-\epsilon)A+\epsilon B)=S(A)-\epsilon\log\epsilon\operatorname{Tr}(P_{\ker A}B)+O(\epsilon)
 \tag{4}
\]
for finite-dimensional positive density matrices. The pure reference has equal receiver/complement entropies; inclusion makes the complementary coefficient zero while receiver failure gives it strictly positive. These arguments apply to all finite sums of jets below because the corresponding initial and output marginal supports have finite dimension.

## 3. Polynomial-row exhaustion lemma

The essential addition to [1] is that arbitrary bounded-degree derivative jets can be forced into a complementary support at a receiver center whose label is isolated. We prove that assertion in any finite dimension of variables, for arbitrary polynomial coefficients, and for all \(0<T,R<1\).

**Lemma 2 (finite jet exhaustion).** Let \(P\ne0\) be a polynomial in \(m\) variables, with complex coefficients. Given a finite set \(\mathcal B\subset\mathbb N_0^m\), write \(z=(z_i)\) and \(w=(w_i)\) and define
\[
 K_n(z,w)
 =\prod_{i=1}^m(Tz_i-Rw_i)^{n_i}\,P(Rz+Tw),
 \qquad n=(n_i)\in\mathbb N_0^m.
 \tag{5}
\]
For all sufficiently large \(n_i\) independently, the coefficient polynomials of \(K_n\) as a polynomial in \(z\), considered as vectors in the polynomial space in \(w\), span every monomial \(w^\nu\) with \(\nu\in\mathcal B\). For any specified finite family of nonzero polynomials \(P\) and finite \(\mathcal B\), the same single multi-index \(n\) can be chosen to work for all of them.

Proof. Write \(P(x)=\sum_\eta p_\eta x^\eta\), combining like monomials, and order exponent vectors lexicographically with coordinate 1 most significant. Let \(\mu\) be the lexicographically highest exponent of nonzero coefficient \(p_\mu\). Let \(D\) bound every coordinate degree of every polynomial in the finite family (for one polynomial use its own bound), and choose an integer \(b>D+1\). Define positive integer weights \(L_i=b^{m-i}\). Because the allowed exponents have all coordinates at most \(D<b-1\), \(L\cdot\eta<L\cdot\mu\) for every different exponent \(\eta\) with \(p_\eta\ne0\). Explicitly the first differing coordinate contributes at least \(b^{m-i}\) in favor of the lexicographically larger vector, and all later coordinates can offset at most \(D\sum_{j>i}b^{m-j}<b^{m-i}\). This applies for every polynomial in the finite family, each with its own lexicographic maximizer.

Choose an integer \(M\ge\max_{\nu\in\mathcal B}L\cdot\nu\), and form the finite set
\[
 F=\{\nu\in\mathbb N_0^m:L\cdot\nu\le M\}.
 \tag{6}
\]
If \(\eta\ne\mu\) is an exponent of \(P\) and \(\xi=\nu+\eta-\mu\) has all coordinates nonnegative for \(\nu\in F\), then \(\xi\in F\) and \(L\cdot\xi<L\cdot\nu\). Thus \(F\) is closed under all the downward transitions relevant below; its finiteness makes the induction exact.

For each \(\nu\in F\), take the coefficient of the monomial \(z^{n+\mu-\nu}\) in (5), with \(n_i\) so large that all these exponents are nonnegative. The contribution from exponent \(\eta\) of \(P\) can only be a multiple of \(w^{\eta-\mu+\nu}\), because the polynomial \(\prod_i (Tz_i-Rw_i)^{n_i}(Rz_i+Tw_i)^{\eta_i}\) is separately homogeneous of total degree \(n_i+\eta_i\) in the pair \(z_i,w_i\). If any coordinate is negative the coefficient is zero. In particular the leading contribution, from \(\eta=\mu\), is \(w^\nu\) multiplied by
\[
 p_\mu \prod_{i=1}^m T^{n_i}R^{\mu_i}
 \left[
 \sum_{j=0}^{\nu_i}\binom{n_i}{j}\binom{\mu_i}{\nu_i-j}
 (-R/T)^j (T/R)^{\nu_i-j}
 \right].
 \tag{7}
\]
We adopt \(\binom v\ell=0\) for an integer \(v\ge0\) when \(\ell>v\). For fixed \(\mu_i,\nu_i\), the bracket, viewed as a polynomial in the integer argument \(n_i\) through the polynomial binomial coefficients, has degree \(\nu_i\) and nonzero leading coefficient \((-R/T)^{\nu_i}/\nu_i!\). Indeed the term \(j=\nu_i\) has precisely that leading coefficient times \(\binom{\mu_i}{0}=1\), and all other terms have strictly lower degree. This includes \(\nu_i=0\), where the bracket is one. Thus for every finitely many exponents in \(F\) and every polynomial in the finite family the coefficient (7) is nonzero for all sufficiently large \(n_i\), with \(n_i\) also ensuring the nonnegative receiver exponents. No ratio between \(n_i\) is needed.

It follows that the selected coefficient polynomial has the form \(c_\nu w^\nu+\sum_{\xi\in F,L\cdot\xi<L\cdot\nu}c_{\nu,\xi}w^\xi\) with \(c_\nu\ne0\). Induction on the nonnegative integer \(L\cdot\nu\) now gives all monomials in \(F\) in the coefficient span, because the lower terms have already been obtained in that span. Monomials of equal weight never mix in this triangular system. This proves all of \(\mathcal B\) and the simultaneous-family assertion. Multiplying the entire polynomial \(K_n\) by a nonzero scalar, or normalizing the product Fock state, does not affect its coefficient span.

This lemma is an exact finite assertion for each positive \(T,R\), not a large-photon approximation theorem. The threshold on \(n\) may diverge when \(\tau\) approaches zero or one; the theorem requires only its finite existence for each fixed \(\tau\).

## 4. Two-use geometry and displaced number input

Take two independent copies of the environment (1). Its initial displacement centers are \(S\times S\subset\mathbb C^{2s}\), and its corresponding polynomial at \((a,b)\) is \(P_a(z_1)P_b(z_2)\ne0\); the product is nonzero since the polynomial ring is an integral domain. Choose shortest and longest nonzero differences \(d_-,d_+\in S-S\) and \(w=(d_-,d_+)\), \(L=\|w\|>0\). Choose a passive unitary on \(\mathbb C^{2s}\) sending \(w\) to \(Le_1\). Exactly as in [1, Section 3], its second-quantized implementation is a coordinate change commuting with the paired beam splitters when applied to both the signal and the environment; no environmental operation is required in the actual experiment.

After this rotation the new centers are \((a,\gamma)\in\mathbb C\times\mathbb C^{2s-1}\) with \(a\in A_\gamma\), where the sets \(A_\gamma\) are singleton or have all pair distances \(L\) and at least one nonsingleton occurs. The proof is the same exact ratio argument: two centers in one auxiliary fiber have initial difference \(t(d_-,d_+)\) for \(t\in\mathbb C\setminus\{0\}\); the first shortest and second longest norms force \(|t|\ge1\) and \(|t|\le1\), respectively. The chosen endpoints give a nonsingleton fiber. The rotated environmental polynomial at each center, denoted \(P_{a,\gamma}\), is still nonzero and has finite degree: passive Fock rotation acts by an invertible linear substitution in polynomial variables and sends the displacement center by the same unitary. A direct check from (2) gives this substitution; no coefficient can disappear from the representation as an entire nonzero polynomial at its own distinct exponent.

For any active difference \(\delta\), let \(\widehat\delta=(\delta,0_{\mathrm{aux}})\in\mathbb C^{2s}\). Set
\[
 \mathcal D=\{0\}\cup\bigcup_\gamma\{b-a:a,b\in A_\gamma,\ a\ne b\}.
 \tag{8}
\]
All nonzero elements have modulus \(L\). Fix \(\kappa=\tau/(1-\tau)>0\). For nonzero shifts \(\delta\), let the input displacement be \(\beta_\delta=(T/R)\widehat\delta\). For shift zero use undisplaced vacuum. Apply Lemma 2 simultaneously to the finite family \(P_{a,\gamma}\) and to a finite exponent set \(\mathcal B\) containing every monomial of total degree at most the largest total degree of these polynomials. Choose one \(n\) satisfying that lemma; the input for every nonzero shift will have the same product-number multi-index \(n\) in its own centered displaced coordinates. We may and do choose all \(n_i\) nonnegative integers large enough for the lemma; the precise energy is not optimized.

Let \(|n\rangle\) be the normalized product number vector (Bargmann function \(\prod_i z_i^{n_i}/\sqrt{\prod_i n_i!}\)). Take the two pure input signals in the rotated coordinates to be
\[
 |g\rangle=d_0|0\rangle+\sum_{\substack{\delta\in\mathcal D\\\delta\ne0}}d_\delta D(\beta_\delta)|n\rangle,
 \qquad |p\rangle=|0\rangle .
 \tag{9}
\]
Here all \(d_\delta\ne0\) and a common scalar normalizes the sum, which is nonzero by Lemma 1. They have finite mean photon number. The zero-shift term intentionally has vacuum polynomial, whereas all others have the common high product number polynomial.

For each environment center \(\alpha=(a,\gamma)\) and input term \(\delta\), the joint output has displacement centers
\[
 B_{\alpha,\delta}=(R(a+\kappa\delta),R\gamma),\qquad
 C_{\alpha,\delta}=(T(a-\delta),T\gamma).
 \tag{10}
\]
In centered Bargmann variables \(z=z_B-\bar B_{\alpha,\delta}\) and \(v=z_C-\bar C_{\alpha,\delta}\), its polynomial part, apart from nonzero scalar normalization factors already fixed by the input term, is exactly
\[
 P_\alpha(Rz+Tv)\quad(\delta=0),\qquad
 \prod_{i=1}^{2s}(Tz_i-Rv_i)^{n_i}\,P_\alpha(Rz+Tv)\quad(\delta\ne0).
 \tag{11}
\]
To verify (11), note that the beam splitter substitution on incident Bargmann signals is \(z_S=Tz_B-Rz_C,\ z_E=Rz_B+Tz_C\). By (10), \(T\bar B_{\alpha,\delta}-R\bar C_{\alpha,\delta}=\bar\beta_\delta\) and \(R\bar B_{\alpha,\delta}+T\bar C_{\alpha,\delta}=\bar\alpha\). This converts the displaced polynomials (2) into the centered polynomials in (11). The exponential factors transform into the indicated center factors, with unchanged product normalization since \(\|B_{\alpha,\delta}\|^2+\|C_{\alpha,\delta}\|^2=\|\beta_\delta\|^2+\|\alpha\|^2\). Equivalently, the passive beam splitter conjugates the product of input displacements exactly to the product of output displacements. No center-dependent phase or cancellation has been omitted, and in any equivalent convention the scalar factors are nonzero. All joint terms remain finite polynomial jets in finitely many center labels.

For the probe \(p=0\), use just the zero-shift terms of (10)–(11), with coefficient 1 instead of \(d_0\). Its complementary support is contained in the span of displaced jets \(D(T\alpha)|v^\nu\rangle\) with \(\nu\in\mathcal B\), independently at each distinct \(\alpha\). This follows directly from its polynomial \(P_\alpha(Rz+Tv)\), whose total degree does not exceed the chosen bound. The same assertion holds for its receiver jets with center \(R\alpha\).

## 5. Inclusion and strict noninclusion

As noted in Lemma 1, we can group all receiver and complementary centers in (10) into distinct finite independent jet coordinate families, adding degrees as necessary. In these families the output-support calculations of [1] extend as follows.

**Complement inclusion.** Fix a probe center \(\alpha=(a,\gamma)\). If \(A_\gamma\) is a singleton, the receiver center \(R(a,\gamma)\) occurs under \(g\) only for this environment center and zero shift. Thus all its receiver monomial rows in (11) are exactly \(d_0\) times the rows of the corresponding probe term. Every complementary probe-support vector in this center's block is therefore in the baseline complementary support. Different fibers cannot interfere because their auxiliary center labels are distinct; the other probe centers are likewise independent. This proves inclusion for singleton fibers.

If \(A_\gamma\) is nonsingleton, choose \(b\ne a\) in it and \(\delta=b-a\). The receiver center \((R(b+\kappa\delta),R\gamma)\) of the baseline term with environment center \((b,\gamma)\) and shift \(\delta\) occurs nowhere else in (10). Indeed the functional \(\Re(\bar\delta x)\) on \(A_\gamma\) uniquely maximizes at \(b\), since all distinct pairs have distance \(L\) and a third label has intermediate projection. On \(\mathcal D\), the functional uniquely maximizes at \(\delta\) since every nonzero shift has modulus \(L\). For \(\kappa>0\) their weighted sum uniquely maximizes at that pair. This is exactly the unique-exterior-center argument of [1, Section 4.1], which depends only on the labels, not the coefficients. The auxiliary coordinate separates the other fibers.

Consequently the entire joint polynomial at this isolated receiver center is only the single term in (11), with complementary center \((Ta,T\gamma)\) and a nonzero coefficient. Because displaced receiver monomial jets at all centers admit dual functionals, partial contraction can extract any receiver monomial coefficient of this polynomial without contribution from any other receiver center. Lemma 2 therefore implies that **every** complementary monomial jet at \((Ta,T\gamma)\) for \(\nu\in\mathcal B\) lies in the support of \(C_g\). In particular all probe-support vectors at this center lie there. Combining the singleton and nonsingleton cases and spanning all probe terms gives
\[
 \operatorname{supp} C_p\subseteq\operatorname{supp} C_g.
 \tag{12}
\]
This conclusion does not require \(P_{b,\gamma}\) and \(P_{a,\gamma}\) to share any monomial, degree, or other coefficient structure.

**Receiver strict noninclusion.** Take a nonsingleton fiber and \(\alpha=(a,\gamma)\). When \(\kappa\ne1\), the receiver center \((Ra,R\gamma)\) under \(g\) comes only from active label \(a\) and zero shift. Otherwise \(a-x=\kappa\delta'\ne0\) with \(x\in A_\gamma\), so \(L=\kappa L\), contradictory. Thus its entire receiver-jet block is the polynomial of the probe at this center multiplied by \(d_0\), and its only complementary center is \((Ta,T\gamma)\). All of its complementary monomial degrees belong to \(\mathcal B\).

Choose the same \(b,\delta\) from the previous paragraph. Let \(y\) be any vector in the baseline receiver support that has no coefficient jets at the distinct exterior center \((R(b+\kappa\delta),R\gamma)\). By the finite support contraction statement, \(y\) is a partial contraction of the baseline joint output with some linear functional on the complementary span (a finite span suffices; all such contractions form a linear subspace). Having zero jet coefficients at that exterior center means the functional annihilates every complementary coefficient polynomial of the unique term there. By Lemma 2 it then annihilates every complementary monomial jet in \(\mathcal B\) at \((Ta,T\gamma)\). Therefore the functional annihilates every coefficient row at the original receiver center \((Ra,R\gamma)\), and \(y\) also has all coefficients zero at that original center. This implication is exact; it does not treat separate polynomial rows or center vectors as orthogonal.

The probe receiver support contains a nonzero vector whose only receiver center is \((Ra,R\gamma)\). Indeed the probe joint term with environment center \(\alpha\) has a nonzero polynomial \(P_\alpha(Rz+Tv)\) (the substitution is injective on polynomials), while its receiver and complementary centers never occur at any other probe center. Independent complementary monomial jets allow a partial contraction selecting a nonzero coefficient polynomial from that term and no other probe term. The resulting receiver vector lies in the probe support, has nonzero coefficients at the original center, and has zero coefficients at every distinct exterior center. It cannot belong to the baseline receiver support by the preceding implication. As a nonsingleton fiber exists, this proves
\[
 \operatorname{supp} B_p\not\subseteq\operatorname{supp} B_g .
 \tag{13}
\]
The relation excludes a whole class of probe vectors, not merely a formal monomial outside a polynomial-coordinate subset. The proof relies on the jet-uniqueness lemma and exact row exhaustion with a finite \(n\); no limiting repeated-center argument is used.

Equations (12)–(13) and the entropy expansion (4) give a strictly positive coherent information for \((1-\epsilon)|g\rangle\langle g|+\epsilon|p\rangle\langle p|\) for sufficiently small \(\epsilon>0\). In physical coordinates apply the inverse passive input rotation; both output sides are related by fixed local passive transformations as in [1], so the support conclusion and entropy difference are unchanged. This establishes the two-use witness of Theorem 1.

## 6. One use and capacity constraints

If the original \(S\) itself is pairwise equidistant in \(\mathbb C^s\), omit the auxiliary-coordinate construction, and take \(\mathcal D=S-S\) so every nonzero difference has the same norm. Choose the common high multi-index by Lemma 2 on the polynomials \(P_a\) and the maximum-degree box \(\mathcal B\), and use (9) in \(s\) modes with \(\beta_\delta=(T/R)\delta\). Equations (10)–(11) hold without auxiliary labels. The unique exterior receiver center is proved by the real functional \(\Re\langle\delta,x\rangle\); equidistance gives the same strict projection at the chosen partner \(b\), regardless of dimension. All other steps of Section 5 hold exactly. This proves the one-use positive result for arbitrary polynomial dressing of two coherent centers.

For arbitrary \(S\), use the same single-use construction with \(\mathcal D=S-S\) when (3) excludes exact receiver-center collisions. All center pairs \((a,\delta)\) then give distinct receiver centers \(R(a+\kappa\delta)\). Complement-support inclusion follows already from the sole zero-shift receiver block at each center, which reproduces the corresponding probe rows up to \(d_0\ne0\). To prove strict receiver noninclusion, choose \(a,b\in S\) distinct and \(\delta=b-a\). The receiver center for \((b,\delta)\) is unique by the collision assumption and contains Lemma 2's polynomial; it shares complementary center \(Ta\) with the probe receiver center for \((a,0)\). The latter is unique by the same assumption and consists solely of the zero-shift polynomial. Lemma 2 and the same annihilator argument as in Section 5 then exclude the nonzero probe vector supported at center \(Ra\). This proves Theorem 2. As in [1], (3) is a finite set because each pair with \(\delta\ne\delta'\) specifies at most one scalar \(\kappa\), and equality when \(\delta=\delta'\) requires \(a=a'\).

The coding and energy reasoning in [1, Section 5.2] applies without change, but we state why the hypotheses are satisfied. The two pure signals (9) have bounded mean photon number since they are finite sums of displaced finite-Fock vectors. Their span has dimension at most two, and the total photon-number quadratic form has a finite maximum on its unit sphere. Their joint outputs lie exactly in finite products of displaced finite-jet spans by (10)–(11), so restricting the isometry to the signal span gives a finite-dimensional channel with a positive coherent-information state. The finite-dimensional quantum coding theorem supplies a positive active-block rate. Use a fixed strictly positive fraction of active one- or two-use blocks, padding the original channel with pure physical vacuum on all other slots. The block energy bound on every encoded state holds by summing the active marginal bounds and zero padding. Thus any strictly positive average signal budget is achieved while retaining positive overall rate, even if the chosen \(n\) is large. No feedback, environmental conditioning or postselection enters this proof. For a finite-photon-support witness, truncate \(g,p\) in total photon number and renormalize; the corresponding binary-reference purifications converge in trace norm. The coherent information \(-S(R_{\rm ref}|B)\) is uniformly continuous for the fixed reference dimension two, so positivity persists for a finite cutoff. This is also the finite-reference argument of [1, Section 5.2].

## 7. Balance, single-center caveat and Gaussian transforms

At balance use directly the previously established arbitrary-normal pure environment classification [2]; it is not being reproved by the unbalanced jet method. The criterion is invariance under a displaced parity \(\Pi_\gamma=D(\gamma)\Pi D(\gamma)^*\), where \(\Pi=(-1)^N\). For \(\psi\) in (1), note that
\[
 \Pi_\gamma D(a)|P_a\rangle
 =D(2\gamma)\Pi D(a)|P_a\rangle
 =e^{\bar\gamma\cdot a-\gamma\cdot\bar a}\,
   D(2\gamma-a)|P_a(-z)\rangle .
 \tag{14}
\]
This follows from \(\Pi D(a)=D(-a)\Pi\), the Weyl displacement product law and \(\Pi|P(z)\rangle=|P(-z)\rangle\). Indeed \(D(2\gamma)D(-a)\) contributes the scalar \(\exp(\bar\gamma\cdot a-\gamma\cdot\bar a)\). The vector law is exact in the standard displacement convention and phases are included in the coefficient polynomials. By Lemma 1, the environmental density is invariant exactly when the set \(S\) is carried onto itself by \(a\mapsto2\gamma-a\) and a sign \(\lambda\in\{\pm1\}\) satisfies
\[
 e^{\bar\gamma\cdot a-\gamma\cdot\bar a}\, P_a(-z)
   =\lambda P_{2\gamma-a}(z)
 \quad\text{as polynomial identities for every }a\in S.
 \tag{15}
\]
A center of a finite set must be its arithmetic centroid, so this is an explicit finite-label, finite-coefficient test. By [2] both quantum and private capacities vanish exactly in this case; otherwise both are positive even at any signal budget \(E>0\). Nonconstant polynomial dressing and phases can change the parity criterion, so no universal balanced zero claim is made.

When there is only one center, displacement merely translates the receiver and environmental outputs under (2). For one mode, our prior finite-Fock pure-environment classification [3], together with the separate single-photon one-use proof [4], gives capacity positivity at every unbalanced transmissivity for all nonconstant single-center polynomials. A constant polynomial in any number of modes is a coherent state, which yields pure loss up to an output displacement and therefore zero quantum capacity exactly for \(\tau\le1/2\). These facts are prior. In particular no separate new theorem is claimed for arbitrary nonconstant multimode single-center polynomials; the geometric nonsingleton fiber in our proof requires at least two centers. The class \(|S|\ge2\) itself consists of non-Gaussian pure states: a pure Gaussian Bargmann function has the form \(C e^{q(z)}\) with \(q\) quadratic or affine; a nonzero quadratic homogeneous part implies order two along some complex line, whereas a finite exponential polynomial has at most exponential-linear growth times a polynomial along every line. With zero quadratic part, independence in Lemma 1 forces a single constant-polynomial center, contrary to \(|S|\ge2\). The same observation treats nonconstant single-center polynomials as non-Gaussian.

For a common fixed Gaussian unitary applied to (1), the simultaneous transform of signal and environment commutes with the equal-transmissivity scalar-block beam splitter up to fixed local displacements of the two outputs, as established and used in [1, Section 6]. Both entropies and supports are preserved by the resulting local unitary equivalence. A Gaussian unitary maps finite-energy signals to finite-energy signals with an affine upper bound on the photon-number form, because annihilation operators transform to finite linear combinations of annihilation and creation operators plus constants. Consequently its action on the finite-dimensional active signal span still has bounded mean energy. The actual signal budget is achieved by physical-vacuum padding, not by padding with transformed vacuum. The Gaussian-equivalent one-/two-use positive information witness and exact all-energy positivity follow. Since [2] concerns every normal pure state, it applies directly to the transformed state also at balance. This completes the claimed classification scope.

## 8. Attribution and distinction

Voss–Li–Wang–Jiang [5] studied cat, squeezed-cat, comb and Fock environments using numerical and analytical encoder constructions; their selected finite-amplitude positive coherent-information results and matched, amplitude-scaled analytical cases are substantial antecedents. Lami–Plenio–Giovannetti–Holevo [6] prove uniform positive rates arbitrarily far below balanced transmissivity with an appropriately chosen environment. We do not claim their varying-environment or special cat/Fock discoveries. The exactly-all-unbalanced theorem for a fixed finite coherent superposition [1] supplies the geometric mechanism used here. The new mathematical extension is from constant polynomial coefficients to arbitrary independent nonzero polynomial coefficients at all centers, using Lemma 2 to handle displaced jets in exact finite support calculations, with no assumption of equal degree or polynomial factor sharing. Finite-Fock and balance were already settled in the stated prior scopes [2–4]. No novelty about Gaussian transformations, finite-dimensional coding, the support-leakage \(-\epsilon\log\epsilon\) expansion, or standard displaced-number Bargmann representations is asserted.

## References

[1] *Every nontrivial finite coherent superposition unlocks bosonic quantum communication at every unbalanced transmissivity*, January 2, 2027, prior manuscript by this program. Immutable coherent-parent proof https://github.com/blakestone-x/math/tree/a726c7ff0f9675ef9e0d44cad6ccc02e34d19781/Quantum-Information/VossLiWangJiang-LamiPlenioGiovannettiHolevo-FiniteCoherentSuperpositionEnvironments-ExactAllTransmissivityQuantumCapacityPositivity-TwoUseUniformFiberProof-20270102 . Its exact geometric short/long fiber and finite entropy support tools are imported and reconstructed where needed.

[2] *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, January 1, 2027, https://github.com/blakestone-x/math/blob/b8c81a29afb92a2918a54e4ebfa9cb0c4fe356c3/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/proof.md .

[3] *Bosonic finite-Fock pure environments: exact quantum-capacity positivity classification and two-use single-photon witness*, January 1, 2027, https://github.com/blakestone-x/math/tree/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101 . One-mode single-center prior.

[4] Prior single-mode fixed single-photon environment single-use positivity companion, January 1, 2027. Immutable proof https://github.com/blakestone-x/math/blob/b69a74827ba241da466a7d278223ab2ed3bf7907/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-SinglePhotonBosonicAttenuator-ExactSingleUsePositivity-AllPositiveEnergyBudgets-BargmannDistributionKernel-20270101/paper.md .

[5] E. Voss, B. Li, Z. Wang, L. Jiang, *Passive Environment-Assisted Quantum Communication*, arXiv:2602.21549v1, https://arxiv.org/html/2602.21549v1 , actual Sections II.2, III and Appendix A.

[6] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic Quantum Communication across Arbitrarily High Loss Channels*, Phys. Rev. Lett. 125, 110504 (2020), https://arxiv.org/abs/2003.08895 .

Verification receipt: Director and independent discovery reviewer cold HARD full 35,220-byte mathematical core. Independently reconstructed arbitrary multivariate triangular polynomial-row span, exact displaced jet independence and centered beam-splitter factors, exterior dual-functionals annihilator argument, and all energy/parity steps. Exact rational diagnostic passed 24 polynomial-family exhaustion cases and three full dressed one-use support cases. Canonical own broad alias scan by the Director found no exact dressing theorem beyond explicitly cited parents. Independent prior worker final current and live raw gate GREEN at 04:47 UTC: WRS 14,045 none; AIRR 5,340 only unrelated Gaussian Bargmann region triples and Majorana–Bloch rank-two permanent results. Current exact displaced-Fock/stellar/exponential-polynomial capacity search located only quantification/codes, tuned high-loss environments and thermal results; no fixed-all-transmissivity dressed theorem. Independent current/raw source scope confirmed. No all-normal unbalanced capacity claim.
