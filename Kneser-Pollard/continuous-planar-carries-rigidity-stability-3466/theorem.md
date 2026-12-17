# Continuous rigidity and stability for sharp planar carries

**Abstract.** Three measurable planar lattice tiles attain the sharp zero-sum probability \(7/12\) exactly when they are compatible translates of one unimodular hexagon. Every near-maximizing triple is close in total symmetric-difference area to this family, without a bound on tile diameters or positions. A compatible randomized grid transfer and a density test reduce the continuous inverse to its discrete counterpart.

## Statement

Let \(F_1,F_2,F_3\) be measurable fundamental domains for \(\mathbb Z^2\) in \(\mathbb R^2\), up to null sets. Define
\[
\mathcal T(F_1,F_2,F_3)=\int_{\mathbb R^2}\int_{\mathbb R^2}
 1_{F_1}(x)1_{F_2}(y)1_{F_3}(-x-y)\,dx\,dy,\qquad
H=\{(x,y):|2x-y|,|2y-x|,|x+y|\le1\}.
\]

**Theorem.** We have \(\mathcal T\le7/12\), with equality precisely when \(F_i=t_i+MH\) up to null sets for a common \(M\in\operatorname{GL}(2,\mathbb Z)\) and real vectors \(t_i\) satisfying \(t_1+t_2+t_3=0\). For every \(\varepsilon>0\) there is \(\eta>0\) such that \(\mathcal T\ge7/12-\eta\) guarantees a choice of those \(M,t_i\) with
\[
\sum_i|F_i\triangle(t_i+MH)|\le\varepsilon.
\]
The stability is qualitative; no effective modulus is asserted.

For input-input-output addition negate the third domain. Thus the two input translations sum to the output translation. For a single tile used in all three addition slots, the only maximizers are **centered** \(MH\): equality of the three translated domains in that formulation forces the three translations equal, since a bounded positive-area set cannot agree with a nonzero translate, and compatibility makes their common value zero. For an arbitrary common full-rank lattice the statement follows by a fixed linear identification with \(\mathbb Z^2\), normalizing probability by the square of its covolume.

## 1. Randomized grids

For an integer \(b\ge2\), take independent uniform \(u_1,u_2\in[0,1)^2\), and let \(u_3=-u_1-u_2\) as an actual vector. Put
\[
X_i(u)=\{z\in\mathbb Z^2:(z+u_i)/b\in F_i\}.
\]
For almost every phase pair these are complete representatives modulo \(b\mathbb Z^2\): for each of the finitely many residues \(r\) the tiling property at \((r+u_i)/b\) yields exactly one lift. Each phase has an absolutely continuous law. If \(C_b(u)\) is the normalized \(b^{-4}\) count of integer zero-sums of the three \(X_i(u)\), Tonelli gives
\[
\begin{aligned}
\mathbb E C_b&=b^{-4}\int_{[0,1)^4}\sum_{z,w\in\mathbb Z^2}
 1_{F_1}((z+u_1)/b)1_{F_2}((w+u_2)/b)
 1_{F_3}((-z-w-u_1-u_2)/b)\,du_1\,du_2\\
&=\mathcal T(F_1,F_2,F_3).
\end{aligned}
\]
The last step partitions the two input spaces into shifted grid boxes. No modular success has replaced genuine addition.

Let \(Q_i(u)\) be the union of centered half-open squares of side \(1/b\) attached to samples in \(X_i(u)\). Each phase is uniform modulo \(\mathbb Z^2\), though the phases are not jointly independent. For a fixed \(x\), the center of its unique grid square differs from \(x\) by a uniform vector in a square of side \(1/b\) about zero. Consequently
\[
\mathbb E |Q_i(u)\triangle F_i|
=b^2\int_{[-1/(2b),1/(2b))^2}
 \|1_{F_i}(\cdot+h)-1_{F_i}\|_{L^1}\,dh=o(1)
\]
by translation continuity for the fixed area-one set, including when it is unbounded.

## 2. Transferring the inverse

Let \(L_b\) be the maximum normalized discrete count, tending to \(7/12\) by [Mix]. The last expectation identity alone gives the continuous upper bound. The [discrete mixed inverse][Inv] says that for any sequence with \(C_b\to7/12\) the total number of edits to three systems \(a_i+M_bD_b\) is \(o(b^2)\), where \(M_b\) is a common integer matrix invertible modulo \(b\), \(\sum_i a_i=0\), and \(D_b\) is its half-open hexagonal representative system in \(bH\).

