# Completing the critical power boundary of Tenenbaum’s block Behrend theorem in all logarithmic gap regimes

## 1. Statement

The preceding critical endpoint result and its variable-gap companion address the bounded-ratio family and the nonpositive power regime of the more general block problem of Erdős–Tenenbaum. Here we complete the remaining positive logarithmic-gap powers. Let
\[
 A=\bigcup_{j\ge1}(T_j,H_jT_j]\cap\mathbb N,\qquad
 t_j=\log T_j,\quad g_j=t_{j+1}-t_j,\quad \ell_j=\log H_j ,
\]
with \(T_j>1\), \(H_j>1\), and the original block hypotheses of Tenenbaum where applicable. Suppose
\[
 g_j\asymp j^\sigma(\log(2j))^\tau,\qquad
 \ell_j\asymp j^{-\alpha}(\log(2j))^\gamma,\qquad \sigma>-1,
\tag{1}
\]
where \(\tau,\gamma\) are any fixed reals. Define
\[
 \beta=\log2,\quad \sigma_0=\frac{\beta}{1-\beta},\qquad
 \alpha_0(\sigma)=
 \begin{cases}
  \beta-(1-\beta)\sigma,&-1<\sigma\le\sigma_0,\\
  \sigma_0-\sigma,&\sigma>\sigma_0.
 \end{cases}
\tag{2}
\]

**Theorem.** At the critical power \(\alpha=\alpha_0(\sigma)\), the set \(A\) is Behrend: its set of positive integer multiples has natural density one. This is true for every fixed \(\tau,\gamma\), not merely when they are zero. Moreover, for any fixed prime cutoff and fixed positive integer \(s_0\), almost every integer has \(s_0\) pairwise coprime squarefree divisors in \(A\) whose prime factors exceed that cutoff.

Consequently, within the original block hypotheses, the complete criterion in Tenenbaum Corollary 1 is
\[
                         A\ \mathrm{Behrend}
                   \quad\Longleftrightarrow\quad
                        \alpha\le\alpha_0(\sigma).
\tag{3}
\]
The strict ranges \(\alpha<\alpha_0\) and \(\alpha>\alpha_0\) are the previously established theorem of Tenenbaum (1996), explicitly credited. The present result is the critical equality in every regime of that Corollary. The larger question for arbitrary sets of integers is not asserted as new or answered by (3).

The primary references are Erdős 1979, *Some unconventional problems in number theory*, Astérisque 61, pp.77–78, actual scan https://www.renyi.hu/~p_erdos/1979-21.pdf , and Tenenbaum 1996, *On block Behrend sequences*, Math. Proc. Cambridge Philos. Soc. 120, 355–367, DOI https://doi.org/10.1017/S0305004100074910 , Corollary 1. Its exact formula (2) and strict threshold are identified in the indexed original source and its clause-level library transcription https://erdosproblems.ai/wiki/library/integer_sequences/tenenbaum_1996_block_behrend_sequences/corollary_1 . The author PDF https://tenenb.perso.math.cnrs.fr/PPP/BlockBehrend.pdf was not directly retrievable on the present run, and no claim of independently auditing its proof is made. The author's survey *Some of Erdős' unconventional problems in number theory, thirty-four years later*, https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf , printed p.16, restates the strict threshold. The exact critical equality has not appeared in these prior results. Erdős Problem 691 is the broader question.

The case \(\sigma\le0\) has already been obtained by our companion log-cell theorem, which makes no need for ordered coarse log labels. We now give an argument covering every \(\sigma>0\). It uses unequal coarse buckets, of length comparable to the selected prime's logarithm, and an ordered-pair second moment. The two branches of (2) arise exactly from the location of the maximum of the pair-correlation exponent. No unproved prime distribution, short interval conjecture or divisor-uniformity theorem is used.

## 2. Sizes of the log cells and the target set

