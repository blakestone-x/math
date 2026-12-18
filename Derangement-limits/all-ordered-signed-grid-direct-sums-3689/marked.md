# Fixed-point laws in every direct-sum regime at growth greater than one

Use the notation and assumptions of [the counting theorem](theorem.md), with \(g>1\). For every active or eligible connected component \(C_i\), let \(Q_i(u)=\mathbb E[u^{X_i}]\), \(0\le u<1\), be its limiting fixed-point generating function from [the connected theorem](https://github.com/blakestone-x/math/blob/5efa95a2e50aa5db1b385f04b43de11f7c1dc4c6/Derangement-limits/all-connected-monotone-grid-enumeration-and-limits-3675/theorem.md), on \(\mathbb N\cup\{\infty\}\) with \(0^0=1\) and \(u^\infty=0\). Define the indecomposable-core limit
\[
R_i(u)=\left(\frac{1-u/g}{1-1/g}\right)^{b_i+e_i}Q_i(u).
\]
For the ordinary distinct direct-sum class the limiting fixed-point generating function on this compactification is:

- **Case A (nonsummable components):**
\[
\left(\prod_{i\text{ active}}R_i(u)\right)
\prod_{j=0}^k\frac{H_j(1/g,u)}{H_j(1/g,1)}.
\]
Here \(H_j(z,u)\) counts its gap permutations by size and fixed-point count.
- **Case B (condensation):**
\[
\frac{\sum_M d_M R_M(u)B_M(u)}{\sum_M d_M B_M(1)},\qquad
B_M(u)=\sum_{(P,S)\in U_M}g^{-|P|-|S|}u^{\operatorname{fp}(P)+\operatorname{fp}(S)}.
\]
There is no assertion that the two contexts within a pair are independent. Conditional on the type, the limiting core count and the *joint* context pair are independent.

The value at zero gives the derangement fraction. The limit as \(u\uparrow1\) gives the finite mass, and its complement is escape to infinity; total variation on ordinary integers holds when there is no escape. If there is escape, convergence is on the compactification, not in total variation to a measure with an atom at infinity.

**Proof.** With \(I_i(z,u)\) counting nonsingleton sum-indecomposables, positive-corner padding gives the exact subset identity
\[
C_i(z,u)=\frac{I_i(z,u)}{(1-zu)^{b_i+e_i}}+E_i(z,u).
\]
The error coefficients at \(u\in[0,1]\) are bounded by the unmarked exponentially small exceptional counts. Multiplying by \((1-zu)^{b_i+e_i}\) and taking each fixed coefficient difference gives
\([z^n]I_i(z,u)/|I_{i,n}|\to R_i(u)\) by the connected leading count and connected fixed-point convergence. This includes the possibility of zero limiting values. The proof does not assume independence between raw exterior endpoint words and the gridding multiplicity. For example the conditional core law in a signed component may change when one excludes singleton prefixes.

The proof of the unmarked theorem with fixed cutoff \(K\) is exact for the retained canonical outputs; mark each by \(u^{\operatorname{fp}}\). Because fixed points add under direct sum, a context of length \(L\) with \(j\) fixed points contributes \(g^{-L}u^j\) times the core factors. In A, under the coefficient convolution of the truncated \(I_i\), every active size tends to infinity; the product of the bounded core generating functions tends to the product of the \(R_i\), even if one is zero. This gives the formula for a fixed gap cutoff and then the full formula as \(K\to\infty\). In B the sole canonical giant gives its type's factor \(R_M\); intersections between its different eligible types have the same negligible bound with any bounded fixed-point marks. The finite cutoff yields a weighted sum over the context union, and then tend \(K\to\infty\). In both regimes the same unmarked count bounds the marked error, so a zero limiting generating function causes no division by zero. These expressions give genuine laws by taking independent cores and Boltzmann contexts, or a mixture of such laws with the type probabilities in B. Compactness and uniqueness of the generating function on \([0,1)\) give convergence; if the limit lives on ordinary integers, tightness and convergence of each point mass give total variation.

**Example.** Each all-positive full \(2\times3\) or \(3\times2\) block has \(g=6\) and only its southwest and northeast exterior cell segments meet the diagonal. At either endpoint the limiting value and position clocks have Bernoulli step rates \(p=1/2,q=1/3\). The number of matched arrivals is geometric with mean \(pq/|p-q|=1\): observe the difference of the two independent Bernoulli walks. Its Green occupation at 0 is \(1/|p-q|\), and at any visit to 0 a simultaneous success has probability \(pq\) and restarts the process. The two endpoints are independent and use words not used by the all-positive internal-gridding evaluator. There are no interior contributions; unequal rates give an exponentially decaying large-rank equality bound via the clock discrepancy estimate. Thus \(Q_i(u)=(2-u)^{-2}\). The \(D\)-block direct sum (any order of these transposes) has
\[
(2-u)^{-2D}\left(\frac{1-u/6}{5/6}\right)^{D-1}
\]
and derangement proportion \(4^{-D}(6/5)^{D-1}\). The clock law is not a statement about other sizes of rectangular components.

## The growth-one boundary (parity when needed)

If every connected component is a single cell, let \(k\) be the number of negative cells and \(p\) the number of positive runs. By [the canonical singleton count](https://github.com/blakestone-x/math/blob/323d922cd8ea523fbfea6deeeb0a354a749f65ca/Derangement-limits/canonical-factor-automata-for-distinct-grids-3687/theorem.md), almost every output has \(k\) descending indecomposable blocks of length at least two and \(p\) freely chosen singleton-run lengths in the prescribed gaps. They are uniform weak compositions after subtracting 2 from every descending block length. If \(p>0\), these singleton runs already make the fixed-point count tend to infinity in probability (any chosen run has size diverging in probability). If \(p=0\), there is a fixed point in each odd descending block and nowhere else. Along either parity of \(n\), the parity vector of the \(k\) block lengths tends to the uniform law on the vectors with the prescribed total parity: subtracting any given parity vector gives weak compositions of a half-size total shifted by only \(O(k)\), with asymptotically equal counts. Thus the fixed-point mass at \(j\) tends to \(\binom{k}{j}/2^{k-1}\) if \(j\equiv n\pmod2\), and zero otherwise, in total variation separately along each parity. In particular one should not claim full-sequence convergence in this negative singleton case.
