# Quenched Hausdorff and spectral dimensions of the full attachment–grafting tree model

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review.

## 1. Source and theorem

S. Ö. Stefánsson and S. Zohren, *Spectral Dimension of Trees with a Unique Infinite Spine*, J. Stat. Phys. 147 (2012), 942–962, DOI 10.1007/s10955-012-0510-1, arXiv:1202.5388v2, https://arxiv.org/pdf/1202.5388. In §5, display (95) (PDF p24), they conjecture a universal O(1/h) survival bound on the height of outgrowths from the spine in the attachment-and-grafting (AG) model. It is the missing condition for their Theorem 5 to prove the almost-sure Hausdorff and spectral dimensions d_h=1/α and d_s=2/(1+α) throughout the AG parameter range. Earlier Theorem 9 establishes the dimensions when maximum degree D=3 and α≥1/2, and D=∞ with γ=0 (caterpillars); those cases are prior and are explicitly credited. The original AG construction and Markov branching are from S. Ö. Stefánsson, *Markov branching in the vertex splitting model*, J. Stat. Mech. (2012) P04018, arXiv:1103.3445, https://arxiv.org/pdf/1103.3445, Proposition 3.2 and Theorem 4.1.

We prove (95) and thus the full dimensional assertion in the natural single-infinite-spine AG range \(0<\alpha\le1\), \(D\in\{3,4,\ldots,\infty\}\), \(\gamma\in[0,1]\) (γ is used only for infinite D). The original AG Theorem 4.1 assumes α>0 to ensure the single-spine limit; α=0 neither falls in that model theorem nor has finite formula 1/α and is not claimed. D=2 is not covered by the parameter definition involving D−2; the path, when separately defined, is trivial. The source also speculates after (95) that the stronger tail equivalent \(1/(\alpha h)\) might hold. We do not prove that equivalent for nondegenerate parameters; literally at caterpillar γ=0 the tail is eventually zero, so it cannot be universal without exceptions.

**Theorem.** For each fixed admissible AG parameter with \(0<\alpha<1\), let \(\nu_N\) denote the finite AG tree law with N edges, and H_N its maximum graph distance from the distinguished degree-one root. For all positive real p>1/α there exists a parameter-dependent finite constant C_p such that
\[
 (\mathbb E_{\nu_N}H_N^p)^{1/p}\le C_p N^\alpha
 \quad\text{for every }N\ge1,
\tag{1}
\]
except in the caterpillar case D=∞, γ=0 where we only need the known bounded outgrowth height and make no new claim (1) here. If A is the union of all finite outgrowths and their attaching spine vertex in the infinite AG model, then
\[
 \nu(h(A)\ge h)\le C/h,\qquad h\ge1,
\tag{2}
\]
where height is measured from the attaching vertex. Consequently for every admissible parameter, including the previously established caterpillar case and the path limit α=1, almost surely \(d_h=1/\alpha\) and \(d_s=2/(1+\alpha)\) in the source's definitions.

The proof of (1) uses an elementary special-case Markov branching moment argument following the height-moment method of Haas–Miermont arXiv:1003.3632 Lemma33 and equation (19); their prior argument works under stronger fragmentation scaling assumptions. The distinct AG-specific split lower bound yields the theorem here. A macroscopic first split occurs with probability of order at least N^(−α). Verifying this specific lower bound in each AG regime, including unbounded degree with zero/positive attachment parameter, is enough; we do not solve the nonlinear generating-function recursion (86).

## 2. A Markov branching height-moment lemma

Let T_N be random rooted trees of N edges with a degree-one root and first split at its neighbor into positive integer edge sizes \(n_1,\ldots,n_r\) summing to N−1 (for N≥2). Conditional on these sizes, each subtree has the corresponding law T_{n_i}; independence is not needed for this lemma. Their heights measured from those subtrees' roots satisfy
\[
 H_N=1+\max_{1\le j\le r}H_{n_j}^{(j)}.
\tag{3}
\]
For N=1 the height is 1.

Suppose for some fixed \(\alpha\in(0,1)\), \(b>0\), \(0<\delta<1\) and all sufficiently large N,
\[
 \Pr\big(\max_i n_i\le(1-\delta)N\big)\ge bN^{-\alpha}.
\tag{4}
\]
Then for every p>1/α the height moment bound (1) follows.

