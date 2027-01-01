# Logarithmic cusp spectral tags with a constant relative gap

Blake Stone — January 1, 2027. A conditional prime-only spectral consequence of family 389 and the BSV–Brumley trace-frame theorem.

## 1. Problem and attribution

D. M. Kane, S. Sharif and A. Silverberg, *Quantum Money from Quaternion Algebras*, [primary manuscript, version 2024](https://opencryptology.org/2021/1294/versions/20240114T061328Z.pdf), §6.7 and Appendix B, ask for quantitative separation of the simultaneous unitary Brandt eigenvalue vectors. At prime level \(N\), their empirical data suggest that a gap \(\epsilon=1/(4\log_2 N)\) suffices with primes less than \(\log_2 N\). We do **not** establish that exact small-prime assertion.

M. Mamah, J. Doliskani and D. Jao, *Spectral Theory of Isogeny Graphs and Quantum Sampling of Secure Supersingular Elliptic Curves*, [primary 2026/171 PDF](https://opencryptology.org/2026/171.pdf), §3.3, Theorem 5 and Proposition 3, prove under relevant Rankin–Selberg GRH a unit normalized Hecke trace gap at some prime in an interval on the scale \((\log N)^4\), yielding constant separation of the corresponding unitary phase tuples. This is direct and important quantitative prior. They use all primes in the indicated interval, and their result is not merely an exact multiplicity-one statement.

Here we use the stronger smoothed prime-gap bound of our companion BSV–Brumley frame theorem, itself conditional on the reported all-coefficient critical-line and all-place parameter theorems of OpenAI family 389. That theorem has exact prime-gap proof from the positive-time wave trace of Paper IV (equation (2.9)) and pair matching of Paper VIII (Theorems 1.1–1.3). Our result is an improved robust **mathematical spectral tagging statement on the cusp space**, not a security proof, minting algorithm, quantum circuit, or practical hardware claim.

## 2. Statement

Let \(N\) be a sufficiently large prime, and let \({\cal F}_N\) be the set of distinct normalized simultaneous Hecke eigenforms of weight two and level \(\Gamma_0(N)\), with trivial nebentypus, including all distinct complex Hecke systems in \(S_2(\Gamma_0(N))\). Since there are no level-one weight-two cusp forms, this is the new cusp space. Classical multiplicity one and the dimension formula give \(R_N=|{\cal F}_N|=\dim S_2(\Gamma_0(N))\asymp N\). These are precisely the cuspidal systems relevant to the quaternionic spectral comparison; the noncuspidal constant eigenvector is excluded (the original KSS manuscript also excludes that easy state from valid notes).

Write \(\lambda_f(\ell)=a_\ell(f)/\sqrt{\ell}\) for the real normalized Hecke values at good primes. Deligne gives \(\lambda_f(\ell)\in[-2,2]\). For a list \(L\) of distinct primes define the purely mathematical unit-circle tag
\[
 v_f(L)=(e^{i\lambda_f(\ell)})_{\ell\in L}\in\mathbb C^{|L|}.
\]
These coordinates are the eigenvalue phases of the commuting normalized unitary Hecke operators considered by the two cited works.

**Theorem.** Conditional on the reported family 389 inputs, there are absolute \(A,c,C>0\) such that for every sufficiently large prime \(N\) one can select a set \(L_N\) of \(m\le C\log N\) distinct primes in
\[
 A\log^2 N\le\ell\le2A\log^2 N
\]
such that simultaneously for every \(f\ne g\) in \({\cal F}_N\),
\[
 \#\{\ell\in L_N:|e^{i\lambda_f(\ell)}-e^{i\lambda_g(\ell)}|\ge2\sin(1/2)\}
 \ge c m.
 \tag{1}
\]
In particular the pairwise Euclidean distance of all phase tags is at least \(2\sin(1/2)\sqrt{c m}\). This same relative-scale separation survives deleting any at most \(cm/2\) coordinates, with \(\sqrt{c m}\) replaced by \(\sqrt{cm/2}\).

Uniform random sampling of \(m=\lceil C\log N\rceil\) distinct primes without replacement from the interval has the asserted property with probability \(1-O(N^{-1})\) for sufficiently large \(C\). Furthermore \(m=\Omega(\log N)\) is necessary for any family of \(R_N\asymp N\) unit-circle tags with minimum pairwise distance at least a fixed positive constant times \(\sqrt m\), regardless of how tags are generated. Thus the logarithmic number of coordinates is optimal in order for this **relative** separation criterion (not necessarily for merely absolute separation by a fixed or shrinking constant).

This improves the relaxed prime-window scale and gives compressed robust relative separation, but enlarges the prime range beyond the original KSS empirical \(p<\log_2 N\) question. It is not a proof of that exact assertion and makes no statement about the additional Eisenstein eigenvector.

## 3. Positive fraction of separating primes

Fix \(N\) and any pair of distinct normalized cusp eigenforms \(f,g\). Their centered unitary cuspidal GL(2) representations over \(\mathbb Q\) have analytic conductor \(\ll N\) with fixed archimedean weight. In the companion frame theorem the smoothed explicit formula (equation (3)) gives, at \(X=A\log^2N\) with \(A\) sufficiently large uniformly in the family, and a fixed nonnegative smooth function \(\phi\) supported in \((1,2)\),
\[
 \sum_\ell (\log\ell)\phi(\ell/X)
 |\lambda_f(\ell)-\lambda_g(\ell)|^2\ge\tfrac74 X .
 \tag{2}
\]
Indeed the diagonal Gram entries are \(1+O(\log N/\sqrt X)\) and the off-diagonal entries \(O(\log N/\sqrt X)\) after normalization by \(X\). For large \(N\), \(2X<N\), so there are no omitted ramified primes in this interval. The sum of all weights is \(X+O(\sqrt X)\le5X/4\) by the trivial-coefficient formula in that same theorem. Every squared difference is at most 16. If \(W_{f,g}\) is the weight of primes in the interval whose gap exceeds one, then (2) is at most \(5X/4+16 W_{f,g}\). Therefore \(W_{f,g}\ge X/32\). Each prime weight is at most \(\|\phi\|_\infty\log(2X)\), so the number of gap-exceeding primes is at least \(c_0X/\log X\) for some absolute \(c_0>0\).

By the ordinary prime number theorem or elementary upper Chebyshev bound, the full prime list in \([X,2X]\) has at most \(C_0X/\log X\) primes. Thus at least a fixed fraction \(\alpha>0\) of this list separates **each** distinct pair by normalized gap greater than one, uniformly in \(N\) and the pair. This is stronger than the existence of a single separating prime.

For \(\lambda_f,\lambda_g\in[-2,2]\) with absolute difference in \((1,4]\),
\[
 |e^{i\lambda_f}-e^{i\lambda_g}|
 =2|\sin((\lambda_f-\lambda_g)/2)|
 \ge2\sin(1/2).
\]
The inequality follows since \(|(\lambda_f-\lambda_g)/2|\in(1/2,2]\), and the minimum of sine on the closed interval \([1/2,2]\) is \(\sin(1/2)\). Hence the same fixed fraction also separates the unitary phases with the claimed chord lower bound.

## 4. Uniform distinct-prime sample

Let the full prime list have size \(M\), and sample \(m=\lceil C\log N\rceil\) distinct primes uniformly without replacement. The ordinary prime number theorem gives \(M\asymp X/\log X\), so \(m/M\to0\) and in particular \(m\le\alpha M/2\) for all sufficiently large \(N\).

Fix any distinct pair. Before each draw, at least \(\alpha M-m\ge\alpha M/2\) separating primes of the original full list remain, regardless of the previous draws. Their conditional probability is at least \(\alpha/2\). If \(S_m\) counts separating draws and \(t>0\), successive conditioning gives
\[
 {\mathbb E}e^{-tS_m}
 \le(1-\alpha/2+(\alpha/2)e^{-t})^m.
\]
Take \(t=\log2\) and use Markov's inequality. Then
\[
 \Pr(S_m<\alpha m/4)
 \le e^{(\log2)\alpha m/4}(1-\alpha/4)^m
 \le e^{-c_1m}
\]
for \(c_1=\alpha(1-\log2)/4>0\). There are fewer than \(R_N^2=O(N^2)\) distinct ordered pairs. A union bound, choosing \(C\) so that \(c_1 C>3\), gives probability \(1-O(N^{-1})\) that every distinct pair has at least \(\alpha m/4\) separating coordinates. This proves (1) with \(c=\alpha/4\), also yielding deterministic existence. The sampling is over distinct classical prime labels without replacement; no assertion about implementing the Hecke unitaries physically or efficiently identifying an eigenform is required.

Squaring and adding the chord gap over these coordinates proves the relative Euclidean separation. After deleting at most \(cm/2\) coordinates, at least \(cm/2\) gap-bearing ones remain for every pair, proving the erasure assertion.

## 5. Matching lower bound in relative separation order

Suppose \(R_N\) vectors in \((S^1)^m\subset\mathbb C^m\) have pairwise Euclidean distance at least \(b\sqrt m\) for a fixed \(b>0\). Every vector has Euclidean norm \(\sqrt m\). In \(\mathbb R^{2m}\) put an open ball of radius \(b\sqrt m/2\) around each vector. The balls are disjoint and all lie in the ball about zero of radius \((1+b/2)\sqrt m\). Comparing volumes gives
\[
 R_N\le(1+2/b)^{2m}.
\]
Therefore
\[
 m\ge\frac{\log R_N}{2\log(1+2/b)}=\Omega_b(\log N).
\]
This lower bound is information-geometric and holds for arbitrary unit-circle tags; it is not a lower bound for the original weaker KSS empirical target \(1/(4\log_2 N)\). Together with the upper bound, it identifies the optimal order of the number of coordinates for constant **relative** separation in the cusp catalogue. No arithmetic prime-range lower bound of logarithmic-squared order is claimed.

## 6. Scope

All arithmetic conclusions use the reported family 389 theorem as a conditional input, exactly as in the parent prime-frame proof. The classical dimension formula, Deligne bound, elementary sampling and volume packing are unconditional antecedents. The immediate source comparison is the quantitative GRH separation theorem of Mamah–Doliskani–Jao, which we credit explicitly, and the earlier KSS empirical and heuristic question. The additional contribution is the smaller relaxed prime aperture, simultaneous robust relative separation using only logarithmically many distinct labels, and the matching relative-separation sample-order bound. The quantum cryptographic motivation of the cited papers does not convert this spectral statement into a claim about security, algorithms, unforgeability, physical experiments or implementation.
