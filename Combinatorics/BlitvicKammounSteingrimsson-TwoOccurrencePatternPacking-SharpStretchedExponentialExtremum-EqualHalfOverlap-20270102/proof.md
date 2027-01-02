# Sharp stretched-exponential correction to maximal two-occurrence pattern packings at half overlap

Blake Stone and Fathom Research, January 2, 2027.

## Abstract

For a permutation pattern of length \(2m\), consider prescribed occurrences starting at positions \(1\) and \(m+1\) in a permutation of length \(3m\). Let \(M_m\) be the largest number of such permutations over all patterns of length \(2m\). We prove
\[
 \log M_m=2m\log2-\Theta\bigl(m^{1/3}(\log m)^{2/3}\bigr).
\]
The bound identifies both the leading exponential growth rate and the sharp order of its subexponential deficit. The interleaved minimal pattern proposed in Blitvić–Kammoun–Steingrímsson's Conjecture 7.1 has only \(2^{m-1}\) packings in this range; a previously published finite counterexample already disproves that conjecture. Our result is a quantitative replacement, not a first counterexample. Its proof combines an exact rank-word formula with an entropy/energy lower bound and a tapered block construction whose neighboring binomial coefficients have nearly equal arguments.

## 1. Source and exact scope

Let \(N_\pi^m(j)\) count permutations of length \(K+(j-1)(K-m)\) with prescribed occurrences of \(\pi\in S_K\) beginning at \(1+(K-m)i\) for \(0\le i<j\). Additional occurrences are permitted. This is Definition 2.6 and Remark 2.7 of Natasha Blitvić, Mohammed Slim Kammoun and Einar Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part I: Patterns and Posets*, arXiv:2610.29846v1 (21 October 2026), https://arxiv.org/html/2610.29846v1 . Conjecture 7.1 in §7, item 4, proposes that, for \(m\le K/2\), the maximum is attained when the prefix ranks are \(1,3,\ldots,2m-1\) and suffix ranks are \(2,4,\ldots,2m\). The companion Part II, arXiv:2611.12829v1, https://arxiv.org/html/2611.12829v1 , develops moment-sequence results and makes different conjectures; none of those is asserted here.

The public Trureturing proof explicitly refutes Conjecture 7.1 at \(K=8,m=4,j=2\): the pattern \(13472568\) has 9 packings and the conjectured interleaved pattern \(13572468\) has 8. See its actual formalization report https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Permutation/PackingMaximumRefutation.html and problem dossier https://www.trureturing.org/research/blitvic-kammoun-steingrimsson-2026-packing-maximum/ . The report expressly separates this finite counterexample from finding the actual maximum. We give the sharp leading exponential and stretched-exponential order of the extremal value throughout the asymptotic half-overlap two-occurrence regime; no first disproof or exact maximizing pattern at every finite m is claimed.

All logarithms below are natural. Our theorem is:

**Theorem.** Set \(M_m=\max_{\pi\in S_{2m}}N_\pi^m(2)\), where nonadmissible patterns have count zero. There exist absolute constants \(0<c<C<\infty\) such that for all sufficiently large integers \(m\),
\[
 4^m\exp[-C m^{1/3}(\log m)^{2/3}]
 \ \le M_m\ \le\
 4^m\exp[-c m^{1/3}(\log m)^{2/3}].
 \tag{1}
\]
In particular \(M_m^{1/m}\to4\), whereas the source's interleaved half-overlap pattern has \(N_\pi^m(2)=2^{m-1}\). The theorem is unconditional, requires no moment-sequence or total-positivity assumption, and does not assert this order for \(j\ge3\) or arbitrary overlap ratios.

## 2. Exact gap-product formula

For readability let \(P\) denote the prefix of the pattern, \(S\) the suffix, and write \(P_1<\cdots<P_m\) and \(S_1<\cdots<S_m\) for their sorted ranks, not their positional order. Since the two length-m portions exhaust the \(2m\) distinct ranks, write the rank word \(w\in\{P,S\}^{2m}\) by recording, in increasing rank order, whether each rank belongs to the prefix or suffix. Each symbol occurs exactly m times.

