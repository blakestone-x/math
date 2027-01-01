# The sharp near-uniform independent-ranking approximation phase for Mallows laws

Blake Stone — January 1, 2027

## Abstract

For full Mallows ranking laws on \(n\) labels, consider the minimal total variation distance to the rankings obtained by sorting mutually independent real scores. Turvey and Segev proved exact nonrepresentability for nontrivial parameters and \(n\ge4\); the earlier companion established the sharp strongly biased transition. We determine the complementary sharp near-uniform transition. If \(q_n\to1\), the distance tends to zero exactly when \(n|\log q_n|\to0\), tends to one exactly when \(n|\log q_n|\to\infty\), and stays uniformly in the interior for positive bounded critical-scale parameters. The upper bound uses an independent-score hazard construction with relative entropy uniformly bounded by \(C_B(n|\log q|)^2\) for \(n|\log q|\le B\), exploiting the exact product-weighted law of the remaining label set in the continuous-time Mallows process. The lower bound detects a nonvanishing covariance between bounded statistics of disjoint label groups when \(n|\log q|\) is small and positive; we prove the required linear term by a canonical interaction expansion about a self-consistent product density. Disjoint consecutive label blocks then amplify the obstruction. We make no claim about the exact critical limiting distance.

## 1. Statement and relation to the preceding results

Write \(M_{n,q}(\sigma)=q^{\operatorname{inv}(\sigma)}/Z_n(q)\) on the permutations of \([n]\), where \(\sigma\) lists the labels in increasing real score order, and
\[
 Z_n(q)=\prod_{j=1}^n(1+q+\cdots+q^{j-1}).
\]
For \(q>0\), let \(d_n(q)\) be the infimum of the total variation distance from \(M_{n,q}\) to any law in \(\mathcal A_n\), the class of rankings of independent real-valued \(X_1,\ldots,X_n\) with \(\Pr(X_i=X_j)=0\) for \(i\ne j\). Total variation is half the \(\ell^1\) distance; its event supremum and coupling characterizations will be used. Negating all scores and reversing the ranked order proves \(d_n(q)=d_n(1/q)\). Thus it is enough to consider \(q=e^{-\theta}\) with \(\theta\ge0\). We write \(\beta=n\theta\).

**Theorem 1 (sharp near-uniform phase).** For every finite \(B>0\) there is \(C_B<\infty\) such that
\[
 d_n(e^{-\theta})\le \sqrt{1-\exp(-C_B(n\theta)^2)}
 \qquad(0\le n\theta\le B).
 \tag{1}
\]
There exist absolute constants \(b>0,c>0\) and an integer \(n_0\) such that for \(n\ge n_0\) and \(0<n\theta\le b\),
\[
 d_n(e^{-\theta})\ge c n\theta .
 \tag{2}
\]
Moreover there exist absolute constants \(c_1>0,\theta_0>0\) such that if \(0<\theta\le\theta_0\) and \(n\theta\ge b\), then
\[
 d_n(e^{-\theta})\ge1-\exp(-c_1 n\theta).
 \tag{3}
\]
Consequently, for any sequence \(q_n>0\) with \(q_n\to1\),
\[
 \begin{array}{ll}
 d_n(q_n)\to0 &\Longleftrightarrow\quad n|\log q_n|\to0,\\[2pt]
 d_n(q_n)\to1 &\Longleftrightarrow\quad n|\log q_n|\to\infty .
 \end{array}
 \tag{4}
\]
If \(n|\log q_n|\) remains in a compact subset of \((0,\infty)\), then \(d_n(q_n)\) remains bounded away from zero and one. The lower bounds even allow fixed deterministic priorities in case of score ties. The upper construction uses continuous score laws, so belongs to the tie-free class of the source.

For comparison, Turvey [1, Theorem 1.2 and §5] and Segev [2, Theorem 2.1 and Eq. (2)] already exclude nontrivial exact independent-score ordinary Mallows rankings on \(n\ge4\) labels. Their exact four-label covariance is prior. The earlier companion [3] proves exact independent realization for all three-label Mallows laws, exponential full-ranking separation at each fixed \(q>0\), \(q\ne1\), and the sharp strongly biased phase \(n\min(q,1/q)^3\) as \(\min(q,1/q)\to0\). Neither their covariance formula nor that proof yields the near-uniform scale \(n|\log q|\): indeed the four-label covariance is of order \((1-q)^2\) near one, and a straightforward product affinity bound is only informative at a much larger bias. The proof below does not claim to resolve Turvey's distinct questions on bounded-support dimensions or exact reconstruction of arbitrary achievable ranking laws, nor Segev's independent choice-equivalence theorem, which is a weaker notion than full ranking equality.

## 2. A continuous Mallows process and its exact label-set law

We give the construction for \(0<q=e^{-\theta}\le1\). Draw a Mallows permutation \(\sigma\), independently draw \(n\) iid uniforms on \([0,1]\), order these uniforms as \(T_{(1)}<\cdots<T_{(n)}\), and assign time \(U_{\sigma(j)}=T_{(j)}\). This defines a law \(P\) on the vector of \(n\) continuous times \(U_i\); their ordering has law \(M_{n,q}\). Conditional on the next time and the current set of unused labels \(S\) of size \(m>0\), the probability that the next label is \(i\in S\) is
\[
 p_i(S)=\frac{q^{r_i}}{[m]_q},\qquad
 r_i=|\{j\in S:j<i\}|,\qquad
 [m]_q=\frac{1-q^m}{1-q}.
 \tag{5}
\]
For \(q=1\) read \([m]_1=m\). Formula (5) follows directly by conditioning the first label of a Mallows permutation on a fixed ordered set of \(m\) labels: that choice contributes its rank \(r_i\) to the inversion count, and the remaining relative order is weighted by its own inversions. Induction gives the same conditional rule after any previous choices. It is the familiar Mallows sampling rule, not a new sampling characterization.

