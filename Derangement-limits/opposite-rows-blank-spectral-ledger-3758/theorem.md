# Column order changes exact counts but not algebraic-order asymptotics in opposite two-row grids

A marked permutation is a permutation together with all horizontal and vertical grid cuts, including cuts adjacent to empty cells. Fix a finite two-row monotone template: the bottom occupied cells increase, the top occupied cells decrease, and cells may be blank. Remove all-blank columns. Let \(u,v\) count the occupied top and bottom cells respectively, and \(s\ge1\) count the columns occupied in both rows. Write \(g>h\ge0\) for the eigenvalues of \(\begin{pmatrix}u&s\\s&v\end{pmatrix}\). For each \(n\), let \(A_n\) count marked permutations, \(P_n\) count permutations marked with positional cuts only, and \(N_n\) count unmarked permutations. Take \(A_0=1\). Then for \(n\ge1\),
\[
 P_n=A_n-sA_{n-1},\qquad
 0\le P_n-N_n=O(e^{-cn}A_n),\qquad
 N_n/A_n\longrightarrow 1-s/g,
\]
for some \(c>0\) depending on the fixed template. All templates with the same \(u,v,s\) have the same \(A_n,P_n\), and their \(N_n\) differ by at most an exponentially small relative error. They need not have identical \(N_n\). Simultaneous reversal of positions and column order gives the other row-sign convention.

Let \(\alpha=(s-1)/2\). The marked asymptotic is
\[
 A_n\sim C g^n n^{-\alpha},\qquad
 C=\frac{g}{g-h}s^{s/2}
    \left(\frac{g(g-h)}{4\pi s^2}\right)^\alpha,
\]
and the distinct asymptotic has prefactor \(C(1-s/g)\). Let \(G\) count all legal marks of a permutation, and let \(a_m=(s)_m/g^m\) with \((s)_m\) the falling factorial, zero for \(m>s\). For \(0\le m\le s\) the limiting probabilities of \(G=m+1\) are \((m+1)(a_m-2a_{m+1}+a_{m+2})\) under uniform marked sampling and \((a_m-2a_{m+1}+a_{m+2})/(1-s/g)\) under uniform distinct sampling.

## 1. Exact ledger for forgetting height

At a fixed permutation and positional cuts, every point in a single-row column imposes a lower or upper rank bound on the height \(y\), the largest bottom-row rank. Each pair in a column in ascending positional and value order forbids putting both in the top, hence imposes \(y\ge\min\) of its ranks. A descent forbids both in the bottom and imposes \(y<\max\) of its ranks. So legal heights form an integer interval or are empty. Summing vertices minus adjacent edges of these intervals counts \(P_n\).

The edge from \(y\) to \(y+1\) changes only the point of rank \(y+1\). Its column must be shared, and the point must be last in that column: it is both the smallest top and the largest bottom point in its two assignments, and any point later in the column would violate monotonicity under one of the assignments. Delete it and standardize to get an arbitrary size-\((n-1)\) mark of height \(y\) and a specified shared column. Conversely insert the new rank \(y+1\) at the end of that column (even if empty), shifting the positional cuts at and after its right boundary. Both heights are admissible. This bijection gives precisely \(sA_{n-1}\) edges.

## 2. Exponentially few underlying permutations have multiple positional vectors