If the prefix and suffix have different internal order types, no common overlap can realize both windows, so the count is zero. Otherwise the overlap identifies the \(i\)-th smallest suffix rank of the first window with the \(i\)-th smallest prefix rank of the second. For \(0\le i\le m\), let \(a_i\) count P letters occurring in the gap between \(S_i\) and \(S_{i+1}\) in the rank word (using the initial/final gaps for \(i=0,m\)); let \(b_i\) count S letters in the corresponding gap between \(P_i\) and \(P_{i+1}\). Their totals are each m.

The glued poset consists of two totally ordered windows with exactly a shared ordered chain of m vertices. Each of the \(m+1\) gaps in that shared chain contains two disjoint chains, of lengths \(a_i\) and \(b_i\). Within that gap, no comparison between the two chains can be forced by transitivity: every comparison between distinct window-exclusive vertices must pass through a shared vertex, and none lies in the gap. All vertices in a smaller gap precede those in a larger gap. Consequently each global linear extension is an independent interleaving of the two chains in every gap, giving the exact product
\[
 N_\pi^m(2)=\prod_{i=0}^m {a_i+b_i\choose a_i}.
 \tag{2}
\]
The linear extension determines exactly one permutation of \(1,\ldots,3m\) by assigning labels in the extension order. Thus the formula counts the literal prescribed occurrences, not just permutations lacking additional occurrences.

Conversely, every balanced rank word is attained by an admissible pattern: list the P ranks increasingly as its prefix, then the S ranks increasingly as its suffix. Both halves have increasing order type. Thus maximizing (2) over balanced rank words is exactly the extremal problem defining \(M_m\), without an omitted pattern or compatibility condition.

For the alternating word \(PSPS\cdots PS\), \(a_i=b_i=1\) in the \(m-1\) interior gaps, and one chain is empty at each end. This gives \(2^{m-1}\). In the finite counterexample \(w=PSPPSSPS\) for \(m=4\), the two nontrivial binomial factors are both 3, giving 9, in agreement with the prior proof.

## 3. A rank-imbalance bound

Use cumulative gap counts
\[
 A_i=\sum_{j=0}^{i}a_j,\quad B_i=\sum_{j=0}^{i}b_j,\quad
 D_i=A_i-B_i,\qquad -1\le i\le m,
\]
with \(A_{-1}=B_{-1}=0\) and \(A_m=B_m=m\). For \(0\le i<m\), the number \(A_i\) is precisely the number of P symbols preceding the \((i+1)\)-st S symbol; \(B_i\) is the number of S symbols preceding the \((i+1)\)-st P symbol. Since those two symbols are distinct, exactly one precedes the other. Thus
\[
 \begin{cases}
 A_i\ge i+1,\ B_i\le i,&D_i>0,\\
 B_i\ge i+1,\ A_i\le i,&D_i<0,
 \end{cases}\qquad(0\le i<m).
 \tag{3}
\]
These possibilities are exhaustive, and \(D_i\ne0\) for each such i. Define \(t_i=a_i+b_i\), so
\[
 \sum_{i=0}^m t_i=2m,\qquad a_i-b_i=D_i-D_{i-1}.
 \tag{4}
\]
The crucial local bound is
\[
 t_i\le |D_i|+|D_{i-1}|\quad(0\le i\le m).
 \tag{5}
\]