At time \(t\in[0,1)\), let \(m(t)=|\{i:U_i>t\}|\) and \(r_i(t)=|\{j<i:U_j>t\}|\), whether or not label \(i\) is itself still unused. The total conditional event intensity for the next time is \(m(t)/(1-t)\), from the remaining uniform order statistics conditional on the already observed times. More precisely, with the history up to time \(t\) given, the future unordered time set consists of \(m(t)\) iid uniforms on \((t,1)\), independent of the still-unsampled relative-order choice conditional on the previous labels. Its minimum has probability \(m(t)\,dt/(1-t)+o(dt)\) of occurring in the next small interval. Thus the label-\(i\) event intensity, while it remains unused, is
\[
 \lambda_i^P(t)=\frac1{1-t}\frac{m(t)}{[m(t)]_q}q^{r_i(t)}.
 \tag{6}
\]
Once the label has appeared its intensity is zero. The histories are those of the observed labels and times; at event times one takes the pre-event values in the intensity. Values at single time points do not matter for time integrals.

We need a variance bound for the remaining label counts under \(P\). The variable \(m(t)\) is \(\operatorname{Bin}(n,1-t)\) and is independent of the permutation. Given \(m(t)=m\), the remaining set \(S\) is the set of the last \(m\) labels of a Mallows permutation. Its law is exactly
\[
 \Pr(S\mid m)\ \propto\ \prod_{j\in S}q^{-j}
 \qquad(|S|=m).
 \tag{7}
\]
Indeed the complementary first \(k=n-m\) labels form a fixed set \(D\). The inversions crossing between the first and last blocks are \(\sum_{j\in D} j-k(k+1)/2\): each \(j\in D\) forms a cross inversion with a smaller label outside \(D\), and subtracting all pairs within \(D\) yields the displayed expression. Summing over the internally unconstrained orders gives factors \(Z_k(q),Z_m(q)\) independent of the actual sets. Since the sum of all labels is fixed, the resulting weight is proportional to \(q^{-\sum_{j\in S}j}\). For \(q=1\) the result is uniform among all \(m\)-sets.

