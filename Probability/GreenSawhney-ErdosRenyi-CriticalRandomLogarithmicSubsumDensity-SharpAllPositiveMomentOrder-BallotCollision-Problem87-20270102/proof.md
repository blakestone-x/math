# Sharp all-moment density order for critical random logarithmic subset sums

January 2, 2027. Mathematical manuscript.

## 1. Source question and main theorem

Ben Green, *100 open problems*, updated 2025 version, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf, p. 41, Problem 87 and its related model, asks whether the expected density in \([n]\) of the finite subset sums of a random logarithmic set is asymptotic to a positive constant times \((\log n)^{-1/2}\). We prove the sharp order and extend it to every positive moment and the probability of a positive density. The exact limiting constant remains open in this proof.

Write \(b=\log 2\), with natural logarithms throughout. Independently select every integer \(i\ge2\) with probability \(1/(bi)\), and let \(A\) be the resulting random set. The source's informal prescription at \(i=1\) exceeds one; select or omit 1 by any independent rule. For a set \(A\subset\mathbb N\) of positive integers, write
\[
 \Sigma(A)=\left\{\sum_{i\in I}i:I\subset A,\ I\text{ finite}\right\},
 \qquad D_n=\frac{|\Sigma(A)\cap\{1,\ldots,n\}|}{n}.
\]
All choices of small integers, including any fixed finite modification, give the same results below.

**Theorem.** In the critical Bernoulli model above, for every fixed \(q>0\),
\[
 \mathbb E D_n^q\asymp_q(\log n)^{-1/2}.
 \tag{1}
\]
There are absolute \(\delta,c>0\) such that
\[
 \mathbb P(D_n\ge\delta)\ge c(\log n)^{-1/2}
 \tag{2}
\]
for all sufficiently large \(n\). Consequently, for every fixed \(0<\eta\le\delta\),
\[
 \mathbb P(D_n\ge\eta)\asymp_\eta(\log n)^{-1/2}.
 \tag{3}
\]
In particular the expected-density order in Green's related model problem is sharp, and the first moment comes from events of probability of this same order on which a fixed positive fraction of the interval is attained.

More generally the same order statements hold if the independent selection probabilities for all sufficiently large \(i\) are \(1/(bi)+O(i^{-1-\varepsilon})\) for a fixed \(\varepsilon>0\); constants may depend on this error bound and the finitely many initial choices. We give the main proof for the exact probabilities and explain the extension.

The primary source closest to the proof is Green and Sawhney, *The proportion of permutations fixing a k-set*, arXiv:2604.28116v1, https://arxiv.org/html/2604.28116v1, especially §§5–8 and Proposition 8.1, Lemma 8.5. It proves the log-periodic asymptotic for permutation fixed sets and gives the upper and lower auxiliary measures, Propositions 1.3 and 1.4; its Poisson walks and ballot estimates are imported exactly below. Neither the periodic multiplier problem nor the main multiplication-table asymptotic is a claim here. Our own January 1 manuscript on the lower measure \(\mu'\) concerns that measure's dense concentration, not the Bernoulli model's expected density. The new mechanism here is a reverse dyadic ballot event with a collision estimate for distinct subset sums in the finite interval, and a record-minimum upper bound that also handles every fractional moment.

## 2. Finite Poisson model and imported walk bounds

For an integer power of two \(N=2^L\), \(L\) a positive integer tending to infinity, take
\[
 h=\lceil L^{1/4}\rceil,\quad T=L-h,\quad M=2^h,\quad
 y_j=2^{L-j}\quad(0\le j\le T).
\]
Discard finitely many small \(L\) so \(T\ge1\). The reverse dyadic bins are the integer sets
\[
 {\cal B}_j=\{i:y_j<i\le y_{j-1}\},\qquad j=1,\ldots,T.
\]
Their union is the disjoint set \(\{M+1,\ldots,N\}\). The common size scale \(y_j\) is an integer. In the independent Bernoulli model \(p_i=1/(bi)\), replace each selection indicator in this union by an independent Poisson random variable of mean \(p_i\). A point occurring with that multiplicity is treated as that many individually selectable copies in the subset-sum problem. By independent coupling of the coordinates, the total variation error in this replacement is at most
\[
 C\sum_{i>M}p_i^2=O(M^{-1}),
 \tag{4}
\]
using the elementary total variation bound \(d_{\rm TV}(\mathrm{Bern}(p),\mathrm{Pois}(p))\le Cp^2\) for \(0\le p\le1\), obtained by comparing their probabilities at 0, 1, and at least 2. We can keep all low integer indicators \(i\le M\) unchanged and independent of this coupling.

