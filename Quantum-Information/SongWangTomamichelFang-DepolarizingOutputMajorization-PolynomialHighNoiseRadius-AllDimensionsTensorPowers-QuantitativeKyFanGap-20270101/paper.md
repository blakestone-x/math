# A polynomial-size high-noise interval for exact all-state depolarizing-output majorization

This companion refines the all-state high-noise theorem of [1]. Its original proof produced a conservative radius decreasing exponentially with blocklength because of crude operator-norm, weight-gap and cut-count estimates. We replace these by dimension-normalized channel estimates and a stronger two-site tie-count inequality. The result is an explicit polynomial rather than exponential lower bound on the radius of the exact all-partial-sum region; the full conjecture at a fixed nonzero multiplier for arbitrary tensor powers remains open.

## 1. Statement

Use the same notation as [1]:
\(D_{a,d}(X)=aX+(1-a)(\operatorname{Tr}X)I/d\), \(N=d^n\), \(\alpha=(1+(d-1)a)/d\), \(\beta=(1-a)/d\), \(Y=D_{a,d}^{\otimes n}(|0^n\rangle\langle0^n|)\), and \(K_k\) the sum of the \(k\) largest eigenvalues. Let \(n,d\ge2\).

**Theorem.** For every density operator \(\rho\) on \((\mathbb C^d)^{\otimes n}\) and every
\[
 |a|\le \frac{1}{22000\,n^{10}d^4}, \tag{1}
\]
one has the exact majorization
\[
 D_{a,d}^{\otimes n}(\rho)\prec Y.
\]
For a pure input let \(s_i=1-\lambda_{\max}(\rho_i)\), \(\delta=\sum_i s_i\), \(m_k=\min(k,N-k)\), and \(u=|a|\). For \(a>0\) and \(1\le k\le N-(d-1)^n\), or for \(a<0\) and \((d-1)^n<k<N\), the explicit quantitative bound is
\[
 K_k(Y)-K_k(D_{a,d}^{\otimes n}(\rho))
 \ \ge\ \frac{u\,m_k\,\delta}{8Nn^2(n+1)}.
 \tag{2}
\]
The remaining cuts obey the exact zero-deficit inequality by the unchanged elementary lower bound and King's prior maximal output norm theorem in [1, §2]. In dimension two, the known transpose-spin-flip identity also transfers the strict quantitative estimate to every nontrivial cut for either sign. No estimate independent of \(n\), optimal radius, or full all-parameter majorization claim is made.

We use the exact near-product decomposition of [1], restating it where normalization matters. The basis is chosen so that each marginal is diagonal with largest eigenvalue at index zero. In particular the pure-state impurity polygon inequality \(s_i\le\delta/2\) from [1, (6)] follows directly from the largest complementary Schmidt eigenvalue and a union bound; local dimension does not affect its validity.

## 2. A stronger two-site Hamming tie inequality

For clarity we retain the pure state notation for the actual local spectra:
\(\rho_i=\operatorname{diag}(1-s_i,\lambda_{i1},\ldots,\lambda_{i,d-1})\), \(\sum_{j>0}\lambda_{ij}=s_i\). Write
\[
 H_0=\sum_i(d|0\rangle\langle0|-I_d)^{[i]},\quad
 H_1=\sum_i(d\rho_i-I_d)^{[i]}.
\]
For the sign \(\varepsilon=\operatorname{sgn}a\), the reference energies of \(\varepsilon H_0\) have Hamming levels \(\varepsilon[n(d-1)-dw]\). If \(F\) is a set of strings, use \(c_{ij}(F)\) for its counts as in [1, §3]. The difference in the linearized objective on the same set is
\[
 \sum_{x\in F} [(\varepsilon H_0)_x-(\varepsilon H_1)_x]
    =d\sum_i\sum_{j>0}\lambda_{ij}\,d_{ij}(F),\quad
 d_{ij}(F)=\varepsilon(c_{i0}(F)-c_{ij}(F)).
 \tag{3}
\]

