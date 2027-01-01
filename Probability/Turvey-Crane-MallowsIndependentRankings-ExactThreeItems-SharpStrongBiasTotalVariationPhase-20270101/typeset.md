# Independent-score approximations to Mallows rankings: the exact three-item boundary and the sharp strong-bias transition

Blake Stone — January 1, 2027

## Abstract

Turvey's Theorem 1.2 (October 2026) shows that nontrivial Mallows laws of size at least four cannot be realized as the rankings of independent real variables. We strengthen this obstruction to an exponential total variation separation for every fixed nontrivial tilt, and complete the exact small-size boundary by constructing independent scores for every three-item Mallows law. More substantially, we determine the sharp strongly biased approximation scale: when the Mallows parameter \(q\) tends to zero, the distance to the entire class of independent-score ranking laws tends to zero if \(nq^3\to0\), tends to one if \(nq^3\to\infty\), and stays strictly between zero and one if \(nq^3\) stays in a compact subset of \((0,\infty)\). The same statements hold at the reverse-order endpoint by replacing \(q\) by \(1/q\). The lower bound uses rare simultaneous inversions of two disjoint pairs; the upper bound is constructive, with at most four possible scores per item, using a comparison with one-, two-, and three-item direct-sum blocks. We give a uniform exponential overlap bound through the critical scale. We do not assert a sharp critical limiting function or a near-uniform (\(q\to1\)) threshold.

## 1. Definitions and main result

For \(n\ge1\) and \(q\ge0\) let \(M_{n,q}\) be the probability distribution on permutations \(\sigma\) of \(\{1,\ldots,n\}\) given by
\[
 M_{n,q}(\sigma)=q^{\operatorname{inv}(\sigma)}/Z_n(q),\qquad
 Z_n(q)=\prod_{j=1}^{n}(1+q+\cdots+q^{j-1}).
\]
The convention \(q=0\) gives the increasing permutation. We use the ranking convention \(\sigma(1),\ldots,\sigma(n)\) listing labels in increasing score order, and \(\operatorname{inv}(\sigma)\) is the number of decreasing pairs in that list. Let \(\mathcal A_n\) be the set of laws obtained by sorting independent real-valued random variables \(X_1,\ldots,X_n\) with \(\Pr(X_i=X_j)=0\) for distinct \(i,j\), as in Turvey [1]. Their distributions may differ. Define
\[
 d_n(q)=\inf_{\nu\in\mathcal A_n}\|M_{n,q}-\nu\|_{\rm TV},
 \quad \|P-Q\|_{\rm TV}=\tfrac12\sum_\omega|P(\omega)-Q(\omega)|.
\]
No restriction on supports occurs in the infimum; all upper bounds use explicit finite supports except that the uniform law can also be realized by iid continuous scores.

**Theorem.** The following statements hold.

(a) \(M_{n,q}\in\mathcal A_n\) for all \(q\ge0\) when \(n\le3\). For \(n\ge4\), this holds exactly at \(q=0,1\) (Turvey's and Segev's nonexistence results in that range are prior). Reversal gives \(d_n(q)=d_n(1/q)\) for \(q>0\).

(b) For every \(q>0\), put
\[
 \Delta(q)=
 \frac{q^3(q-1)^2}{(1+q)^2(1+q^2)(1+q+q^2)^2}.
\]
Then, with \(b_n=\lfloor n/4\rfloor\),
\[
 d_n(q)\ \ge\
 1-\bigl(1-\Delta(q)^2/9\bigr)^{b_n/2}.
 \tag{1}
\]
In particular for each fixed \(q>0\), \(q\ne1\), \(d_n(q)\to1\) exponentially.

(c) There are absolute constants \(q_0>0,c>0,C<\infty\) such that, simultaneously for all \(n\ge1\) and \(0<q\le q_0\),
\[
 1-\exp(-c\,b_n q^3)
 \ \le\ d_n(q)\
 \le\ 1-\exp\{-C(nq^3+q^2)\}.
 \tag{2}
\]
The upper bound uses independent scores with support sizes at most four. Consequently for sequences \(q_n\downarrow0\), \(d_n(q_n)\to0\) if and only if \(nq_n^3\to0\), and \(d_n(q_n)\to1\) if and only if \(nq_n^3\to\infty\). If \(0<\lambda_1\le nq_n^3\le\lambda_2<\infty\) eventually, then \(d_n(q_n)\) stays bounded away from both endpoints. Here and in the reverse-order analogue the dimension \(n\) tends to infinity.