For \(1\le i<m\) with both \(D_{i-1},D_i\) positive, (3) gives \(A_{i-1}\ge i\ge B_i\), whence
\[
 D_i+D_{i-1}-t_i=2(A_{i-1}-B_i)\ge0.
\]
When both are negative, exchange P and S. If \(D_{i-1}>0>D_i\), then \(A_{i-1}\ge i\ge A_i\). Monotonicity of \(A\) forces \(A_i=A_{i-1}=i\), so \(a_i=0\) and \(t_i=b_i=D_{i-1}-D_i\). The other sign change is symmetric. For \(i=0\), only one letter type can occur before the first letter of the opposite type, so one of \(a_0,b_0\) is zero, and \(t_0=|D_0|\). For \(i=m\), only one letter type can occur after the final letter of the opposite type, so \(t_m=|D_{m-1}|\). This proves (5) at all indices.

The quantity \(H=\max_{-1\le i\le m}|D_i|\) therefore satisfies
\[
 1\le H\le m,\qquad 0\le t_i\le2H.
 \tag{6}
\]
This rank-imbalance bound is not a claim that extremizing words must themselves be diagonal blocks.

## 4. Upper bound: two distinct costs force the new scale

For nonnegative integers \(a,b\) and \(t=a+b>0\) set
\[
 L(a,b)=t\log2-\log{t\choose a}\ge0,
\]
and put \(L(0,0)=0\). We use two elementary loss bounds, uniform at the endpoints \(a=0\) or \(b=0\):
\[
 L(a,b)\ \ge\ \frac{(a-b)^2}{2t},
 \qquad
 L(a,b)\ \ge\ \frac14\log(1+t).
 \tag{7}
\]
For the first, the binomial probability with parameter \(p=a/t\) gives \({t\choose a}\le \exp(t h(p))\), where \(h(p)=-p\log p-(1-p)\log(1-p)\) with continuous endpoint values. Since \(h''(p)=-1/[p(1-p)]\le-4\), we have \(\log2-h(p)\ge2(p-1/2)^2\), including endpoints by continuity. For the second, the largest binomial coefficient is central. For even \(t=2r\ge2\), its normalized probability is
\[
 {2r\choose r}4^{-r}=\prod_{j=1}^r(1-\tfrac1{2j})\le (r+1)^{-1/2}.
\]
Here use \(\log(1-u)\le-u\) and \(\sum_{j\le r}1/j\ge\log(r+1)\). For odd \(t=2r+1\) with \(r\ge1\), the normalized maximal coefficient is the preceding even maximum multiplied by \((2r+1)/(2r+2)\le1\). The bound \((r+1)^2\ge t+1\) holds in both cases. The case \(t=1\) is direct. Hence the second loss bound in (7).

Let \(L(w)=\sum_i L(a_i,b_i)\), the exact deficit \(2m\log2-\log N_\pi^m(2)\). Writing zero for a summand with \(t_i=0\) is consistent because then \(D_i=D_{i-1}\). By (4) and the weighted Cauchy–Schwarz inequality, along the path from index \(-1\) to any index attaining magnitude H,
\[
 H^2\le
 \left(\sum_i t_i\right)
 \left(\sum_{i:t_i>0}\frac{(D_i-D_{i-1})^2}{t_i}\right)
 \le 2m \sum_{i:t_i>0}\frac{(a_i-b_i)^2}{t_i}.
\]
Thus the first bound in (7) gives \(L(w)\ge H^2/(4m)\).

On the other hand, concavity of \(u\mapsto\log(1+u)\) on \([0,2H]\), and its value zero at the origin, imply
\[
 \log(1+t_i)\ge\frac{t_i}{2H}\log(1+2H).
\]
Summing and using (4), (6) and the second bound in (7) gives
\[
 L(w)\ge \frac{m}{4H}\log(1+2H).
\]
We have therefore proved for every rank word
\[
 L(w)\ge\max\left(\frac{H^2}{4m},
     \frac{m\log(1+2H)}{4H}\right).
 \tag{8}
\]
To optimize, for large m set \(R=m^{2/3}(\log m)^{1/3}\), so \(1\ll R\le m\). If \(H\ge R\), the first term is at least \(\tfrac14m^{1/3}(\log m)^{2/3}\). If \(H<R\), the function \(x\mapsto \log(1+2x)/x\) is decreasing on \(x>0\) (by \(\log(1+u)\ge u/(1+u)\)). The second term is then at least \(m\log(1+2R)/(4R)\), which is \(\gg m^{1/3}(\log m)^{2/3}\). This proves the upper bound of (1), with constants independent of the word.