Indeed set q=αp>1. For any split, \(\sum_i n_i^q\le (\max_i n_i)^{q-1}\sum_i n_i\le N^q\). On the event in (4) this is at most \((1-\delta)^{q-1} N^q\). Thus, after decreasing a constant a>0 if necessary, for all sufficiently large N,
\[
 \mathbb E\sum_i n_i^q\le N^q(1-aN^{-\alpha}),\qquad 0<aN^{-\alpha}\le1.
\tag{5}
\]
Assume inductively that \(\mathbb E H_m^p\le C_p^p m^q\) for every m<N. The conditional subtree moment bound and max^p≤sum of powers imply \(\mathbb E\max_i (H_{n_i}^{(i)})^p\le C_p^p \mathbb E\sum_i n_i^q\). By Minkowski (p>1), concavity of t^(1/p) on [0,∞) and (5),
\[
 \begin{split}
 (\mathbb E H_N^p)^{1/p}
 &\le 1+C_p N^\alpha(1-aN^{-\alpha})^{1/p}\\
 &\le 1+C_p N^\alpha-C_p a/p
 \le C_p N^\alpha
 \end{split}
\]
if C_p≥p/a. Increasing C_p to cover all finitely many initial N (H_N≤N deterministically) closes the induction. This proves the lemma, without any assumption on how many children can occur. It gives a simplified sufficient height-moment criterion from the rare macroscopic split; the general induction mechanism is explicitly prior Haas–Miermont.

## 3. Exact AG first-split probabilities

Write \(\eta=-(1-\alpha)/(D-2)\) for finite D, and \(\eta=1-\gamma\) for D=∞, as in source (72). For N≥2 the first neighbor of the root has degree k=r+1, with r≥1 children in planar order and positive edge sizes \(n_1,\ldots,n_r\) summing to N−1. The source's (74),(75) give Markov branching with conditional independent laws \(\nu_{n_i}\) and ordered split probability
\[
 q_{r+1}(n_1,\ldots,n_r)
 =\frac{\big((1-\alpha)/\eta\big)_{r-1}}{r!}
  \frac{\Gamma(1-\eta)\Gamma(N)}{\eta\Gamma(N-\eta)}
  \prod_{i=1}^r\frac{\eta\Gamma(n_i-\eta)}{\Gamma(1-\eta)\Gamma(n_i+1)}
  \left[1-\eta-\alpha+\alpha\sum_i\frac{n_i}{N-n_i}\right],
\tag{6}
\]
for η≠0, with the rising factorial (x)_j=x(x+1)…(x+j−1), interpreted polynomially at negative integers, and q=0 for unattainable degree. This is also the original AG Proposition3.2 (3.5) after relabeling its n+1 to N. The original source planar order means each ordered composition's probability is exactly q in (6); no further permutation factor is required. The bracket always has the lower bound
\[
 1-\eta-\alpha/N
\tag{7}
\]
since each denominator N−n_i≤N and sum n_i=N−1. For each fixed η<1, (7) is bounded below by a positive constant for sufficiently large N.

All Gamma ratios below use \(\Gamma(m+c)/\Gamma(m+d)\sim m^{c-d}\) for fixed real c,d as positive integer m→∞. The constants may depend on the fixed model parameters; no uniformity as η approaches its endpoint is claimed.

### 3.1 Finite maximal degree

Assume \(D\in\{3,4,\ldots\}\), \(0<\alpha<1\), and therefore \(\eta<0\). Take r=D−1 and let every child size be comparable to N/r. Concretely choose the first r−1 sizes within a sufficiently small fixed multiple of N of N/r (e.g., \(|n_i-N/r|\le N/(10r^2)\)), with the final size determined by N−1 minus their sum. For all large N each size lies in [N/(2r),3N/(2r)] and none exceeds 3N/4 since r≥2 (for r=2 actual floor effects are covered by the chosen narrower intervals). There are at least \(cN^{r-1}\) such ordered compositions.

The ratio of rising factorial to eta signs in (6) is nonzero and yields an overall positive constant with the product signs: \((1-\alpha)/\eta=-(D-2)=-(r-1)\), so \((-(r-1))_{r-1}=(-1)^{r-1}(r-1)!\), whose sign cancels the sign of \(\eta^{r-1}\). All other Gamma factors positive. Hence, uniformly over these balanced compositions, (6),(7) and the Gamma ratios give \(q_{r+1}\ge c N^\eta N^{-r(1+\eta)}\). Summing,
\[
 \Pr(\max_i n_i\le3N/4)\ge
 cN^{r-1+\eta-r(1+\eta)}
 =cN^{-1-(r-1)\eta}=cN^{-\alpha},
\tag{8}
\]
because (r−1)η=−(1−α). This is exactly the exponent needed in (4). Notice that restricting to a binary split for D>3 would instead give a weaker exponent and is not the argument.

