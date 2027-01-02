# The critical block-Behrend threshold for shrinking and polylogarithmically growing logarithmic gaps

## Abstract and statement

We extend the critical-endpoint proof of the accompanying Erdős–Tenenbaum manuscript to general variable log-gap intervals. In Tenenbaum's 1996 Corollary 1, assume
\[
 \log(T_{j+1}/T_j)\asymp j^\sigma(\log(2j))^\tau,\qquad
 \log H_j\asymp j^{-\alpha}(\log(2j))^\gamma ,
 \quad -1<\sigma\le0,
\tag{1}
\]
with arbitrary real \(\tau,\gamma\). At the critical power
\[
 \alpha=\alpha_0(\sigma)=\log 2-(1-\log2)\sigma ,
\tag{2}
\]
the numerical block sequence \(\bigcup_j(T_j,H_jT_j]\cap\mathbb N\) is Behrend. In particular the strict power-law criterion in this regime is completed at equality, for all allowed logarithmic powers, including positive \(\tau\) when \(\sigma=0\). Our primary criterion below is more general and imposes no asymptotic regular variation on gap or width. The key is to choose a small fraction of each successive log-cell, so the target set has uniformly comparable local Lebesgue relative measure even when the cells shrink. A coarse log-prime bucket length may now vary, but the classical prime number theorem still supplies sufficiently accurate uniform fine-cell coupling. All conclusions are unconditional. No positive-power-growing-gap regime \(\sigma>0\) is claimed.

Write \(\beta=\log2\). Let \(t_j>0\) be strictly increasing with \(t_j\to\infty\), \(g_j=t_{j+1}-t_j\), and \(\ell_j>0\) the available log-block width; put
\[
 A=\bigcup_j (e^{t_j},e^{t_j+\ell_j}]\cap\mathbb N.
\]
A Behrend sequence means that the set of its positive integer multiples has natural density one.

**Theorem 1 (log-cell criterion).** Let \(C\ge1,D\ge0,b>0,B\ge0\) be fixed. Suppose for all sufficiently large \(j\)
\[
 C^{-1}(1+t_j)^{-D}\le g_j\le C(1+\log(2+t_j))^D ,
\tag{3}
\]
and
\[
 \ell_j/g_j\ge
   b(1+t_j)^{-\beta}\exp(-B\sqrt{\log(2+t_j)}).
\tag{4}
\]
Then \(A\) is Behrend. Moreover, for any fixed prime cutoff \(P_0\) and positive integer \(s_0\), almost every integer has at least \(s_0\) pairwise coprime squarefree divisors in \(A\) whose prime factors all exceed \(P_0\).

The condition uses a lower bound only on widths; they may be much larger. An upper bound on the gaps is needed only on a logarithmic power scale, while the lower bound prevents successive cells from becoming smaller than a reciprocal fixed power on the log axis. In particular neither a common lower spacing nor a fixed number of cells per unit length is assumed. The proof treats arbitrary deterministic placements of these cells.

**Corollary 2.** In the historical setting (1), \(-1<\sigma\le0\), \(A\) is Behrend if and only if
\[
 \alpha\le\log2-(1-\log2)\sigma .
\tag{5}
\]
The strict inequalities in (5) are already Tenenbaum's theorem. We prove the previously unaddressed boundary (2), and only that boundary is claimed new. For \(\sigma=0,\tau=\gamma=0\), this recovers the critical endpoint of the preceding bounded-ratio companion.

The direct prior is G. Tenenbaum, *On block Behrend sequences*, Math. Proc. Cambridge Philos. Soc. 120 (1996), 355–367, DOI https://doi.org/10.1017/S0305004100074910, Corollary 1 (the author-typescript p.4, actual indexed source and bibliographical records). Its precise \(\alpha_0\) is piecewise: for \(-1<\sigma\le\sigma_0=\log2/(1-\log2)\), it is \((1-\log2)(\sigma_0-\sigma)\), and above \(\sigma_0\) it is \(\sigma_0-\sigma\). Equality is not asserted there. The present result is restricted to \(-1<\sigma\le0\). We give the exact proof rather than deducing equality by a limiting argument in that strict result.