Suppose \(F\) is maximizing for the reference \(\varepsilon H_0\), on one of the stated middle cuts. The positive case has all levels \(w<t\) and a selected subset of weight \(t\), \(0\le t\le n-1\). The negative case has all \(w>t\) and a selected subset of weight \(t\), \(1\le t\le n-1\). Use \(b_{ij}\) for the tie-level counts on the selected subset, writing the counts at zero similarly. The exact telescoping formulas established in [1] are
\[
 \begin{array}{ll}
 d_{ij}(F)=B_t+b_{i0}-b_{ij},&
 B_t=\binom{n-1}{t-1}(d-1)^{t-1}\quad(\varepsilon=+1,\ t\ge1),\\
 d_{ij}(F)=B'_t+b_{ij}-b_{i0},&
 B'_t=\binom{n-1}{t}(d-1)^t\quad(\varepsilon=-1).
 \end{array} \tag{4}
\]
At \(t=0\) in the positive case \(k=1\) and all \(d_{ij}=1\). For \(1\le t\le n-1\) set
\[
 C_t=\binom{n-2}{t-1}(d-1)^{t-1}\quad (>0).
\]
We strengthen the old at-most-one-exceptional-site result to
\[
 d_{ij}(F)+d_{lh}(F)\ge 2 C_t
         \qquad (i\ne l,\ j,h>0). \tag{5}
\]

In the positive case write \(d_{ij}=(B_t-b_{ij})+b_{i0}\). The term \(B_t-b_{ij}\) counts unselected weight-\(t\) strings with site \(i\) equal to \(j\). Consider the subset of all weight-\(t\) strings having site \(i=j\) and site \(l=0\). Its cardinality is \(C_t\), by choosing the other \(t-1\) nonzero coordinates and their labels. Each such string is either unselected, contributing to \(B_t-b_{ij}\), or selected, contributing to \(b_{l0}\). Hence \((B_t-b_{ij})+b_{l0}\ge C_t\). Interchanging the two site-label pairs gives \((B_t-b_{lh})+b_{i0}\ge C_t\). Adding proves (5). In the negative case write \(d_{ij}=(B'_t-b_{i0})+b_{ij}\), and instead consider weight-\(t\) strings with site \(i=0\) and site \(l=h\). Their count is the same \(C_t\), and the unselected/selected dichotomy gives \((B'_t-b_{i0})+b_{lh}\ge C_t\). Exchange sites and add again.

Let \(b_i=\min_{j>0}d_{ij}\); these nonnegative numbers have pairwise sums \(b_i+b_l\ge2C_t\). The impurity polygon now gives
\[
 \sum_i\sum_{j>0}\lambda_{ij}d_{ij}(F)
       \ge \sum_i s_i b_i\ge C_t\delta . \tag{6}
\]
Indeed if every \(b_i\ge C_t\) this is immediate. Otherwise choose \(i\) with \(b_i<C_t\); all other \(b_l\ge2C_t-b_i\). Therefore the sum is at least
\(s_i b_i+(\delta-s_i)(2C_t-b_i)=C_t\delta+(\delta-2s_i)(C_t-b_i)\ge C_t\delta\).
For \(t=0\) let \(C_0=1\), and (6) also holds.

We now compare \(C_t\) with the cut size. Let
\(L_t=\binom nt(d-1)^t\) be the full weight-level multiplicity. For \(1\le t\le n-1\),
\[
 C_t=\frac{t(n-t)}{n(n-1)(d-1)}L_t
            \ge\frac{L_t}{n(d-1)} .
\]
The sequence \(L_w\) is unimodal: its successive ratio \((n-w)(d-1)/(w+1)\) is decreasing. Thus if \(t\) is on the nondecreasing side of a mode, the sum of the levels \(w\le t\) is at most \((n+1)L_t\); on the nonincreasing side the same holds for the sum of levels \(w\ge t\). In either sign convention, the two cut sizes \(k\) and \(N-k\) are obtained from these lower and upper sets with a possible subdivision of level \(t\). It follows that
\[
 L_t\ge \frac{m_k}{n+1},\qquad
 d C_t\ge \frac{m_k}{n(n+1)}. \tag{7}
\]
The case \(t=0,k=1,C_0=1\) also satisfies the last bound. Combining (3), (6), and (7) proves the improved reference-top-set inequality
\[
 \sum_{x\in F}[(\varepsilon H_0)_x-(\varepsilon H_1)_x]
           \ge \frac{m_k\,\delta}{n(n+1)}. \tag{8}
\]