For any exact-size random set with product weights \(\prod_{j\in S}w_j\) and positive \(w_j\), distinct inclusion indicators have nonpositive covariance. To see this for labels \(i,j\), remove their weights and write \(e_\ell\) for the \(\ell\)-th elementary symmetric function of the remaining \(n-2\) weights, extending by zero outside the possible indices. The four unnormalized probabilities for neither, only \(i\), only \(j\), both have weights \(e_m,w_i e_{m-1},w_j e_{m-1},w_iw_j e_{m-2}\), respectively. Their cross-product inequality is \(e_{m-2}e_m\le e_{m-1}^2\), the elementary log-concavity of the elementary symmetric functions (Newton's inequalities, including zero endpoints). It is exactly the nonpositive covariance inequality after normalization. Consequently for (7),
\[
 \operatorname{Var}(r_i(t)\mid m(t)=m)
 \le \sum_{j<i}\operatorname{Var}({\bf1}_{\{j\in S\}}\mid m)
 \le \sum_{j<i}\Pr(j\in S\mid m)\le m.
 \tag{8}
\]
The function \(\mu_i(m)=\mathbb E[r_i(t)\mid m(t)=m]\) is nondecreasing and 1-Lipschitz on integer \(m\): couple the two remaining sets by taking suffixes of sizes \(m,m+1\) of the same Mallows permutation, possible because conditional on \(m\) that permutation retains its full Mallows law. The count changes by zero or one. For any random integer \(M\) a 1-Lipschitz function \(g\) satisfies \(\operatorname{Var}(g(M))\le\operatorname{Var}(M)\), by the identity \(2\operatorname{Var}(M)=\mathbb E(M-M')^2\) for an independent copy. Using total variance with (8),
\[
 \operatorname{Var}_P r_i(t)\le\mathbb E_P m(t)+
                   \operatorname{Var}_P m(t)\le2n(1-t).
 \tag{9}
\]
Also \(\operatorname{Var}_P m(t)\le n(1-t)\). These bounds are elementary and hold for every \(q>0\); in particular no asymptotic permutation limit theorem is needed.

## 3. Independent deterministic hazards: proof of the uniform upper bound

The proof uses the continuous scores from the preceding section and a new independent-score comparison law. Define
\[
 \overline m(t)=n(1-t),\qquad \overline r_i(t)=\mathbb E_P r_i(t).
\]
These deterministic expectations exist for every \(t<1\); indeed the finite mixture over binomial \(m(t)\) makes them continuous. For positive real \(x\), extend \([x]_q=(1-e^{-\theta x})/(1-e^{-\theta})\); at \(q=1\) extend \([x]_1=x\). Define mutually independent continuous times \(V_i\) with deterministic hazard while unused
\[
 \lambda_i^Q(t)=\frac1{1-t}
       \frac{\overline m(t)}{[\overline m(t)]_q}q^{\overline r_i(t)},
 \qquad 0\le t<1.
 \tag{10}
\]
To be precise their survival probabilities are \(\Pr(V_i>t)=\exp(-\int_0^t\lambda_i^Q(s)\,ds)\), with zero survival at \(t=1\). For \(0\le\beta=n\theta\le B\) the factor multiplying \(1/(1-t)\) in (10) is bounded above and below by positive constants depending only on \(B\): \(0\le\overline r_i\le n\), and for \(x\in(0,n]\),
\[
 \frac{x}{[x]_q}=\frac{1-e^{-\theta}}{\theta}\,
                    \frac{\theta x}{1-e^{-\theta x}}.
 \tag{11}
\]
The usual limiting value at \(\theta=0\) is 1, and the second ratio tends to 1 as \(x\to0\). Uniform upper and lower bounds for (11) follow on \(0\le\theta x\le B,\ 0\le\theta\le B\). Thus (10) is locally integrable and its integral diverges at 1, giving a proper continuous distribution supported in \([0,1]\). Independent times have no ties. Let \(Q\) denote their joint law.

For \(\theta>0\) and \(x>0\), set \(\phi(x)=\log(x/[x]_q)\). Its derivative satisfies
\[
 0\le \phi'(x)=1/x-\frac{\theta}{e^{\theta x}-1}\le \theta .
 \tag{12}
\]
For the lower bound use \(e^u-1\ge u\). For the upper bound write \(1/u-1/(e^u-1)\le1\), immediate for \(u\ge1\); if \(0<u<1\), it follows from \(e^u\le1/(1-u)\) (equivalently \(-\log(1-u)\ge u\)). The extension at \(x=0\) by (11) therefore preserves the same Lipschitz bound. At \(\theta=0\) the function is identically zero. While a label \(i\) is unused in the \(P\) process, \(m(t)\ge1\) and (6), (10), (12) yield
\[
 \left|\log\frac{\lambda_i^P(t)}{\lambda_i^Q(t)}\right|
 \le \theta(|m(t)-\overline m(t)|+|r_i(t)-\overline r_i(t)|).
 \tag{13}
\]
In particular this log ratio has absolute value at most \(2\beta\) for every possible history, and \(\lambda_i^P(t)\le C_B/(1-t)\) by (11). Formula (13) is used only while the label is unused, never with \(m(t)=0\) or a zero post-event intensity.

For clarity we state the relative entropy identity for these finite single-event processes. Under the two models, the density of the sequence of all event times and event labels equals the product of the successive cause-specific event intensities evaluated at the actual histories, multiplied by the survival factors \(\exp(-\int\sum_{i\ {\rm unused}}\lambda_i)\) between events. This follows by conditioning at each successive event: the density of the next event at \(u>t\) with label \(i\) is the hazard times the exponential of minus the integrated total hazard on \((t,u)\). For \(P\) this also follows directly from the minimum of the remaining uniforms and the conditional choice (5). For \(Q\) it is the independent time density with alive-label hazards (10). Taking a log ratio and expectation under \(P\), and using the conditional intensity formula for the expected sum over event times, gives
\[
 \begin{aligned}
 D(P\Vert Q)
 =\mathbb E_P\int_0^1\sum_{i:U_i>t}
 \left[
 \lambda_i^P\log(\lambda_i^P/\lambda_i^Q)
              -\lambda_i^P+\lambda_i^Q
 \right]dt .
 \end{aligned}
 \tag{14}
\]
One can apply the density/expectation argument first to times truncated at \(1-\epsilon\), including the conditional survival probability of unused labels at that time, and then take \(\epsilon\downarrow0\). Alternatively the event log ratio sum is integrable since there are exactly \(n\) events and each absolute log ratio is bounded by \(2B\); the integrated absolute differences of intensities are integrable because \(E_P\sum_{i:U_i>t}\lambda_i^P=n\) by the uniform marginal event count and \(\lambda_i^Q/\lambda_i^P\) is bounded by \(e^{2B}\) on all unused states. Thus (14) also follows directly, with no problem at the singular endpoint. Sorting labels is a measurable function of the full time vector, and ordering plus labels is an invertible description off ties, so this relative entropy computation indeed concerns the same \(P,Q\) on the score time vectors.

For \(u=\log(\lambda_i^P/\lambda_i^Q)\), the integrand in (14) equals \(\lambda_i^P(u-1+e^{-u})\), which lies between 0 and \(C_B\lambda_i^P u^2\) when \(|u|\le2B\) (Taylor's theorem). Use (13) and the intensity upper bound, and drop the unused-label constraint only after taking the resulting nonnegative bound:
\[
 \begin{aligned}
 D(P\Vert Q)
 &\le C_B\theta^2 \int_0^1\frac1{1-t}
  \sum_{i=1}^n\mathbb E_P\left[(m(t)-\overline m(t))^2+
                     (r_i(t)-\overline r_i(t))^2\right]dt\\
 &\le C'_B\theta^2\int_0^1\frac{n^2(1-t)}{1-t}\,dt
 \le C'_B(n\theta)^2 .
 \end{aligned}
 \tag{15}
\]
Here the middle bound uses (9) and the binomial variance. The bound is uniform for \(0\le n\theta\le B\); in particular \(C'_B\) is independent of n. At \(\theta=0\) the construction is the independent uniform time law, and the identity also holds exactly.

For any probability densities \(P,Q\), their affinity \(\rho(P,Q)=\int\sqrt{dP\,dQ}\) satisfies \(\rho\ge e^{-D(P\Vert Q)/2}\). In the present case both densities are everywhere positive off a null set for positive \(q\), and this follows directly from Jensen applied to \(E_P \exp[-\frac12\log(dP/dQ)]\); the more general inequality holds whenever the entropy is finite. Also \(\|P-Q\|_{\rm TV}\le\sqrt{1-\rho^2}\), by Cauchy–Schwarz, and TV cannot increase under sorting. The law of sorted \(V_i\) belongs to \(\mathcal A_n\). Substituting (15) proves (1). This construction and estimate work for every fixed bounded \(\beta\), not only a small neighborhood of zero.

## 4. A small-parameter product reference and controlled interaction expansion

To prove a lower bound against *all* independent rankings we will exhibit a covariance between two bounded statistics of disjoint label subsets. It suffices to obtain this covariance when \(\beta=n\theta\) is sufficiently small, with a bound uniform in large n. In this section constants are absolute, and the notation \(O(\cdot)\) refers to such uniform constants.

Let \(U^0\) be the product uniform probability measure on \([0,1]^n\). The continuous Mallows time law of Section 2 has density relative to \(U^0\) proportional to
\[
 \exp(-\theta K(x)),\qquad
 K(x)=\sum_{i<j} k_{ij}(x_i,x_j),\quad
 k_{ij}(x,y)={\bf1}_{\{x>y\}} .
 \tag{16}
\]
Indeed the \(n!\) strict-order cells of the cube have equal probability under \(U^0\); weighting by \(q^{K}\) changes their relative probabilities exactly to Mallows weights, and leaves the conditional ordered times uniform given the permutation. We next choose a convenient product reference \(R\) for (16); it is separate from the independent hazard law \(Q\) used for the upper bound.

### 4.1 The self-consistent product law

Given a product tuple of probabilities \(R_1,\ldots,R_n\) on \([0,1]\), define potentials
\[
 V_i(x)=\sum_{j>i}\int k_{ij}(x,y)\,R_j(dy)
          +\sum_{j<i}\int k_{ji}(y,x)\,R_j(dy).
\]
They lie in \([0,n-1]\). Define a new probability \(R_i'\) having density proportional to \(e^{-\theta V_i(x)}\) with respect to Lebesgue measure. This map on tuples of probabilities is a contraction for sufficiently small absolute \(\beta\), in the distance \(\max_i\|R_i-\widetilde R_i\|_{\rm TV}\). In fact if this maximum is \(\delta\), the two potentials differ uniformly by at most \((n-1)\delta\), because each term integrates an indicator. After normalization, the two log densities differ pointwise by at most \(2\beta\delta\). Hence the corresponding TV distances are at most \((e^{2\beta\delta}-1)/2\le C\beta\delta\) for small \(\beta\); taking \(\beta\) small enough makes the Lipschitz constant strictly less than one. The space of tuples of probabilities is complete in this metric (finite products of closed probability sets in the Banach space of finite signed measures with TV norm). Thus there is a unique fixed point. Denote this product law by \(R\); its densities \(f_i\) obey
\[
 e^{-\beta}\le f_i(x)\le e^\beta
 \quad\text{for all }i,\text{ almost every }x,
 \tag{17}
\]
because the potentials lie in \([0,n-1]\) and \(\theta(n-1)\le\beta\). We need only this elementary contraction at small \(\beta\), not a global mean-field uniqueness claim.

For independent \(X_i\sim R_i\), form the centered kernels
\[
 h_{ij}(x,y)= k_{ij}(x,y)
    -\int k_{ij}(x,z)R_j(dz)
    -\int k_{ij}(z,y)R_i(dz)
    +\iint k_{ij}(z,w)R_i(dz)R_j(dw).
\]
They are bounded by 4 in absolute value, and have conditional integral zero in either variable. Write \(S=\sum_{i<j}h_{ij}(X_i,X_j)\). The decomposition of \(K\) into the sum of the \(V_i\), the centered interactions \(S\), and a scalar constant, together with the fixed-point density \(f_i\propto e^{-\theta V_i}\), gives exactly
\[
 \frac{dP}{dR}(X)=\frac{e^{-\theta S}}{\mathbb E_R e^{-\theta S}},
 \qquad \mathbb E_R S=0.
 \tag{18}
\]
This construction is merely a tool for calculating a lower bound on the Mallows covariance, not a restriction on the competing independent laws.

### 4.2 Uniform high-moment bound for canonical pair sums

We use a general elementary estimate. If independent variables \(X_i\) and bounded kernels \(h_{ij}\), \(i<j\), satisfy the conditional zero-integral properties above and \(\|h_{ij}\|_\infty\le4\), then for every positive integer \(r\),
\[
 \mathbb E|S|^r\le (Cnr)^r
 \qquad(S=\sum_{i<j}h_{ij}(X_i,X_j))
 \tag{19}
\]
with absolute C. Here is a direct counting proof that does not require identical distributions.

For an even integer \(r\), expand \(S^r\) into ordered lists of r pairs. Any term for which some label occurs as an endpoint exactly once has expectation zero, by integrating that variable first and using the canonical property. Every surviving list has at most r distinct labels, each occurring at least twice among the \(2r\) endpoint positions. For a given number v of distinct labels, their choices are at most \(n^v/v!\). For each chosen label designate two of its endpoint positions; there are at most \((2r)!/[2^v(2r-2v)!]\) ways to distribute these designated pairs to the distinct labels. Fill the remaining \(2r-2v\) positions arbitrarily among these labels, in at most \(v^{2r-2v}\) ways. This deliberately overcounts each endpoint list, and even allows invalid pairs or extra occurrences; it is an upper bound. Each expectation has absolute value at most \(4^r\). When \(r\le n\), sum over \(v\le r\), writing \(s=r-v\). Relative to the term \(n^r(2r)!/(2^r r!)\), the v-term is at most
\[
 \frac{(2r^3/n)^s}{(2s)!}
\]
since \(r!/v!\le r^s,\ v^{2s}\le r^{2s}\). The sum of these bounds is at most \(\cosh(\sqrt{2r^3/n})\le e^{\sqrt2\,r}\), since \(r\le n\). Also \((2r)!/(2^r r!)\le(2r)^r\). Multiplying by \(4^r\) proves (19) for even \(r\le n\). If \(r>n\) the crude deterministic bound \(|S|\le4\binom n2\le 2nr\) suffices. For odd r, use the even moment \(2r\) and Cauchy–Schwarz, increasing C. For \(n=1\) the interaction sum is zero. This proves (19).

Choose \(\beta_0>0\) small in terms of C. By the exponential series and (19), for \(\beta=n\theta\le\beta_0\),
\[
 \mathbb E_R[(\theta S)^2e^{|\theta S|}]
 \le \sum_{j=0}^\infty \frac{(C\beta(j+2))^{j+2}}{j!}
 \le C'\beta^2.
 \tag{20}
\]
The last series is bounded using \(j!\ge(j/e)^j\) for \(j\ge1\); the factors \((j+2)^2(1+2/j)^j\) have at most quadratic growth apart from a fixed constant. The \(j=0\) term is also \(O(\beta^2)\). Thus the series is dominated by a convergent geometric series times a quadratic factor for small enough \(\beta_0\). The pointwise Taylor remainder bound \(|e^{-u}-1+u|\le \frac12u^2e^{|u|}\), \(E_R S=0\), and Jensen's lower bound on \(E_R e^{-\theta S}\) show from (18) that
\[
 \left\|\frac{dP}{dR}-(1-\theta S)\right\|_{L^1(R)}
 \le C''\beta^2.
 \tag{21}
\]
Indeed the exponential remainder has \(L^1\) norm \(O(\beta^2)\), the denominator equals \(1+O(\beta^2)\) and is at least 1, and \(E_R|1-\theta S|\le1+O(\beta)\) by (19).

In particular for any complex functions \(F,G\) of absolute value at most 1 depending on disjoint label subsets, independence under \(R\) and the density expansion give
\[
 \operatorname{Cov}_P(F,G)
 =
 -\theta\,\mathbb E_R[(F-\mathbb E_RF)(G-\mathbb E_RG)S]
 +O(\beta^2),
 \tag{22}
\]
where \(\operatorname{Cov}(F,G)=E(FG)-EF\,EG\) is used without conjugating the second variable. To justify the error, apply (21) to \(F,G,FG\) separately. Their linear perturbations in expectation are each \(O(\beta)\) from (19), so the product of two such perturbations costs \(O(\beta^2)\). Subtract the product expansion, use \(E_R(FG)=E_RF E_RG\), and \(E_R S=0\). The constants in (22) do not depend on F,G or n.

## 5. A nonvanishing covariance of disjoint rank statistics

We give the proof first for \(n=5m\). Partition the labels, in increasing order, into four consecutive intervals of sizes \(m,m,2m,m\). Call them \(A_{\rm low},B_{\rm low},A_{\rm high},B_{\rm high}\). Partition the union of the A intervals into m disjoint triples
\[
 A_j=\{j,2m+j,3m+j\},
 \qquad j=1,\ldots,m,
\]
and the union of the B intervals into m disjoint pairs
\[
 B_j=\{m+j,4m+j\}.
\]
They partition all \(5m\) labels. The two full groups \(A=\bigcup A_j\), \(B=\bigcup B_j\) are disjoint.

For a vector of scores define \(Y_j\) as the indicator that the lowest *label* in \(A_j\) has the smallest score in that triple, and \(Z_j\) as the indicator that the lowest label of \(B_j\) precedes its other label in score order. Thus Y's and Z's depend only on the corresponding relative ranked orders, not actual score magnitudes. Put \(\mu_j=E_R Y_j,\ \eta_j=E_R Z_j\), deterministic constants depending on the product reference. Use the bounded complex functions
\[
 F=\exp\!\left(\frac{i}{\sqrt m}\sum_{j=1}^m(Y_j-\mu_j)\right),
 \qquad
 G=\exp\!\left(\frac{i}{\sqrt m}\sum_{j=1}^m(Z_j-\eta_j)\right).
 \tag{23}
\]
They depend only on labels of A and B respectively, and have absolute value one. Under *any* independent-score ranking law these two functions are independent (also if fixed deterministic label priorities resolve ties). In particular their covariance vanishes for any such law; this crucial disjointness does not rely on identical score distributions.

We compute the main term of (22) for the particular reference R. First, any interaction \(h_{uv}\) with both endpoints in A has zero contribution to \(\mathbb E_R[(F-E_RF)(G-E_RG)h_{uv}]\), because the factor \(G-E_RG\) is independent of the whole A group and has mean zero. The same holds for both endpoints in B. For a cross interaction, the conditional zero-integral properties of \(h_{uv}\) show \(E_R Fh_{uv}=E_R Gh_{uv}=E_R h_{uv}=0\); for example condition on all A scores and integrate its B endpoint. Thus the centered contribution is just \(E_R(FG h_{uv})\).

Let this cross interaction join a label in triple \(A_j\) and a label in pair \(B_k\). Independence of the disjoint clusters under R factors that expectation as
\[
 \left(\prod_{a\ne j}E_R e^{i(Y_a-\mu_a)/\sqrt m}\right)
 \left(\prod_{b\ne k}E_R e^{i(Z_b-\eta_b)/\sqrt m}\right)
 E_R\!\left[e^{i(Y_j-\mu_j)/\sqrt m}
             e^{i(Z_k-\eta_k)/\sqrt m}h_{uv}\right].
 \tag{24}
\]
If the label from B is smaller than the label from A, the kernel in (24) is understood in its proper original order \(h_{uv}\), \(u<v\); the integrand itself is a function of both variables and orientation is not altered.

The conditional law on any fixed cluster of at most five labels differs in TV from the corresponding iid uniform product by \(O(\beta)\), uniformly in all indices, by (17) (the density ratio of each finite product is between \(e^{-5\beta},e^{5\beta}\)). Hence
\[
 \operatorname{Var}_R(Y_a)=2/9+O(\beta),\qquad
 \operatorname{Var}_R(Z_b)=1/4+O(\beta)
\]
because under iid uniforms the two Bernoulli means are \(1/3,1/2\). Uniformly in a,b,
\[
 E_R e^{i(Y_a-\mu_a)/\sqrt m}
 =1-\operatorname{Var}_R(Y_a)/(2m)+O(m^{-3/2})
\]
and the same formula for \(Z_b\), by Taylor's theorem and boundedness. Expanding the principal logarithm near 1 (all factors lie in a small fixed disk around 1 for large m) and summing shows the product of the first two factors of (24) equals
\[
 K_0+O(\beta+m^{-1/2}),\qquad K_0=\exp(-17/72)>0,
 \tag{25}
\]
uniformly in the omitted indices j,k. Here \(17/72=\tfrac12(2/9+1/4)\). Omitting one factor of each type changes the summed quadratic term by only \(O(1/m)\). The imaginary Taylor remainders are \(O(m^{-1/2})\), so (25) is also a valid bound in complex absolute value.

For the final expectation in (24), expand each exponential to first order with remainder \(O(1/m)\), uniformly in the cluster outcomes. Every term depending only on one cluster (or constant) integrates to zero against \(h_{uv}\) by its conditional zero integral in the other variable. Consequently the remaining leading term and remainder are
\[
 -\frac1m E_R[(Y_j-\mu_j)(Z_k-\eta_k)h_{uv}]
       +O(m^{-3/2}).
 \tag{26}
\]
Both centered variables have absolute value at most one, so multiplying the two Taylor remainders and first-order terms justifies this absolute remainder bound. In the expectation in (26), replacing \(h_{uv}\) by the original indicator kernel \(k_{uv}\) changes nothing: each of the subtracted one-variable functions, or the scalar constant, is multiplied by a centered variable in the independent other cluster and thus has zero mean. It follows that this expectation differs by \(O(\beta)\) from its iid uniform value, using the fixed-five-label TV estimate and the \(O(\beta)\) errors in the centered means. This is uniform in all choices of endpoint labels and clusters.

We compute the six iid uniform expectations for a given triple \(A_j\) and pair \(B_k\). Let \(x\) be the A endpoint score and \(y\) the B endpoint score, both uniform. Conditioning on x, the centered conditional expectation of the triple indicator is
\[
 g_A(x)=(1-x)^2-1/3
 \quad\text{for the low label},
 \qquad
 g_H(x)=x-x^2/2-1/3=-g_A(x)/2
 \quad\text{for either high label}.
\]
For the pair indicator the centered conditional functions are \(g_B(y)=1/2-y\) for its low label and \(-g_B(y)\) for its high label. Every one of these functions has integral zero. The elementary integral
\[
 I=\int_0^1\int_0^x g_A(x)g_B(y)\,dy\,dx
   =\int_0^1((1-x)^2-1/3)(x/2-x^2/2)\,dx
   =-1/360
 \tag{27}
\]
uses no asymptotics.

An inversion interaction for labels \(u<v\) is \(1\{X_u>X_v\}\). The A low label is below both B labels, so its two contributions are \(I\) and \(-I\) and cancel. Each A high label lies above B low and below B high. With B low, the indicator is \(1\{y>x\}\), whose integral against \(g_H(x)g_B(y)\) is the negative of the integral for \(1\{x>y\}\), because both functions have mean zero; it is therefore \(I/2\). With B high, the indicator is \(1\{x>y\}\) and the B function is \(-g_B\), giving again \(I/2\). There are two A high labels, so the sum over all six cross interactions is
\[
 I_{\rm cluster}=2I=-1/180.
 \tag{28}
\]
This same sign and value hold for every pair of clusters, since the block label ordering is always the same. This is why we use triples for one group and pairs for the other rather than just pairwise-comparison indicators on both sides.

Combining (24)–(28), summing over every cross interaction between the \(m^2\) pairs of clusters, and using \(|I_{\rm cluster}|\le C\), gives
\[
 E_R[(F-E_RF)(G-E_RG)S]
 = -K_0\,m\,I_{\rm cluster}+O(m\beta+\sqrt m).
 \tag{29}
\]
For example the error \(O(\beta+m^{-1/2})\) in (25) multiplied by \(O(1/m)\) per edge and summed over \(6m^2\) edges gives \(O(m\beta+\sqrt m)\); the errors from (26) and from replacing the expectation by its uniform value have the same total size. Contributions from within groups were exactly zero. Since \(\theta=\beta/(5m)\), (22), (28), (29) yield
\[
 \operatorname{Cov}_P(F,G)
 =-\frac{K_0\beta}{900}
       +O(\beta^2+\beta m^{-1/2}).
 \tag{30}
\]
All the previous estimates are uniform for sufficiently small positive \(\beta\). By choosing an absolute \(b_0>0\) small enough and then an absolute \(m_0\) large enough, we obtain
\[
 |\operatorname{Cov}_{M_{5m,e^{-\theta}}}(F,G)|
 \ge c_0\beta
 \qquad(m\ge m_0,\quad0<\beta=5m\theta\le b_0)
 \tag{31}
\]
for some \(c_0>0\). The covariance in (30) was computed under the time-vector law \(P\), but F and G from (23) are functions of the ranked permutation alone. Thus it is exactly the covariance under \(M_{5m,e^{-\theta}}\).

For any two laws \(P_1,P_2\) on a finite set and complex functions of absolute value at most 1, the difference of expectations is bounded by \(2\|P_1-P_2\|_{\rm TV}\). It follows by taking the difference between the two terms of a covariance that
\[
 |\operatorname{Cov}_{P_1}(F,G)-\operatorname{Cov}_{P_2}(F,G)|
 \le 6\|P_1-P_2\|_{\rm TV}.
\]
Under any law in \(\mathcal A_{5m}\), the two disjoint-label functions in (23) are independent, so their covariance is zero, regardless of which score distributions may be used in that competing law. Thus (31) proves
\[
 d_{5m}(e^{-\theta})\ge(c_0/6)5m\theta
 \qquad(m\ge m_0,\ 0<5m\theta\le b_0).
 \tag{32}
\]
This is a genuine obstruction against the whole independent-ranking class, not just against a particular product tilt of the uniform score distribution.

## 6. Amplification and the sharp phase

As recalled in [3] and follows directly from grouping ranked labels into consecutive label intervals, relative rankings of disjoint consecutive intervals under a Mallows law are independent Mallows laws at the same q. Indeed, any full permutation is determined by a word of block names together with the separate internal orders, and its inversion count decomposes into an inverted-name-pair count and the internal inversion counts. Summation of the factorized weights proves the independence. This is also the classical weak dissociation of Mallows permutations (Crane–DeSalvo [4, Lemma 5.3] after using inversion symmetry for label intervals). Under any independent-score ranking, relative orders on any disjoint label sets are independent, regardless of their positions or sizes.

For \(n\) not a multiple of 5, restrict to the first \(5\lfloor n/5\rfloor\) consecutive labels. This has Mallows distribution at that size, and every independent ranking restricts to an independent ranking. Since TV cannot increase under restriction, (32) implies (2) for sufficiently large n after shrinking the constant c, and take \(b=b_0\) (or a smaller fixed value below).

Suppose now \(n\theta\ge b\). Choose a small fixed \(\gamma=b/2>0\) and the block length
\[
 L=5\left\lfloor\frac{\gamma}{5\theta}\right\rfloor .
\]
When \(\theta_0>0\) is taken sufficiently small, \(L\ge5m_0\) and \(\gamma/2\le L\theta\le\gamma\) for \(0<\theta\le\theta_0\). Thus each consecutive block of size L has, by (32), a uniform TV separation \(\delta>0\) from every independent ranking of that block. Restrict the full ranking to \(\lfloor n/L\rfloor\) disjoint consecutive blocks, ignoring remaining labels. The resulting block laws are independent under both models, iid Mallows under the target but possibly nonidentical under any independent scores. If \(\rho(P,Q)=\sum\sqrt{PQ}\) denotes affinity on a finite set, the elementary inequalities
\[
 1-\rho(P,Q)\le\|P-Q\|_{\rm TV}\le\sqrt{1-\rho(P,Q)^2}
\]
and multiplicativity of affinity under independent products imply
\[
 d_n(e^{-\theta})\ge1-(1-\delta^2)^{\lfloor n/L\rfloor/2}.
 \tag{33}
\]
Since \(n\theta\ge b=2\gamma\) and \(L\le\gamma/\theta\), we have \(n/L\ge n\theta/\gamma\ge2\), and hence \(\lfloor n/L\rfloor\ge n\theta/(2\gamma)\). Equation (33) gives (3) for an absolute \(c_1>0\).

Finally \(\theta=|\log q|\to0\) when \(q\to1\), and reversal handles \(q>1\). If \(n\theta\to0\), (1) with a fixed B gives \(d_n\to0\), and if \(n\theta\to\infty\), (3) gives \(d_n\to1\). Conversely, if \(n\theta\) does not tend to zero, some subsequence has \(n\theta\) bounded below by a positive constant and then (2) or (3) shows the distance bounded away from zero on that subsequence. If \(n\theta\) does not tend to infinity, some subsequence has \(n\theta\le B<\infty\), on which (1) stays uniformly below one. This proves both equivalences (4). Positive bounded critical-scale parameters simultaneously meet these two bounds, giving the claimed compact-window interior without claiming an exact limiting function.

The upper bound applies to continuous independent scores via hazard construction (10); the lower bounds only use the independence of rankings on disjoint label groups. This completes the theorem.

## 7. Scope, interpretation and source comparison

The sharp near-uniform scale is different from the strongly biased endpoint scale. The thermodynamic scaling \(q=1-\beta/n\) and mean-field interpretation of Mallows permutations are classical, notably Starr [6] on the empirical permutation measure. We do not claim that scale or mean-field interpretation itself as new; the distinction here is the exact asymptotic distance of the *entire ranking law* from all independent-score laws. Near \(q=1\), if \(n|\log q|\to0\), the exact full-ranking law can be approximated by independent scores even in regimes where closeness to the uniform ranking law itself may fail; the comparison is to a nonidentical independent-score law (10). The upper KL bound is also uniform for each bounded value of \(n|\log q|\), ensuring nonvanishing overlap at any such critical-scale parameter. The lower bound does not presume that competing scores are continuous, identically distributed, or chosen in any parametric form: the obstruction is a covariance of two statistics measurable from disjoint label subsets, hence impossible under any independent-score ranking. Our proof calculates that covariance near the uniform endpoint by controlling the entire canonical interaction series and its six-pair cluster coefficient. Independent consecutive Mallows blocks then extend the lower bound to the whole near-uniform divergent regime.

The result completes the endpoint *scales* when combined with [3]; it does not assert an optimal approximation law, exact optimal asymptotic exponents beyond the scales, a critical limiting profile, or analogous statements for arbitrary generalized Mallows models. In particular no claim of first exact nonrepresentability or first independent menu-choice law is made.

### References

[1] L. Turvey, *Permutations from ranking independent random variables*, October 8, 2026, arXiv:2610.11895v1, https://arxiv.org/html/2610.11895v1, Theorem 1.2 and §5, exact full-ranking nonrealizability via the four-label covariance; §6 distinct bounded-support and reconstruction problems.

[2] D. Segev, *Assortment Optimization under the Mallows Model: Independent-Utility Choice Equivalence and Its Algorithmic Implications*, October 9, 2026, arXiv:2610.14329v1, https://arxiv.org/html/2610.14329v1. Theorem 2.1, Eq. (2) exact four-label obstruction including fixed priorities; §2.2 classical repeated insertion; Theorem 3.1 exact offered-menu choice equivalence, different from representability of the full ranking law.

[3] B. Stone, *Independent-score approximations to Mallows rankings: the exact three-item boundary and the sharp strong-bias transition*, January 1, 2027, immutable companion https://github.com/blakestone-x/math/blob/3300ed3b27db86fe41189a60603cab9821a966e1/Probability/Turvey-Crane-MallowsIndependentRankings-ExactThreeItems-SharpStrongBiasTotalVariationPhase-20270101/paper.md . Exact positive \(n\le3\), fixed nontrivial q exponential TV separation, sharp strongly biased scale \(n\min(q,1/q)^3\). The present near-uniform mechanism is distinct; in particular neither the fixed four-label covariance nor the rare local-score tags of that companion are used to prove (2).

[4] H. Crane and S. DeSalvo, *Pattern avoidance for random permutations*, Discrete Mathematics & Theoretical Computer Science (2018), direct article https://dmtcs.episciences.org/articles/3213/download, Lemmas 5.2–5.3 classical homogeneity and weak dissociation. These block properties are prior.

[5] Z. He, *Independent utilities for Mallows rankings and lists with one focal alternative*, WRS-P013244-v1 (December 27, 2026), https://worldresearchstate.com/research/papers/WRS-P013244/v/1/paper.pdf. Actual §2 gives independent utilities for the generalized model with only one focal inversion weight and menu/list variants; that is not full ordinary Mallows rankings with all pair weights. WRS-P002533-v1, *Exact bounded-support dimension of independent ranking laws*, treats a different question in [1].

[6] S. Starr, *Thermodynamic Limit for the Mallows Model on S_n*, J. Math. Phys. 50 (2009), 095208, DOI https://doi.org/10.1063/1.3156746, primary https://arxiv.org/abs/0904.0696 . Classical scaling and mean-field empirical permutation measure; not an independent-ranking total variation approximation theorem. The subsequent phase-uniqueness work of Starr and Walters (arXiv:1502.03727) is also distinct from the full-ranking approximation question.

The conditional probability rule (5), elementary symmetric log-concavity, entropy/affinity inequalities, canonical pair centering, and product fixed-point setup are classical ingredients, not claimed as new in isolation. The new steps are the deterministic hazard approximation controlled by the conditional exact weighted-set variance, the uniform finite canonical-pair moment estimate as used in the Mallows expansion, and the explicit nonzero covariance of disjoint triple/pair rank-statistic clusters yielding the matching near-uniform threshold. Current targeted searches and the raw own/WRS/AIRR screen identified the primary exact and adjacent sources above, not a matching full-ranking near-uniform approximation result. Independent exact cold mathematical review passed; final scoped priority is separately recorded.

## 8. Global two-endpoint phase corollary

Combining Theorem 1 with [3], we may characterize both zero-distance and unit-distance limits for arbitrary sequences of finite Mallows parameters, not just ones converging to a specified endpoint. For \(q_n>0\) define
\[
 r_n=\min(q_n,1/q_n),\qquad \Gamma_n=n\min\{r_n^3,-\log r_n\}.
\]
If \(q_n=0\) set \(r_n=0,\Gamma_n=0\), consistently with the increasing deterministic ranking. Then
\[
 d_n(q_n)\to0\quad\Longleftrightarrow\quad\Gamma_n\to0,\qquad
 d_n(q_n)\to1\quad\Longleftrightarrow\quad\Gamma_n\to\infty .
\]
When \(\Gamma_n\) stays in a compact subset of \((0,\infty)\), the distance stays bounded away from both endpoints. Indeed along any subsequence there is a further subsequence on which \(r_n\) converges in \([0,1]\). At zero use the sharp \(n r_n^3\) phase of [3]; at one use Theorem 1 with \(n(-\log r_n)\). On any compact subinterval of \((0,1)\), the four-label covariance from [1,2] is bounded below by a positive constant and the fixed-bias block amplification in [3] makes the distance tend uniformly to one; also \(\Gamma_n\to\infty\) there. The upper overlap bounds at the two endpoints are uniform on bounded critical-scale ranges, and their lower bounds are uniform away from zero. These observations prove the stated equivalences by the subsequence criterion, as well as the compact-window consequence. This is a corollary of the two distinct endpoint mechanisms, not an assertion of an exact global limiting curve.

## Reproducible finite diagnostic

The companion `Turvey-Segev-MallowsIndependentRankings-NearUniformDiagnostic-20270101.py` independently enumerates the exact uniform five-label cluster interaction coefficient and all permutations through seven labels at four rational tilts, checking the weighted suffix-set law, conditional pair covariances, variance and Lipschitz mean. Python replay, exit status zero:

```
cluster coefficient -1/180
PASS cluster_terms=6 remaining_set_checks=1016 covariance_variance_lipschitz=2184
```

These exact finite checks establish neither convergence nor asymptotic rates; those follow from the uniform analytic proofs above.