Use the [bounded-height-diameter lemma of 3744](https://github.com/blakestone-x/math/blob/d643dfd7f67c3baed1a9a257660373522b61552d/Derangement-limits/opposite-uniform-two-row-distinct-dfinite-3744/theorem.md): any two legal heights differ by at most \(B=u+v-1\). The row-column graph is connected because \(s\ge1\). The proof of [Alshammari–Bevan Theorem 3.8 and Proposition 3.7](https://arxiv.org/html/2408.00607v4) gives a unique positive maximizing population vector and an exponential probability bound outside any fixed small neighbourhood of it. More explicitly, the multinomial bounds give a polynomial error factor for each type, the number of types is polynomial, and compactness gives a strict exponential rate gap off the neighbourhood; a nearest integer type to the interior optimum gives a lower bound at the optimal rate up to a polynomial factor.

Conditional on populations there are independent uniform multiset words for labels of columns in each row by value and for labels of rows in each column by position. This is a bijective encoding: match each occurrence to the appropriate occurrence of the cell in the other word, reversing the order for a decreasing cell. Choose a fixed small \(\delta>0\) so that the first and last \(\lfloor\delta n\rfloor\) ranks in each row are disjoint on the population event. Each of these windows has more than \(B\) entries of every occupied label, outside an exponentially small exceptional probability. For instance sampling without replacement has mean bounded below linearly, and exponential lower-tail decay by the hypergeometric bound (or by sequentially bounding at each draw the probability of a label miss before its \((B+1)\)-st occurrence and summing possible hit positions). Call such a mark typical. Every occupied cell also contains more than \(2B\) points.

Given a typical mark and any alternative, delete the points between their heights, at most \(B\). The row assignments on survivors now agree. At each original positional boundary, moving the first survivor of the right column left fails, as does moving the last survivor of the left column right. A blank receiving cell blocks immediately. Otherwise in the relevant row the first survivor lies at its leading rank extreme and the last survivor lies at its trailing rank extreme in disjoint windows (top read in decreasing order). Thus appending the donor's leading point after the receiving column's trailing point, or prepending its trailing point before the receiving column's leading point, causes a forbidden pair.

For a fixed row classification the legal positional segments in each prescribed column have a hereditary property under taking subsegments. Left-to-right maximal-prefix greedy recovers the inherited cuts by the no-extension property and produces coordinatewise maximal cuts: by induction, if any alternative extends the next right cut beyond the greedy cut, its segment contains the suffix from the greedy left cut through that extension. The right-to-left argument gives coordinatewise minimal cuts. Hence every survivor remains in its original column. A deleted point to be switched is in the last \(B\) ranks of its original row in positional order, so an old-row predecessor in its own original column survives. It cannot switch to an earlier column. If it moved later, it would precede that column's survivors. Its proposed new row there is either blank or has survivors; it exceeds all bottom survivors on a downward switch and is smaller than all top survivors on an upward switch, and either condition gives a forbidden pair in the new column. Consequently not even a switched point changes columns. Every permutation with two positional vectors therefore has no typical mark, and \(P_n-N_n\) is bounded by the total number of atypical marks.

## 3. Marked series and sharp constant

Write
\[
 H_s(w)=\sum_{\ell\ge0}w^\ell
   \sum_{\ell_1+\dots+\ell_s=\ell}\binom{\ell}{\ell_1,\dots,\ell_s}^{\!2}.
\]
The multiset words above give factors \(e^x,e^y\) for single-row columns in the two row-population exponential series. A shared column contributes
\(e^{x+y}\sum_{j\ge0}(xy)^j/(j!)^2\): the coefficient of \(x^a y^b\) is \(\binom{a+b}{a}/(a!b!)\) by Vandermonde. Multiply all contributions and convert each coefficient at \(x^a y^b\) by \(a!b!\). Summing over total size gives
\[
 \sum_{n\ge0}A_n z^n
 =\frac{1}{(1-uz)(1-vz)}
 H_s\!\left(\frac{z^2}{(1-uz)(1-vz)}\right);
\]
for each \(\ell\) the two binomial series have factors \((1-uz)^{-\ell-1}\) and \((1-vz)^{-\ell-1}\).

For \(s\ge2\), \(H_s\) is the normalized \((s-1)\)-torus average of \([1-w|1+\sum e^{it_j}|^2]^{-1}\). After substitution the integrand for the \(z\)-series is the reciprocal of \(1-(u+v)z+(uv-|1+\sum e^{it_j}|^2)z^2\). Its larger reciprocal root \(g(t)\) peaks only at zero on the torus. The smaller root is \(h(t)\). Near zero the coefficient is \((g(t)^{n+1}-h(t)^{n+1})/(g(t)-h(t))\), with the smaller root exponentially negligible. Away from zero it is at most \((n+1)g(t)^n\), including coincident roots, since both are nonnegative. The quadratic drop of \(g(t)\) is
\(\frac{s^2}{g-h}t^\top (s^{-1}I-s^{-2}\mathbf1\mathbf1^\top)t\),
with matrix determinant \(s^{-s}\). Gaussian integration of \(g(t)^n\), with amplitude \(g/(g-h)\) and torus measure \((2\pi)^{1-s}dt\), yields \(C\). If \(s=1\) the reciprocal quadratic already yields \(C=g/(g-h)\). Thus \(A_{n-1}/A_n\to 1/g\), as claimed. Removing all-blank columns preserves the result, and the fraction is strictly larger than \(1/2\) if any single-row column remains, since in that case \(g>2s\).

## 4. Multiplicity of marks

For fixed \(i,j\ge0\), a typical mark allows an upward move by \(i\) and a downward move by \(j\) exactly if its \(i\) smallest top and \(j\) largest bottom points are in distinct shared columns whose terminal row is the requested one. Indeed two moved points of one row in the same column would have the wrong direction in their new row, and a terminal row cannot support a move in both directions. If the distinct terminal conditions hold, each move is possible; by the interval property they need not be performed simultaneously.

Let \(p,q\) be the unit positive left and right singular vectors of the incidence matrix of occupied cells, with singular value \(\sqrt g\). The limiting proportion in an occupied cell is \(p_r q_c/\sqrt g\), by Alshammari–Bevan Proposition 3.7; the row total is \(p_r^2\). Each fixed rank request in row \(r\) therefore sees shared column \(c\) with limiting probability \(q_c/(\sqrt g p_r)\); for any fixed number of requests the row word samples tend to independent draws. Independently the column terminal probability in that column is \(p_r/(p_{\rm top}+p_{\rm bottom})\). Since \(q_c=(p_{\rm top}+p_{\rm bottom})/\sqrt g\) on a shared column, summing over distinct shared columns gives joint limiting tail \(a_{i+j}\). Mixed differencing and summing the \(m+1\) cases with \(i+j=m\) gives the marked mass. Marked sampling is size biased by \(G\), so division by \((m+1)(1-s/g)\) gives the distinct mass.

## Scope and related work

The filled result is [3747](https://github.com/blakestone-x/math/blob/4401a149708a529b7fa66fe17f473d22213e4f4c/Derangement-limits/repeated-chevron-half-multiplicity-3747/theorem.md). The marked five-cell series in [3734](https://github.com/blakestone-x/math/blob/b53b29f425bac12249df1e95dbd013e4edc3ecd6/Derangement-limits/five-cell-exterior-leaf-exact-enumeration-3734/theorem.md) is included at \(u=2,v=3,s=2\). The single-shared-column correction factors overlap with the appropriate one-corner cases in [Alshammari–Bevan, §4](https://arxiv.org/html/2408.00607v4#S4). We do not claim priority or cover disconnected templates or arbitrary mixed signs. Exact finite verification finds that the templates shared/shared/bottom-only and shared/bottom-only/shared have the same \(A_7=23865\) and \(P_7=12391\), but \(N_7=3582\) and \(3539\) respectively.