Assume \(\sigma>0\). Set
\[
 \theta=\frac{\sigma}{1+\sigma}\in(0,1),\qquad
 \kappa=\frac{\alpha_0(\sigma)+\sigma}{1+\sigma}
 =\begin{cases}
 \beta,&0<\sigma\le\sigma_0,\\
 \sigma_0(1-\theta),&\sigma>\sigma_0.
 \end{cases}
\tag{4}
\]
The critical exponent conversions used below are:
\[
 \begin{cases}
 \theta\le\kappa=\beta,&0<\sigma\le\sigma_0,\\
 \theta>\kappa>0,\quad (1-\beta)\kappa=\beta(1-\theta),
       &\sigma>\sigma_0.
 \end{cases}
\tag{5}
\]
Summation of (1) gives \(t_j\asymp j^{1+\sigma}(\log(2j))^\tau\), by elementary integral comparison of the regularly varying powers (\(\sigma>-1\)). In particular \(j\) and \(1+t_j\) are bounded by fixed positive powers of each other on a sufficiently late tail, and \(\log(2j)\asymp\log(2+t_j)\). At criticality the gap and width ratio satisfy, for sufficiently large \(j\) and some fixed \(C,D>1\),
\[
 C^{-1}(1+t_j)^{-D}\le g_j\le
 C(1+t_j)^\theta(\log(2+t_j))^D,\qquad
 \frac{\ell_j}{g_j}\ge
 C^{-1}(1+t_j)^{-\kappa}(\log(2+t_j))^{-D}.
\tag{6}
\]
Indeed \(g_j\asymp t_j^\theta(\log(2j))^{\tau(1-\theta)}\), and \(\ell_j/g_j\asymp t_j^{-\kappa}(\log(2j))^{\gamma-(1-\kappa)\tau}\), up to fixed multiplicative constants, using (1). Thus a sufficiently large fixed \(D\) covers either sign of the logarithmic powers. We use the bounds (6) only.

Choose \(U_0\) a sufficiently large power of two and recurs
\[
 U_k=2^{\lceil(\log U_{k-1})^3/\log2\rceil},\quad k\ge1.
\]
In the band under consideration write \(U_-=U_{k-1}, U=U_k\), \(u_-=\log U_-,u=\log U\), \(M=\lceil2u\rceil\), \(V=(M+2)U\). Hence
\[
 u\sim u_-^3,\quad u_-=o(\sqrt u),\quad
 \sqrt{U_-}/u\longrightarrow\infty,\qquad\log V=u+O(\log u).
\tag{7}
\]
For indices \(U_-/2\le t_j\le V\), fix
\[
 G=C(1+V)^\theta(\log(2+V))^D,\quad
 G_{\min}=C^{-1}(1+V)^{-D},\quad
 \delta=(100C)^{-1}(1+V)^{-\kappa}(\log(2+V))^{-D}.
\tag{8}
\]
Use the closed inner subintervals
\[
 I_j=[t_j+3\delta g_j,t_j+4\delta g_j],\quad
 I=\bigcup_{U_-/2\le t_j\le V} I_j .
\tag{9}
\]
The log widths satisfy \(\ell_j\ge100\delta g_j\), \(g_j\ge G_{\min}\), \(g_j\le G\), and \(\delta\to0\). Consequently a log error no larger than \(\delta G_{\min}\) cannot take a point of \(I_j\) outside the original open log-block. Also
\[
 \log G=\theta u+O(\log u),\quad
 \log(1/\delta)=\kappa u+O(\log u),\quad
 \log(1/G_{\min})=O(u).
\tag{10}
\]

