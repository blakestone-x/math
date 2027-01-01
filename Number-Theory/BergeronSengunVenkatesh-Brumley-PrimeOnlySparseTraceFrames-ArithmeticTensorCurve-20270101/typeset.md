# Prime-only quantitative independence and sparse trace frames for automorphic representations

Blake Stone — January 1, 2027. Conditional consequence of the reported arithmetic tensor curve (family 389).

## Abstract

Bergeron, Şengün and Venkatesh's 2016 quantitative linear-independence lemma uses Hecke eigenvalues over all ideals of norm at most a power of the product of catalogue size and conductor. Classical GRH-conditional pairwise multiplicity-one bounds already use primes of norm \(O(\log^2 Q)\). We combine the reported all-coefficient critical-line and temperedness results with a smoothed prime Gram matrix to strengthen the multi-representation statement: prime-only observations of norm \(O(k^2\log^2 Q)\) are a uniformly conditioned frame on every \(k\)-sparse subspace of a catalogue of centered cuspidals of bounded rank and conductor. The cutoff does not depend on the catalogue size. Masking an individual representation's ramified entries by zero avoids requiring a common unramified prime set. A weighted random subsample of \(O(k^2\log R)\) primes (fixed rank) suffices for a catalogue of size \(R\). We also obtain a fixed positive trace-gap on a positive weighted fraction of primes at the pairwise logarithmic-squared scale, rather than mere non-equality. The classical log-squared exact pairwise theorem and Gram matrix antecedent receive explicit credit. The new bounds are conditional on the reported geometric reciprocity and critical-line results; neither foundational theorem is reproved here.

## 1. Exact historical antecedents and scope

We use the following primary historical sources.

