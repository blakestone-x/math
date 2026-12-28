# Multinomial additive spectra: logarithmic Sidon/defect laws and superpolynomial multiplicity, collision profiles beyond all source polynomial scales

Two independent mathematical/source audits passed, 28 December 2026 UTC. Uses Huber's explicit prime-splitting construction and Rossi's later counting theorem. Historical priority and external review remain provisional.

## 1. Exact source and scopes

Felix Huber, *Large Sidon Subsets and Pair-Sum Multiplicities of Distinct Multinomial Coefficients*, arXiv:2608.02667v2, 6 August 2026, https://arxiv.org/html/2608.02667v2 . The source uses
\[
\mathcal M_n=\{n!/\prod b_i!:\ b_i>0,\ \sum b_i=n\},\quad M(n)=|\mathcal M_n|,
\]
uniform distinct values, not ordered compositions. Its Sidon sets require all unordered two-element sums, with equal summands allowed, to be distinct. Write $s(n)$ for the maximum size, $r_n(t)=|\{x\le y:\ x,y\in\mathcal M_n,\ x+y=t\}|$, $C(n)=\sum_t(r_n(t)-1)_+$, $D(n)=|\{t:r_n(t)\ge2\}|$, $\mu(n)=\max_t r_n(t)$, $T(n,k)=|\{t:r_n(t)\ge k\}|$. Its §14.4 Q14.1 asks magnitude of $s(n)$ and whether the source's Theorem1.1 scale is optimal; Q14.2 asks whether $s(n)=O(n^K)$ for some fixed $K>0$; Q14.4 asks order of $M(n)-s(n)$. §14.5 Q14.6 asks orders and sharpness of polynomial lower scales of $C,D,\mu$; Q14.7 asks if normalized $C/(n^2\log n)$ and $D/(n^{3/2}\sqrt{\log n})$ have a limit or finite positive limsup; Q14.8 asks upper shape of normalized $T(n,k)$ and sharpness of polynomial lower envelope. Q14.9 asks additive energy growth, and Q14.10–11 concern fixed-arity counts and primitive identities. We distinguish exact questions answered from only logarithmic or negative-scale statements.

In December 2026, Giovanni Rossi, *The Asymptotic Order of the Number of Distinct Multinomial Coefficients*, Hexagon 2612.00750v1, https://hexagonmath.org/pdf/2612.00750v1 , Theorem1 gives $\log M(n)=\Theta(Y_n)$ with $Y_n=\sqrt{n/\log n}$. This is a mandatory exact prior. Huber's own Proposition5.6 already implies a stretched-exponential Sidon lower bound, so no novel first proof of Q14.2, and we credit the exact older bound explicitly. The new source-specific quantitative claims concern the defect and multiplicity-profile amplification, including a uniform superpolynomial maximum multiplicity.

## 2. Statements

**A (prior-derived Sidon clarification).** $\log s(n)=\Theta(Y_n)$, since Huber's own Prop5.6 implies $\liminf\log s(n)/Y_n\ge \pi/\sqrt3$ and Rossi gives the upper bound. In particular Q14.2 is answered negatively by a theorem already inside Huber's source. It is not a new historical resolution. The more precise ordinary magnitude of $s(n)$ beyond logarithmic order is not determined.

**B (defect, collision count, and complete negative answer to finite normalized limits).** For every $n\ge5$,
\[
 D(n)\ge M(n-5),\quad C(n)\ge D(n),\quad
 M(n)-s(n)\ge M(n-5)/9,
 \qquad M(n-5)\ge n^{-5}M(n).
\]
Consequently
\[
\log(M(n)-s(n))=\log M(n)+O(\log n),\quad
\log C(n)=\Theta(Y_n),\quad \log D(n)=\Theta(Y_n).
\]
In particular both normalized ratios in Q14.7 diverge to $+\infty$ (indeed stretched-exponentially in their logarithms). The polynomial scales proposed in Q14.6 for $C,D$ are not correct. The ordinary multiplicative asymptotic formulas for the defect and $C,D$ are not asserted; only the precise logarithmic defect relation and two-sided logarithmic growth.

**C (new superpolynomial maximum multiplicity).** There is an absolute $c>0$ such that all sufficiently large $n$ satisfy
\[
\log\mu(n)\ge c\,\frac{n^{1/4}}{(\log n)^{3/4}}.
\]
Thus the $\sqrt{n\log n}$ lower scale from Huber Theorem1.4 is not the true order; in particular $\mu(n)$ grows faster than every fixed power of $n$. The universal upper bound $\mu(n)\le M(n)$ gives $\log\mu(n)=O(Y_n)$, leaving a gap in logarithmic order.

