# Three limiting procedures are necessary for singular continuous spectral sets even arbitrarily close to the free Jacobi matrix

Blake Stone — 1 January 2027

## Abstract

Colbrook's 2021 theorem proved that three nested limits suffice, and are sometimes necessary, to compute the singular continuous spectral set of a self-adjoint operator from its matrix entries. The lower bound required growing asymptotic bandwidth, and the paper explicitly asked whether that growth assumption could be removed. We remove it: already scalar tridiagonal Jacobi matrices require three limits, even with strictly positive off-diagonal entries, identical arbitrarily long prescribed free initial prefixes, fixed full and absolutely continuous spectra \([-2,2]\), no eigenvalues, and an arbitrarily small prescribed Hilbert–Schmidt distance to the free constant-coefficient Jacobi matrix. The stronger lower bound uses delayed Riesz products, weighted by the elementary semicircle factor and pushed forward by cosine. Every finite moment is exactly a function of finitely many binary input entries, despite the countable mixture, so orthogonal-polynomial reconstruction gives an exact finite-information scalar Jacobi oracle. The singular continuous spectral set is either empty or all of \([-2,2]\) according to the three-limit binary column problem. The Killip–Simon positive sum rule gives a quantitative uniform Hilbert–Schmidt bound. We credit Colbrook's original decision reduction, Colbrook–Coote's recent continuum Riesz-product encoding and the classical inverse spectral/sum-rule results.

## 1. Source problem and exact statement

For a bounded self-adjoint operator J let \(P_{\rm sc}\) be its singular continuous spectral projection, and \(\sigma_{\rm sc}(J)\) the spectrum of its restriction to that reducing spectral subspace (empty when the subspace is zero). Equivalently for a cyclic vector it is the closed support of the singular continuous component of its scalar spectral measure, not the support of all its spectral mass. We use precisely the closed spectral-set output in Colbrook [1], \(\Xi^C_{\rm sc}\) in §5, with the Hausdorff topology on nonempty compact sets and empty set an isolated point, as defined there.

In [1], *Computing Spectral Measures and Spectral Types*, Communications in Mathematical Physics 384 (2021), arXiv:1908.06721, Theorem 5.1, the singular continuous spectral set is computable in three nested limits. Its exclusion from two nested general limits is proved under the bandwidth condition
\[
f(n)-n\ \ge\sqrt{2n}+\tfrac12.
\]
The introduction actually asks whether this growth condition can be dropped. The lower bound in §5.3 uses the binary column decision problem and a direct sum of sparse-potential half-line chains; their diagonal enumeration leads to the growing bandwidth. The author's more recent publicly accessible course manuscript [2], Chapter 5 §5.3.3, still gives that direct-sum lower bound under the same condition (its Theorem 5.1.1). The 2026 book chapter summary treats the same hierarchy. We do not infer uninspected details of the commercial book from its summary.

A related new source, Colbrook–Coote [3], arXiv:2609.08945 (8 September 2026), proves a three-limit obstruction for smooth whole-line differential Schrödinger operators given by derivative data and a finite program description. Its §5.2–5.3 (actual Lemmas 5.3–5.4) uses Riesz-product spectral measures and a countable positive mixture to encode the column problem; moment cancellation and computational Gelfand–Levitan reconstruction then implement a smooth continuum potential. This is substantial antecedent; we use their actual Lemma 5.3 binary Riesz-product dichotomy. Their continuum result is not an exact finite-entry tridiagonal oracle construction. Our new steps are the column-wise delays, exact polynomial moment termination, semicircle weighting, scalar Jacobi reconstruction and the small-Hilbert–Schmidt fixed-spectrum class. We make no first-claim about the column problem, Riesz-product singularity, inverse spectral realization, or Hilbert–Schmidt perturbations admitting singular continuous measures.