### 3.2 Infinite maximal degree, positive eta

Assume D=∞ and \(0<\eta<1\) (0<γ<1). Set
\[
 p_j=\frac{\eta\Gamma(j-\eta)}{\Gamma(1-\eta)\Gamma(j+1)}
 \asymp j^{-1-\eta},\quad j\ge1.
\]
This is a positive probability distribution, the Sibuya law of parameter η, with generating function \(1-(1-z)^\eta\) by binomial expansion (the source's (80)). Let \(J_1,J_2,\ldots\) be iid with those masses. We prove a uniform lower bound
\[
 \Pr(J_1+\cdots+J_r=N-1,\ \max J_i\le3N/4)\ge c/N
\tag{9}
\]
when \(aN^\eta\le r\le2aN^\eta\) for a sufficiently small fixed a>0 and large N.

From the displayed power bound on p_j, \(\Pr(J>N/20)\le C N^{-\eta}\), and \(\mathbb E[J\mathbf1_{\{J\le N/20\}}]\le C N^{1-\eta}\). Thus by a union bound for any of r−2 large jumps and Markov's inequality on the truncated sum,
\[
 \Pr\left(\sum_{j=1}^{r-2}J_j>N/10\right)
 \le C(r-2)N^{-\eta}\le C' a.
\]
Choose a≤1/(2C'), giving a uniform lower probability 1/2 for the small-sum event. Choose two designated positions among r. Conditional on the remaining sum s≤N/10, assign the first designated size u in the integer interval [2N/5,9N/20] and the second size v=N−1−s−u. For large N, both u,v lie in [N/3,2N/3]; there are at least cN choices of u. The conditional total probability for this exact sum and these size choices is at least cN·N^(−2−2η)=cN^(−1−2η). Every remaining size is ≤N/10. Therefore the two designated positions are the unique children whose sizes are at least N/3, and events for distinct unordered pairs of designated positions are disjoint. With each pair use its increasing position order to assign u first. There are binom(r,2)≥cr² choices for large N, so the desired probability is at least \(c r^2 N^{-1-2\eta}\ge c_a/N\). This proves (9). The same events even enforce max≤2N/3.

For these r, the nonproduct coefficient in (6) has order
\[
 \frac{((1-\alpha)/\eta)_{r-1}}{r!}
 \frac{\Gamma(1-\eta)\Gamma(N)}{\eta\Gamma(N-\eta)}
 \asymp r^{(1-\alpha)/\eta-2} N^\eta.
\tag{10}
\]
This follows from the Gamma ratios in r and N, since \((A)_{r-1}/r!=\Gamma(r-1+A)/(\Gamma(A)\Gamma(r+1))\) with A=(1−α)/η>0. Multiplying (9),(10) and the bracket lower bound (7), then summing over the at least cN^η integer r in [aN^η,2aN^η], gives
\[
 \Pr(\max_i n_i\le3N/4)
 \ge cN^\eta\cdot N^{-1}\cdot N^\eta
            \cdot N^{\eta((1-\alpha)/\eta-2)}
 =cN^{-\alpha}.
\tag{11}
\]
This verifies (4), with no stable local limit theorem or approximation to a varying-number-of-children law needed.

### 3.3 Infinite maximal degree, eta zero

Assume D=∞, γ=1, η=0, with θ=1−α>0. The correct zero-eta limit in (6) is
\[
 q_{r+1}(n_1,\ldots,n_r)
 =\frac{\theta^{r-1}}{r!}\prod_i\frac1{n_i}\,
   \left[1-\alpha+\alpha\sum_i\frac{n_i}{N-n_i}\right].
\tag{12}
\]
To verify this without singular Gamma expressions, combine \(\eta^{r-1}(\theta/\eta)_{r-1}=\prod_{j=0}^{r-2}(\theta+j\eta)\) and let η→0; each \(\Gamma(n_i-\eta)/\Gamma(n_i+1)\to1/n_i\) and the remaining net Gamma factors tend to1. The finite tree law is continuous in η at zero by the original growth recursion (2.3)–(2.5) of arXiv:1103.3445: for finite N there are finitely many planar trees and transitions, their weights are continuous with total positive denominators, so their finite-size probabilities and first-split law are continuous. Thus (12) is exact for γ=1, not merely a formal limit. The bracket again is ≥1−α/N.

We sum (12) over ordered compositions containing exactly two macroscopic children, with all other sizes summing to s≤N/10. As in §3.2 there are at least cN choices of first large size u in [2N/5,9N/20] and second v=N−1−s−u, both in [N/3,2N/3]. The factor \(\sum_u1/(uv)\) is at least c/N. Choose the unordered pair of their positions in binom(r,2) ways, with increasing position assigned u first. The choices are disjoint because exactly those two children exceed N/3. Every ordered composition of s into r−2 positive remaining sizes is allowed; empty composition at s=0 is included. Multiplying the leading coefficients and reindexing j=r−2,
\[
 \binom r2\frac{\theta^{r-1}}{r!}
  =\frac{\theta}{2}\frac{\theta^j}{j!}.
\]
For each s, the sum over all j≥0 of \(\theta^j/j!\) times the ordered composition weight \(\prod_{i=1}^j1/n_i\) is
\[
 [z^s]\exp\left(\theta\sum_{m\ge1}\frac{z^m}{m}\right)
 =[z^s](1-z)^{-\theta}
 =\frac{(\theta)_s}{s!}.
\tag{13}
\]
All terms are nonnegative and finite for fixed s. In particular \(\sum_{0\le s\le N/10}(\theta)_s/s!\ge cN^\theta\), by Gamma ratio or the exact cumulative coefficient \((\theta+1)_{\lfloor N/10\rfloor}/\lfloor N/10\rfloor!\). Therefore (12), the bracket lower bound, and (13) give
\[
 \Pr(\max_i n_i\le3N/4)\ge cN^{-1}N^\theta=cN^{-\alpha}.
\tag{14}
\]
This establishes (4) also at η=0, which cannot be handled just by nonuniform limits in (11).

Combining §§3.1–3.3 with §2 proves (1) for every 0<α<1 except the known caterpillar endpoint. At D=∞, γ=0, the original AG paper Theorem 4.1 discussion and joint law show outgrowths from the spine are single leaves, hence (2) trivial and their dimensions are already established. At α=1 the attachment weights vanish: for finite D, η=0 gives zero attachment weight, and for D=∞ the initial growth from a single edge can never create degree≥3 because the degree-2 attachment weight 1−α is zero. For D=∞, η=1 the starting-leaf grafting operation is defined as the deterministic step from one edge to two (as in source (2.4)); after that α=1 only subdivision of the inner path occurs. Thus the limit is the half-line, with volume-growth dimension one and source-return-generating-function spectral dimension one. Alternatively the exact outgrowth pgf in (79) becomes 1 at α=1. No challenge to the already known boundary cases.

## 4. From finite-tree moments to outgrowth survival

The AG local weak limit \(\nu\) has unique infinite spine with i.i.d. finite outgrowth collections, established in original AG Theorem4.1 and recalled in Stefánsson–Zohren §4.2. Conditional on the number r' of attached finite trees and their ordered sizes \(m_1,\ldots,m_{r'}\), each outgrowth tree has law \(\nu_{m_i}\), by their explicit joint law (76): all factors other than \(\prod_i\nu_{m_i}(T_i)\) depend only on sizes and the number of attached trees. Empty collection is allowed. The ordering or left/right placement factors also depend only on size and number, so this conditional property remains exact. Define M=|A| to be total edges of all these trees, with A including the common attaching spine vertex and no spine edges; its height is the maximum of these heights measured from the common root, zero when empty. In case an extra unit edge is used in another convention, the following O(1/h) bound is unchanged after shifting by one; here we use the source convention.

