# Ordinary trace Lipschitz versus operator Lipschitz on the plane

28 December 2026. I found an explicit source question and no theorem in the checked material that rules out the proposed example.

## The direct source

A. B. Aleksandrov and V. V. Peller, [Functions of compact operators under trace class perturbations, arXiv:2402.09843v1](https://arxiv.org/pdf/2402.09843v1#page=7), §4, p. 7, first state the separate problem of describing continuous functions on the plane preserving trace-class differences of compact normal operators. They then compare ordinary operator Lipschitz and ordinary trace-class Lipschitz functions on closed subsets of the complex plane and say they “still do not know whether these two classes have to coincide.” See [English publication record](https://doi.org/10.1090/spmj/1843). Attribute the wording to the arXiv version. A real $C^1_c(\mathbb R^2)$ counterexample on the whole plane would answer that coincidence question negatively. It would also separate the classes on a compact disk if its bad operator tests lie there. This alone does not classify all functions preserving trace class. If the bad tests approach the origin it disproves necessity of local operator Lipschitzness for the compact-normal problem.

## The apparent contradiction in the survey

[Aleksandrov and Peller, Operator Lipschitz functions, arXiv:1611.01593v1](https://arxiv.org/pdf/1611.01593v1), §§3.1 and 3.6, makes two distinct comparisons.

* Theorem 3.1.2 uses **both** $N_1R-RN_2$ and $N_1^*R-RN_2^*$ for ordinary operator Lipschitzness. The ordinary trace-class analogue in Theorem 3.1.4 controls their sum. For real $f$ the doubled output is $2\|f(N_1)R-Rf(N_2)\|_1$. Theorems 3.1.3 and 3.1.5 define the stronger commutator conditions with a single input and unrestricted $R$.
* Theorems 3.6.3 and 3.6.4 identify $CL(F)$ with $CL_{S_1}(F)$ on planar closed sets and give equality of those seminorms on perfect sets. They refer to the stronger single-input hypotheses. Theorem 3.6.5 identifies $OL$ with $OL_{S_1}$ on the **real line**, and the remark extends this to the unit circle. Real-valued output does not force a planar domain to be real. The notation in the 2024 paper's §2 is explicitly restricted to real sets there.
* In a diagonal model on a finite set the two inputs are $Y_{zw}=(z-w)R_{zw}$ and $U_{zw}=(\bar z-\bar w)R_{zw}$. A trace bound for $f$ acts on the graph of the second multiplier over the first. Duality gives a quotient estimate for the adjoint. It does not give the graph estimate in operator norm. This distinction survives arbitrary multiplicities. Complex conjugation itself is isometric for ordinary differences in both norms and fails the stronger uniform commutator test on the plane.
* A true example must be uniformly operator Lipschitz on every straight line and circle by restriction. The sufficient Besov condition of Theorem 3.7.2 would force ordinary operator Lipschitzness, so a construction cannot also have finite $B^1_{\infty,1}(\mathbb R^2)$ seminorm. Compactly supported real $C^1$ regularity does not imply that condition. Here differentiability means with respect to the real coordinates.

## Further consequence independent of the separation construction

The compact-normal question in §4 has the following characterization by local finite matrix tests. For a continuous function $f$ on $\mathbb C$ the condition
\[
 N-M\in S_1\ \Longrightarrow\ f(N)-f(M)\in S_1
 \quad\text{for all compact normal }N,M
\]
is equivalent to a uniform **finite-dimensional** ordinary trace-class Lipschitz bound on some closed disk $|z|\le\delta$, $\delta>0$. It also suffices to assume just the finite-dimensional condition for bounded normal pairs of pure point type in this disk. The proof uses no approximation of a continuous spectral measure.

For sufficiency replace finitely many eigenvalues outside the disk by zero in each compact normal operator. This changes each operator and its image by finite rank. In the disk take any finite-rank spectral-coordinate projections $P,Q$ in eigenbases of $N,M$, respectively, and write $N_P,M_Q$ for their restrictions. Set $R=PQ$ between these finite spaces. Apply the finite Lipschitz bound to the orbit of $N_P\oplus M_Q$ under the skew matrix with off-diagonal blocks $R,-R^*$. Differentiate at zero. The trace norm of an off-diagonal block matrix is the sum of the trace norms of the two blocks. Dropping one output gives
\[
 \|P(f(N)-f(M))Q\|_1
 \le C\bigl(\|P(N-M)Q\|_1+\|P(N^*-M^*)Q\|_1\bigr)
 \le2C\|N-M\|_1 .
\]
Exhaust both eigenbases and use lower semicontinuity of the trace norm, or finite-rank dual tests. The same argument works for arbitrary pure point pairs. In a nonseparable space restrict to the closed span of the ranges of the two compact normal operators, a separable common reducing space with common zero complement.

For necessity, if every disk fails, choose finite normal matrices $S_j,T_j$ of norms $\le2^{-j}$ with trace ratio greater than $2^{j+2}$. Use the orbit of $S_j\oplus T_j$ by an ordinary block rotation mixing the two summands. For any block diagonal matrix $\operatorname{diag}(A,B)$ its change under this rotation has trace norm $2|\sin\theta|\|A-B\|_1$ by tensoring a rank-one projection difference with $A-B$. The ratio therefore stays fixed, for complex $f$ as well. Choose a small nonzero angle so the output is $\le1$, then finitely many copies so the output lies in $[1,2]$. Direct summation over $j$ produces compact normal operators with summable trace inputs and divergent trace outputs, a contradiction. This bypasses the failure of affine interpolation between two normal operators.

The same argument does not, by itself, extend finite trace tests to all bounded normal operators with continuous spectra. Replacing spectra by finite nets controls the operator norm, and for unrestricted ordinary operator Lipschitzness finite tests suffice by finite spectral approximation and reducing a finite-spectrum commutator to finite spans for given test vectors. The corresponding trace approximation needs a separate argument.

The separate Fourier cutoff audit now supplies the missing continuous-spectrum transfer, so the characterization can use ordinary $OL_{S_1}$ on a neighborhood of zero with all bounded normal tests. The direct sum proof for necessity and the simple compact spectral-projection proof for sufficiency stand independently.

## Further literature checks

* [Kissin, Potapov, Shulman and Sukochev, Journal of the London Mathematical Society (2025)](https://doi.org/10.1112/jlms.70218), [author version](https://repository.londonmet.ac.uk/10510/1/Operator%20Lipsch%20Func%20Revision%20of%20Submission%20NEWVAR%20without%20showkeys.pdf), Theorem 2.1 and Example 6.6(i), distinguish ordinary ideal Lipschitzness and commutator boundedness. Example 6.6(i) explicitly records strict inclusion of the trace-class commutator class in the trace-class ordinary class on some planar sets. Their principal result for nontrivial Boyd indices covers Schatten ideals $1<p<\infty$. It supplies neither a uniform endpoint estimate nor an ordinary $S_1$-to-operator implication.
* [Aleksandrov and Peller, Functions of pairs of commuting self-adjoint operators under relatively bounded perturbations, arXiv:2603.21351v1](https://arxiv.org/pdf/2603.21351v1), [publication](https://doi.org/10.1090/proc/17914), Theorems 4.1, 4.7 and 4.8 use weighted divided differences as Schur multipliers and weighted Besov sufficient conditions. They do not derive these hypotheses from ordinary trace Lipschitzness.
* [Peller, arXiv:2608.16731v1](https://arxiv.org/pdf/2608.16731v1) and the earlier Aleksandrov–Nazarov–Peller work cited there separate behavior through $p=2$ for functions of **noncommuting** self-adjoint pairs. These use a different functional calculus. On commuting pairs their Besov hypothesis already suffices for ordinary operator Lipschitzness.
* [McDonald, Sukochev and Zanin, arXiv:2605.07564v2](https://arxiv.org/pdf/2605.07564v2), §2.1 and Appendix A, formulate their Löwner criterion for self-adjoint operators. The compression argument in Appendix A would require arbitrary common compressions of normal operators to remain normal. [Aleksandrov, Peller and Zhukov, arXiv:2612.12183v1](https://arxiv.org/pdf/2612.12183v1) concerns self-adjoint relative perturbations and a trace formula.
* [Caspers, Sukochev and Zanin](https://doi.org/10.5802/aif.3195) give weak trace bounds for Lipschitz functions of commuting tuples. This addresses $(S_1,S_{1,\infty})$ and does not give the required strong trace estimate. [Aleksandrov and Peller, arXiv:1108.4637v1](https://arxiv.org/abs/1108.4637) distinguish ordinary and unrestricted commutator moduli for normal operators.

I checked arXiv titles, OpenAlex searches and citations, Crossref titles and selected Semantic Scholar citations through records available on 28 December 2026. OpenAlex returned 108 citing works for the survey, 17 for the normal moduli paper, 40 for the normal perturbation paper and zero for the 2025 English publication of the compact paper. The Semantic Scholar DOI record also listed no citations for that publication. These are database counts, with incomplete coverage and possible duplicate versions. Crossref places the English publication in St. Petersburg Math. J. 36 (2025), issue 1, pp. 1–7. The journal landing page did not provide accessible full text in this search. The direct source question is verified against the English arXiv text. This review is not a priority claim or proof that no other resolution exists.