### 2.1. Repairing a nonmaximal reference set and the far-from-product regime

For any set \(F\) of \(k\) strings, choose a maximizing reference set \(F_0\) with maximum intersection with \(F\). Write \(q=|F_0\setminus F|=|F\setminus F_0|\). Every mismatched selected string can be paired with a mismatched omitted string of strictly better reference weight-energy: no same-level mismatch is needed because cut-level ties may be chosen to maximize intersection. Thus the reference first-order objective loss is at least \(dq\) (with value zero if \(q=0\)). Replacing one string changes each coefficient \(d_{ij}\) in (3) by at most two, since it is a difference of two counts. The change of the entire impurity sum there is therefore at most \(2d\delta q\). If \(\delta\le1/4\), correcting \(F\) to \(F_0\) cannot reduce the lower bound on the deficit:
\[
 K_k(\varepsilon H_0)-\sum_{x\in F}(\varepsilon H_1)_x
 \ge \frac{m_k\delta}{n(n+1)}+dq(1-2\delta)
 \ge\frac{m_k\delta}{n(n+1)}. \tag{9}
\]
In particular take \(F\) maximizing for \(\varepsilon H_1\). No down-set assumption on \(F\) is needed in this refined proof.

For \(\delta\ge1/4\), define interpolated local spectra
\(\rho_i(t)=\operatorname{diag}((1-t)+t(1-s_i),t\lambda_{i1},\ldots)\), \(0\le t\le1\). They remain decreasing (in the given label ordering after fixing an order among nonzero labels), and their top partial sums decrease with \(t\); indeed each such sum is \(1-t\) plus \(t\) times the corresponding top sum of the actual marginal. Thus the local eigenvalue vector for \(t_2\) is majorized by that for \(t_1\) when \(t_2\ge t_1\). Multiplying by \(d\), shifting by \(-1\), and negating if needed preserve majorization. Taking the tensor product of the corresponding local doubly stochastic maps sends the full additive energy vector
\(\sum_i\varepsilon(d\rho_i(t_1)-I)^{[i]}\)
to the analogous vector at \(t_2\): the other tensor factors in each summand are constant vectors, fixed by a doubly stochastic map. Hence its Ky Fan sums are nonincreasing with \(t\).

The interpolated impurities \(ts_i\) still satisfy the polygon inequality, even though this interpolation is used only on the marginal spectra and need not represent a chosen pure state. The proof of (9) uses just this polygon and the diagonal spectra, so it applies at \(t_0=1/(4\delta)\le1\) with total impurity \(1/4\). Monotonicity up to \(t=1\) gives
\[
 K_k(\varepsilon H_0)-K_k(\varepsilon H_1)
       \ge \frac{m_k}{4n(n+1)}
       \qquad(\delta\ge1/4). \tag{10}
\]
The argument avoids a potentially very weak estimate from the second-best reference subset.

## 3. Dimension-normalized expansion of the tensor channel

For a subset \(S\) of sites, let \(\mathcal E_{S^c}\) mean complete depolarization on its complementary sites. It satisfies
\[
 \mathcal E_{S^c}(W)=\frac{d^{|S|}}{N}\,
           (\operatorname{Tr}_{S^c}W)\otimes I_{S^c}
\]
with the tensor factors in their prescribed positions. Since partial trace contracts the trace norm on Hermitian matrices,
\(\|\mathcal E_{S^c}(W)\|\le d^{|S|}\|W\|_1/N\).
Expand the tensor channel exactly as in [1, §4] using factors \(\mathcal E_i+a(\mathrm{id}-\mathcal E_i)\). The term of order \(|S|\) is \(a^{|S|}\prod_{i\in S}(\mathrm{id}-\mathcal E_i)\prod_{j\notin S}\mathcal E_j\). Expanding that product of differences again, its action on \(W\) without its scalar \(a^{|S|}\) has operator norm at most
\[
 \frac{(d+1)^{|S|}}{N}\|W\|_1 .
\]
Indeed it is the alternating sum over \(T\subseteq S\) of \(\mathcal E_{T^c}(W)\), and \(\sum_{T\subseteq S}d^{|T|}=(d+1)^{|S|}\).