## 2. Log-cell target geometry with variable widths

Take wide disjoint log-prime bands with endpoints chosen independently of the coarse bucket length. Let \(U_0\) be a sufficiently large real number, and recursively
\[
 U_k=\exp\{(\log U_{k-1})^3\}\qquad(k\ge1).
\tag{6}
\]
Write \(U_-=U_{k-1}\), \(U=U_k\), \(u=\log U\), \(u_-=\log U_-\), \(M=\lceil2u\rceil\), and \(V=(M+2)U\). All statements below are for sufficiently large \(k\). We have
\[
 u=u_-^3,\quad u_-=o(\sqrt u),\quad
 \sqrt{U_-}/u\to\infty,\quad \log(2+V)=u+O(\log u).
\tag{7}
\]

For all indices satisfying \(U_-/2\le t_j\le V\), define
\[
 G_{\max}=C(1+\log(2+V))^D,\qquad
 G_{\min}=C^{-1}(1+V)^{-D},\qquad L=8G_{\max}+8.
\tag{8}
\]
By (3), \(G_{\min}\le g_j\le G_{\max}\) throughout the indicated range. Notice
\[
 L=O_{C,D}((1+u)^D+1),\quad L/U_-\to0,\quad
 \log(1/G_{\min})=O_{C,D}(u).
\tag{9}
\]
These are deterministic band constants. Choose a small relative window fraction
\[
 \delta=\frac{b}{100}(1+V)^{-\beta}
                  \exp(-B\sqrt{\log(2+V)}).
\tag{10}
\]
For large \(k\), \(0<\delta<1/100\). For each index in the indicated range, use the subinterval
\[
 I_j=[t_j+3\delta g_j,\ t_j+4\delta g_j],\qquad
 I=\bigcup_{U_-/2\le t_j\le V} I_j.
\tag{11}
\]
Equation (4) gives \(\ell_j\ge100\delta g_j\); hence \(I_j\) lies strictly inside the available log-block and the whole log-cell \([t_j,t_{j+1})\), as does \([t_j+2\delta g_j,t_j+5\delta g_j]\). Distinct subintervals are disjoint. A log error at most \(\delta G_{\min}\) cannot take a point of \(I_j\) outside its original log-block.

For every interval of length \(L\) on the real line,
\[
              |I\cap[z,z+L]|\le \delta(L+2G_{\max})\le \tfrac54\delta L .
\tag{12}
\]
Indeed only those cells \([t_j,t_{j+1})\) for indices of (11) that intersect \([z,z+L]\) (apart from null endpoints) can contribute. Their interiors are disjoint, the lengths of all such cells sum to at most \(L+2G_{\max}\), because their union is contained in the interval extended by at most \(G_{\max}\) on each end, and each contributes at most fraction \(\delta\) of its length. No lower spacing bound is used for this upper estimate, so arbitrarily many short cells in the interval cause no problem. If \(U_-\le z\) and \(z+L\le MU\), we also have
\[
              |I\cap[z,z+L]|\ge \delta(L-2G_{\max})
                               \ge \tfrac34\delta L.
\tag{13}
\]
To see this rigorously, all cells wholly contained in \([z,z+L]\) have starting points in the index range of (11), and the only possible uncovered portions due to truncating at the interval endpoints have total length at most \(2G_{\max}\). For that last statement the cell containing \(z\) also has its start in the range of (11): eventually the gap bound (3) applies to every cell containing a sufficiently large \(z\); if its start \(t_j<U_-/2\) but its end exceeded \(z\ge U_-\), it would have \(g_j>U_-/2\), contradicting \(g_j\le C(1+\log(2+t_j))^D\ll U_-\) for \(t_j<U_-/2\). A cell containing the other endpoint has start at most \(MU<V\) and at least \(U_-/2\) by the same reasoning. Thus the endpoint cells have length at most \(G_{\max}\). Count all completely included cells, each contributing exactly \(\delta g_j\), to obtain (13). The interval endpoints may themselves equal some \(t_j\); this only removes a truncated cell or changes a null set.