For p>1/α and q=αp>1, (1) and conditional max bound give, for every fixed positive collection of sizes,
\[
 \mathbb E[h(A)^p\mid r',m_1,\ldots,m_{r'}]
 \le C\sum_i m_i^{q}\le C M^q.
\tag{15}
\]
This uses no independence between actual outgrowth sizes. Therefore also
\(\Pr(h(A)\ge h\mid M)\le\min(1,C M^q/h^p)\).

The exact source (79) gives the pgf
\[
 \mathbb E_\nu z^M=\frac{1-(1-z)^\alpha}{z},\quad0<z<1.
\tag{16}
\]
For \(0<\alpha<1\), M+1 has Sibuya(α) law with mass at j≥1 equal to \(\alpha\Gamma(j-\alpha)/(\Gamma(1-\alpha)\Gamma(j+1))\). Hence
\[
 \Pr(M=m)\le C(m+1)^{-1-\alpha},\quad
 \Pr(M>L)\le C(L+1)^{-\alpha}.
\tag{17}
\]
Let \(L=\lfloor h^{1/\alpha}\rfloor\ge1\). Then by (15),(17) and q>α,
\[
 \begin{split}
 \Pr(h(A)\ge h)
 &\le \Pr(M>L)+ C h^{-p}\sum_{1\le m\le L}m^{q}\Pr(M=m)\\
 &\le C(L+1)^{-\alpha}+ C h^{-p}L^{q-\alpha}
 \le C'/h.
 \end{split}
\tag{18}
\]
Here q−α=α(p−1) and \((q-\alpha)/\alpha=p-1\). This proves (2) for every nontrivial parameter. In source notation \(X_n^i\) is the number of vertices of A_i at distance n from the attaching spine vertex, so \(\{X_n^i>0\}\) is exactly \(\{h(A_i)\ge n\}\). Indeed connectedness of every attached tree ensures a vertex at every intermediate depth along a deepest root path. Thus (18) implies their conjectured (95), in fact uniformly for all n≥1 after adjusting C.