Write \(C=2[n(d+1)]^2\). For \(0\le u\le1/[n(d+1)]\), summing all terms of order at least two gives the normalized bound
\[
 \|\text{order }\ge2\text{ terms on }W\|
 \le \frac{C u^2}{N}\|W\|_1. \tag{11}
\]
For example \(\sum_{l\ge2}\binom nl x^l\le
 \binom n2 x^2(1+x)^{n-2}\) for \(x\ge0\), and with \(x=(d+1)u\le1/n\) the right side is at most \(e\,n^2(d+1)^2u^2/2\le C u^2\). The inequality also includes \(n=2\). Summing all terms likewise gives
\[
 \|D_{a,d}^{\otimes n}(\rho)\|
 \le \frac{(1+(d+1)u)^n}{N}\|\rho\|_1\le \frac3N
 \qquad\text{for a density matrix }\rho. \tag{12}
\]
The order-zero and order-one parts still vanish on any matrix with zero trace and all zero one-body reductions.

For equal-trace Hermitian matrices \(A,B\), we will use the improved Ky Fan perturbation bound
\[
 |K_k(A)-K_k(B)|\le m_k\|A-B\|. \tag{13}
\]
The usual rank-\(k\) variational principle gives \(k\|A-B\|\). Equality of traces converts the difference into the negative of a bottom-\((N-k)\) sum difference, giving the second bound and hence (13).

Using (11), the far-from-product reference and input expansions in [1] now have remainders of norm at most \(C u^2/N\) for each density matrix. The first-order comparison matrices have the same trace one, and their differences from the corresponding outputs have trace zero, so (13) applies. Using (10), for \(\delta\ge1/4\) we get
\[
 K_k(Y)-K_k(X)
 \ge \frac{u\,m_k}{4Nn(n+1)}-\frac{2C u^2m_k}{N}
 \ge \frac{u\,m_k}{8Nn(n+1)}
 \quad\text{if }u\le\frac1{16C n(n+1)} .
 \tag{14}
\]
Since \(\delta\le n\), this already implies (2) in the far-from-product regime.

## 4. Near-product normalized commutator estimate

For \(\delta\le1/4\), apply the exact algebraic decomposition in [1, §5]. We restate the bounds:
\[
 \rho=|\psi\rangle\langle\psi|,\quad
 \psi=c|0^n\rangle+v,\quad e=\|v\|^2\le\delta,\quad
 v=v_1+v_{\ge2}.
\]
The zero local off-diagonal entries imply \(2c\|v_1\|\le\sqrt{n(d-1)}e\) by Cauchy–Schwarz. With \(\rho_{\rm diag}\) the computational dephasing, define
\[
 W_0=c(|0^n\rangle\langle v_{\ge2}|+|v_{\ge2}\rangle\langle0^n|),\qquad
 R_0=\rho-\rho_{\rm diag}-W_0.
\]
Their trace norms are bounded by \(2\sqrt e\) and \((\sqrt{n(d-1)}+2)e\), respectively; both have zero trace and zero one-body reductions. Inserting the normalized estimate (11) into that decomposition gives
\[
 Z=Y+\frac aN(H_1-H_0),\quad
 X=Z+W+R,\quad W=D_{a,d}^{\otimes n}(W_0),\quad
 \|W\|\le 2C u^2\sqrt e/N,\quad
 \|R\|\le B u^2e/N,\quad
 B=C(n(d-1)+4).
 \tag{15}
\]
For the last coefficient we used \(\|\rho_{\rm diag}-\rho_0\|_1=2e\) in addition to the \(R_0\) bound and enlarged \(\sqrt{n(d-1)}\) to \(n(d-1)\). As proved exactly in [1], \(W\) has no entries between equal Hamming-weight sectors: every vacuum–higher-excitation cross term transforms to entries connecting strings with distinct weights.