The two costs in (8) are both essential: making long rank excursions reduces the number of binomial prefactors but increases the cumulative imbalance cost.

## 5. Lower bound: smoothly tapered diagonal blocks

Let \(r_1,\ldots,r_\ell\) be positive integers of sum m, and use the admissible rank word
\[
 w=P^{r_1}S^{r_1}P^{r_2}S^{r_2}\cdots P^{r_\ell} S^{r_\ell}.
\]
For each block, its P-run occurs while the cumulative S-count is the previous block boundary, and its S-run occurs while the cumulative P-count is the current block boundary. Hence the only gaps with a nonzero count are block-boundary indices. At an internal boundary between blocks \(i,i+1\), the gap counts are \(a=r_{i+1},b=r_i\); at the two ends one count is zero. With \(r_0=r_{\ell+1}=0\), the formula (2) is exactly
\[
 N(w)=\prod_{i=0}^{\ell}{r_i+r_{i+1}\choose r_i}.
 \tag{9}
\]

For every \(a,b\ge0\) with \(t=a+b>0\) we also have the converse elementary loss inequality
\[
 L(a,b)\le \frac{(a-b)^2}{t}+\log(t+1).
 \tag{10}
\]
Indeed with \(p=a/t\), the binomial mass at a is a mode (the ratio of consecutive probabilities, or the formula \(\lfloor (t+1)p\rfloor=a\), verifies this for \(0<a<t\); endpoints are deterministic). It is at least \(1/(t+1)\). Hence \(\log{t\choose a}\ge t h(p)-\log(t+1)\). The entropy loss \(\log2-h(p)\) is at most \((2p-1)^2\): apply \(\log u\le u-1\) to the relative entropy of \((p,1-p)\) with respect to \((1/2,1/2)\) to obtain
\[
 p\log(2p)+(1-p)\log(2(1-p))
 \le p(2p-1)+(1-p)(1-2p)=(2p-1)^2.
\]
Continuity covers endpoints. This proves (10) without a uniform Stirling remainder.

Choose now
\[
 \ell=\left\lceil(m/\log m)^{1/3}\right\rceil,\qquad
 s_i=\frac{2m}{\ell+1}\sin^2\frac{\pi i}{\ell+1}
       \quad(1\le i\le\ell),
 \qquad s_0=s_{\ell+1}=0.
\]
For large m, \(2\le\ell<m\). The exact elementary trigonometric sum \(\sum_{i=1}^{\ell}\sin^2(\pi i/(\ell+1))=(\ell+1)/2\) gives \(\sum s_i=m\) (expand into cosines and sum roots of unity). Also \(\min_{1\le i\le\ell}s_i\gg m/(\ell+1)^3\gg\log m\), by \(\sin x\ge 2x/\pi\) on \([0,\pi/2]\) and symmetry. Take \(r_i=\lfloor s_i\rfloor\) initially, and increase exactly \(m-\sum\lfloor s_i\rfloor\) distinct entries by 1. This deficit is a nonnegative integer less than \(\ell\). The resulting vector has sum m, positive entries, and \(|r_i-s_i|\le1\). Keep both endpoints zero.