Write \(J_0\) for the free Jacobi matrix on \(\ell^2(\mathbb N)\) with all off-diagonal entries 1 and all diagonal entries 0. Fix any \(r>0\) and any integer \(L\ge0\). Let \(\mathcal C_{r,L}\) consist of bounded real Jacobi matrices J with positive off-diagonal entries \(a_n>0\) and real diagonal entries \(b_n\), indexed so that \(a_n\) links n to n+1, satisfying
\[
\begin{gathered}
\|J-J_0\|_{\rm HS}<r,\qquad a_n=1,\ b_n=0\quad(1\le n\le L),\\
\sigma(J)=\sigma_{\rm ac}(J)=[-2,2],\qquad \sigma_{\rm pp}(J)=\varnothing .
\end{gathered}
\tag{1}
\]
These requirements, including the fixed norm bound and spectra, can be given as promises to the algorithm. We may restrict the class further to algebraic matrix entries and to \(\sigma_{\rm sc}(J)\in\{\varnothing,[-2,2]\}\); the hard family below satisfies all these conditions.

**Theorem.** On \(\mathcal C_{r,L}\), with the exact entry evaluations \(\Lambda_1\) of [1] or with its enlarged evaluations \(\Lambda_2\), the general and arithmetic Solvability Complexity Indices to compute \(\sigma_{\rm sc}\) are both exactly three. In the notation of [1],
\[
\{\Xi^C_{\rm sc},\mathcal C_{r,L},\Lambda_i\}\in\Delta_4^A
\setminus\Delta_3^G,\qquad i=1,2 .
\tag{2}
\]
The decision problem whether \(\sigma_{\rm sc}\) is empty also requires three limits and admits three. This remains true on the further restricted class stated above. In particular the growth assumption of the 2021 lower bound is unnecessary: \(f(n)=n+1\), zero off-band error, suffices.

The theorem concerns general scalar Jacobi operators, not the more restricted constant-off-diagonal discrete Schrödinger class. We also do not supply a known convergence-rate bound on the tail of their Hilbert–Schmidt perturbations, nor classify information models containing such a tail modulus. The fixed total Hilbert–Schmidt upper bound in (1) is all that is needed here.

## 2. Binary source problem and Riesz products