**D (profile amplification).** There exist absolute $c_1,c_2>0$ such that for all sufficiently large $n$ and every integer $2\le k\le\exp(c_1 n^{1/4}/(\log n)^{3/4})$,
\[
T(n,k)\ge\exp(c_2Y_n).
\]
Consequently for every sequence $k_n\ge2$ with $k_n/\sqrt{n\log n}$ tending to any finite nonnegative real value, $T(n,k_n)/(n^{3/2}\sqrt{\log n})\to+\infty$. Hence Q14.8 has no finite upper normalized limit shape on that scale, and the polynomial lower envelope is not of the true order. This applies even for sequences with much larger multiplicities than the original scaling. It is not a determination of the correct new profile scale, nor a statement for arbitrarily large $k$.

The elementary energy bounds $M(n)^2\le E^+(\mathcal M_n)\le M(n)^3$ for ordered quadruple energy thus also give $\log E^+=\Theta(Y_n)$ via Rossi, but not a new Q14.9 exact-order answer. No assertion on Q14.3, Q14.5, Q14.10–11 or finite enumeration.

## 3. Exact product embedding and prior-derived Sidon order

Huber Prop2.1 proves
\[
\binom nr \mathcal M_r\,\mathcal M_{n-r}\subseteq\mathcal M_n
\]
by concatenating denominator partitions. For endpoints use $\mathcal M_0=\{1\}$ if needed. This inclusion is used below without any new claim for it.

Huber Prop5.6 directly proves $\liminf_{n\to\infty}\log b(n)/Y_n\ge\pi/\sqrt3$ for *strongly* Sidon size $b(n)\le s(n)$. Its prior inputs include Abbott's general $\Omega(\sqrt M)$ extraction, strengthened by Bailleul–Riblet, and classical prime-partition logarithmic growth. This is already much stronger than the displayed abstract/later Theorem1.1 lower bound and directly rules out fixed polynomial upper bounds. Combining it with Rossi count upper gives A, as a source-prior-derived conclusion. No first Sidon-scale claim.

## 4. Fixed collision gadget and many overlapping scaled copies

At order 5 the three values $10,20,30$ are in $\mathcal M_5$ by the respective denominator partitions $(3,2)$, $(3,1,1)$, $(2,2,1)$. Their relation $10+30=20+20$ has distinct unordered pairs. Equivalently Huber's general AP construction Prop6.1 with $q=3$ gives $N(3)=2+3=5$.

For every $b\in\mathcal M_{n-5}$, let $\lambda_b=10\binom n5 b$. The product embedding puts $\lambda_b\{1,2,3\}$ in $\mathcal M_n$, so the sum $4\lambda_b$ is multiply represented. It is distinct for every distinct $b$. Therefore $D(n)\ge M(n-5)$; $C(n)\ge D(n)$ directly.

For defect, the scaled triples need not be wholly disjoint. A fixed scaled triple with index $b$ intersects a scaled triple of another index $b'$ only if $u\lambda_b=v\lambda_{b'}$ for some $u,v\in\{1,2,3\}$, which forces $b'=(u/v)b$. There are at most nine candidates, including $b$, whether or not repeated or in $\mathcal M_{n-5}$. Greedily choose a triple and remove all indices intersecting it. This retains at least $M(n-5)/9$ pairwise disjoint triples. A Sidon subset must omit at least one vertex from each triple, proving the defect bound. This does not require the wide scale separation or slowly increasing number of copies used in Huber's original result.

To compare the neighboring budgets without any smooth-asymptotic premise, use denominator spectra $U_n$ from Rossi. For each product $D\in U_n$, choose a representing partition and successively decrement a positive part by 1 five times, deleting any resulting zero (its factorial contributes1), each step changing the current product by dividing by an integer $\le n$. Intermediate budget remains nonnegative since $n\ge5$. We obtain
\[
D=D'\,a_1a_2a_3a_4a_5,\qquad D'\in U_{n-5},\quad 1\le a_i\le n .
\]
There are at most $M(n-5)n^5$ possible right-hand products; multiple representations only reduce count. Thus $M(n)\le n^5M(n-5)$ exactly. Combined with previous inequalities and the upper bound $M(n)-s(n)\le M(n)$, this proves
\[
\log M(n)-5\log n-\log9\le\log(M(n)-s(n))\le \log M(n).
\]
For $C,D$ the trivial upper bound $\binom{M(n)+1}{2}$ and Rossi's two-sided logarithmic estimate complete B, including both divergence assertions.

## 5. Squarefree subcube and stretched-exponential maximum multiplicity