The total multiplicity \(Z_j\) in bin \(j\) is Poisson with mean
\[
 \lambda_j=\frac1b\sum_{y_j<i\le 2y_j}\frac1i
          =1+O(1/y_j).
\]
Conditional on \(Z_j\), its labeled locations are iid with mass \(w_j(i)=p_i/\lambda_j\) on \({\cal B}_j\), independently across bins. Thus
\[
 \sup_{i\in{\cal B}_j}w_j(i)\le C/y_j=C2^j/N.
 \tag{5}
\]
This follows directly from the Poisson joint probabilities, or by its multinomial splitting property. Couple the bin counts with independent Poisson variables of mean exactly 1, preserving the conditional location laws \(w_j\). For Poisson means \(u,v\), the TV error is at most \(|u-v|\) by the independent increment coupling. Taking the union over bins adds a total of at most
\[
 C\sum_{j=1}^T y_j^{-1}=O(M^{-1}).
 \tag{6}
\]
Hence the resulting auxiliary model consists of iid counts \(Z_1,\ldots,Z_T\sim\mathrm{Pois}(1)\), independent conditional marks in the bins with mass (5), and the exact original low set when included. Its joint law differs from the original model on \([N]\) by \(O(M^{-1})=o(L^{-1/2})\) in total variation. The comparison is of full multisets in the bins, so it applies to all events or bounded functions of the subset-sum set, not just to counts.

Write
\[
 N_j=\sum_{r=1}^j Z_r,\qquad S_j=N_j-j,\qquad N_0=S_0=0 .
\]
The increments \(Z_r-1\) have mean zero, variance one, and are bounded below by \(-1\). This is the upper walk \(\boldsymbol\beta\) in [GS] §8. For integers \(m\ge0\) and \(a\ge0\), put
\[
 u_m(a)=\mathbb P\left(\min_{0\le r\le m}S_r\ge-a\right).
\]
We use the following forms of [GS, Proposition 8.1(3) and Lemma 8.5, equations (8.3), (8.10), Appendix A.3 equation (A.12)]:
\[
 \frac{c}{\sqrt{m+1}}\le u_m(0)\le\frac{C}{\sqrt{m+1}},
 \qquad u_m(a)\le\frac{C(a+1)}{\sqrt{m+1}},
 \tag{7}
\]
and
\[
 \mathbb P(\min_{0\le r\le j}S_r\ge0,\ S_j=s)
       \le C\frac{s+1}{(j+1)^{3/2}}
       \qquad(j,s\ge0).
 \tag{8}
\]
The trivial \(m=0,j=0\) cases are incorporated by changing constants. The uniform upper bound (7) is valid also for large \(a\) since its right side then exceeds one up to the constant. Exact upper-walk identification and the source's lattice hypotheses apply: Poisson(1) minus one is precisely their integer-valued walk. These classical ballot estimates are credited rather than reproved here.

An elementary additional fact will be useful. If \(E_m=\{\min_{0\le r\le m}S_r\ge0\}\) for an independent block of \(m\) future counts, then for any \(1\le r\le m\),
\[
 \mathbb E[Z_r\mathbf1_{E_m}]\le u_m(1)\le C u_m(0).
 \tag{9}
\]
Indeed, summing the Poisson probabilities gives the exact add-one identity
\(\mathbb E[Z_r F(Z)]=\mathbb E[F(Z+e_r)]\) for every bounded \(F\). If adding a single point in bin \(r\) makes the walk survive, the original walk never went below \(-1\), since the increment changes every partial sum from \(r\) onward by one, and leaves the earlier sums unchanged. The second inequality follows from the two bounds in (7). This proof includes the dependence of the survival event on the same count whose expectation is taken.

## 3. Upper bound: every positive density moment

For this part choose \(N\) to be the least power of two at least \(n\). Thus \(n\le N<2n\). In the auxiliary multiset on \([N]\) let \(D\) denote the normalized fraction of \([n]\) attained by subset sums, with the normalization \(1/n\). Integers greater than \(n\) cannot contribute to any sum in \([n]\), so comparison on \([N]\) by (4)–(6) is valid for this statistic even when \(N>n\). Use the exact original low set \(i\le M\). In all cases \(0\le D\le1\).