## 5. Applying the source dimension theorem

Stefánsson–Zohren Theorem5(ii), PDF pp10–11, states that for a single-spine ensemble with iid outgrowths, if \(0<\alpha<1\) and the outgrowth size pgf is \(1-(1-z)^\alpha l(1-z)\) for a function slowly varying at zero, and the survival bound \(\nu(X_n^i>0)\le c/n\) holds, then both source quenched dimensions exist almost surely and equal \(1/\alpha\) and \(2/(1+\alpha)\). Our input (16) verifies the pgf assumption exactly: writing x=1−z,
\[
 l(x)=\frac{1-x^{1-\alpha}}{1-x}\longrightarrow1,
\]
positive for x∈(0,1), hence slowly varying. The single-spine and iid requirements were established in the original AG paper and recalled in §4.2 of the dimension paper. The last hypothesis is (18). Consequently Theorem5(ii) directly gives the dimensional equalities for all remaining AG parameters. We do not claim a new proof of that spectral dimension theorem, nor pointwise heat-kernel asymptotics in a different definition of spectral dimension. This completes their full-dimensional question under their precise definitions.

## 6. Prior, limitations, and attribution

Primary source arXiv:1202.5388v2 §4.1 (72), §4.2 (74)–(76), §4.3 Theorem9, (79)–(80), Lemma10, and §5 display (95) directly checked December26, 2026. Theorem5(ii) conditions verified separately in PDF pp10–11. Original AG arXiv:1103.3445 Proposition3.2 (3.5), size convention n+1, growth recursion (2.3)–(2.5), Theorem4.1 weak limit and iid outgrowths, discussion of γ=1/γ=0 directly checked. Root is degree one and each subtree starts at the first root-neighbor branching vertex (see original §2 and root joining operation). The source's line µ2(∅)=1 at (76) appears incompatible with its outgrowth pgf constant term α; the proof above does not use that convention line, only the stated pgf (79) and conditional subtree laws for positive sizes; zero collection has no contributing height.

Conventional searches for exact source ID, author names, AG/attachment and grafting model spectral and Hausdorff dimension full range, height survival estimate, Markov branching height moments, scaling limits, targeted aiXiv and GitHub/self-published source searches located original papers and adjacent work but no matching direct proof of the complete theorem. Author Stefánsson publication page lists the 2012 source and subsequent papers, no matching title in returned result. User repo exact 1202.5388 query returned zero before work. Specialist nonindexed archive check requested; this is a provisional literature screen, not settled originality. General Markov branching scaling-limit work may imply height moments in some or all AG regimes; the elementary split-probability plus height induction is supplied independently and any equivalent earlier theorem must be credited if located. We do not claim general moment methods novel. No finite-size scaling limit, exact \(1/(\alpha h)\) asymptotic for nondegenerate parameters, α=0 single-spine law, or all vertex-splitting models asserted. Two exact internal cold audits passed; no Lean verification, external peer review, submission, or GitHub edit.