This is a different use of Huber's exact prime-splitting mechanism, Prop6.1. Choose $y=a\sqrt{n\log n}$ for some sufficiently small fixed absolute $a>0$, let $\mathcal P=\{p\le y:p\text{ prime}\}$, and $d=|\mathcal P|$. By Chebyshev's elementary two-sided estimates, as in Rossi's Theorem1 lower bound, $\sum_{p\in\mathcal P}p\le y\pi(y)\le n$ for all sufficiently large $n$ and $d\ge c y/\log y$. All such primes may therefore be parts of a single partition of $n$, one each, with remaining mass padded by 1. Its multinomial value is the positive integer $\lambda=n!/\prod_{p\in\mathcal P}p!$. For any subset $S\subseteq\mathcal P$, splitting each part $p\in S$ into $p-1$ and 1 (both positive including $p=2$) keeps the budget unchanged and divides the denominator by $\prod_{p\in S}p$. Consequently
\[
\lambda\left\{\prod_{p\in S}p:S\subseteq\mathcal P\right\}\subseteq\mathcal M_n. \tag{1}
\]
Huber's Prop6.1 already gives this entire exponent box with repetitions; we use only the squarefree subset and do not claim (1) as a novel embedding. His application restricted it to the AP of all integers up to $q$; ours instead chooses a large dense subset of bounded multiplicative degree.

Take $h=\lfloor d/(2\sqrt y)\rfloor$, which tends to infinity and satisfies $h\ge c'\sqrt y/\log y$ for all sufficiently large $n$. Let
\[
 A=\left\{\prod_{p\in S}p:|S|=h\right\}.
\]
Unique prime factorization gives $|A|=\binom dh\ge(d/h)^h\ge (2\sqrt y)^h$, and every element is a positive integer $\le y^h$. The binomial estimate follows factor by factor from $(d-i)/(h-i)\ge d/h$. There are at least $|A|^2/2$ unordered pairs with replacement and at most $2y^h$ possible integer sums. Hence the pigeonhole principle gives a single sum $t$ with
\[
r_A(t)\ge \frac{|A|^2}{4y^h}\ge 4^{h-1}.
\]
Multiplying by $\lambda$ is injective and preserves every distinct unordered pair representation, so by (1) $\mu(n)\ge4^{h-1}$. Using $y=a\sqrt{n\log n}$,
\[
\frac{\sqrt y}{\log y}\asymp\frac{n^{1/4}}{(\log n)^{3/4}},
\]
which yields C. No rough probabilistic independence, distributional hypothesis, or unproved smooth-number estimate is used. The much smaller old lower bound $\frac12\sqrt{n\log n}$ is not sharp.

Finally take $r=\lfloor n/2\rfloor$ and a sum $t_r$ with $\mu(r)$ unordered representations. For every $b\in\mathcal M_{n-r}$, the embedding into $\mathcal M_n$ via multiplication by $\binom nr b$ transfers all $\mu(r)$ distinct pairs to the distinct sum $\binom nr b\,t_r$. Since $t_r>0$, these sum values are distinct across $b$, irrespective of overlaps among the copies in $\mathcal M_n$. Thus
\[
T(n,k)\ge M(n-r)\quad (2\le k\le\mu(r)).
\]
By Rossi's lower estimate $\log M(n-r)\ge c_2Y_n$, and C gives $\mu(r)\ge\exp(c_1 n^{1/4}/(\log n)^{3/4})$ for a possibly smaller constant. This proves D exactly, including all finite $\alpha$ normalized profile divergences. It does not settle the true order of $\mu$ or full $T(n,k)$ at the newly relevant stretched-exponential scales.

## 6. Prior discipline

Primary Huber v2 §§5.2,6,14.4–14.5 verified directly; Rossi December counting Theorem1 explicitly credited. AKZ original 2006 prime factorial argument, Huber Prop2.1 and Prop6.1 and classical Sidon/prime partition estimates explicitly not claimed novel. Direct current internal code search exact Huber source ID 2608.02667 returned zero. Direct WRS 13,749 papers/13,943 versions: source ID 2608.02667 zero; Huber multinomial Sidon zero; multinomial pair sum 18 indexed matches all unrelated titles. Diderot330 search Sidon found unrelated (4,5)-set questions and binary Sidon batch; multinomial coefficients previously returned unrelated spectral entropy only. Conventional searches Huber/source title and exponential multiplicity returned the actual current source and OEIS A398233/A398238/A398263/A398265 source formulas, not these amplification statements. Priority remains provisional. Do not claim independent first resolution of Q14.2 (already directly Prop5.6) or complete sharp ordinary orders of Q14.1/4/6/9. Exact Q14.7 negative finite-limit and Q14.8 no finite profile on original scaling, logarithmic defect, and superpolynomial maximum multiplicity are the new proposed consequences. External expert review pending.

[Classical S-unit method attribution](Prior-SUnit-Attribution.md) · [Hypercube audit](Audit-Hypercube.md) · [Probability audit](Audit-Probability.md).