For each \(0\le j\le T\), let \(R_j\) be the sum of the values of all sampled elements at most \(y_j\), counting multiplicities. These are precisely all marks in bins \(r>j\) and the original low set. Deterministically the large elements provide at most \(2^{N_j}\) translates of the smaller subset-sum set. The latter is contained in the integers from 0 to \(R_j\), so
\[
 D\le \frac{2^{N_j}(1+R_j)}n
 \le 2\,2^{S_j}\frac{1+R_j}{y_j}.
 \tag{10}
\]
This need not be a useful bound for each individual cut, but we will apply the best record cut. Put
\[
 B=-\min_{0\le j\le T}S_j\ge0,\qquad
 \tau_m=\inf\{j\ge0:S_j=-m\}
\]
for integers \(m\ge0\), using infinity if there is no hit by time \(T\), and \(\tau_0=0\). The walk is downward skip-free, so on \(B=m\) the first time it attains the minimum \(-m\) is \(\tau_m\). For \(0\le t\le T\),
\[
 \{B=m,\tau_m=t\}=\{\tau_m=t\}\cap
     \{\min_{0\le r\le T-t}(S_{t+r}-S_t)\ge0\}.
 \tag{11}
\]
For \(m=0\) this holds at \(t=0\); for positive \(m\), skip-free downward jumps ensure the walk had not gone below \(-m\) before the hit. Future iid Poisson counts are independent of the stopped prefix, including when we condition on \(\tau_m=t\). Thus the probability of (11) is
\(\mathbb P(\tau_m=t)u_{T-t}(0)\).

On the post-hit survival event, the conditional expectation of \(R_t/y_t\) is bounded by an absolute constant, uniformly in \(m,t,T\). To see this, a count in future bin \(t+r\) has mark values at most \(y_{t+r-1}=y_t2^{1-r}\); no independence between its marks and the survival condition is needed for this deterministic bound. By (9) its conditional expected count is at most \(C\). The sum of \(C2^{1-r}\) over \(r\ge1\) is finite. The low set is independent of the future survival event and the stopped prefix, and its expected total value is bounded by
\[
 \sum_{i\le M}i p_i\le C M .
\]
Here any fixed modification of initial probabilities only changes the constant; if finitely many initial choices are fixed adversarially, their sum is a finite deterministic addition. Since \(M\le y_t\), this gives a bounded normalized low contribution as well. The extra \(1/y_t\) is at most one. Consequently,
\[
 \mathbb E\left[\frac{1+R_t}{y_t}\,\middle|\,
               B=m,\tau_m=t\right]\le C
 \tag{12}
\]
whenever the conditioning event is nonnull. All uses of future marks and small integers in this bound are independent of the prefix; the exact survival bias is handled by (9).