For \(u,v\ge0\) with positive sum,
\[
 \frac{(u-v)^2}{u+v}
 =(\sqrt u-\sqrt v)^2\frac{(\sqrt u+\sqrt v)^2}{u+v}
 \le 2(\sqrt u-\sqrt v)^2.
 \tag{11}
\]
A zero-zero term is defined as zero. Along the unrounded profile, since \(\sqrt{s_i}=\sqrt{2m/(\ell+1)}\sin(\pi i/(\ell+1))\) including endpoints and sine is 1-Lipschitz,
\[
 \sum_{i=0}^{\ell}(\sqrt{s_i}-\sqrt{s_{i+1}})^2
 \le \frac{2\pi^2 m}{(\ell+1)^2}.
\]
For the rounding errors \(e_i=\sqrt{r_i}-\sqrt{s_i}\), we have \(e_0=e_{\ell+1}=0\) and \(e_i^2\le1/s_i\), as follows by rationalizing the square-root difference. Thus
\[
 \sum e_i^2\ll \frac{\ell(\ell+1)^3}{m}\ll\frac{\ell^4}{m}.
\]
Since \((x+y)^2\le2x^2+2y^2\) and \(\sum(e_i-e_{i+1})^2\le4\sum e_i^2\), it follows that
\[
 \sum_{i=0}^{\ell}(\sqrt{r_i}-\sqrt{r_{i+1}})^2
 \ll \frac{m}{\ell^2}+\frac{\ell^4}{m}
 \ll \frac{m}{\ell^2}.
 \tag{12}
\]
The last inequality uses \(\ell^6\ll m^2\), true for the stated \(\ell\). Formula (12) controls the endpoints as well; removing them would erroneously omit the boundary cost.

Combining (9), (10), (11) and (12), and using \(\sum_{i=0}^{\ell}(r_i+r_{i+1})=2m\), yields
\[
 \begin{aligned}
 2m\log2-\log N(w)
 &\le \sum_{i=0}^{\ell}\left[
   \frac{(r_i-r_{i+1})^2}{r_i+r_{i+1}}
      +\log(1+r_i+r_{i+1})\right]\\
 &\ll \frac{m}{\ell^2}+(\ell+1)\log(1+2m)
 \ll m^{1/3}(\log m)^{2/3}.
 \end{aligned}
\]
This proves the lower bound in (1) and completes the proof.

## 6. Checks, comparison and limits

The two-window binomial product is independently justified above, consistent with the source's standard packing-poset correspondence. It can be evaluated by exact balanced-word enumeration at finite m. For \(m=1,\ldots,10\), the maxima from such enumeration were \(1,2,4,9,18,54,120,324,900,2400\), respectively. An independent exhaustive replay of (5) through \(m=10\) tested 250,952 balanced words and 2,670,234 rank inequalities, with no exception. The separate exact integer JavaScript checker is supplied. These finite checks are diagnostic only and do not enter the theorem.

The fact that \(M_m^{1/m}\to4\) alone follows from a constant-size diagonal-block construction with block lengths tending to infinity. The new sharp content is the matching loss order \(m^{1/3}(\log m)^{2/3}\), rather than the previously proposed interleaving, a finite disproof, or a loose leading growth rate. Our method does not require an exact structural classification of optimal rank words, since (5) is universal and the lower construction supplies one asymptotically sufficient family.

The result is restricted to \(K=2m,\ j=2\). For more prescribed windows, the overlap chains and forced cross-comparisons change, and the independent product (2) is no longer automatically valid. We do not assert the conjectured moment property of the remaining \(13524/24513\) pattern packings in Part II (a separate question).

Direct source and prior: BKS Part I §§2 and 7, actual Trureturing exact finite counterexample cited in §1, BKS Part II separate questions. The full, untruncated own canonical Combinatorics, Probability, and Number-Theory subtree searches at commit 13bc15db483a23bbec73d48519a1c0b6c27356a4 found no matching BKS/packing maximum work. The fresh January 2, 11:06 UTC external WRS (14,045 records) and AIRR (5,373 records) title/abstract scan returned no exact matching extremal result. WRS-P001110 was opened as adjacent antecedent: its seven Catalan pairs and neutral-chain deletion concern a different §7 question. The primary current results and the finite Trureturing disproof were checked. Two independent cold audits (director and discovery) reconstructed the entire gluing, imbalance, entropy and discrete taper argument without a gap. No external peer review or Lean verification claimed.
