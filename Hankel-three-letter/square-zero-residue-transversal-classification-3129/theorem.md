# Batch 3129: residue-transversal Hankel alphabets over square-zero algebras

Let \(R=\mathbb F_3\oplus V\), where \(V\) is any \(\mathbb F_3\)-vector space and \(V^2=0\). Thus multiplication extends scalar multiplication, with the product of any two vectors zero. Call an infinite word \(w\) admissible if every shifted determinant \(h_n(w;s)=\det(w_{s+i+j})_{0\le i,j<n}\) is nonzero, for all positive \(n\) and nonnegative \(s\). Nonzero does not mean invertible.

**Theorem.** Let an alphabet have exactly one letter \(a_r\) of each residue \(r\in\mathbb F_3\). There are unique \(\alpha,\beta,\gamma\in V\) such that
\[
 a_r=r+\alpha+\beta r+\gamma r^2.
\]
The alphabet supports an infinite admissible word if and only if \(\alpha\notin\mathbb F_3\gamma\). If \(|V|=Q\) is finite, exactly \(Q(Q-1)(Q-2)\) out of \(Q^3\) residue-transversal alphabets are successful. These are unordered alphabets uniquely labeled by residue, not arbitrarily ordered triples. The result includes \(V=0\) and infinite-dimensional \(V\).

**Proof.** Interpolation is a Vandermonde system at three distinct scalars and works with vector coefficients. Multiply the letters by \(1-\beta\), a unit with inverse \(1+\beta\); this multiplies order-\(n\) determinants by \((1-\beta)^n\). Since \(V^2=0\), the new letter is \(r+\alpha+\gamma r^2\).

Use the paperfolding-derived \(d_j=(\lambda_{j+1}+\lambda_{j+2})/2\in\{-1,0,1\}\), where \(\lambda_{2j}=(-1)^j\), \(\lambda_{2j+1}=\lambda_j\). The pencil of [3101, §1][3101], extracted from [Shallit–Shallit, §2 and Proposition 4][SS] using [Adiceam–Badziahin][AB], says that at every order and shift, over \(\mathbb F_3\),
\[
 \det(H(d)+XJ)=A+BX,\qquad (A,B)\ne(0,0).
\]
Here \(H(d)\) is the appropriate shifted Hankel matrix and \(J\) is the all-ones matrix. The pencil is affine because \(J\) has identical columns.

Choose the normalized letter of residue \(d_j\) at position \(j\). Its shifted matrix is \(H(d)+\alpha J+\gamma H(d^2)\). The determinant is
\[
 A+B\alpha+C\gamma,
\]
where \(C\) is the coefficient of \(X\) in \(\det(H(d)+XH(d^2))\) over \(\mathbb F_3\). In the permutation expansion, every term taking two entries from \(V\) vanishes; the terms taking exactly one such entry yield the two directional coefficients, and the zero-perturbation terms give \(A\). This holds also for \(n=1\), and requires no finite-dimensional assumption or degree restriction on the polynomial defining \(C\). If \(A\ne0\), the determinant has nonzero residue. If \(A=0\), then \(B\ne0\), and equality \(B\alpha+C\gamma=0\) would imply \(\alpha=-(C/B)\gamma\). Thus \(\alpha\notin\mathbb F_3\gamma\) suffices.

Conversely suppose \(\alpha\in\mathbb F_3\gamma\). If \(\gamma=0\), then \(\alpha=0\), so the normalized alphabet lies in \(\mathbb F_3\). The four-row lemma of [3101, §2][3101] excludes every infinite word in this field. If \(\gamma\ne0\), the alphabet lies in the embedded dual-number algebra \(\mathbb F_3\oplus\mathbb F_3\gamma\), isomorphic to \(\mathbb F_3[\varepsilon]/(\varepsilon^2)\) via \(\varepsilon\mapsto\gamma\). An affine line with bijective projection to residues is an affine function of the residue: for \(u+tv\) the residue of \(v\) is nonzero, so \(t\) is affine in the residue. The normalized alphabet has nonzero quadratic coefficient, so it is not such a line. The exact dual-number classification of [3101, §§3–4][3101] gives maximum 49 for unsuccessful nonzero triples. If the alphabet contains zero, order one disallows it in the word, leaving at most two nonzero letters. Any such pair can be enlarged to a nonzero triple off its affine line (there are eight nonzero elements and a line has only three), so it is likewise excluded by the same finite classification. The embedding preserves every determinant by the polynomial formula and is injective. Thus a zero in the embedded algebra cannot disappear in \(R\). This proves necessity. In particular the affine case \(\gamma=0\) succeeds exactly when \(\alpha\ne0\).

For each \(\beta\) there are \(Q-1\) choices of \(\alpha\) when \(\gamma=0\), and \(Q-3\) choices for each nonzero \(\gamma\). This gives \(Q(Q-1)(Q-2)\) for \(Q\ge3\); \(Q=1\) gives zero directly. For \(Q=3\) this recovers the six residue-transversal dual-number triples. For \(Q=9\) it gives 504 out of 729 in the 27-element algebra, including non-affine examples \(r+\varepsilon+\eta r^2\) with \(\varepsilon,\eta\) independent.

Two transfers: for a commutative \(\mathbb F_3\)-algebra with quotient \(R/I\cong\mathbb F_3\), the sufficient condition applied in \(R/I^2\) already guarantees an admissible lift over \(R\), by nonvanishing modulo \(I^2\). No converse is asserted for thicker ideals. Separately, for any nilpotent ideal \(I\) with \(I^e=0\), if all letters are in one residue class modulo \(I\), then every order-\((e+1)\) determinant vanishes: subtract its first row from each other row and expand, obtaining \(e\) factors in \(I\) in each term.

No new exhaustive computation is required; the dual-number obstruction is inherited from the exact public 3101 classification. This is not a classification with repeated residues, not a result about integer triples, and not a novelty claim. See [antecedents.tsv](antecedents.tsv) for the pinned sources.

[3101]: https://github.com/blakestone-x/math/blob/2a0d5fe4f4aa0f121a97954328736aeee4db2f0f/Hankel-three-letter/small-ring-admissibility-3101/theorem.md
[SS]: https://arxiv.org/abs/2612.10148v2
[AB]: https://arxiv.org/abs/2509.12826v3
