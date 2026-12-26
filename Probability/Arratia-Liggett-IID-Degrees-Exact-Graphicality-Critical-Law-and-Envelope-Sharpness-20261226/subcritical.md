# Sharpness of Arratia–Liggett's subcritical logarithmic tail condition: oscillation under every diverging relaxation

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `4cf8a07f06c958f1de2e8f8385ff73c6897ffb19e446681eabb4d493312edb57`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

Candidate companion to Arratia–Liggett, *How likely is an i.i.d. degree sequence to be graphical?*, Ann Appl Prob 15 (2005)652–670, DOI10.1214/105051604000000693, arXiv:math/0504096, https://arxiv.org/pdf/math/0504096, original theorem(d) p4 and condition(1.5): mixed-parity D with finite mean OR sup_n n(log n)P(D≥n)<∞ has limiting graphicality 1/2. We show the bounded-log-tail condition cannot universally be relaxed even by an arbitrarily slowly diverging multiplicative envelope, while retaining the lighter-than-critical nF(n)→0 assumption. This is distinct from previous exact all-critical c>0 theorem and critical nonconvergence example. Source sufficient theorem is valid and credited; no accepted erratum or external priority claim. Ordinary source/title graphicality searches found only original and later summaries. Two independent cold mathematical reviews passed.

## Theorem

For any function g:[1,∞)→(0,∞) with g(t)→∞, there exists a mixed-parity positive integer-valued D with survival F(t)=P(D≥t) such that, as integer t→∞,
 tF(t)→0,qquad t log(t) F(t)≤g(t)	ext{ eventually},
but the probabilities that n iid D-valued degrees are graphical satisfy
 liminf_{n→∞} P(graphical)=0,qquad limsup_{n→∞}P(graphical)=1/2.
In particular arbitrarily slow diverging relaxations of source (1.5) fail as a sufficient tail-bound criterion.

## 1. Construct a valid decreasing integer survival

Use real t≥e and write x=log t≥1. Fix increasing heights h_k≥k²(1+Σ_{i<k}h_i), recursively, independent of later length choices. Choose L_k≥2 with L_{k+1}>10 L_k and L_k arbitrarily large to ensure all conditions below:
 (i) h_k/L_k≤2^-k and h_k e^{-L_k/2}≤2^-k;
 (ii) g(t)≥4(h_k+2) for every t≥exp(L_k/2) (possible by divergent g);
 (iii) for k≥2, exp(4 L_{k-1})h_k/(L_k exp(L_k))≤2^-k.
These conditions can be imposed inductively, since h_k finite fixed before L_k. Strict increases may be enlarged as needed; no monotonicity of g assumed.

Define the kth nonnegative nonincreasing tail component
 f_k(t)=
  h_k/(L_k exp(L_k)), e≤t≤exp(L_k);
  h_k/(t log t), exp(L_k)<t≤exp(2L_k);
  0, t>exp(2L_k).
The value agrees at start; the downward jump at end is allowed. Let f_0(t)=1/[t(1+log t)^2] be strictly decreasing positive with finite integral. For real t≥e set f(t)=f_0(t)+Σ_k f_k(t). The series finite at each t by conditions (i),(iii) (indeed f_k≤2^-k e^-L_k), nonincreasing, strictly decreasing from f_0. On integers define F(1)=F(2)=1, F(t)=min(1,f(t)) for integers t≥3. This is survival of a positive integer law because it is nonincreasing and tends to zero (next paragraph). Eventual strict decrease gives positive mass at each sufficiently large integer, hence mixed parity.

The tail and envelope estimates: x t f_0(t)=x/(1+x)^2≤1. If x<L_k/2 then x t f_k(t)=h_k(x/L_k)e^{x−L_k}≤h_k e^{-L_k/2}≤2^-k. If x>2L_k term zero. The intervals [L_k/2,2L_k] disjoint by L growth, so at most one k has x in such interval. Its x t f_k(t)≤h_k (before or during pulse), and g(e^x)≥4(h_k+2) by (ii). All other terms total≤1, so x t f(t)≤g(e^x) there. If no such k, total≤2 and g(e^x)≥2 eventually. Also t f(t)→0: the baseline tends to zero; possible active k in [L_k/2,2L_k] has t f_k≤h_k/L_k (since before start exponent≤1 and during x≥L_k); k→∞ with x. Remaining future terms have x t f_k≤2^-k and hence t f_k≤1/x total. Thus tF(t)→0 and clamp inactive eventually.

Useful bound for future pulses: if t≤exp(4L_k), every i>k is in its constant prefix, and
 exp(4L_k) Σ_{i>k} f_i(t)
 =exp(4L_k) Σ_{i>k} h_i/(L_i exp(L_i))
 ≤Σ_{i>k}2^-i≤2^-k