All that is needed later is comparability of target measure to \(\delta L\) on the relevant intervals, not the target locations being periodic or uniform. The shrinking windows are accommodated by allocating their lengths in proportion to the log-cell gap \(g_j\). This is the substantive difference from the uniform-gap proof.

## 3. A conditional subset-sum second moment

Let \(1\le m\le M\). Suppose \(B_i\), \(1\le i\le m\), are arbitrary lower endpoints of log-prime buckets of length \(L\) contained in \([U_-,U)\), and take independent continuous uniforms \(X_i\in[B_i,B_i+L)\). For nonempty \(S\subseteq[m]\), put \(Y_S=\sum_{i\in S}X_i\). The family need not be jointly independent, but each member satisfies
\[
 \tfrac34\delta\le \mathbb P(Y_S\in I)\le\tfrac54\delta .
\tag{14}
\]
Condition on every variable but one of the indices of \(S\). The remaining sum is uniform in a length \(L\) interval beginning at \(z\ge U_-\) and ending no later than \(mU\le MU\). Equations (12),(13) give (14) for each such conditioning.

For two distinct nonempty subsets \(S,T\),
\[
 \mathbb P(Y_S\in I,\ Y_T\in I)\le (5\delta/4)^2 .
\tag{15}
\]
If each has an element outside the other, condition on all variables except one from \(S\setminus T\) and one from \(T\setminus S\); each event depends on only its own independent variable, and (12) applies to both. If \(S\subsetneq T\), condition on all variables except one from \(S\) and one from \(T\setminus S\). First fix the former, integrate the latter in the event for \(T\) using (12), then integrate the event for \(S\) in its remaining variable using (12). The symmetric nested case is the same. This explicitly handles nested subsets.

Let \(N_s=2^m-1\) and \(Z=\sum_{\varnothing\ne S}1_{\{Y_S\in I\}}\). Then
\[
 \mathbb E Z\ge (3\delta/4)N_s,\qquad
 \mathbb E Z^2\le (5\delta/4)N_s+(25\delta^2/16)N_s^2.
\]
Cauchy–Schwarz yields a fixed positive lower bound for \(\mathbb P(Z>0)\) whenever \(N_s\delta\to\infty\), uniformly in the coarse bucket assignments. For instance, once \(N_s\delta\ge1\), the bound \(\mathbb P(Z>0)\ge1/6\) follows directly because \((9/16)/(5/4+25/16)=1/5>1/6\). No independence beyond the displayed conditional argument is assumed.

## 4. Independent prime bands and the fine coupling

Partition the interval \([U_-,U)\) into its complete coarse buckets
\([U_-+iL,U_-+(i+1)L)\), \(0\le i<N_L=\lfloor(U-U_-)/L\rfloor\), and discard its top incomplete remainder, whose log-length is less than \(L\). The actual prime band we use is the finite set
\[
 \mathcal P_k=\{p: U_-\le \log p<U_-+N_L L\}.
\tag{16}
\]
Prime sets for different \(k\) are disjoint by (6); no alignment between coarse grids at adjacent bands is required. The endpoint discard is harmless: by (9), \(U_-+N_LL=U+O(L)=U(1+o(1))\). From Mertens reciprocal theorem, the mean number of selected primes in this band under independent Bernoulli \(1/p\) is
\[
 \lambda_k=\sum_{p\in\mathcal P_k}1/p
   =\log(U_-+N_LL)-\log U_-+o(1)
   =u-u_-+o(1).
\tag{17}
\]
The exact endpoint convention costs \(O(e^{-U_-})\). The selected prime count \(K\) is within \(o(1)\) total variation of Poisson \(\lambda_k\), since the sum of the squared Bernoulli probabilities is \(o(1)\); use the same elementary independent Poisson coupling as the parent. Thus for any fixed \(c>0\)
\[
 \mathbb P\{\lceil u+c\sqrt u\rceil\le K\le M\}\to 1-\Phi(c)>0 .
\tag{18}
\]
Choose \(c>(B+1)/\beta\). For every \(m\) in the indicated range, (10),(7) imply
\[
 \log((2^m-1)\delta)\ge
     (\beta c-B)\sqrt u-O(\log u+1)\longrightarrow\infty .
\tag{19}
\]
This is the same factor-count surplus as in the bounded-ratio theorem. It does not depend on the variability of the log-cell gaps.