As in the variable-gap companion, for any interval \(J\) of length \(L'>0\), the cells \([t_j,t_{j+1})\) of the chosen index range meeting \(J\) are disjoint in interior, and their total length is at most \(L'+2G\). Thus
\[
                  |I\cap J|\le\delta(L'+2G).
\tag{11}
\]
For any interval \(J=[z,z+L']\) with \(z\ge U_-\), \(z+L'\le MU\) and \(L'\ge4G\), the complete cells inside \(J\) have total length at least \(L'-2G\), yielding
\[
                  |I\cap J|\ge\delta L'/2 .
\tag{12}
\]
The initial cell containing \(z\) and the final cell containing its right endpoint are in the chosen index range: if a cell with start \(t_j<U_-/2\) contained a point \(\ge U_-\), then \(g_j>U_-/2\), contrary to the bound \(g_j\ll (1+t_j)^\theta(\log(2+t_j))^D=o(U_-)\) for \(t_j<U_-/2\), apart from finitely many fixed early indices excluded by large \(U_-\). The other endpoint is \(\le MU<V\). This verifies the use of the \(G\)-bounds in (12). Every selected cell contributes exactly \(\delta g_j\), so small cells cause no counting issue. Crucially \(G=o(U)\) because \(\theta<1\).

## 3. Prime selection and coarse dyadic log buckets

Let the finite prime set of band \(k\) be \(\mathcal P_k=\{p:U_-\le\log p<U\}\). The prime sets are disjoint. Use the exact finite independent Bernoulli model of divisibility, selection probabilities \(1/p\). By Mertens, the mean count of selected primes is \(\lambda=u-u_-+o(1)\); independent Poisson approximation error is at most \(2\sum_{p\in\mathcal P_k}p^{-2}=o(1)\). Thus for every fixed \(c>0\) the probability that the count \(m\) lies in the fixed-surplus window
\[
        u+c\sqrt u\le m\le u+(c+1)\sqrt u
\tag{13}
\]
tends to the positive constant \(\Phi(c+1)-\Phi(c)\), by (7) and the Poisson CLT. We choose \(c\) later, fixed once and for all.

Conditional on \(m\), the selected unordered set has probability proportional to the product of the odds \(1/(p-1)\). Randomly ordering it therefore has exactly the law of \(m\) iid labels with individual probabilities proportional to \(1/(p-1)\) in the band, conditioned on distinctness. This was proved in the previous companions by factoring out \(\prod(1-1/p)\). The unconditional iid repetition probability for \(m\le M\) is \(O(M^2e^{-U_-}/\lambda)=o(1)\). We work first in the unconditional iid law and impose distinctness at the end; this changes any event probability by at most a uniform \(o(1)\).

Partition the log-prime band into dyadic buckets
\[
 [v,2v),\qquad v=2^q,\quad U_-\le v\le U/2.
\tag{14}
\]
They cover the band exactly because endpoints are powers of two. Call \(w=\log v\) the coarse log-label of a sampled prime. The classical PNT with error
\(\pi(x)=\operatorname{Li}(x)+O(x e^{-c_0\sqrt{\log x}})\),
weighted partial summation, and replacement of \(1/p\) with \(1/(p-1)\) give uniformly for every subinterval \([a,a+h')\subset[U_-,U)\)
\[
 \sum_{a\le\log p<a+h'}\frac1{p-1}
     =\int_a^{a+h'}\frac{dx}{x}
           +O((1+U)e^{-c_1\sqrt{U_-}}).
\tag{15}
\]
Indeed two endpoint errors after weighting are \(O(e^{-c_0\sqrt{U_-}})\), and the error integral has length at most \(U\) on the log axis, giving this safe bound. The weight replacement and half-open endpoint corrections are \(O(e^{-U_-})\). In particular each full bucket (14) has reciprocal odds mass \(\log2+O((1+U)e^{-c_1\sqrt{U_-}})\). The error, even multiplied by any fixed power of \(U\), tends to zero by (7). The number of buckets is \((u-u_-)/\log2\). Normalizing therefore makes the distribution of the coarse index differ from the uniform discrete index by total variation \(o(1/M)\). Coupling the \(m\) independent coarse labels to uniform bucket indices changes their joint law by \(o(1)\).

Under this uniform discrete coarse law, take iid \(J_i\) uniform on \([u_-,u)\) and round downward to the grid of spacing \(\log2\). The resulting \(w_i\) are the desired uniform coarse log-labels, with \(w_i\le J_i<w_i+\log2\). The classical Dvoretzky–Kiefer–Wolfowitz inequality (DKW) for the empirical distribution of iid uniforms gives
\[
 \mathbb P\left\{\sup_x
   \left|\#\{i:J_i\le x\}-m\,\frac{x-u_-}{u-u_-}\right|>D_1\sqrt m
      \ \text{for some }u_-\le x\le u\right\}
             \le 2e^{-2D_1^2}.
\tag{16}
\]
Here choose a fixed \(D_1=3\). This is the usual uniform empirical-CDF inequality \(\mathbb P(\sup|F_m-F|>\epsilon)\le2e^{-2m\epsilon^2}\) with \(\epsilon=D_1/\sqrt m\). We use the upper half only.

Sort the actual sampled coarse labels nondecreasingly, \(w_1\le\cdots\le w_m\), keeping any deterministic order within ties, and put \(v_i=e^{w_i}\). On the DKW event in the coupled coarse model, for every \(i\),
\[
 i\le m\,\frac{w_i+\log2-u_-}{u-u_-}+D_1\sqrt m.
\tag{17}
\]
Indeed at least \(i\) rounded labels are \(\le w_i\), so their unrounded uniforms are \(<w_i+\log2\) (the expression at \(u\) is permitted). This proves (17), even with coincident coarse labels. Also, conditional on every \(m\) in (13), the chance that at least one coarse label is the final bucket \(w=u-\log2\) is
\[
 1-\left(1-\frac{\log2}{u-u_-}\right)^m\to\frac12 .
\tag{18}
\]
Combining the DKW good event, (18), and the \(o(1)\) total-variation correction gives a fixed positive probability (say at least \(1/3\)) of a coarse assignment satisfying both (17) and \(v_m=U/2\), uniformly in \(m\) in (13). No independence of the DKW event and the top-bin event is needed: subtract the failure probability in (16) from (18). The proof below conditions on any such coarse assignment; no distributional claims remain about its ordered labels.

## 4. Fine log-prime coupling to independent interval densities

Within a dyadic bucket \([v,2v)\), the target continuous law for a variable \(X\) has density
\[
                   \frac1{x\log2}\,1_{[v,2v)}(x).
\tag{19}
\]
It is bounded above and below by \(1/(v\log2)\) and \(1/(2v\log2)\). Define \(h_0=\delta G_{\min}/(100M)\). Partition each separate bucket into \(J_v=\lceil v/h_0\rceil\) equal fine cells of length \(h_v=v/J_v\) in \([h_0/2,h_0]\) for large bands. There are no partial cells. In particular \(\log(1/h_v)=O(u)\) uniformly by (8),(10).

For each fine cell, its integral main term in (15) is at least \(h_v/U\), so the relative error in its prime reciprocal odds mass is at most
\[
 O(U(1+U)e^{-c_1\sqrt{U_-}}/h_v).
\]
By (7) and the bound on \(h_v\), this tends to zero even after multiplication by \(M\). Normalizing within a coarse bucket, and using its main term \(\log2\), the total variation distance between the conditional fine-index distribution of the sampled prime and the fine-index distribution of (19) is bounded by the same uniform relative error, because the cell main probabilities sum to one. Denote the resulting bound by \(\epsilon_k\), with \(M\epsilon_k\to0\).

For the \(m\) iid sampled labels conditional on the ordered coarse buckets, the finer labels are independent within their respective coarse buckets. To justify sorting rigorously, one can first condition on the original ordered list of coarse buckets, then reorder all labels by the deterministic permutation given by that list (ties broken by original positions); independence is preserved, and the following probability bounds depend only on the sorted list. Couple each prime fine index independently to its continuous-law fine index with mismatch probability at most \(\epsilon_k\), then sample \(X_i\) according to (19) conditionally inside that fine cell. The variables \(X_i\) are independent with their indicated densities. Except on an event of probability at most \(m\epsilon_k=o(1)\), all actual prime logarithms lie in the same fine cells as their continuous counterparts. Thus simultaneously for every subset \(S\),
\[
      \left|\sum_{i\in S}\log p_i-\sum_{i\in S}X_i\right|
                     \le m h_0\le\delta G_{\min}/100 .
\tag{20}
\]
If a continuous sum hits \(I_j\), the integer product lies strictly in the original block by its margin from (9). This coupling is uniform in every coarse assignment, including the good order-statistic assignments above. In particular there is no assertion that a discrete prime law is close in total variation to a nonatomic distribution, only their finite fine-index laws.

## 5. Ordered subset pairs at the two critical exponents

In this section fix any good sorted coarse assignment satisfying both (17) and \(v_m=U/2\). Restrict to subsets \(S\subseteq[m]\) containing the index \(m\); their number is \(N_s=2^{m-1}\). Put \(Y_S=\sum_{i\in S}X_i\), and \(Z=\sum_{S\ni m}1_{\{Y_S\in I\}}\). Conditional on all variables except \(X_m\), the sum \(Y_S\) has distribution with density bounded below and above by constants times \(1/v_m\) on an interval of length \(v_m=U/2\), with left endpoint at least \(U_-\) and right endpoint at most \(mU\le MU\). Since \(G=o(U)\), equations (11),(12) show
\[
             c_2\delta\le \mathbb P(Y_S\in I)\le C_2\delta
\tag{21}
\]
for absolute positive constants (for all large \(k\)). Thus \(\mathbb E Z\ge c_2N_s\delta\). The count (13) and (10) imply \(N_s\delta\to\infty\) uniformly; indeed its logarithm is \((\beta-\kappa)u+\beta c\sqrt u-O(\log u)\), and \(\kappa\le\beta\) in both regimes.

For distinct \(S,T\) both containing \(m\), let \(i<m\) be their largest differing index. Suppose without loss of generality \(i\in S\setminus T\). Condition on all variables except \(X_i,X_m\). Given \(X_m\), by (19),(11) the condition \(Y_S\in I\) has conditional probability at most
\(\min(1,C\delta(1+G/v_i))\). The event \(Y_T\in I\) does not involve \(X_i\); integrating \(X_m\) gives probability at most \(C\delta\) by (21). Therefore
\[
 \mathbb P(Y_S\in I,Y_T\in I)
      \le C_3 \delta^2
         \left[1+\min(\delta^{-1},G e^{-w_i})\right].
\tag{22}
\]
For example, from \(\min(1,C\delta(1+x))\le C'\delta[1+\min(\delta^{-1},x)]\) for \(x\ge0\), this bound follows with one absolute constant. It is valid for both nested and nonnested pairs because \(X_i\) is exclusive to one subset and \(X_m\) is common to both. The largest-difference index is needed only for exact pair accounting and the use of its long as possible exclusive variable. 

For each fixed \(S\ni m\), a subset \(T\ni m\) with largest differing index \(i\) must agree with \(S\) at all larger indices, disagree at \(i\), and can be arbitrary at the \(i-1\) smaller ones. Exactly \(2^{i-1}\) such \(T\) exist. This counts ordered pairs without any factor for the overlapping common indices. From (21),(22),
\[
 \mathbb E Z^2\le C_4 N_s\delta
     +C_4(N_s\delta)^2(1+\mathcal R),
 \qquad
 \mathcal R=\sum_{i=1}^{m-1}
          2^{i-m}\min(\delta^{-1},G e^{-w_i}).
\tag{23}
\]

We prove \(\mathcal R=o(1)\) uniformly on the good coarse assignments, by choosing \(c\) in (13) large enough (depending only on the fixed \(\sigma\)). Equation (17) implies
\[
 \beta(i-m)\le
 -\frac{\beta m}{u-u_-}(u-w_i)+C_5\sqrt u+O(1)
 \le -b_0(u-w_i)+C_5\sqrt u+O(1),
 \quad b_0=\beta+\beta c/\sqrt u .
\tag{24}
\]
Here \(m\sim u\) uniformly in (13), the \(\log2\) rounding term in (17) is \(O(1)\), and \(m/(u-u_-)\ge 1+c/\sqrt u\), since \(u-u_-\le u\). We may choose \(C_5\) depending on \(D_1,\beta\) but not on the chosen fixed \(c\), for all sufficiently large \(u\) (e.g. \(m\le2u\)). The last inequality uses \(0\le w_i\le u\). For large \(u\), \(\beta<b_0<1\).

Each term in \(\mathcal R\), using (10),(24), has logarithm at most
\[
 C_5\sqrt u+O(\log u+1)
      -b_0(u-w_i)
      +\min\{\kappa u,\theta u-w_i\}.
\tag{25}
\]
The constants in \(O(\log u+1)\) depend only on the fixed exponents and bounds, not the coarse assignments or \(m\). We can maximize the last two terms over the whole interval \(0\le w\le u\). This is a piecewise-affine function of \(w\), with increasing slope \(b_0\) on the branch where the minimum is \(\kappa u\), and decreasing slope \(b_0-1\) on the other branch. There are exactly the following two cases.

* If \(\theta\le\kappa=\beta\), then \(\theta u-w\le\kappa u\) for every \(w\ge0\). The maximum is at \(w=0\) and is \((\theta-\beta)u-\beta c\sqrt u\le-\beta c\sqrt u\).
* If \(\theta>\kappa\), put \(a_*=\theta-\kappa\in(0,1)\). The maximum is at \(w=a_*u\) and equals
\[
 \kappa u-b_0(1-a_*)u
  =[\kappa-\beta(1-\theta+\kappa)]u
       -\beta c(1-\theta+\kappa)\sqrt u .
\]
The coefficient of \(u\) is exactly zero by \((1-\beta)\kappa=\beta(1-\theta)\) in (5). The remaining coefficient is strictly negative after choosing \(c\) large. This is precisely the second branch of Tenenbaum's critical exponent, rather than an extrapolation of the first branch.

Choose a fixed \(c\) so that \(\beta c\min(1,1-\theta+\kappa)>C_5+2\). Equations (25) and both maxima then show every summand in \(\mathcal R\) is at most \(e^{-\sqrt u}\) for large \(u\); since \(m\le2u\), \(\mathcal R=o(1)\). This also handles the crossover \(\theta=\beta=\kappa\) without requiring a strict power margin. In particular arbitrary logarithmic factors in (1) are dominated by the chosen fixed Gaussian surplus, and do not shift the critical power conclusion.

By (23), (21), \(N_s\delta\to\infty\), and Cauchy–Schwarz, \(\mathbb P(Z>0)\ge c_3>0\) uniformly on all good coarse assignments and all \(m\) in (13). The coarse assignment event has probability bounded below uniformly by Section 3, conditional on those \(m\). Coupling (20) changes the success event by \(o(1)\); imposing distinctness of iid prime labels also costs \(o(1)\). Finally the count range (13) has fixed positive limiting probability, regardless of how large the constant \(c\) chosen above is. Hence each sufficiently late band has a fixed positive probability of supplying a squarefree product of its selected primes lying in \(A\).

This is the entire critical estimate. In particular the DKW event is used conditional on the factor count, and the extra requirement of a top prime is combined by subtraction, not by an assumption of independent order statistics. The count range is a fixed-width Gaussian window. The exponent maximization uses that precise surplus, and not a stronger tail of factor counts.

## 6. CRT conclusion and sources

The prime sets of different bands are finite and disjoint. A band success is determined entirely by its selected prime-divisibility indicators; the good continuous auxiliary variables were used only to bound that true event's probability. For every sufficiently late band that probability is at least \(\rho>0\). The finite product law on any fixed collection of these bands is exactly the natural-density law on integers by CRT of their finite product of primes. Thus for any fixed number \(r\) of sufficiently late bands, the chance of no success is at most \((1-\rho)^r\). Taking the lower natural density of the multiples of \(A\), for every \(r\) and then \(r\to\infty\), proves natural density one. The count of successful disjoint bands stochastically dominates a binomial variable of parameters \(r,\rho\); the same argument gives at least any fixed number \(s_0\) of pairwise coprime squarefree divisors at density one. Starting late forces all prime factors above any fixed cutoff. This is exactly the finite CRT argument, so a growing-modulus uniformity assertion or Davenport–Erdős converse is unnecessary.

The companion *Erdős–Tenenbaum block Behrend sequences at the critical logarithmic exponent*, immutable https://github.com/blakestone-x/math/blob/51101b39ad7823be78c163d0978bab0ff32ad4d3/Number-Theory/ErdosTenenbaum-BlockBehrendSequences-CriticalLogTwoEndpoint-AllBoundedRatios-691-20270101/paper.pdf , already proves the bounded-ratio endpoint. The separate variable log-cell companion proves \(-1<\sigma\le0\) with all logarithmic factors and its own more general deterministic criterion, using a shared polylogarithmic-sized bucket. The present positive-gap proof explicitly replaces that bucket by dyadic log ranges and orders the pair terms, since a large common bucket cannot be used for all selected primes at these scales. It is the remaining regime of the same historical critical problem.

The exact source's strict inequality Corollary 1 and the classic DKW inequality (Dvoretzky–Kiefer–Wolfowitz, 1956; sharp universal constant Massart, 1990), the classical PNT with de la Vallée-Poussin error, Mertens prime reciprocal theorem, Poisson approximation and CLT, and CRT are the ingredients. The prior divisor-discrepancy paper of Tenenbaum (1996), *Uniform distribution on divisors and Behrend sequences*, Section 2 Eq. (2.17)–(2.18), leaves the analogous endpoint open; no prior divisor-uniformity result is claimed here. Howe–Huffman–Kohlmeyer–Kruer, Hexagon 2611.00747v1 Theorem 1.1, give a general criterion by admissible divisor-closed family intersections, not an evaluation of these critical numerical block exponents. The December 3, 2026 prime-block-window criterion DOI https://doi.org/10.5281/zenodo.24803109 concerns selecting primes with omissions, not these numerical block intervals. Final prior and verification receipt (00:01 UTC, January 2, 2027): direct source Corollary 1 and the Tenenbaum survey scope checked as above. Fresh live registries at 23:58 UTC January 1: WRS 14,045 records, zero matching Behrend endpoint aliases; AIRR 5,298 records, sole broad false-positive a peelable three-term progression construction, unrelated. Canonical repository recursive tree 069130720e3e12e1b111084cd34154a1dde1384e checked at 00:01 UTC, with only the cited bounded-ratio parent and the previously reviewed bounded-Ω divisor-cover criterion (a different scope). No exact competing critical-power result identified. Independent cold mathematical reconstruction by root, comb and discovery all passed the full 23,108-byte mathematical manuscript: conditional dyadic density and DKW ordering with ties, top-band event, exact largest-exclusive pair counting, both clipped power-exponent maxima, Gaussian surplus and finite CRT. The nonpositive-gap companion has independently passed the same three cold audits and is prepared separately from this positive-gap proof. No claim is made of an exact rate of convergence of the density, a classification beyond the stated critical power/window order, or a solution of the general Behrend criteria question.