- F. Brumley, *Effective multiplicity one on GL(n) and narrow zero-free regions for Rankin–Selberg L-functions*, American Journal of Mathematics 128 (2006), [author PDF](https://webusers.imj-prg.fr/~farrell.brumley/Research_files/EffMult1.pdf). The introduction reports the classical GRH-conditional exact pairwise result \(Y(\pi,\pi')=O(\log^2 Q)\) (citing Goldfeld–Hoffstein), and the article proves an unconditional polynomial-in-conductor result. Its equation (8), explicitly crediting Bushnell–Henniart for the finite conductor bound, gives the Rankin–Selberg analytic conductor estimate used below.
- N. Bergeron, M. H. Şengün and A. Venkatesh, *Torsion homology growth and cycle complexity of arithmetic manifolds*, Duke Mathematical Journal 165 (2016), 1629–1693, [arXiv:1401.6989](https://arxiv.org/abs/1401.6989), [accepted primary PDF](https://eprints.whiterose.ac.uk/id/eprint/97988/1/Reg_revised_3.pdf), Lemma 6.12. For \(r\) relevant GL(2) automorphic representations of conductor at most \(Q\), and a common omitted set of size \(O(\log Q)\), they obtain full rank of the Hecke eigenvalue matrix over all ideals of norm below \((rQ)^A\). Their proof explicitly constructs a smoothed Gram matrix and uses a Rankin–Selberg estimate. Our theorem strengthens this concrete matrix step in the reported GRH/tempered setting; we do not assert a new generic Gram method or a solution of their broader geometric homology conjecture.

We take as mathematical inputs the reported family 389 primary papers, in the pinned December 30, 2026 release:
- [Paper IV, *Spectral determinants and the zeros of completed L-functions*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.pdf), Theorem 1.1, §§2.1–2.4, especially the explicit local bounds in §§2.2–2.3, the signed trace (2.4), and Theorem 2.3, equation (2.9), the positive-time wave formula.
- [Paper VIII, *Langlands reciprocity and functoriality for general linear groups over number fields*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.pdf), Theorems 1.1–1.3 (all-place matching, centered cuspidals corresponding to compact irreducible types, and tensor functoriality). Its local pair factors agree with the restrictions of parameter tensor products. The temperedness assertion is part of the reported family and is used in the classical local conductor and factor normalization.

All these originating geometric and reciprocity assertions are taken conditionally. We do not reprove them, and the conclusion is not an unconditional theorem independent of them.

## 2. Statements

Fix a number field \(F\) and integer rank bound \(n\ge1\). Let \(\pi_1,\ldots,\pi_R\) be pairwise inequivalent centered unitary cuspidal representations over \(F\), each of degree at most \(n\), with analytic conductors at most \(Q\ge2\). Centered means trivial central character on the common positive scalar direction at infinity, as in Brumley's introduction and source Paper VIII Theorem 1.2. This restriction excludes arbitrarily close pure-time twists, which would otherwise obstruct a uniform separation assertion.

For a finite prime \(\mathfrak p\) of \(F\) write \(q=N\mathfrak p\), and define
\[
 a_i(\mathfrak p)=
 \begin{cases}
 \operatorname{Tr}A(\pi_{i,\mathfrak p}),&\pi_{i,\mathfrak p}\ \text{unramified},\\
 0,&\pi_{i,\mathfrak p}\ \text{ramified}.
 \end{cases} \tag{1}
\]
Here \(A\) is the unitary-normalized Satake conjugacy class. This zero is a deliberate publicly known mask, not an assertion that the actual ramified first local coefficient vanishes. In the reported tempered case \(|a_i|\le n\). This convention permits one common prime-measurement catalogue without requiring observations at local ramified factors or throwing away the union of all bad primes.

Choose a fixed nonnegative \(\phi\in C_c^\infty((1,2))\) with \(\int_0^\infty\phi(u)\,du=1\), and write
\[
 w_{\mathfrak p}=\log q\,\phi(q/X),\quad
 {\cal T}_{X}c(\mathfrak p)=X^{-1/2}\sqrt{w_{\mathfrak p}}\sum_{i=1}^R c_i a_i(\mathfrak p),
 \qquad X\ge2 . \tag{2}
\]
The vector norm on the output is ordinary Euclidean norm across primes with positive weights.

**Theorem 1 (finite prime-only sparse trace frame).** Conditional on family 389's reported inputs, there is a constant \(C=C(F,n,\phi)\), independent of \(R,Q,X\), such that
\[
 \left|X^{-1}\sum_{\mathfrak p}w_{\mathfrak p}
               a_i(\mathfrak p)\overline{a_j(\mathfrak p)}-\delta_{ij}\right|
 \le C\frac{\log(3Q)}{\sqrt X}. \tag{3}
\]
Consequently, for every \(1\le k\le R\) and \(0<\epsilon<1\), if
\[
 X\ge C^2 k^2\epsilon^{-2}\log^2(3Q)
\]
(with \(C\) enlarged as necessary), then for every vector \(c\) supported on at most \(k\) catalogue entries,
\[
 (1-\epsilon)\|c\|_2^2\le \|{\cal T}_Xc\|_2^2
                 \le (1+\epsilon)\|c\|_2^2. \tag{4}
\]
In particular taking \(k=R\) gives full row rank and a bounded condition number using only primes of norm at most \(O(R^2\log^2(3Q))\) for fixed error. The range is independent of \(R\) for fixed sparsity \(k\). The assertion is uniform over any finite catalogue with the stated rank and conductor bound.

**Theorem 2 (adversarial robustness and fixed-gap separation).** Under (4), if a subset of measurement primes of total weight \(\le \eta X\) is discarded, then for \(k\)-sparse \(c\) the lower bound in (4) is reduced by at most \(n^2k\eta\|c\|_2^2\). The upper bound is unchanged. Thus for \(\epsilon+n^2k\eta<1\) the frame remains stable under arbitrary such erasures. Taking (4) for sparsity \(2k\), any two \(k\)-sparse mixtures whose retained observations are within Euclidean error \(\sigma\) of a common observed vector differ in coefficient norm by at most
\[
 2\sigma(1-\epsilon-2n^2k\eta)^{-1/2}.
\]
This statement is stable identifiability, not an algorithmic assertion about finding an optimal sparse mixture.

For distinct \(i,j\), at \(X\ge C_1(F,n,\phi)\log^2(3Q)\) there are good-for-both primes of norm between \(X\) and \(2X\) with
\[
 |a_i(\mathfrak p)-a_j(\mathfrak p)|>1
\]
whose total weight is at least \(c_n X>0\), for a positive constant \(c_n\) depending only on the fixed rank bound. Their number is \(\gg_{F,n,\phi}X/\log(2X)\). This strengthens the classical conditional exact pairwise non-equality theorem with a stable unit-scale gap among many primes, not merely an arbitrarily small nonzero discrepancy.

**Theorem 3 (finite randomized catalogue compression).** Let \(0<\epsilon<1\) and \(0<\delta<1\). At a sufficiently large constant multiple of \(k^2\epsilon^{-2}\log^2(3Q)\) for \(X\), sample \(m\) primes independently with replacement from the distribution proportional to \(w_{\mathfrak p}\) on its positive support. If
\[
 m\ge C_2 n^4 k^2\epsilon^{-2}\log(4R^2/\delta)
\]
for an absolute constant \(C_2\), then with probability at least \(1-\delta\) the sampled matrix with entries \(m^{-1/2}a_i(\mathfrak p_l)\) satisfies the analogue of (4) simultaneously on every \(k\)-sparse vector, after increasing the implicit cutoff constant in \(X\). Thus there exists such a prime list (repetitions permitted), with the number of samples logarithmic in catalogue size. No claim is made about an implementation acquiring genuine automorphic observations, about the catalogue itself being effectively enumerated, or about a sharp information-theoretic sampling lower bound.

## 3. Smoothed prime power estimate from the reported wave trace

We first establish the exact uniform estimate needed for all three theorems. Let \(P_{\pi_i}\) be the irreducible global parameter of Paper VIII Theorem 1.2. Centering means it is trivial on time; its compact representation is irreducible. Use the coefficient
\[
 V_{ij}=P_{\pi_i}^{\vee}\otimes P_{\pi_j}
\]
in Paper IV. By Paper VIII Theorem 1.1 and its local pair compatibilities, \(\Lambda(V_{ij},s)\) is the completed Rankin–Selberg \(L(s,\pi_i\times\widetilde{\pi_j})\). This dual convention is the source's, so at a prime unramified for both,
\[
 b_{\mathfrak p}(V_{ij},1)=a_i(\mathfrak p)\overline{a_j(\mathfrak p)}.
\]
All its finite local power traces obey \(|b_{\mathfrak p}(V_{ij},m)|\le n^2\) even at ramified primes by source Paper IV §2.2 (unitary Weil action and nonpositive norm exponents of the monodromy strings). The archimedean gamma factor has at most \(D_0=[F:\mathbb Q]n^2\) factors \(\Gamma_{\mathbb R}(s+\mu_l)\), where \(\operatorname{Re}\mu_l\ge0\) by the actual list in Paper IV §2.3. Its conductor as in Brumley equation (8) satisfies
\[
 {\cal C}_{ij}\ll_{F,n}Q^{2n},
\]
with harmless fixed discriminant normalization, and the definition of analytic conductor controls \(Q_{ij}\prod_l(2+|\mu_l|)\) up to fixed constants. Distinct compact irreducibles have no nontrivial intertwiner, so the multiplicity of the trivial compact and time type in \(V_{ij}\) is precisely \(\delta_{ij}\). The only even-degree poles of this centered coefficient are at \(0,1\), with that multiplicity, by IV Theorem 1.1. All its zeros are on the critical line, and the completed function is entire of function-theoretic order at most one after the poles are cleared; no bound of one on individual zero multiplicities is asserted.

Write \(\Lambda(s)=\Lambda(V_{ij},s)\), \(\delta_{ij}=d\in\{0,1\}\), and \(\Xi(s)=[s(s-1)]^d\Lambda(s)\). This is an entire function of order at most one with zero multiset \(1/2+i\gamma\) (including multiplicities). The source's dual functional equation and conjugation of the Euler and gamma factors imply the reflection
\[
 \Xi(1/2+z)=\varepsilon\,\overline{\Xi(1/2-\overline z)}
 \quad (|\varepsilon|=1).
\]
For any possible zero at \(z=0\) of multiplicity \(m_0\), the canonical genus-one Hadamard product in the centered variable is
\[
 \Xi(1/2+z)=e^{A+Bz}z^{m_0}
 \prod_{\gamma\ne0}(1-z/(i\gamma))e^{z/(i\gamma)}.
\]
An entire function of order at most one has the required canonical product (zeros counted with multiplicity, \(\sum_{\gamma\ne0}(1+\gamma^2)^{-1}<\infty\)); no assumed asymptotic zero count is needed. The reflection preserves each factor under conjugation and \(z\mapsto-\bar z\), and multiplies the zero factor by \((-1)^{m_0}\). Comparing the exponentials shows \(\operatorname{Re}B=0\). At \(z=3/2\) the terms \(1/(i\gamma)\) have zero real part. Therefore
\[
 \operatorname{Re}\frac{\Xi'}{\Xi}(2)
 = \sum_{\gamma}\frac{3/2}{(3/2)^2+\gamma^2}. \tag{5}
\]
If the zero set is finite or empty the same canonical-product argument applies.

On the other hand, the Euler product at \(s=2\) bounds \(|L'/L(2)|\ll_{F,n}1\) using the uniform finite local power trace bound. For \(\operatorname{Re}(2+\mu_l)\ge2\), the gamma logarithmic derivative is \(O(\log(2+|\mu_l|))\) uniformly (Stirling in the right half-plane, with compact bounded remainder). Including the conductor derivative and the two polynomial factors gives
\[
 \left|\frac{\Xi'}{\Xi}(2)\right|
 \ll_{F,n}\log(3{\cal C}_{ij}).
\]
Since the summands of (5) are nonnegative, we obtain the uniform bound
\[
 \sum_{\gamma}(1+\gamma^2)^{-1}\ll_{F,n}\log(3Q). \tag{6}
\]
This proof records why the constant is controlled by conductor rather than by a fixed-representation zero-count constant. It is classical Hadamard/GRH reasoning, not a new zero counting theorem.

Now use source Paper IV Theorem 2.3 on positive times, with the signed harmonic wave trace (2.4):
\[
 W_V(x)=\sum_\gamma e^{i\gamma x}-d(e^{x/2}+e^{-x/2}),\quad
 -W_V=a_V(x)\,dx+
 \sum_{\mathfrak p,m\ge1}\log q\,q^{-m/2}b_{\mathfrak p}(V,m)\delta_{m\log q}.
\]
Write \(f_X(x)=e^{x/2}\phi(e^x/X)\), a smooth compactly supported function on the positive-time line when \(X\ge2\). Pairing the exact source identity with this test gives
\[
 \begin{split}
 \sum_{\mathfrak p,m\ge1}\log q\, b_{\mathfrak p}(V_{ij},m)\phi(q^m/X)
 &=d\left(X+\int_0^\infty\phi(u)\frac{du}u\right)\\
 &\quad-\sum_\gamma \widehat f_X(\gamma)
       -\int_0^\infty a_V(x)f_X(x)\,dx .
 \end{split} \tag{7}
\]
Indeed \(q^{-m/2} f_X(m\log q)=\phi(q^m/X)\), and the two even terms have exactly the displayed elementary integrals. The Fourier sign convention is that of the source and immaterial to absolute bounds.

Two integrations by parts on the fixed compact log-support of \(\phi\) give
\[
 |\widehat f_X(\gamma)|\ll_\phi\sqrt X(1+\gamma^2)^{-1}.
\]
For example changing \(u=e^x/X\) yields \(\widehat f_X(\gamma)=X^{1/2+i\gamma}\int\phi(u)u^{-1/2+i\gamma}\,du\), whose factor after \(X^{1/2+i\gamma}\) is the Fourier transform of one fixed smooth compactly supported function of \(\log u\). Summing with (6) is absolutely justified. The archimedean density in source (2.8) is
\[
 a_V(x)=\frac{e^{-x/2}}{1-e^{-2x}}\sum_l e^{-\mu_l x}.
\]
On the support of \(f_X\), \(x\ge\log X\) and \(\operatorname{Re}\mu_l\ge0\), so its integral times \(f_X\) is bounded uniformly by a constant depending only on \(D_0,\phi\). Applying (6)–(7) proves
\[
 \sum_{\mathfrak p,m\ge1}\log q\, b_{\mathfrak p}(V_{ij},m)\phi(q^m/X)
 =\delta_{ij}X+O_{F,n,\phi}(\sqrt X\log(3Q)). \tag{8}
\]

To remove the terms \(m\ge2\), the uniform local bound shows their total absolute contribution at most a constant times
\[
 \sum_{2\le m\le\log_2(2X)}\sum_{q\le(2X)^{1/m}}\log q
 \ll_F \sqrt X+X^{1/3}\log(2X)\ll_F\sqrt X .
\]
We used the elementary number-field Chebyshev estimate \(\sum_{N\mathfrak p\le y}\log N\mathfrak p\ll_F y\), following from the ordinary Chebyshev estimate and the fact that the sum of residue degrees over primes above a rational prime is at most \([F:\mathbb Q]\).

Finally mask precisely the primes ramified for either \(\pi_i\) or \(\pi_j\) when replacing \(b_{\mathfrak p}(V_{ij},1)\) by \(a_i(\mathfrak p)\overline{a_j(\mathfrak p)}\). At all other primes they agree. The sum of \(\log q\) over the pair's ramified primes is \(O_{F,n}(\log(3Q))\), since each such prime divides a positive power of a finite conductor. Each discrepancy has modulus at most a fixed multiple of \(n^2\). Thus its weighted cost is \(O_{F,n,\phi}(\log(3Q))\), uniform in the pair, not in the union of the whole catalogue. Combining this with (8) proves (3).

The same argument applied to the trivial GL(1) coefficient over \(F\), with its fixed conductor, also gives
\[
 W_X:=\sum_{\mathfrak p}w_{\mathfrak p}
 =X+O_{F,\phi}(\sqrt X). \tag{9}
\]
The source positive-time formula is a convenient direct way to obtain the classical smoothed explicit formula here, without assuming any additional analytic continuation of Rankin–Selberg products beyond the stated reported pair matching.

## 4. Proof of the frame and robustness theorems

Let \(G\) be the Hermitian Gram matrix associated with (2), with entries \(G_{ij}=X^{-1}\sum w_{\mathfrak p}\overline{a_i(\mathfrak p)}a_j(\mathfrak p)\). Equation (3) also bounds these conjugate entries. For any vector supported on at most \(k\) indices,
\[
 |\|{\cal T}_Xc\|_2^2-\|c\|_2^2|
 \le C\frac{\log(3Q)}{\sqrt X}\left(\sum_i|c_i|\right)^2
 \le Ck\frac{\log(3Q)}{\sqrt X}\|c\|_2^2.
\]
The claimed cutoff gives (4) simultaneously on these subspaces. In particular when \(k=R\), singular values lie between \(\sqrt{1-\epsilon}\) and \(\sqrt{1+\epsilon}\), proving the prime-only row-rank strengthening of the historical Gram method. We do not infer improved volume exponents for the entire BSV homological construction without analyzing its remaining steps.

For the erasure statement, at every prime a \(k\)-sparse coefficient vector satisfies
\[
 |\sum_i c_i a_i(\mathfrak p)|^2\le n^2 k\|c\|_2^2 .
\]
Multiplying by the removed total normalized weight at most \(\eta\) bounds the loss of squared output norm. Applying the retained lower bound to the difference of two \(k\)-sparse vectors (support at most \(2k\)), together with the triangle inequality for their residuals, proves the stated recovery inequality.

For the fixed-gap conclusion take two distinct \(i,j\), choose \(X\ge C_1\log^2(3Q)\) with constant sufficiently large, and use (3) to get
\[
 \sum_{\mathfrak p}w_{\mathfrak p}|a_i(\mathfrak p)-a_j(\mathfrak p)|^2\ge \tfrac74 X.
\]
Their ramification union contributes at most \(O_{F,n,\phi}(\log(3Q))\) by the same conductor argument (even with the mask), so after further increasing \(C_1\) the energy over primes unramified for both is at least \(3X/2\). Equation (9) bounds the total weight by \(5X/4\) after enlarging \(C_1\). At good primes of trace gap at most one the squared gap is at most one, and at the remaining good primes it is at most \(4n^2\). Thus if the remaining set has weight \(V\), its energy is at most \(5X/4+4n^2 V\), giving \(V\ge X/(16n^2)\). Each prime weight is at most \(\|\phi\|_\infty\log(2X)\); this yields the claimed number. In particular this is robust discrimination of normalized traces at a fixed accuracy: observations within error strictly less than \(1/2\) for both templates cannot agree at such primes. It is stronger than mere non-equality at some small prime but not asserted a sharp least-prime estimate.

## 5. Proof of the random compression theorem

Use the probability law \(\mathbb P(\mathfrak p)=w_{\mathfrak p}/W_X\). It is well defined for large \(X\) by (9). Its exact catalogue covariance has entries
\[
 C_{ij}^{\rm pop}= W_X^{-1}\sum_{\mathfrak p}w_{\mathfrak p}
                    \overline{a_i(\mathfrak p)}a_j(\mathfrak p).
\]
By (3) and (9), every entry differs from \(\delta_{ij}\) by \(O_{F,n,\phi}(\log(3Q)/\sqrt X)\). At \(X\) specified in Theorem 3, enlarge the constant to make this at most \(\epsilon/(2k)\).

For \(m\) independent samples the corresponding sample covariance entry is the mean of \(m\) independent complex variables \(\overline{a_i(\mathfrak p_l)}a_j(\mathfrak p_l)\), each of modulus at most \(n^2\). Hoeffding's inequality applied separately to real and imaginary parts, followed by a union bound over \(R^2\) pairs, gives
\[
 \Pr\!\left(\max_{i,j}|C_{ij}^{\rm sample}-C_{ij}^{\rm pop}|>\epsilon/(2k)\right)
 \le4R^2\exp(-c\,m\epsilon^2/(n^4 k^2))
\]
with an absolute \(c>0\). The stated lower bound on \(m\) makes this probability at most \(\delta\). On its complement, all sample entries differ from identity by at most \(\epsilon/k\). The same quadratic-form bound as in section 4 proves simultaneous (4) for every \(k\)-sparse input. In particular applying it at sparsity \(2k\) and replacing the deterministic operator by its sampled version gives the same elementary noisy identifiability of any two \(k\)-sparse candidate mixtures.

This sampling theorem is an application of classical concentration and entrywise coherence control. We do not claim optimal restricted-isometry sampling rates, nor that repetitions can always be avoided without changing the construction.

## 6. Prior attribution, necessity and limits

The logarithmic-squared scale of exact pairwise multiplicity one **is classical under GRH**: Brumley's 2006 introduction expressly credits the conditional bound, and his unconditional result has a different polynomial scale. Bergeron–Şengün–Venkatesh's 2016 Lemma 6.12 explicitly follows the idea of the Gram matrix on a much larger ideal catalogue. Our distinct statement is the quantitative prime-only well-conditioned sparse subspace, with individually masked ramification, a catalogue-size-independent prime range for fixed sparsity, and a sampled stable discrimination theorem. A direct recent quantitative trace-gap antecedent is Maher Mamah, Jake Doliskani and David Jao, *Spectral Theory of Isogeny Graphs and Quantum Sampling of Secure Supersingular Elliptic Curves*, [OpenCryptology 2026/171](https://opencryptology.org/2026/171/text), actual section 3.3 Theorem 5 and its proof (pp. 13–15). Under GRH their weight-two prime-level GL(2) case obtains a unit-scale normalized trace gap at some prime on a logarithmic fourth-power scale via a Rankin–Selberg second moment. We explicitly credit that quantitative separation prior, not merely exact pair distinction. Our smoothed logarithmic-squared conductor scale, arbitrary bounded rank, positive weighted proportion, sparse frame and per-representation ramification masks are distinct. The generic ingredients (GRH explicit formulas, Hadamard products, Chebyshev, matrix coherence, Hoeffding) are all classical. The recently reported all-place tensor reciprocity and critical-line theorem supply the simultaneous analytic hypotheses in all ranks for this particular proof.

Centered normalization is essential for a uniform bound with finite range: even distinct twists of one representation by arbitrarily nearby imaginary norm powers can have arbitrarily close traces on every prime in a fixed finite set. Likewise a fixed rank bound and conductor control are part of the quantitative statement. The bound \(k^2\log^2Q\) is sufficient, not a proven optimal dependence on sparsity or conductor. These statements do not claim that the previously unresolved geometric low-genus homology conjecture of Bergeron–Şengün–Venkatesh follows in full, nor solve the foundational reciprocity and GRH theorems independently.