The source is Luke Turvey, *Permutations from ranking independent random variables*, arXiv:2610.11895v1, October 8, 2026, Theorem 1.2 and §5 [1], which credits Ed Crane's question. Its proof computes the same four-label covariance \(\Delta(q)\) used here; the covariance formula and its exact nonexistence consequence are not new. Danny Segev [2, Theorem 2.1 and Eq. (2), October 9, 2026] gives the same obstruction for the full ordinary Mallows law, explicitly allowing deterministic fixed-priority tie-breaking; we credit both proofs. The present lower bounds in fact allow fixed deterministic tie priorities too, because comparisons on disjoint score sets still depend on disjoint independent variables. All our constructed scores are tie-free across labels. Turvey's other three questions in §6 concern support size, dimensions with bounded support, and algorithms for arbitrary achievable laws; we do not claim to resolve them. Independent utility representations of the *choice probabilities* on menus are a weaker notion than representation of the full ranking law, and the independent-utility equivalence of Segev [2] does not contradict the result. The classical direct-sum regenerative mechanism for Mallows permutations and independence of relative patterns on disjoint consecutive intervals are credited below.

## 2. Exact realization for three labels

For \(n=1\) the claim is immediate, and for \(n=2\) take one deterministic score and the other's two possible values on either side, with the required probabilities. At \(q=0\) deterministic increasing scores suffice for every \(n\). At \(q=1\), iid continuous scores give the uniform law. Thus for \(n=3\) it is enough by reflection to consider \(0<q\le1\); the construction below also works at \(q=1\).

Write
\[
 Z=1+2q+2q^2+q^3,\qquad p=\sqrt{(1+2q)/Z},\qquad
 u=\frac1{1+2q}.
\]
Fix any \(0<a<b\). Independently draw \(X_1\) from \(\{-a,b\}\) with probabilities \(p,1-p\), and \(X_3\) from \(\{-b,a\}\) with probabilities \(1-p,p\), respectively. Let the five open intervals cut out by \(-b,-a,a,b\) each contain one score of \(X_2\), chosen symmetrically about zero, with middle score zero. Their successive probabilities are \((w,v,u,v,w)\), where
\[
 v=\frac{q^3p^2-(1-p)^2}{2(1-p)(1+2q)},\qquad
 w=\frac{q}{1+2q}-v.
 \tag{3}
\]
All supports of different scores are disjoint.

We verify nonnegativity. Since
\[
 p^{-2}=1+\frac{2q^2+q^3}{1+2q},
\]
the inequality \(\sqrt{1+x}-1\le x/2\) for \(x\ge0\) gives \(p^{-1}-1\le q^2\le q^{3/2}\) for \(0<q\le1\). Hence \((1-p)^2\le q^3p^2\), proving \(v\ge0\). Also
\[
 \frac{q^3p^2}{1-p}=
 \frac{q(1+2q)(1+p)}{2+q}\le2q
\]
where the last inequality uses \(1+p\le2\) and \(1+2q\le2+q\). It follows that \(v\le q/(1+2q)\), so \(w\ge0\). The five masses sum to one.

The event \(X_1<X_3\) occurs precisely when \(X_1=-a,X_3=a\), of probability \(p^2\). In that case \(X_2\) lies between them with probability \(u\), below both with probability \(w+v\), and above both with probability \(w+v\). The probabilities of rankings \(123,213,132\) are therefore respectively \(p^2 u=1/Z\), \(p^2(w+v)=q/Z\), and the same \(q/Z\). For ranking \(321\), the three possible ordered pairs \((X_3,X_1)\) are \((-b,-a),(-b,b),(a,b)\), giving probability
\[
 2p(1-p)v+(1-p)^2(2v+u)
 =2(1-p)v+(1-p)^2u=q^3/Z
\]
by (3). The construction is invariant under simultaneous negation of scores and interchange of labels 1 and 3. Hence the two remaining rankings \(231,312\) have equal probabilities; by the unit sum both are \(q^2/Z\). This is precisely \(M_{3,q}\).

Negating all scores reverses the displayed ranking and changes its inversion count from \(r\) to \(\binom n2-r\). It maps \(\mathcal A_n\) bijectively to itself and sends \(M_{n,q}\) to \(M_{n,1/q}\) for \(q>0\). This proves the claimed reverse-order symmetry, and the positive three-label assertions.

## 3. Universal four-label lower bounds

### 3.1 Restriction to disjoint consecutive label blocks

Partition the labels into consecutive blocks, for example the first \(4b_n\) labels in \(b_n\) blocks of size four and one possibly empty remaining block. Under a sample \(\sigma\sim M_{n,q}\), the word of block names in the ranking, together with the internal ranked order of the labels in each block, determines \(\sigma\) bijectively. Its inversion count splits into the sum of internal inversion counts and the count of inverted block names in the block word: every label in a later block is larger than every label in an earlier block. The weight \(q^{\operatorname{inv}}\) therefore factors into the block-word weight and the internal order weights. Summing over all words and all internal permutations shows that the block internal rankings are independent and have the corresponding Mallows laws. In particular the first \(b_n\) internal rankings are iid \(M_{4,q}\). This also follows from the classical weak dissociation property in Crane–DeSalvo [3, Lemma 5.3] applied after inversion of the Mallows permutation (which preserves its law); we give the finite direct argument to distinguish the label-block convention from a position-block convention.