In particular, for every \(\alpha>0\), some \(\delta>0,B\) ensure that \(b\ge B\) and \(C_b\ge7/12-\delta\) give total edit at most \(\alpha b^2\). Otherwise choose arbitrarily large bases with score at least \(7/12-1/j\) and edit larger than \(\alpha b^2\); their scores converge by \(L_b\to7/12\), contradicting the discrete inverse.

For a fixed triple with \(\mathcal T\ge7/12-\delta/2\), the nonnegative deficit \(L_b-C_b\) has mean at most \(L_b-7/12+\delta/2\). Markov bounds the probability of failing \(C_b\ge7/12-\delta\) by
\[
\frac{L_b-7/12+\delta/2}{L_b-7/12+\delta}=\tfrac12+o(1).
\]
Thus we can select phases meeting the score bound and having total voxel error \(o(1)\) as \(b\to\infty\). In the exact case \(\mathcal T=7/12\), the same nonnegative deficit has vanishing mean, so choose phases with both \(C_b\to7/12\) and total voxel error \(o(1)\).

For each chosen phase attach the same centered grid squares to the approximating system \(a_i+M_bD_b\), calling its union \(Q'_i\). Distinct grid voxels have disjoint interiors. Their symmetric difference from \(Q_i\) is exactly the digit edit count divided by \(b^2\), and hence
\[
\sum_i |Q'_i\triangle F_i|\le\alpha+o(1),
\]
with \(\alpha=0\) in the exact case.

Take \(\alpha<1/4\). Along this sequence the integer matrices \(M_b\) stay bounded. Otherwise some entry of magnitude \(K_b\to\infty\) occurs. Since \(D_b\subset[-b,b]^2\), lying in an output box of fixed radius \(R\) imposes on one coordinate an interval of length \(O_R(b/K_b)\) for each integer value of the other coordinate. Thus at most \(O_R(b^2/K_b+b)=o(b^2)\) scaled grid centers lie in the box, uniformly over the intercept and phase. Enlarging by \(1/b\) covers all touching voxels. This contradicts the positive mass required in a box containing, for example, \(3/4\) of \(F_1\). Pass to a subsequence where the integer matrices are a single \(M\), nonsingular as each was invertible modulo its base. Each \(a_i/b\) is bounded too: with \(M\) fixed the scaled voxel support stays in a bounded-radius box around \(a_i/b\), so escape contradicts tightness in that slot. Pass to limits \(a_i/b\to t_i\), with \(\sum_i t_i=0\).

The \(Q'_i\) indicators converge weakly to \(g_i=|\det M|^{-1}1_{t_i+MH}\). Indeed for continuous compactly supported tests the sum over the \(b^{-1}D_b\) points converges to the integral on \(H\); boundary omissions, vanishing voxel diameters and vanishing phase displacement do not change this Riemann sum. Its pushforward by \(x\mapsto t_i+Mx\) has the stated density. Both the indicators and \(g_i\) take values in \([0,1]\) and have mass one. Approximating \(1_{F_i}\) in \(L^1\) by continuous compactly supported functions gives convergence of overlaps against \(1_{F_i}\), and therefore convergence of the \(L^1\) errors to \(\int |1_{F_i}-g_i|=2-2\int_{F_i}g_i\). If \(|\det M|\ge2\), the last error is at least one in each slot. Thus \(|\det M|=1\). The desired area difference is at most \(\alpha\), yielding stability by taking \(\alpha<\varepsilon\) and exact rigidity when \(\alpha=0\).

Conversely the same centered hexagon in all slots attains the value by [Mix]; it is centrally symmetric so the zero-sum convention has that same value. Compatible translations and common unimodular changes preserve exact addition, measure, and the tiling condition. This proves the theorem. \(\square\)

[Mix]: https://github.com/blakestone-x/math/blob/2dc5a124d62ad3827f84b1f1e6f388a7be59d4ab/Kneser-Pollard/sharp-mixed-planar-carries-3462/theorem.md
[Inv]: https://github.com/blakestone-x/math/blob/cf3dbc0c220d3c197ba8a72ebb2e2e9a688bf703/Kneser-Pollard/mixed-planar-digit-rigidity-3463/theorem.md