Let \(P_w\) denote the orthogonal projection onto the full weight-\(w\) subspace. For
\(u\le1/[2n(d-1)]\), every distinct pair of reference weight levels \(y_w=\alpha^{n-w}\beta^w\) is separated by at least \(du/(2N)\): consecutive levels have difference magnitude
\[
 u\alpha^{n-w-1}\beta^w
 \ge \frac{du}{N}(1-(d-1)u)^{n-1}
 \ge \frac{du}{2N}
\]
by Bernoulli, and weights are strictly monotone for \(a\ne0\). Construct the same skew-adjoint correction as in [1], now bounded by summing whole weight blocks rather than individual matrix entries:
\[
 L=-\sum_{w\ne w'}\frac{P_w W P_{w'}}{y_{w'}-y_w}.
\]
It is skew-adjoint and satisfies \([L,Y]=-W\) exactly. There are at most \(n(n+1)\) off-diagonal ordered weight-block pairs; each numerator has norm at most \(\|W\|\). Thus with \(K=4C n(n+1)/d\),
\[
 \|L\|\le n(n+1)\frac{2N}{du}\|W\|
           \le K u\sqrt e . \tag{16}
\]
This is the key dimension-normalized substitute for the much larger entrywise Frobenius estimate.

Since \(\|H_1-H_0\|\le d\delta\), equation (15) gives
\[
 \|X-Y\|\le (M u/N)(\delta+u\sqrt e),\qquad
 M=d+2C+B. \tag{17}
\]
Use \(X'=e^LXe^{-L}=X+[L,X]+\) its twice-integrated commutator remainder, of norm at most \(2\|L\|^2\|X\|\). The exact cancellation \([L,Y]=-W\) removes the problematic coherence. The normalized output bound \(\|X\|\le3/N\) in (12), together with (16), bounds the integral remainder by \(6K^2u^2e/N\). Also
\[
 \|[L,X-Y]\|
 \le (2K M u^2/N)(\delta\sqrt e+u e)
 \le 4KM u^2\delta/N.
\]
Together with (15) this proves
\[
 \|X'-Z\|\le \mathcal L u^2\delta/N,\qquad
 \mathcal L=B+4KM+6K^2. \tag{18}
\]
The unitary transformation preserves the full spectrum and trace, the latter also common to \(Z\) because the correction \(H_1-H_0\) has trace zero.

## 5. Diagonal comparison with repair of the weight cut

For any \(k\)-element set of basis strings \(F\) maximizing the sum of the diagonal entries of \(Z\),
\[
 K_k(Y)-K_k(Z)
  = K_k(Y)-\sum_{x\in F} y_{|x|}
          +\frac{ud}{N}\sum_{i,j>0}\lambda_{ij}\,d_{ij}(F). \tag{19}
\]
Choose \(F_0\) maximizing the reference sum with maximal intersection with \(F\), and let \(q=|F_0\setminus F|\) as in §2.1. Since reference eigenvalues \(y_w\) are strictly monotone by weight in the same sign order as \(\varepsilon H_0\), each of the \(q\) corrections swaps a strictly worse weight for a strictly better one. Using the normalized gap \(du/(2N)\) from §4, the first term in (19) is at least \(q\,du/(2N)\). As in (9), the impurity count sum multiplied by \(d\) can change by at most \(2d\delta q\) under the replacements. Since \(\delta\le1/4\), the reference loss is sufficient to pay for this entire possible negative change:
\[
 \frac{qdu}{2N}-\frac{2d u\delta q}{N}\ge0.
\]
The repaired \(F_0\) is a reference maximizing set, so (8) applies to it. Therefore
\[
 K_k(Y)-K_k(Z)\ge \frac{u m_k\delta}{Nn(n+1)}. \tag{20}
\]
This argument improves on the earlier diagonal monotonicity proof by charging any incorrectly ordered strings against their actual reference eigenvalue loss; it does not require the original maximizing set \(F\) to be down-closed or up-closed.

Now (18), (20), and the trace-sensitive inequality (13) with \(X'\) give
\[
 K_k(Y)-K_k(X)
 \ge\frac{u m_k\delta}{Nn(n+1)}-\frac{m_k\mathcal L u^2\delta}{N}
 \ge\frac{u m_k\delta}{2Nn(n+1)}
 \quad\text{if }u\le\frac1{2\mathcal L n(n+1)} .
 \tag{21}
\]
This proves (2) for the near-product regime.

## 6. Explicit polynomial radius and consequences

The preceding estimates all hold for
\[
 u\le
 \min\left\{\frac1{d^2-1},\frac1{2n(d+1)},
         \frac1{16 C n(n+1)},\frac1{2\mathcal L n(n+1)}\right\}. \tag{22}
\]
The second threshold is stricter than both required normalized-expansion and reference-gap thresholds. We show that (1) implies all four bounds using just polynomial estimates for \(n,d\ge2\).

Since \(d+1\le 3d/2,\ n+1\le3n/2,\ n(d-1)+4\le2nd\),
\[
 C\le\tfrac92 n^2d^2,\qquad B\le9n^3d^3,\qquad
 K\le27n^4d,\qquad M\le20n^3d^3 .
\]
(The last follows from \(M=d+2C+B\) and \(n,d\ge2\).) Consequently
\[
 \begin{split}
 \mathcal L
 &\le 9n^3d^3+2160n^7d^4+4374n^8d^2\\
 &\le 7000n^8d^4,\qquad
 2\mathcal L n(n+1)\le21000n^{10}d^4.
 \end{split}
\]
Also \(16 C n(n+1)\le108n^4d^2\); the reciprocal constraints \(d^2-1\) and \(2n(d+1)\) are smaller still than \(22000n^{10}d^4\). Thus the stated (1) implies (22).

Both regimes (14) and (21) imply (2) for the middle cuts. The extreme cuts hold independently by the exact bounds of [1, §2]; in particular the negative cut statement invokes King's all-CP maximal output norm, not a conjectural all-cut theorem. At \(a=0\) the output is exactly mixed, and \(\delta=0\) for pure states implies product, as in [1]. Convexity of matrix Ky Fan functions extends all the inequalities needed for majorization to every mixed input. The qubit negative-sign strictness transfer is exactly the known transpose-spin-flip relation [1, §6]. This proves the theorem.

This radius is deliberately not optimized. Its polynomial dependence improves the earlier explicit exponential estimate because the repeated-level gap is compared at the natural eigenvalue scale \(N^{-1}\), the off-weight commutator is estimated blockwise, and the Hamming cutoff deficit controls the actual rank factor \(m_k\). It is not a radius known to be independent of tensor power, nor a full solution to the Song–Wang–Tomamichel–Fang conjecture for fixed physical noise at arbitrary length. The references and all-state/high-noise scope are those of [1]; the new result here is the polynomial quantitative refinement. Two independent cold mathematical reviews reconstructed the refined proof with no identified gap. A focused current/registry comparison, including the earlier exact two-copy and three-qubit results credited in [1], found no matching polynomial high-noise theorem. The exact integer diagnostic `DepolarizingHighNoise-PolynomialRadius-ExactTieAndConstantDiagnostic-20270101.py` passed 18,979 selected tie sets, 607,786 pair-conflict inequalities, 18,979 cut multiplicity ratios and 9,801 radius arithmetic checks; the general proof above is independent of this bounded check.

## References

[1] *Exact depolarizing-output majorization in every local dimension sufficiently near complete depolarization*, companion, 2027, [immutable proof](https://github.com/blakestone-x/math/blob/9b66bc4cf4e367a2ed9eda64b327de106b52e93f/Quantum-Information/SongWangTomamichelFang-DepolarizingOutputMajorization-AllDimensionsAllStatesFixedTensorPower-ExactHighNoiseInterval-20270101/paper.pdf). In particular the pure-state polygon, full sign extreme cuts, tensor expansion, unequal-weight coherence and exact unitary cancellation.

[2] Z. Song, X. Wang, M. Tomamichel, K. Fang, *Approximate majorization and high-order capacity of quantum depolarizing channels*, [arXiv:2609.37240v2](https://arxiv.org/abs/2609.37240v2), exact conjecture Eq. (2), November 13, 2026; AIM #1040.

[3] C. King, *The capacity of the quantum depolarizing channel*, [arXiv:quant-ph/0204172](https://arxiv.org/abs/quant-ph/0204172), Theorem 3 and full CP range Eq. (2).