Under any \(\nu\in\mathcal A_n\), the internal ranked orders of disjoint sets of labels depend on disjoint independent sets of scores, so are independent. Their four-label laws need not be identical, and each belongs to \(\mathcal A_4\) after relabeling in local increasing order. Thus any uniform affinity gap for \(M_{4,q}\) against \(\mathcal A_4\) can be multiplied \(b_n\) times.

### 3.2 The exact covariance and fixed-tilt amplification

For four labels let \(A=\{1\text{ precedes }3\}\), \(B=\{2\text{ precedes }4\}\). For a law in \(\mathcal A_4\) they are independent. Under the Mallows law, summing the inversion weights of the respective permutations gives
\[
 M_{4,q}(A)=M_{4,q}(B)=
 \frac{1+2q}{(1+q)(1+q+q^2)},\qquad
 M_{4,q}(A\cap B)=
 \frac{1+3q+q^2+q^3}{(1+q)^2(1+q^2)(1+q+q^2)}.
\]
Subtracting the product of marginals gives exactly \(\Delta(q)\), as computed in [1, §5] and [2, Eq. (2)]. The covariance of the complementary events is the same positive number. For probability laws \(P,Q\) on a finite space, the difference of any event probabilities is bounded by TV, and the difference of products of two event probabilities is bounded by twice TV (all factors lie in \([0,1]\)). Thus if \(Q\in\mathcal A_4\),
\[
 \|M_{4,q}-Q\|_{\rm TV}\ge\Delta(q)/3.
\]
This recovers the Turvey–Segev obstruction in exact form when \(q>0,q\ne1\).

The affinity of \(P,Q\) on a finite space is \(\rho(P,Q)=\sum_x\sqrt{P(x)Q(x)}\). We use its elementary inequalities
\[
 1-\rho(P,Q)\le\|P-Q\|_{\rm TV}\le\sqrt{1-\rho(P,Q)^2}.
 \tag{4}
\]
The first follows from \(\min(P(x),Q(x))\le\sqrt{P(x)Q(x)}\); the second from Cauchy–Schwarz applied to \(\sum|\sqrt{P}-\sqrt{Q}|(\sqrt{P}+\sqrt{Q})\). Affinity multiplies under independent products; TV is nonincreasing upon applying any map, by its event supremum characterization. Apply the map recording the \(b_n\) four-label relative rankings. The preceding covariance bound and (4) give affinity at most \(\sqrt{1-\Delta(q)^2/9}\) for each factor; then the first inequality in (4) proves (1). In particular the zero and one endpoint cases already treated are the only exactly achievable parameters for \(n\ge4\).

### 3.3 A sharper rare-event affinity loss at small q

The bound (1) alone loses the sharp power of \(q\) as \(q\to0\). Instead put \(A'=\{3\text{ precedes }1\}\), \(B'=\{4\text{ precedes }2\}\), complementary to the above events. Under \(P=M_{4,q}\),
\[
 a_q=P(A')=P(B')=\frac{2q^2+q^3}{1+2q+2q^2+q^3}
       =2q^2+O(q^3),\qquad
 b_q=P(A'\cap B')=a_q^2+\Delta(q)=q^3+O(q^4).
 \tag{5}
\]
All implicit constants here and below are absolute for sufficiently small positive \(q\). Let \(Q\in\mathcal A_4\), and let \(x=Q(A'),y=Q(B')\), so \(Q(A'\cap B')=xy\). We use also the identity
\[
 1-\rho(P,Q)=\tfrac12\sum_z(\sqrt{P(z)}-\sqrt{Q(z)})^2
\]
and its monotonicity under recording a single event instead of the whole outcome: by Cauchy–Schwarz on each fiber the affinity cannot decrease when outcomes are grouped.