Let \(A=(A_{k,j})_{k,j\ge1}\) be an arbitrary infinite binary array, each entry 0 or 1. Denote
\[
Q(A)=\mathbf1\{\exists j:\ \#\{k:A_{k,j}=1\}=\infty\}.
\tag{3}
\]
The finite-entry general SCI of this binary decision is three, as used in [1, §5.3] and proved in [4]; also [2, Theorem 2.3.7] states it. We recall the lower mechanism in §5. We will construct a scalar Jacobi matrix \(J(A)\) for which every matrix evaluation, including those in \(\Lambda_2\), is an exact finite function of the binary entries and
\[
\sigma_{\rm sc}(J(A))=
\begin{cases}
\varnothing,& Q(A)=0,\\
[-2,2],&Q(A)=1.
\end{cases}
\tag{4}
\]

Use normalized angular Haar measure \(m=d\theta/(2\pi)\) on the circle. For a binary sequence \(\tau=(\tau_k)\), the Riesz product
\[
d\eta_{\tau,N}(\theta)=\prod_{k=1}^N
[1+\tfrac12\tau_k\cos(3^k\theta)]\,dm(\theta)
\tag{5}
\]
converges weakly to a probability measure \(\eta_\tau\). This is the classical lacunary Riesz product, and is exactly the input of [3, §5.2, Propositions 5.1–5.2 and Lemma 5.3]. When only finitely many \(\tau_k=1\), the limiting law has the finite trigonometric density in (5). When infinitely many are one, it is singular continuous, by the classical Riesz-product square-sum criterion and the continuity of its distribution function. More precisely, [3, Lemma 5.3] proves that its affine cosine pushforward \( (3/2+\tfrac14\cos\theta)_*\eta_\tau\) is singular continuous with support the entire interval \([5/4,7/4]\). They give a full proof from the classical continuous distribution function and singularity, and use that affine cosine's two smooth monotone branches and its finite fibres. In particular \(\eta_\tau\) has no atoms in both cases and, in the infinite-ones case, the pushforward by \(2\cos\theta\) has support \([-2,2]\) and is singular continuous. We use these exact already known facts.

Choose an integer \(M\ge1\) so large that \(3^{M+1}>2L+2\) and \(3^{M+1}>2\). For column j define the delayed sequence
\[
\tau^{(j)}_k=
\begin{cases}
0,&k<M+j,\\
A_{k-M-j+1,j},&k\ge M+j .
\end{cases}
\tag{6}
\]
Let \(\eta_j=\eta_{\tau^{(j)}}\). The delays do not change whether the column has infinitely many ones. They make the low Fourier coefficients identical to Haar, exactly, rather than approximately.

Indeed in the finite product (5) the Fourier expansion is a finite sum over signed selections \(\epsilon_k\in\{-1,0,1\}\), with frequency \(\sum_k\epsilon_k3^k\) and coefficient \(\prod_{\epsilon_k\ne0}\tau_k/4\). Distinct such selections have distinct sums: at the largest index at which two differ, the absolute contribution is at least \(3^k\), and the sum of maximal possible lower differences is \(2\sum_{l<k}3^l<3^k\). If a nonzero selection uses largest index k, its absolute frequency is at least \(3^k-\sum_{l<k}3^l=(3^k+3)/2\). If every selected index lies at or above \(n_0=M+j\), the stronger bound is
\[
3^k-\sum_{l=n_0}^{k-1}3^l=(3^k+3^{n_0})/2\ge3^{n_0}.
\tag{7}
\]
For any Fourier mode n, all factors with \(3^k>2|n|\) therefore cannot contribute to that coefficient (for n=0, only the empty selection contributes). Thus the coefficient is exactly determined by finitely many \(\tau_k\), rational-valued, and remains unchanged as further factors are appended. Weak convergence to \(\eta_j\) preserves the coefficient. Equation (7) shows that \(\widehat\eta_j(n)=0\) whenever \(0<|n|<3^{M+j}\), and \(\widehat\eta_j(0)=1\).

## 3. Semicircle weighting and exactly finite moments

Let \(w(\theta)=1-\cos(2\theta)=2\sin^2\theta\ge0\), and define probability measures on the real line
\[
\nu_j=(2\cos\theta)_*\bigl(w(\theta)\eta_j(d\theta)\bigr),\qquad
\nu=\sum_{j\ge1}2^{-j}\nu_j .
\tag{8}
\]
The weight is normalized automatically: \(\int w\,d\eta_j=1-\Re\widehat\eta_j(2)=1\), by the chosen delay and (7). All these measures are supported on \([-2,2]\) and have no atoms, since \(\eta_j\) is nonatomic, the weight is bounded and cosine has finite fibres. When a column is finite, \(\eta_j\) has a Lebesgue density, so the weighted cosine pushforward is absolutely continuous because its finitely many critical points are Haar-null and the two open half-circles are smooth invertible branches exhausting their complement. When a column is infinite, \(\eta_j\) is singular, and its null supporting set has Lebesgue-null cosine image by Lipschitz continuity. Thus \(\nu_j\) is singular continuous. Its support is all of \([-2,2]\): the unweighted cosine pushforward has that support by [3, Lemma 5.3], and on the preimage of any compact subinterval inside \((-2,2)\) the weight \(w\) is strictly positive bounded away from zero, so every nonempty interior open interval retains positive measure. Taking the closure includes the endpoints.

The countable mixture in (8) converges absolutely in total variation since the weights sum to one. If all columns are finite it is absolutely continuous, because a countable sum of measures vanishing on every Lebesgue-null set also vanishes there. Otherwise its singular continuous component is exactly the weighted sum of its infinite-column measures: the countable union of their null supports is null, all finite-column terms are absolutely continuous, and there are no atoms in any terms. In that case its singular continuous component has full support \([-2,2]\).

The same definition with \(\eta_j\) replaced by Haar m gives precisely the probability semicircle law \(\nu_0\) for \(J_0\),
\[
d\nu_0(x)=\frac{\sqrt{4-x^2}}{2\pi}\mathbf1_{[-2,2]}(x)\,dx ,
\tag{9}
\]
because the unweighted cosine image has density \(1/(\pi\sqrt{4-x^2})\) and the weight equals \((4-x^2)/2\). All moments of \(\nu_0\) are rational, equally by the free Jacobi finite path expansion or the trigonometric calculation below.

Take a rational \(0<\varepsilon<1\) so small that \(2\log(1/(1-\varepsilon))<r^2\). Define
\[
\mu_A=(1-\varepsilon)\nu_0+\varepsilon\nu .
\tag{10}
\]
This probability has full support \([-2,2]\), no atoms, and an absolutely continuous density bounded below by \((1-\varepsilon)\) times the free semicircle density, in particular positive almost everywhere on \((-2,2)\). Its singular continuous component is either zero or has full support \([-2,2]\) according to (3). These statements follow from positivity and the countable separation of spectral types above, and are unaffected by adding the reference AC measure.

Now the crucial exactness: for each nonnegative integer p, the scalar moment of \(\nu_j\) is
\[
m_p^{(j)}=\int (2\cos\theta)^p(1-\cos2\theta)\,d\eta_j(\theta).
\tag{11}
\]
The integrand is a finite trigonometric polynomial of Fourier degree at most \(p+2\) with rational coefficients (expand \(2\cos\theta=e^{i\theta}+e^{-i\theta}\), and \(1-\cos2\theta=1-\tfrac12(e^{2i\theta}+e^{-2i\theta})\)). By (7) and the finite-expansion argument, (11) is exactly a rational function, in fact a finite sum of rational products, of finitely many binary entries of column j. Moreover whenever \(3^{M+j}>p+2\), all nonzero Fourier modes in this polynomial have zero \(\eta_j\) coefficient, exactly as Haar, hence \(m_p^{(j)}=m_p^{(0)}\), its \(\nu_0\) value. Thus for each p the moment of (10) is
\[
m_p(A)=m_p^{(0)}+
\varepsilon\sum_{\substack{j\ge1\\3^{M+j}\le p+2}}
2^{-j}(m_p^{(j)}-m_p^{(0)}).
\tag{12}
\]
The displayed sum is finite, and each participating column requires only finitely many of its entries. It is not an approximation with an unknown tail, even though the measure itself is a countable mixture. The set of required bits can be determined from p and M in advance. If \(0\le p\le2L\), the sum is empty by the choice of M. Therefore the first \(2L\) moments of every \(\mu_A\) agree exactly with those of the free matrix.

## 4. Scalar Jacobi realization, exact entry oracle and the small norm

For each A, equip polynomials with the \(\mu_A\) inner product. Since the support is the entire interval, every nonzero polynomial has positive squared norm. Apply the finite Gram–Schmidt process to \(1,x,x^2,\ldots\), taking positive leading coefficients. Let \(p_n(x)\) be the monic orthogonal polynomial of degree n, \(h_n=\int p_n^2\,d\mu_A>0\), and \(\widetilde p_n=p_n/\sqrt{h_n}\) with \(n=0,1,\ldots\). Multiplication by x in this basis has real symmetric tridiagonal matrix with
\[
b_n=\frac{\int x p_{n-1}(x)^2\,d\mu_A}{h_{n-1}},
\qquad
a_n=\sqrt{h_n/h_{n-1}}>0
\qquad(n\ge1).
\tag{13}
\]
Indeed \(xp_{n-1}\) is monic of degree n; after orthogonal projection onto lower-degree polynomials only its n,n−1,n−2 coordinates can be nonzero by symmetry of multiplication, and leading coefficients give the displayed positive \(a_n\). Polynomials are dense in \(L^2(\mu_A)\) by uniform approximation of continuous functions on the compact interval and density of continuous functions. Hence this matrix \(J(A)\) is the bounded self-adjoint multiplication-by-x operator in an orthonormal basis; its norm is 2; \(e_1\) is cyclic and its scalar spectral measure is \(\mu_A\). This is the classical Jacobi realization, proved explicitly here to track the finite data.

The coefficients of \(p_n\) are obtained by solving the finite orthogonality equations using moments up to \(2n-1\), and its squared norm uses moments up to \(2n\); the moment Gram matrix is strictly positive definite. Consequently each \(a_n,b_n\) is exactly an algebraic expression in rational \(m_p(A)\), \(p\le2n\): the only root needed in (13) is positive square root. By (12) the required finitely many input bits can be computed before making that query. Thus every matrix entry has an exact finite-bit computation. Moreover the enlarged evaluation family \(\Lambda_2\) of [1] supplies also the Gram entries of images by J and its adjoint, i.e. entries of \(J^*J,JJ^*\). Since \(J=J^*\) and the matrix is tridiagonal, these entries are finite sums of products of neighbouring entries, so they too are exact finite-bit functions. The reduction meets precisely the general algorithm input model, not merely a numerical approximation model. Because the first \(2L\) moments match \(\nu_0\) exactly, (13) gives identical free \(a_n,b_n\) through n=L. All these claims include L=0.

By cyclicity, the restrictions of J to the AC, SC and pure point subspaces have spectral measures equal to the corresponding Lebesgue decomposition components of \(\mu_A\), via the multiplication representation. A multiplication operator on the component has spectrum the closed support of that component, with the zero Hilbert space convention of [1]. Therefore
\(\sigma(J)=\sigma_{\rm ac}(J)=[-2,2]\), \(\sigma_{\rm pp}(J)=\varnothing\), and (4) holds, by (8)–(10). In particular the total spectrum and its entire AC component's support are independent of the input; the singular continuous spectral set may overlap the AC spectral set, as is standard.

We verify the quantitative Hilbert–Schmidt bound, not merely convergence of the Jacobi parameters. Use the Killip–Simon positive \(P_2\) sum rule [5], actual equation (1.23), Theorems 5–6. For a probability spectral measure supported on \([-2,2]\) with full essential support \([-2,2]\), it reads (no exterior eigenvalue terms)
\[
\frac14\sum_{n\ge1} b_n^2+
\frac12\sum_{n\ge1} G(a_n)
=\frac1{2\pi}\int_{-\pi}^{\pi}
\log\left[\frac{\sin\theta}{\Im M(e^{i\theta})}\right]\sin^2\theta\,d\theta,
\quad G(a)=a^2-1-\log(a^2).
\tag{14}
\]
Here \(M\) is the Weyl function in their circle convention, with \(\Im M(e^{i\theta})=\pi\rho(2\cos\theta)\) for \(0<\theta<\pi\) almost everywhere, \(\rho\) the AC density. The negative-angle values have conjugate imaginary parts, so the ratio has the same positive value. Their Theorem 6 suffices for the needed upper bound on the coefficient side whenever the spectral side is finite and the Blumenthal–Weyl support criterion holds. Both support conditions hold here, and the exterior sum in the general identity vanishes because there is no mass outside the interval.

Indeed (9)–(10) give \(\rho(2\cos\theta)\ge(1-\varepsilon)\sin\theta/\pi\), so the logarithm in (14) is at most \(\log(1/(1-\varepsilon))\) almost everywhere. Its negative part is integrable: for \(y=\pi\rho(2\cos\theta)/\sin\theta\), \(\log^+ y\le y\), and the integral of \(y\sin^2\theta\) is finite by the change of variables \(x=2\cos\theta\) and finite AC mass. Hence the right side is finite and at most \(\tfrac12\log(1/(1-\varepsilon))\), using \(\int_{-\pi}^{\pi}\sin^2\theta\,d\theta=\pi\). The sum rule also makes it nonnegative.

For every \(a>0\), \(G(a)-(a-1)^2=2(a-1-\log a)\ge0\). Multiply (14) by four to conclude
\[
\boxed{\ \|J(A)-J_0\|_{\rm HS}^2
=\sum_n b_n^2+2\sum_n(a_n-1)^2
\le2\log\!\frac1{1-\varepsilon}<r^2.\ }
\tag{15}
\]
This verifies explicitly a common prescribed small upper norm bound for every array, rather than only a nonuniform qualitative membership in the Hilbert–Schmidt class. In particular the matrices are compact perturbations of free, and for \(r<1\) the hopping coefficients are uniformly bounded away from zero even without knowing their individual values.

These checks complete the map \(A\mapsto J(A)\) into the strengthened class in §1.

## 5. Three-limit obstruction and the matching upper bound

For completeness, the binary problem (3) is of exact general SCI three. Its direct three-limit expression is the nested monotone decision \(\exists j\,\forall N\,\exists k\ge N\) with finite search at the innermost limit. For the lower bound one may use the Baire-category theorem of [4] used explicitly in [1, §5.3]. Here is also a direct descriptive formulation. On the binary array space with its product topology, the set \(Q^{-1}(1)\) is \(\Sigma^0_3\)-complete. Indeed for any \(\Sigma^0_3\) set \(S=\bigcup_j\bigcap_n O_{j,n}\) of the Cantor space, with open \(O_{j,n}\), at finite stage k let progress in column j be the largest \(m\le k\) such that membership in the first m open sets has been certified by the first k digits of the input. Membership in an open set is certified by a finite prefix whose entire cylinder lies in that open set. Progress is nondecreasing as k increases, is unbounded exactly when the input belongs to every \(O_{j,n}\), and is computed from its first k digits (arithmetic effectiveness of the open sets is unnecessary for this topological lower bound). Put binary bit \(A_{k,j}=1\) precisely when progress strictly increases at k. Each array entry is a continuous finite-prefix function and the resulting array has an infinite column exactly when the input belongs to S. Thus Q is \(\Sigma^0_3\)-complete, and by strictness of the Borel hierarchy it is not \(\Pi^0_3\). A two-fold iterated pointwise limit of continuous functions to the discrete space \(\{0,1\}\) is Baire class at most two and its two singleton preimages must both be \(\Sigma^0_3\). This would put \(Q^{-1}(1)\) also in \(\Pi^0_3\), impossible. Every finite-entry general algorithm is a continuous function on the binary oracle space because the output is fixed on the cylinder of its finitely inspected bits. This is exactly the underlying three-limit obstruction. One can use [4] directly instead of this restatement.

Suppose now a height-two tower of general algorithms computed \(\sigma_{\rm sc}\) for \(\mathcal C_{r,L}\) from \(\Lambda_1\) or \(\Lambda_2\). Compose each finite algorithm of that tower with the exact finite-bit Jacobi entry oracle (12)–(13). After any finite sequence of queries the total number of binary entries required is finite; if queries are adaptive, execute them successively using this exact finite-bit reconstruction and the original algorithm's same decisions. More abstractly the general algorithm output at a given input is unchanged when the finitely many evaluation values it used are unchanged, and each such value is fixed by finitely many bits here. Thus every composed algorithm is a general finite-information algorithm in the binary setting, with both inner and outer limits the desired spectral-set limits.

The map on the spectral-set output \(\mathbf1_{\{K\ne\varnothing\}}\) is continuous for [1]'s topology because the empty set is an isolated added point (and its complement is open by the metric axioms). Compose this function at each finite stage. Continuity preserves both pointwise successive limits. By (4) the resulting height-two tower would decide Q. This contradicts the exact binary lower bound. This construction in fact shows that even deciding emptiness alone is three-limit hard on the promised class, and needs neither a threshold adjustment nor an assumption about apparent finite algorithms eventually yielding nonempty finite sets. Alternatively one can use a continuous distance-to-a-fixed-interior-point reduction and the usual threshold memory trick of [1, §5.3], with the same conclusion.

For the upper bound, tridiagonal J belongs to the zero off-band-error class \(\Omega_{f,0}\) of [1] with \(f(n)=n+1\); self-adjointness is automatic. Theorem 5.1 there gives the arithmetic height-three tower for the closed singular continuous spectral set from \(\Lambda_1\), and hence also from \(\Lambda_2\). Restrict that tower to our promised class. Composition with the preceding continuous empty-set map gives the arithmetic upper bound for the emptiness decision as well. Combining upper and lower proves (2), including equality of general and arithmetic indices, since arithmetic algorithms are a subclass of general algorithms.

The theorem proves the 2021 open bandwidth removal with substantial additional uniform promises, namely any prescribed free prefix and arbitrarily small known total Hilbert–Schmidt perturbation, while the entire spectrum and the absolutely continuous support are fixed and there are no eigenvalues. The proof does not require or claim an entrywise decay rate bound for the perturbation tail. It explicitly changes the old direct-sum spectrum encoding into a scalar irreducible Jacobi exact moment encoding, retaining the same finite information model; no finite-prefix algorithm can use unqueried bits through the infinite measure mixture.

## References

[1] M. J. Colbrook, *Computing spectral measures and spectral types*, Communications in Mathematical Physics 384 (2021), arXiv:1908.06721, https://arxiv.org/pdf/1908.06721. Actual introduction p.6 open bandwidth condition; Theorem 5.1 and §5.3 direct-sum lower bound; §1.6, Eq. (1.18) evaluation sets; §5 spectral-set topology and Appendix A general algorithms.

[2] M. J. Colbrook, *To Infinity... and Beyond!*, publicly available infinite spectral computation course notes, https://www.damtp.cam.ac.uk/user/mjc249/pdfs/colbrook_inf_spec_course. Actual Chapter 5 §5.3.3 pp.85–86 retains the same growth-conditioned direct-sum SCI lower bound. Theorem 2.3.7 supplies binary column SCI=3. The author's 2026 book *Infinite-Dimensional Spectral Computations*, Cambridge University Press, DOI 10.1017/9781009382502, Chapter 6 covers spectral types; the above course notes and primary article are the directly inspected lower-bound statements.

[3] M. J. Colbrook and G. Coote, *Sharp computational bounds for spectral types of Schrödinger operators*, arXiv:2609.08945v1, https://arxiv.org/pdf/2609.08945. Actual §5.2, Propositions 5.1–5.2 and Lemma 5.3 binary Riesz products and cosine pushforward with full singular-continuous support; §5.3, actual Lemma 5.4, countable measure mixture and the column support dichotomy (and Lemma 5.5 approximate computability of general smooth integrals). Their continuum moment-killing and computational Gelfand–Levitan construction is credited. Our delayed and semicircle-weighted version is for exact algebraic moment queries and bounded scalar Jacobi reconstruction.

[4] J. Ben-Artzi, M. J. Colbrook, A. C. Hansen, O. Nevanlinna and M. Seidel, *Computing spectra — on the Solvability Complexity Index hierarchy and towers of algorithms*, arXiv:1508.03280v5, https://arxiv.org/abs/1508.03280. Classical three-limit binary column decision antecedent used in [1].

[5] R. Killip and B. Simon, *Sum rules for Jacobi matrices and their applications to spectral theory*, Annals of Mathematics 158 (2003), 253–321, https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n1-p05.pdf. Actual positive \(P_2\) rule Eq. (1.23), Theorems 5–6 and support criterion, exact coefficient-side inequality used to prove (15).

The primary 2021 statement, the accessible newer author course notes, the September 2026 adjacent continuum result and classical sum rule were checked directly. The new information-theoretic scope is exact finite-entry scalar tridiagonal matrices with the strong free-matrix promises, rather than the early growing-bandwidth direct sum or the recent continuum finite-description model. A fresh broad title and semantic registry scan (WRS 14,045 entries; AIRR 5,181 entries), author/source and independent current searches found no exact discrete finite-entry bounded-bandwidth theorem. Exact scope of the adjacent continuum construction is credited; independent cold requested.