For \(0<q\le1\), conditional Jensen and (10)–(12) give
\[
 \mathbb E[D^q; B=m,\tau_m=t]\le
 C_q2^{-qm}\mathbb P(B=m,\tau_m=t).
\]
Summing over \(t,m\) and using \(\mathbb P(B=m)\le\mathbb P(B\le m)=u_T(m)\) yields
\[
 \mathbb E D^q \le C_q\sum_{m\ge0}2^{-qm}u_T(m)
 \le \frac{C_q'}{\sqrt{T+1}},
 \tag{13}
\]
by the absolutely convergent geometric sum with factor \(m+1\) in (7). For \(q>1\), \(D^q\le D\) gives the same upper bound from \(q=1\). Transfer the bounded statistic \(D^q\) back to the Bernoulli model by (4)–(6), at error \(O(M^{-1})=o(L^{-1/2})\), proving the upper half of (1).

## 4. A positive-density event: conditional collision bound

For the lower bound choose instead \(N\) the largest power of two at most \(n/K\), with a fixed absolute \(K>1\) to be chosen. For sufficiently large \(n\), \(n/(2K)<N\le n/K\), and hence \(L\asymp\log n\), \(T=L-\lceil L^{1/4}\rceil\asymp L\). Use only the marks in bins \(1,\ldots,T\): we do not rely on any small integers for this lower bound. Discarding those integers cannot increase the attained fraction, so a positive-density event for this thinned model suffices.

Condition on the full count vector. Conditional on the labeled integer marks, choose two independent uniform subsets of the multiset's \(N_T\) individually labeled copies (each copy selected independently with probability one-half). Write their sums as \(X,X'\), and let
\[
 C_* = N\,\mathbb P(X=X'\mid\text{all counts and all marks}).
\]
This is a nonnegative random statistic of the auxiliary multiset. If the number of distinct subset sums is \(H_*\), then the conditional probabilities of their values sum to one. Cauchy–Schwarz on that finite support gives
\[
 H_*\ge \frac{N}{C_*}.
 \tag{14}
\]
This bound counts all sums, including zero, and is valid with repeated marks as well.

We claim that, uniformly in the count vector,
\[
 \mathbb E[C_*\mid Z_1,\ldots,Z_T]
 \le N2^{-N_T}+C\sum_{j=0}^{T-1}2^{-S_j}.
 \tag{15}
\]
To verify it, choose both masks before sampling the marks of the given count vector. If they agree everywhere (probability \(2^{-N_T}\)), their sums agree. Otherwise let \(r\) be their first differing bin in the order from largest to smallest. The probability of agreement on all earlier bins is \(2^{-N_{r-1}}\); we may bound the additional probability of differing in bin \(r\) by one. For each such fixed pair of masks, a copy in the first differing bin has coefficient \(+1\) or \(-1\) in \(X-X'\). Choose that copy deterministically from the two masks. After conditioning on every other mark, equality of the sums requires that its mark equal one specific integer. Conditional on the entire count vector the marks are independent with the bin laws \(w_r\), so (5) bounds that equality probability by \(C2^r/N\). Summing over first differing bins and multiplying by \(N\) gives
\(\sum_{r=1}^T C2^{r-N_{r-1}}\), which is (15) after absorbing a factor two. This argument does not treat different subsets as independent, and all correlations in their equality are explicitly accounted for by their first differing bin.

## 5. Ballot conditioning and a bounded collision budget

Let \(E=\{\min_{0\le j\le T}S_j\ge0\}\). By (7),
\(\mathbb P(E)\ge c/\sqrt{T+1}\). Set
\[
 E'=E\cap\{S_T\ge h\}.
\]
The endpoint bound (8) gives
\[
 \mathbb P(E,S_T<h)
 \le\frac{C}{(T+1)^{3/2}}\sum_{0\le s<h}(s+1)
 \ll \frac{h^2}{(T+1)^{3/2}}=o(T^{-1/2}).
 \tag{16}
\]
Thus \(\mathbb P(E')\asymp T^{-1/2}\). On \(E'\) the diagonal term in (15) is bounded by one:
\(N2^{-N_T}=2^{L-T-S_T}=2^{h-S_T}\le1\). The cutoff \(h=o(\sqrt T)\) is important here; we did not assume the final number of high elements on the entire survival event is large enough deterministically.

We also have
\[
 \mathbb E\left[\mathbf1_E\sum_{j=0}^{T-1}2^{-S_j}\right]
        \ll (T+1)^{-1/2}.
 \tag{17}
\]
Indeed, by the Markov property at fixed \(j\), the \(j\)-th expectation equals
\[
 \sum_{s\ge0}2^{-s}
 \mathbb P(\min_{0\le i\le j}S_i\ge0,S_j=s)\,
                          u_{T-j}(s).
\]
Substitute (7) and (8). The sum over \(s\) is dominated using
\(\sum_{s\ge0}2^{-s}(s+1)^2<\infty\). The resulting bound is
\(C(j+1)^{-3/2}(T-j+1)^{-1/2}\). Its sum over \(j\le T\) is \(O((T+1)^{-1/2})\): for \(j\le T/2\) sum the convergent first factor against the bounded second; for \(j>T/2\) bound the first by \(CT^{-3/2}\) and sum the second to \(O(\sqrt T)\), giving the smaller order \(T^{-1}\). This proves (17) including the initial index \(j=0\).

The expectation over random marks in (15) and the count-measurable event \(E'\) now give
\[
 \mathbb E[C_*\mathbf1_{E'}]\le C(T+1)^{-1/2}
 \le C' \mathbb P(E').
 \tag{18}
\]
There is no need for an upper bound on an unconditional collision count at criticality. The surviving-event restriction is essential.

Finally let \(V\) denote the sum of all high marks. Since the \(r\)-th bin has values at most \(N2^{1-r}\), (9) applied with \(m=T\) proves
\[
 \mathbb E[V\mathbf1_E]\le
   N\sum_{r=1}^T2^{1-r}\mathbb E[Z_r\mathbf1_E]
 \le C N\mathbb P(E).
 \tag{19}
\]
Since \(\mathbb P(E')\asymp\mathbb P(E)\), (19) also gives
\(\mathbb E[V\mathbf1_{E'}]\le C'N\mathbb P(E')\).
Choose an absolute \(C_0>0\) so large that Markov's inequality and (18) give
\[
 \mathbb P(E', C_*>C_0)\le \tfrac14\mathbb P(E').
\]
Choose the constant \(K\) in the definition of \(N\) sufficiently large, independent of \(n\), so that \(N\le n/K\) and (19) similarly yield
\(\mathbb P(E',V>n)\le\tfrac14\mathbb P(E')\). All constants used in (18)–(19) are independent of that fixed \(K\), since the shifted power-of-two construction uses the same laws and bounds for any \(L\). On the remaining event with probability at least \(\mathbb P(E')/2\), (14) gives \(H_*\ge N/C_0\), and every sum lies in \([0,V]\subset[0,n]\). Subtracting the one empty sum at zero, for all sufficiently large \(n\) the fraction of \([n]\) attained using only these marks is at least
\[
 \frac{N/C_0-1}{n}\ge \delta:=\frac1{4KC_0}>0.
\]
Transfer this event to the actual high Bernoulli set by (4)–(6), at error negligible compared with \(T^{-1/2}\). Its subset sums are included in those of the full original set. This proves (2). It gives the lower half of (1) because \(\mathbb E D_n^q\ge \delta^q\mathbb P(D_n\ge\delta)\) for every \(q>0\). Formula (3) follows from (2) and the first-moment upper bound by Markov.

## 6. Perturbed probability law and scope

For the stated extension with \(p_i=1/(bi)+O(i^{-1-\varepsilon})\) for all sufficiently large integers, the mean of bin \(j\) is \(1+O(y_j^{-\min(\varepsilon,1)})\). The conditional mark bound (5) remains valid uniformly, as \(p_i=O(1/i)\) and the total bin mean is bounded below away from zero once \(M\) is large. Then (4)–(6) yield TV error \(O(M^{-\min(\varepsilon,1)})=o(L^{-1/2})\). The low expected value remains \(O(M)\) because probabilities are bounded by a constant times \(1/i\) at all sufficiently large indices. With these changes all other calculations use exactly the same iid Poisson(1) count walk, and all proofs go through. In particular all fixed finite choices of small integers are harmless; they affect only the additive first moment of the low tail in the upper bound, and are completely omitted in the lower bound.

The result does not assert the asymptotic \(C(\log n)^{-1/2}(1+o(1))\) asked for in Green's related model problem, does not determine a constant or the limit of a rescaled probability, and does not assert a law for a typical infinite realization of \(A\). The positive moment result and fixed-density probability law are stronger than just the sharp first-moment order but are about the annealed finite interval.

## References and exact prior scope

[Green] Ben Green, *100 open problems*, updated 2025 list, p. 41, Problem 87 and its related random lacunary subset-sum model, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf . The first part of Problem 87 concerns permutation fixed-set probabilities; the related model is the distinct question treated here.

[GS] Ben Green and Mehtaab Sawhney, *The proportion of permutations fixing a k-set*, arXiv:2604.28116v1 (April 2026), https://arxiv.org/html/2604.28116v1 . Proposition 8.1(3), Lemma 8.5 (8.10), and Appendix A.3 (A.12) directly give the precise Poisson walk bounds used in (7)–(8). Their main Theorem 1.1 and Propositions 1.3–1.4 concern the log-periodic permutation fixed-set asymptotic and its auxiliary measures; these are explicitly not new results here. Our earlier own *Dense power-law concentration in the lower measure of Green–Sawhney's permutation-set asymptotic*, immutable own tree 706a1a7f55a07c0d8c5207da300250a3aaf583c6, Probability/GreenSawhney-PermutationFixedSet-LowerMeasure-DensePowerLawConcentration-20270101/paper.md, concerns information about \(\mu'\) alone.

Own full untruncated Combinatorics, Probability, Number-Theory and Additive-Combinatorics subtrees at 706a1a7f55a07c0d8c5207da300250a3aaf583c6 were searched before investment for Sawhney, logarithmic/lacunary and random subset-sum and fixed-set aliases. The prior lower-measure paper above, the distinct Ma–Tang–Koide finite group papers, and the unrelated generalized random numerical semigroup (constant inclusion probability) were identified. Fresh external WRS (14,045 records) and AIRR (5,377 records) scans at 11:15 UTC January 2, 2027, together with current primary/topic searches, produced no exact matches to the asserted sharp critical Bernoulli density moment order. Three independent cold audits (director, comb, discovery) reconstructed the finite Bernoulli/Poisson comparison including full marks, skip-free first-minimum decomposition and add-one-biased survival upper, conditional first-differing-mask collision estimate, endpoint exclusion and ballot convolution, and joint total-span/collision selection. No gap was found under the precise stated Green–Sawhney ballot inputs. The current source review also checked Pemantle–Peres–Rivin's distinct common-sum intersection theorem and Ford–Green–Koukoulopoulos' equal-sums multiplicity questions; neither is the asserted critical annealed density order. No Lean or external peer-review claim.