If \(x\ge4a_q\), the event \(A'\) alone gives
\[
 1-\rho(P,Q)\ge\tfrac12(\sqrt{x}-\sqrt{a_q})^2\ge a_q/2.
\]
The same holds when \(y\ge4a_q\). In the remaining case \(xy\le16a_q^2\), which is at most \(b_q/4\) for all \(0<q\le q_0\) with a fixed sufficiently small \(q_0>0\), by (5). Recording the joint event then gives
\[
 1-\rho(P,Q)\ge\tfrac12(\sqrt{b_q}-\sqrt{xy})^2\ge b_q/8.
\]
In both cases the loss is at least \(c q^3\) for an absolute \(c>0\). Apply the block product argument in §3.1 and (4), using \((1-cq^3)^{b_n}\le\exp(-cb_nq^3)\). This proves the lower bound in (2), against every independent-score law, including laws whose scores have arbitrary distributions. The improvement from \(q^6\) in the squared covariance bound to \(q^3\) comes from recognizing the rarity of the joint inverted-pair event itself.

## 4. Mallows laws restricted to small indecomposable blocks

A permutation is a direct sum of its unique maximal list of indecomposable factors: a cut after position \(j\) is possible exactly when its first \(j\) values are \(\{1,\ldots,j\}\). The factors are then consecutive intervals of both positions and labels; inversion counts add. This finite decomposition and its infinite regenerative versions are classical (Pitman–Tang [4], especially the specialization to geometrically shifted Mallows permutations). We will restrict the allowed factors to
\[
 1,\qquad 21,\qquad 231,\qquad 312.
 \tag{6}
\]
The factors have lengths \(1,2,3,3\) and weights \(1,q,q^2,q^2\), respectively. They are exactly all indecomposable permutations with at most two inversions. For completeness, the inversion graph on positions of any indecomposable permutation of length \(l\) is connected: if \(i<j<k\) and \(i,k\) are joined by an inversion, then \(j\) is joined to at least one endpoint. Thus all components are intervals (apply this interval property to a path between extremes of a component). Between different components there are no inversions, so they give direct-sum factors. This proves connectedness for an indecomposable permutation, giving \(\operatorname{inv}\ge l-1\). Directly checking lengths \(1,2,3\) yields (6).

Let \(G_{n,q}\) denote the Mallows law conditioned on every factor being from (6), and let \(T_j\) be the total unnormalized weight of these tilings of \(j\) labels; we use \(T_0=T_1=1\), \(T_2=1+q\). Uniqueness and concatenation give
\[
 T_j=T_{j-1}+qT_{j-2}+2q^2T_{j-3}\qquad(j\ge3).
 \tag{7}
\]
All these numbers are positive.

The good-law probability under the original Mallows law is \(T_n/Z_n(q)\). Uniformly for all \(j\ge2\) and sufficiently small \(q\), the ratios \(r_j=T_j/T_{j-1}\) obey
\[
 1\le r_j\le1+q+2q^2,\qquad r_j=1+q+O(q^2).
 \tag{8}
\]
The first assertion follows by induction using (7), and \(r_1=1,r_2=1+q\). For the second, \(r_j=1+q/r_{j-1}+2q^2/(r_{j-1}r_{j-2})\) for \(j\ge3\); use the first bound and \(r_2=1+q\). Applying (8) again gives, uniformly for \(j\ge3\),
\[
 r_j=1+q+q^2+O(q^3).
 \tag{9}
\]
Indeed the first quotient term equals \(q-q^2+O(q^3)\) since \(j-1\ge2\), and the second equals \(2q^2+O(q^3)\) even when \(r_{j-2}=r_1=1\). Meanwhile \(Z_j(q)/Z_{j-1}(q)=1+q+q^2+O(q^3)\) uniformly for \(j\ge3\) by the geometric series formula; the first two ratios agree exactly with \(r_1,r_2\). Since all ratios are at least one, (9) yields
\[
 \frac{T_n}{Z_n(q)}\ge\exp(-C_0 nq^3)
 \tag{10}
\]
for some absolute \(C_0\). This is useful also at critical scale, where a simple union bound on disallowed factors need not give positive probability.

Under \(G_{n,q}\), reading blocks from right to left, if \(j\) labels remain, the next block has probabilities
\[
 g_{\rm M}(j)=T_{j-1}/T_j,\quad
 g_{\rm D}(j)=qT_{j-2}/T_j,\quad
 g_{\rm T+}(j)=g_{\rm T-}(j)=q^2T_{j-3}/T_j,
 \tag{11}
\]
where unavailable lengths contribute zero. Conditional on that block, the remaining prefix has the same good law at its length. This is exact because inversions add and the good weights multiply.

For every \(j\ge3\), use (8) to obtain
\[
 g_{\rm D}(j)=q-2q^2+O(q^3),\quad
 g_{\rm T\pm}(j)=q^2+O(q^3),\quad
 g_{\rm M}(j)=1-q+O(q^3).
 \tag{12}
\]
At \(j=2\), the next block is a dimer with probability \(q/(1+q)=q-q^2+O(q^3)\), otherwise a monomer. At \(j=1\) it is a monomer. These boundary cases will be retained.

## 5. Constructing independent bounded-support scores

Fix \(0<q\le q_0\) and \(n\), decreasing \(q_0\) if necessary so all indicated probabilities are in \((0,1)\). On the label set \([n]\) independently draw the following mutually independent Bernoulli tags:

- A dimer proposal \(D_i\) for interval \([i,i+1]\), for \(1\le i<n\), with probability \(a=q-2q^2\).
- A positive trimer proposal \(P_i\) for interval \([i,i+2]\), for \(1\le i\le n-2\), with probability \(b=q^2\).
- A negative trimer proposal \(N_i\) for interval \([i-2,i]\), for \(3\le i\le n\), with probability \(b=q^2\).

Tags whose intervals are not available are defined to be zero and are omitted from the collection of random bits. Positive and negative trimer proposals on the same interval are distinct independent tags. At each label \(i\) choose a distinct fixed real number \(\varepsilon_i\) in \((1/10,1/5)\). Define \(X_i\) to be \(i+2+\varepsilon_i\) if \(P_i=1\); otherwise \(i-2-\varepsilon_i\) if \(N_i=1\); otherwise \(i+1+\varepsilon_i\) if \(D_i=1\); otherwise \(i\). The priority is arbitrary and fixed. Scores at different labels use disjoint sets of Bernoulli variables, so are independent. Their supports have at most four points and are pairwise disjoint: an integer base value cannot equal a noninteger one, the positive fractional parts are distinct across labels, the negative fractional parts are also distinct, and the two fractional ranges are disjoint. Let \(S_{n,q}\in\mathcal A_n\) be their sorted ranking law.

Use the same tag variables to define a **greedy tiling** from right to left. When \(j\) labels remain available, consider all proposals whose interval *ends* at \(j\) and lies in that prefix. If at least one is active, choose one in a fixed priority, say trimer positive, trimer negative, dimer, and remove its interval. Output the pattern \(231\) on a positive trimer, \(312\) on a negative trimer, and \(21\) on a dimer. If none is active, place the monomer at \(j\) and remove it. Skipped tags at ends inside the removed block are ignored. Denote the greedy ranking by \(Y\).

The tags indexed by distinct right endpoints are disjoint independent families, because every tag has exactly one prescribed interval. Descending exploration therefore encounters unchanged independent endpoint tags whenever it reaches an endpoint, regardless of the choices made at strictly later endpoints. If \(j\ge3\), the conditional greedy choice probabilities under the specified priority are
\[
 h_{\rm T+}=b,\qquad h_{\rm T-}=(1-b)b,\qquad
 h_{\rm D}=(1-b)^2 a,\qquad
 h_{\rm M}=(1-b)^2(1-a).
 \tag{13}
\]
At \(j=2\) only the dimer is possible, of probability \(a\); at \(j=1\) the monomer is certain. Equations (12)–(13) show uniformly for \(j\ge3\)
\[
 |h_{\rm D}-g_{\rm D}(j)|=O(q^3),\quad
 |h_{\rm T\pm}-g_{\rm T\pm}(j)|=O(q^3),\quad
 |h_{\rm M}-g_{\rm M}(j)|=O(q^3).
 \tag{14}
\]
The conditional dimer probability error at \(j=2\) is \(O(q^2)\), and the other error is its negative. At \(j=1\) no error occurs.

### 5.1 Deterministic agreement between the greedy and score rankings

Define a good tag event \(\mathcal E\) by forbidding:

(i) three consecutive active dimer tags \(D_i,D_{i+1},D_{i+2}\);

(ii) any two distinct active proposals, at least one of which is a trimer, whose two intervals intersect.

We may more strongly forbid any two active proposals of the second kind whose intervals are adjacent as well (the distance between their integer endpoints is at most one). We adopt this stronger event \(\mathcal E\) for definiteness. Either condition ensures in particular that two tags attached to the same score cannot both be active, because their intervals both contain that score label; the only two tags of different types at one label involve a trimer.

On \(\mathcal E\), every active trimer is isolated, and it is selected by the greedy rule: no proposal with later right endpoint can consume any of its labels. It moves its first label from \(i\) to the score \(i+2+\varepsilon_i\) (positive), or its last label from \(i\) to \(i-2-\varepsilon_i\) (negative). Since the other labels in its interval have unshifted scores and the neighboring intervals contain no active proposal, sorting this interval yields exactly \(231\) or \(312\) respectively; it cannot intermix with exterior labels. More explicitly every score of a positive trimer is between its left label and its right label plus \(1/5\), and every score of a negative trimer lies between its left label minus \(1/5\) and its right label. All exterior blocks have labels at distance at least one beyond these endpoints; all their moved scores stay within their own label interval extended by at most \(1/5\) on either side. Thus no exterior interval crosses the trimer's sorted score range.

The dimer tags, away from these trimers, form runs of one or two consecutive start labels; no run can be longer because of (i). For a singleton run \(D_i=1\) the labels \([i,i+1]\) are read as \(i+1,i\) because \(X_i=i+1+\varepsilon_i\) and \(X_{i+1}=i+1\); the greedy rule selects that swap. For a run \(D_i=D_{i+1}=1\) the three scores on \([i,i+2]\) are
\[
 i+1+\varepsilon_i,\quad i+2+\varepsilon_{i+1},\quad i+2,
\]
so their sorted order is \(i,i+2,i+1\). The greedy rule selects \(D_{i+1}\), which excludes \(D_i\), and then places the monomer \(i\). Separate maximal dimer runs use disjoint intervals (starts of consecutive runs differ by at least two from the previous run's last start), and the scores within each of these intervals lie between its smallest label and its largest label plus \(1/5\). All remaining labels have score equal to their label. Consequently the ranked order concatenates the indicated individual orders without cross-interval intermixing. The greedy ranking is exactly the sorted score ranking on \(\mathcal E\).

There are \(O(n)\) forbidden events defining \(\mathcal E\): at most \(n\) consecutive triples, and a fixed finite number per trimer of other intervals intersecting or adjacent to it, since all intervals have length at most three and multiplicities at most two. Each such event has probability \(a^3=O(q^3)\) in (i), or \(ab=O(q^3)\), \(b^2=O(q^4)\) in (ii). Thus
\[
 \Pr(\mathcal E^c)\le C_1 n q^3
 \tag{15}
\]
by a union bound. We will need an improved positive lower bound on \(\Pr(\mathcal E)\) at critical scale, obtained in the next section.

## 6. A uniform overlap bound, including criticality

We first record the elementary positive-association inequality for independent Bernoulli variables: if \(f,g\) are nonnegative coordinatewise decreasing functions, then
\[
 \mathbb E(fg)\ge\mathbb E f\,\mathbb E g.
 \tag{16}
\]
For a single variable the assertion is \(p(1-p)(f(1)-f(0))(g(1)-g(0))\ge0\). Induct over the variables by conditioning on the last one; the conditional expectations of decreasing functions retain monotonicity in that last bit, so applying the single-variable inequality to them proves the induction. Applying (16) repeatedly to indicators of decreasing events gives the product lower bound for an intersection of any finite collection of such events.

The indicator of the complement of each forbidden event in (i)–(ii) is coordinatewise decreasing in the independent tag bits: activating further tags cannot eliminate a specific forbidden all-active pattern. Hence (16), the number of events, and their probability bounds give
\[
 \Pr(\mathcal E)\ge\prod_F(1-\Pr(F))
                    \ge\exp(-C_2 n q^3)
 \tag{17}
\]
for small enough \(q_0\). Here \(F\) runs over the individual forbidden events and we used \(\log(1-u)\ge-2u\) for \(0\le u\le1/2\). This controls the many possible local conflicts without claiming their independence.

It remains to couple the greedy tiling law with \(G_{n,q}\). We use a stepwise maximal coupling, with an explicit bound on its probability of success conditional on all the tags. As long as both tilings have agreed, they have the same remaining prefix \(j\). Their conditional distributions of the next tile are respectively \(h\) and \(g(j)\) from (11), (13). If the greedy tile is \(L\), the conditional probability that the good Mallows tile agrees can be taken to be
\[
 A_L(j)=\min(1,g_L(j)/h_L),
 \tag{18}
\]
where \(h_L>0\) for every possible greedy tile. This is the usual maximal coupling of two distributions: allocate common mass \(\min(g_L,h_L)\) to each diagonal, then allocate the two remaining disjoint residual distributions in any coupling. Sampling this kernel conditionally on the greedy tile and using fresh independent auxiliary randomness gives the probability (18). If a mismatch ever occurs, finish the good Mallows tiling with its correct transition probabilities independently, and keep the greedy tiling from its given tags. Before a mismatch, the untouched tags at smaller right endpoints remain independent of the common past; skipped endpoints are not exposed. Thus the produced good Mallows process has the exact law \(G_{n,q}\), not a distribution biased by a successful comparison event. This follows also by induction on the steps using the conditional coupling kernels. Conditional on the full tag configuration, the probability that all tiles match is exactly the product of (18) along the deterministic greedy path, since a success at a step leaves a smaller prefix and uses a fresh independent auxiliary random choice.

We bound that product. For \(j\ge3\), \(h_{\rm D}\ge c_0 q,\ h_{\rm T\pm}\ge c_0 q^2,\ h_{\rm M}\ge c_0\) for some fixed \(c_0>0\), by (13). Equations (12)–(14) therefore imply
\[
 A_{\rm D}(j)\ge e^{-C_3 q^2},\qquad
 A_{\rm T\pm}(j)\ge e^{-C_3 q},\qquad
 A_{\rm M}(j)\ge e^{-C_3 q^3}.
 \tag{19}
\]
For this implication use \(\min(1,g/h)\ge1-|g-h|/h\ge e^{-2|g-h|/h}\) after decreasing \(q_0\). At \(j=2\), importantly, \(g_{\rm D}(2)=q/(1+q)\ge a=q-2q^2=h_{\rm D}\) exactly; hence its matching probability is one. For a monomer at \(j=2\) the error bound \(O(q^2)\) and \(h_{\rm M}\ge c_0\) give \(A_{\rm M}(2)\ge e^{-C_3 q^2}\). A prefix of size two is encountered at most once. At size one the matching probability is one.

Let \(K_{\rm D}\) denote the total number of active dimer tags on all labels, and \(K_{\rm T}\) the total number of active trimer tags of either type. These counts include even ignored or conflicting proposals. The number of selected tiles of the respective types is never larger than these counts. There are at most \(n\) monomers. Thus for every tag configuration,
\[
 \Pr(Y=\text{good Mallows tiling}\mid\text{all tags})
 \ \ge\
 \exp\{-C_4(nq^3+q^2+q^2 K_{\rm D}+qK_{\rm T})\}.
 \tag{20}
\]
Here equality on the left refers to successful matching of all tiles along the constructed coupling; uniqueness of the tiling by its factors implies the same ranked permutation upon success. The bound did not condition on \(\mathcal E\).

Since the function \(\exp\{-C_4(q^2 K_{\rm D}+q K_{\rm T})\}\) and the indicator of \(\mathcal E\) are both decreasing in the tag bits, (16) gives
\[
 \mathbb E[{\bf1}_{\mathcal E}\exp\{-C_4(q^2 K_{\rm D}+q K_{\rm T})\}]
 \ge \Pr(\mathcal E)\,
      \mathbb E[\exp\{-C_4(q^2 K_{\rm D}+q K_{\rm T})\}].
 \tag{21}
\]
By independence of the tags, the expectation on the right is
\[
 (1-a+a e^{-C_4 q^2})^{n-1}
 (1-b+b e^{-C_4 q})^{2(n-2)_+}
 \ \ge\ \exp(-C_5 nq^3).
 \tag{22}
\]
For \(n=1\) the first exponent is zero; here \((x)_+=\max(x,0)\). The inequality uses \(a=O(q), b=q^2,\ 1-e^{-t}\le t\) for \(t\ge0\), and again \(\log(1-u)\ge-2u\). Combining (17), (20), (21), (22) gives
\[
 \Pr(\mathcal E\ \text{and greedy-good Mallows matching})
 \ge \exp\{-C_6(nq^3+q^2)\}.
 \tag{23}
\]
On \(\mathcal E\) the sorted score ranking equals \(Y\) by §5.1. Therefore (23) is a lower bound on the agreement probability of a coupling of \(S_{n,q}\) and \(G_{n,q}\). In particular their TV distance is at most one minus the right hand side of (23). The two dependent events were not treated as independent: (20) is conditional on all tags, and (21) is a justified monotonicity argument on the product Bernoulli space.

Finally \(M_{n,q}\) is a mixture of \(G_{n,q}\) with the bad-factor conditional law, with good mass \(\theta=T_n/Z_n(q)\). Extend the coupling just constructed by keeping its good Mallows output with independent probability \(\theta\) and otherwise drawing a sample of the bad-factor conditional law using fresh randomness. When \(\theta=1\) simply keep the output. The resulting marginal is exactly \(M_{n,q}\). The agreement probability with the independent-score ranking is at least \(\theta\) times (23), since this mixture coin is independent. Equation (10) gives
\[
 \|M_{n,q}-S_{n,q}\|_{\rm TV}
 \le 1-\exp\{-C(nq^3+q^2)\}.
\]
This proves the upper bound in (2), including the critical compact-window statement.

## 7. Consequences, interpretation and scope

The two bounds in (2) give the stated limiting regimes directly, since \(\lfloor n/4\rfloor/n\to1/4\). If \(d_n(q_n)\to0\), the lower bound forces \(nq_n^3\to0\); conversely the upper bound implies zero distance in that limit. If \(d_n(q_n)\to1\) while \(nq_n^3\) did not tend to infinity, some subsequence would have bounded \(nq_n^3\), on which the upper bound remains uniformly below one; this is impossible. Conversely divergence forces the distance to one by the lower bound. And if \(nq_n^3\) is bounded above and bounded away from zero, the lower and upper bounds keep the distance uniformly in the interior. No assertion of convergence to any particular critical-window value is required, and we do not claim one.

This mechanism identifies a sharp distinction between exact nonrepresentability and approximate representability: even though Turvey's obstruction applies at every positive \(q\ne1\) for \(n\ge4\), the strongly biased joint ranking law is approximable by independent four-point scores precisely when \(nq^3\to0\). The threshold is determined by rare configurations with three inversions, not merely by the first occurrence of adjacent swaps (scale \(nq\)) or two-inversion blocks (scale \(nq^2\)). Positive and negative trimer tags allow the independent-score construction to reproduce both two-inversion indecomposable block orientations; the right-to-left rule also correctly handles the cheaper two-consecutive-dimer conflict without treating it as a rare error.

The prior exact covariance and nonexistence statement are due to Turvey and Segev, and the latter explicitly includes fixed-priority ties. The classical independence and regeneration properties are also explicitly credited. The new statements are the positive three-item boundary construction, the quantitative strong separation from the whole independent-ranking class, and the matching strong-bias scale with positive overlap at its critical window. We do not claim an exact optimal score law, sharp constants \(c,C\), universality across generalized Mallows weights, any result for mixed ranking models or arbitrary dependent scores, nor any near-uniform approximation threshold. All comparisons concern probability distributions on the entire ranked permutation, not just pairwise marginals or menu choice probabilities.

### References and scoped source screen

[1] L. Turvey, *Permutations from ranking independent random variables*, October 8, 2026, arXiv:2610.11895v1, primary https://arxiv.org/html/2610.11895v1, Theorem 1.2, §5 exact covariance and §6 distinct open questions. The source explicitly credits Ed Crane's independent-Mallows question.

[2] D. Segev, *Assortment Optimization under the Mallows Model: Independent-Utility Choice Equivalence and Its Algorithmic Implications*, arXiv:2610.14329v1, primary https://arxiv.org/html/2610.14329v1 . Theorem 2.1 and Eq. (2) give the same exact nonexistence and covariance, and Theorem 3.1 gives independent menu-choice equivalence. Menu-choice equivalence concerns all offered-menu choice probabilities rather than complete ranking distributions. In particular the general phenomenon of independent utilities at the choice level is prior and not challenged here.

[3] H. Crane and S. DeSalvo, *Pattern avoidance for random permutations*, Discrete Mathematics & Theoretical Computer Science (2018), direct author article https://dmtcs.episciences.org/articles/3213/download , Lemmas 5.2–5.3, homogeneity and weak dissociation for Mallows permutations. Their consecutive-pattern Poisson approximations and rare pattern examples are adjacent prior, not a claim that the disjoint-block property or rare-pattern scaling is new.

[4] J. Pitman and W. Tang, *Regenerative random permutations of integers*, Ann. Probab. 47 (2019), DOI https://doi.org/10.1214/18-AOP1286 , https://arxiv.org/abs/1704.01166, especially the Mallows geometric specialization. W. Tang, *Mallows ranking models: maximum likelihood estimate and regeneration*, ICML 2019, https://proceedings.mlr.press/v97/tang19a.html, also develops the regenerative relation. The finite direct-sum and inversion weighting mechanisms are classical; our use of an independent-score tag construction and the exact small-tilt overlap comparison is distinct.

[5] Z. He, *Independent utilities for Mallows rankings and lists with one focal alternative*, WRS-P013244-v1, December 27, 2026, https://worldresearchstate.com/research/papers/WRS-P013244/v/1/paper.pdf , actual abstract and §2: independent utilities for one-focal-weight generalized Mallows laws and menu choice. This is not ordinary all-pairs-weighted Mallows ranking approximation. His WRS-P002533-v1, *Exact bounded-support dimension of independent ranking laws*, directly targets a different Turvey §6 question; we claim no bounded-support dimension result.

Our preliminary source screen searched current and historical combinations of independent ranking laws, Mallows ranking approximation, total variation, strongly biased Mallows, Turvey, Crane, Segev, independent scores, and independent random utility. It found the exact nonexistence theorem, choice-level representation, regenerative and pattern-counting antecedents noted above, but no matching full-ranking approximation threshold or uniform overlap theorem. The raw WRS index (14,045 entries) returned the two adjacent results in [5], ordinary Mallows trees/cycles/pattern/secretary papers, and an older full-dimension result; the raw AIRR index (5,021 entries) returned a Fisher-information Mallows paper, not this claim. The specific WRS-P013244 and WRS-P002533 manuscripts were read directly. Broad search in the user's own repository for Mallows ranking laws and independent variables with Turvey yielded no match. Independent exact cold mathematical review passed; the final scoped current-priority gate is separately recorded.

## Reproducible finite diagnostic

The companion `Turvey-Crane-MallowsIndependentRankings-Diagnostic-20270101.py` independently enumerates every good tag configuration through eight labels, checks exact rational covariance and tiling ratios, enumerates finite good Mallows block partitions, and checks the three-item construction by exact arithmetic in the quadratic field of its parameter. These finite checks do not replace the uniform proofs. Python replay, exit status zero:

```
PASS good_tag_patterns=294 covariance=8 tiling_ratios=392 small_tiling_partitions=28 three_item_algebraic=12
```