Conditional on \(K=m\) and after random ordering, the selected distinct primes have the exact iid law with individual weights \(1/(p-1)\) normalized by their sum, conditioned on distinctness. The justification is the factorization of the Bernoulli probability into the odds product, as in the parent. In the unconditional iid model the probability of any repeat is \(O(M^2 e^{-U_-}/\lambda_k)=o(1)\), uniformly in \(m\le M\). We first couple in that unconditional iid model and then impose distinctness at this \(o(1)\) probability cost.

For fine mesh, choose
\[
  N_h=\left\lceil\frac{100 LM}{\delta G_{\min}}\right\rceil,
  \qquad h=L/N_h .
\tag{20}
\]
Each complete coarse bucket has exactly \(N_h\) half-open fine cells, and
\[
 \frac{\delta G_{\min}}{200M}\le h\le
       \frac{\delta G_{\min}}{100M},\qquad
 \log(1/h)=O(u).
\tag{21}
\]
The additional factor \(G_{\min}\) is essential: it ensures an error much smaller than **every** constructed window, even where log-gaps shrink. The bound on \(\log(1/h)\) follows from (7)–(10).

We recheck the relative prime fine-cell estimate for variable \(L\), instead of assuming the parent's fixed-\(L\) estimate uniform for all \(L\). The classical prime number theorem \(\pi(x)=\operatorname{Li}(x)+O(xe^{-c_0\sqrt{\log x}})\), partial summation, and replacement of \(1/p\) by \(1/(p-1)\) give for each half-open log interval \([w,w+h')\subset[U_-,U)\), \(0<h'\le L\),
\[
 \sum_{w\le\log p<w+h'}\frac1{p-1}
   =\int_w^{w+h'}\frac{dt}{t}
        +O((1+L)e^{-c_2\sqrt{U_-}}).
\tag{22}
\]
The endpoint errors are \(O(e^{-c_0\sqrt{U_-}})\), and integrating the PNT remainder after weighting by \(1/x\) contributes at most \(O(h'e^{-c_0\sqrt{U_-}})\). The cumulative odds correction and endpoint-prime convention cost \(O(e^{-U_-})\). This proves the bound (22) with an absolute implied constant and \(c_2>0\), including the variable factor \(1+L\). The lower main term on a fine cell is at least \(h/U\); consequently the maximum relative error is \(O((1+L)U e^{-c_2\sqrt{U_-}}/h)\). This expression times \(M\) tends to zero: its logarithm apart from the negative exponential is \(O(u+\log(1+L)+\log M)=O(u)\), while \(\sqrt{U_-}/u\to\infty\).

Within a coarse bucket starting at \(v\ge U_-\), the fine-cell main terms equal \(h/v(1+O(L/U_-))\), the coarse-bucket main term equals \(L/v(1+O(L/U_-))\). Thus the conditional distribution of the fine index of an iid sample given its coarse bucket differs from the uniform index distribution in total variation at most
\[
 \epsilon_k=O\!\left(
        \frac{L}{U_-}+\frac{(1+L)U}{h}e^{-c_2\sqrt{U_-}}\right),
 \qquad M\epsilon_k\to0 .
\tag{23}
\]
As each fine-cell relative error is uniform, summing to form the total variation loses no factor \(N_h\). The same estimate ensures positivity of the coarse denominator. The first term times \(M\) tends to zero by \(L=O((1+u)^D+1)\) and \(U_-=\exp(u_-)\).

Condition on the \(m\) coarse buckets in the iid sample. Independently couple each finite fine index to a uniform fine index with mismatch probability at most \(\epsilon_k\), and sample \(X_i\) uniformly inside its coupled fine cell. Conditional on the coarse buckets the \(X_i\) are independent continuous uniforms as in Section 3. Except on an event of probability \(m\epsilon_k=o(1)\), all sampled log-primes and \(X_i\) lie in their paired fine cells, so every subset has simultaneous error
\[
 \left|\log\prod_{i\in S}p_i-Y_S\right|\le mh\le\delta G_{\min}/100 .
\tag{24}
\]
This uses one coupling event for all subsets and has no exponential union bound. If the continuous witness \(Y_S\in I_j\) occurs, (11),(24) ensure the actual log-product lies strictly inside \((t_j,t_j+\ell_j)\). Averaging the uniform conditional probability bound of Section 3, (19), and subtracting coupling mismatch, then imposing distinctness, gives a bounded positive probability of an \(A\)-divisor formed by the selected band primes, uniformly in the counts \(m\) from (18). Averaging over those counts gives a fixed lower bound \(\rho>0\) for one band success for every sufficiently large \(k\).

## 5. Density-one and coprimality conclusion

The event of a squarefree divisor in \(A\) from a particular band depends only on the divisibility indicators of its finite prime set (16). The events for distinct bands are independent in the finite Bernoulli model, and all sufficiently late bands have success probability at least \(\rho\). For any fixed collection of finitely many such bands the model is exactly their periodic natural density by the Chinese remainder theorem modulo their finite product of primes. Taking arbitrarily many fixed bands before taking the natural-density limit gives lower density at least \(1-(1-\rho)^s\) for one success, for every \(s\), hence one. Taking the probability of at least \(s_0\) successes gives the analogous lower density tending to one by comparison with a binomial count of parameters \(s,\rho\). Distinct bands have disjoint prime sets, so their nonempty squarefree witnesses are pairwise coprime; all prime factors can be forced above \(P_0\) by starting sufficiently late. This proves Theorem 1, exactly as in the parent finite CRT conclusion. No infinite-modulus density identity or uniform growing-modulus approximation is invoked.

## 6. Tenenbaum Corollary 1 at its critical power in the stated regime

Suppose (1) holds with \(-1<\sigma\le0\), and write \(t_j=\log T_j\), \(g_j=\log(T_{j+1}/T_j)\), \(\ell_j=\log H_j\). By summation of positive regularly varying orders,
\[
 t_j\asymp j^{1+\sigma}(\log(2j))^\tau .
\tag{25}
\]
For completeness the sum \(\sum_{i<j}i^\sigma(\log(2i))^\tau\) is of this order for \(\sigma>-1\), by comparison with the integral (or by dyadic intervals, whose successive terms decrease geometrically apart from powers of logarithms); the lower bound comes already from the last half of the indices. In particular \(\log t_j\asymp\log j\), and \(j\) is bounded above and below by finite positive powers of \(1+t_j\) on a sufficiently late tail.

For \(\sigma<0\), \(j^\sigma(\log(2j))^\tau\) is eventually bounded regardless of \(\tau\), and for \(\sigma=0\) it is bounded by a fixed logarithmic power of \(1+t_j\). In both cases it is bounded below by a reciprocal finite power of \(1+t_j\), by the polynomial comparison of \(j,t_j\). Thus (3) holds for some finite \(C,D\). At (2), \(\alpha+\sigma=\beta(1+\sigma)\), so (1),(25) give
\[
 \frac{\ell_j}{g_j}
   \asymp j^{-(\alpha+\sigma)}(\log(2j))^{\gamma-\tau}
   \asymp t_j^{-\beta}
       (\log(2j))^{\gamma-(1-\beta)\tau}.
\tag{26}
\]
For any fixed real exponent \(q\), the function \((\log(2j))^q\) is bounded below on a sufficiently late tail by a positive constant times \(\exp(-\sqrt{\log(2+t_j)})\), since \(\log\log(2j)=o(\sqrt{\log t_j})\). Hence (4) holds, for example with \(B=1\) and suitable \(b>0\). Theorem 1 proves the critical case for every \(\gamma,\tau\) in (1). The block widths in (1) at this critical value are eventually genuinely inside successive log-cells, since the ratio in (26) tends to zero; their numerical lengths also exceed \(T_j^\epsilon\) for some fixed \(0<\epsilon<1\), since a polynomial/log shrinkage in \(j\) is negligible compared with \(T_j=e^{t_j}\). Thus the historical block conditions are not violated.

Combining with the prior strict parts of Tenenbaum Corollary 1 gives (5), when its block hypotheses are met. The present positive theorem (Theorem 1) in fact requires no nonoverlap assumption on the original blocks. Only the chosen subintervals (11) are disjoint, which follows by construction. No determination of the critical phase for \(\sigma>0\) or of the complete characterization of arbitrary Behrend sequences is claimed.

## 7. Sources and exact scope

* P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73–82, actual source https://www.renyi.hu/~p_erdos/1979-21.pdf, printed pp.77–78. The historic block-threshold question is directly visible in the scan.
* G. Tenenbaum, *On block Behrend sequences*, Math. Proc. Cambridge Philos. Soc. 120 (1996), 355–367, DOI https://doi.org/10.1017/S0305004100074910, author-hosted PDF https://tenenb.perso.math.cnrs.fr/PPP/BlockBehrend.pdf . The exact Corollary 1 statement and its missing equality are in the indexed primary text, with the publisher issue record also checked; the author PDF itself was not directly retrievable on this run. See the prior source's precise clause-level library transcription https://erdosproblems.ai/wiki/library/integer_sequences/tenenbaum_1996_block_behrend_sequences/corollary_1, which identifies the author's typescript p.4. The actual later author survey *Some of Erdős' unconventional problems in number theory, thirty-four years later* https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf (printed p.16) restates the strict boundary. We use that theorem only for the prior open ranges, not to infer the present endpoint.
* Accompanying bounded-ratio critical theorem, *Erdős–Tenenbaum block Behrend sequences at the critical logarithmic exponent*, immutable publication https://github.com/blakestone-x/math/blob/51101b39ad7823be78c163d0978bab0ff32ad4d3/Number-Theory/ErdosTenenbaum-BlockBehrendSequences-CriticalLogTwoEndpoint-AllBoundedRatios-691-20270101/paper.pdf . The present proof gives its variable-gap extension and rechecks the analytic terms needed with variable coarse bucket length and widths proportional to individual cells.
* The classical prime number theorem with its de la Vallée-Poussin error, Mertens prime reciprocal theorem, elementary Bernoulli–Poisson coupling and CLT, and finite Chinese remainder theorem are the analytic and probabilistic ingredients, as in the parent paper.

The contemporaneous December 2026 prime-block windows criterion (DOI https://doi.org/10.5281/zenodo.24803109) concerns selecting primes from prescribed prime blocks with omissions, not numerical consecutive-integer blocks. Tenenbaum's *Uniform distribution on divisors and Behrend sequences* (1996) explicitly mentions the unresolved boundary of a related criterion in its Section 2, equations (2.17)–(2.18); neither earlier divisor-distribution theorem nor the original strict power criterion is claimed new. Howe–Huffman–Kohlmeyer–Kruer, Hexagon 2611.00747v1, actual primary https://hexagonmath.org/pdf/2611.00747v1 Theorem 1.1, give a general admissible divisor-closed family intersection criterion but do not evaluate these critical numerical-block exponents. The canonical own tree at 1390e1357fbf21833d3f692bb8c21c24495ad36a contained only a distinct bounded-\(\Omega\) divisor-core cover packet under broad Behrend aliases, whose Theorems 1–3 were directly checked. Current targeted searches for the nonpositive-gap-power equality of Corollary 1 yielded its literal unresolved boundary and the literature above, no exact match. Live WRS 14,045/AIRR 5,298 entries near 23:50 UTC January 1, 2027 had no relevant exact Behrend block-boundary match. Two independent cold reviews (combinatorics and discovery) reconstructed all of the 20,930-byte mathematics, including uniform endpoint cell accounting, fine mesh relative PNT error at varying \(L\), remainder bucket, factor count, both subset pair cases, and critical exponent conversion. Both found no gap. Receipts are internal and scoped, not external peer review.