by (iii) and L monotonicity. Each pulse's total sum over integer t≥3 is O(h_k) with a universal constant: its constant prefix contributes≤h_k/L_k, pulse band sum h_k Σ [1/(t log t)]≤h_k(log2+O(e^-L_k/L_k)), by integral comparison. Baseline sum finite.

## 2. Large pulses force nongraphicality

Take n_k=floor exp(2L_k), j_k=floor exp(L_k), T_k=ceil exp(L_k); suppress subscripts. Let D_i iid with survival F, sorted M_n(i), and N_n(t)=# {i:D_i≥t}. Exact identity Σ_{i≤j}M_n(i)=Σ_{t≥1} min(j,N_n(t)). By tF(t)→0, E N_n(T)/j=nF(T)/j=o(1) since n≈exp(2L), j≈T≈exp(L). Markov gives P(N_n(T)>j)=o(1); on the complementary event all counts t≥T are ≤j, so
 n^-1 Σ_{i≤j}M_n(i)≥n^-1 Σ_{T≤t≤n}N_n(t).
The right side differs from Σ_{T≤t≤n} F(t) by o_P(1): using triangle expectation and binomial variance, expected absolute difference ≤n^-1/2 Σ_{T≤t≤n} √F(t)≤2 sqrt(sup_{t≥T} tF(t))→0 (up to harmless constant). For all large t clamp inactive and F≥f_k, hence
 Σ_{T≤t≤n}F(t) ≥ h_k Σ_{T≤t≤n}1/(t log t)=h_k log2+o(1).
Last error O(h_k/(T log T))→0 by (i); endpoint rounding harmless.

In the Erdős–Gallai inequality at j, the normalized right side is bounded by
 j²/n + n^-1 Σ_{i=1}^n min(j,D_i).
The first ≤1+o(1). The second differs from m_j=Σ_{t≤j}F(t) by o_P(1): from F(t)≤C/t for all t, E[min(j,D)^2]=Σ_{t≤j}(2t−1)F(t)≤2Cj, so variance of sample average O(j/n)→0. By the pulse bounds, m_j≤C_0+C_1Σ_{i<k}h_i+h_k/L_k+2^-k (the initial t=1,2 and baseline contribute fixed C_0; current component only constant prefix and future prefixes total ≤2^-k). Because h_k dominates previous total by factor k², h_k log2−m_j−1→∞. Therefore with probability→1 this particular EG inequality fails. Thus P(graphical at n_k)→0, irrespective of parity.

## 3. Long quiet gaps restore graphicality except parity

Take m_k=floor exp(4 L_k) and write n=m_k. Fix η=1/8 and T=ceil(η√n). The sum Σ_{T≤t≤n}F(t)→0: baseline tail sum tends zero by integrability, pulses i<k have support ending before T eventually by L growth; pulse k contributes only its terminal portion from approximately η exp(2L_k) to exp(2L_k), with integral bound O(h_k |log η|/L_k) plus vanishing rounding, hence tends zero by (i). All future prefixes contribute ≤2^-k by the bound in §1.

The Durfee rank L_n=max{j≤n:M_n(j)≥j} satisfies L_n≤floor√n with probability→1, since P(L_n≥floor√n+1)≤nF(floor√n+1)/(floor√n+1)→0 using tF(t)→0. Also P(max_i D_i>n)≤n F(n)→0. On this latter event, for every j≤floor√n, the exact count identity gives
 n^-1Σ_{i≤j}M_n(i) ≤ j(T−1)/n+n^-1Σ_{T≤t≤n}N_n(t)
 ≤η+o(1)+n^-1Σ_{T≤t≤n}N_n(t).
The final random nonnegative sum has expectation Σ_{T≤t≤n}F(t)→0, hence o_P(1) by Markov. Simultaneously all these top sums/n are therefore ≤1/2 with probability→1. For each j≤L_n, the normalized EG right side equals n^-1Σ_i min(j,D_i)−j/n≥1−j/n, because all degrees≥1. On L_n≤√n it is >1/2 for large n. Beyond L_n the right-minus-left margin increases: its increment at j→j+1 is 2j−2M_n(j+1)≥0 since M_n(j+1)≤j. Thus all EG inequalities hold with probability→1. The probability total degree even tends to1/2 because mixed parity gives |χ|<1. Graphicality is exactly EG plus parity, so P(graphical at m_k)→1/2. Upper bound P(graphical)≤P(even total)→1/2 holds for all n; lower bound zero. This completes the sharp oscillation.

Scope: valid positive integer iid degrees only, no conditioning to a random simple graph or finite mean assertion. The source condition (1.5) remains sufficient; this shows its bounded envelope is optimal as a universal condition in the stated sense. No claim every lighter-than-critical tail oscillates.