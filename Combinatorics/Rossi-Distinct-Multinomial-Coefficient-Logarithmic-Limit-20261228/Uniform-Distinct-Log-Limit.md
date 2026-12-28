# Complete candidate answer to Rossi §8 Question 3: concentration at one half for uniformly distinct multinomial coefficients

28 December 2026 UTC. Two independent mathematical/source audits passed; historical priority and external review remain provisional. This proof relies explicitly on Rossi's new counting upper bound, rather than claiming a new asymptotic for the number of distinct values.

## 1. Primary source and statement

Giovanni Rossi, *The Asymptotic Order of the Number of Distinct Multinomial Coefficients*, Hexagon 2612.00750v1, dated 7 December 2026, published 8 December 2026, https://hexagonmath.org/2612.00750v1 and https://hexagonmath.org/pdf/2612.00750v1 . Theorem 1 establishes the logarithmic growth order $\log M(n)=\Theta(\sqrt{n/\log n})$, where $M(n)$ counts the distinct multinomial values with unrestricted number of positive lower entries. Theorem 2 establishes the same order for the rank-constrained factorial-product spectrum. Both theorems are explicitly credited and used below. Section 8, Question 3, physical p.8 (PDF page index 7), asks for the weak limit, if it exists, of the uniform distribution of $\log(m)/\log(n!)$ where $m$ ranges once over the distinct multinomial coefficients with upper entry $n$. Their cardinality/density estimates do not give this law.

Define
\[
U_n=\left\{\prod_{i=1}^k b_i!:\; b_i\in\mathbb Z_{>0},\ \sum_i b_i=n\right\},\quad M(n)=|U_n|,\quad U_0=\{1\}.
\]
Writing $\mathcal M_n=\{n!/D:D\in U_n\}$ gives a bijection, so uniformity on distinct values in either set corresponds exactly. Put $Y_n=\sqrt{n/\log n}$ for $n\ge3$.

**Theorem A (full source Q3, plus exponential concentration).** Let $D_n$ be uniform on $U_n$ and $m_n=n!/D_n$ uniform on $\mathcal M_n$. Then
\[
\frac{\log D_n}{\log(n!)}\longrightarrow\frac12,\qquad
\frac{\log m_n}{\log(n!)}\longrightarrow\frac12
\quad\text{in probability.}
\]
More precisely, for every fixed $\zeta>0$ there are $c_\zeta>0,N_\zeta$ such that for all $n\ge N_\zeta$,
\[
\mathbb P\!\left(\left|\frac{\log m_n}{\log(n!)}-\frac12\right|\ge\zeta\right)
\le \exp(-c_\zeta Y_n).
\]
Thus the answer to the literal weak-limit question is the unit point mass $\delta_{1/2}$, not a continuous or uniform distribution on $[0,1]$. In fact the convergence holds in every finite positive absolute moment, by boundedness. For any joint coupling across $n$ of the uniform distinct laws it holds almost surely, by summability and the first Borel–Cantelli lemma. No cross-$n$ independence is needed.

The stronger underlying structural statement concerns *all* representations, not merely one canonical partition.

**Theorem B.** For every fixed $\epsilon,\delta\in(0,1)$ with $\delta<1/2$, except for at most an $\exp(-c_{\epsilon,\delta}Y_n)$ fraction of the products in $U_n$, **every** positive-integer partition $(b_i)$ of $n$ that represents that product has
\[
\sum_{\{i:\ b_i<n^{1/2-\delta}\ {\rm or}\ b_i>n^{1/2+\delta}\}} b_i<\epsilon n.
\]
The exponents on this size window are fixed, and no limiting distribution of the finer rescaled part sizes is asserted.

The key new step is a strict multiplicative expansion of the factorial-product spectrum under a fixed fractional increase of budget. The exact leading constant in Rossi's counting theorem remains unknown and is not assumed.

## 2. Expansion by arithmetic independent cubes

We first give a simple lattice-set inequality. For any nonempty finite $A\subseteq\mathbb Z^d$, $d\ge1$, write $B_d=\{0,1\}^d$. Then
\[
 |A+B_d|^{1/d}\ge |A|^{1/d}+1. \tag{1}
\]
Indeed set $C=A+[0,1]^d$. The unit cubes indexed by distinct lattice vectors have disjoint interiors, hence $\operatorname{vol}_d(C)=|A|$. Moreover
\[
 C+[0,1]^d=A+[0,2]^d=(A+B_d)+[0,1]^d.
\]
The first equality is ordinary Minkowski sum; the second is the exact covering of $[0,2]^d$ by the $2^d$ integer translates of $[0,1]^d$. Thus the left volume is $|A+B_d|$. The classical Brunn–Minkowski inequality for compact measurable sets of positive volume gives (1). No convexity of $C$ or $A$ is assumed.

Fix $\epsilon\in(0,1)$ and $k_n=\lfloor(1-\epsilon)n\rfloor$. Put $X_n=\sqrt{n\log n}$ so $Y_n=X_n/\log n$. By the elementary two-sided Chebyshev prime estimates, there exists a constant $a=a(\epsilon)>0$ small enough that for all sufficiently large $n$ the set $\mathcal P_n$ of odd primes up to $aX_n$ has
\[
 d_n=|\mathcal P_n|\ge c_0(\epsilon)Y_n,\qquad \sum_{p\in\mathcal P_n}p\le n-k_n .
\]
For clarity, the second inequality follows from $\sum_{p\le aX_n}p\le aX_n\pi(aX_n)\le C a^2 n\log n/\log(aX_n)$, eventually at most $3Ca^2n$; choose $3Ca^2<\epsilon$. The first follows from $\pi(aX_n)\ge c aX_n/\log(aX_n)$ with at most one prime excluded. No prime number theorem needed.

Consider the multiplicative group of positive rationals with all prime factors $\le n$, identified via prime-exponent vectors with $\mathbb Z^{\pi(n)}$. The vectors $v(p!)$, $p\in\mathcal P_n$, are linearly independent over $\mathbb Q$, hence freely generate a subgroup $\Lambda\cong\mathbb Z^{d_n}$. For a finite linear relation, take the largest prime $p$ whose coefficient is nonzero; the $p$-valuation of $p!$ is exactly 1, and of every smaller factorial is zero. Thus the coefficient must vanish, contradiction. (No claim that arbitrary factorial vectors are independent; only prime arguments are used.)

Let $S_n=v(U_{k_n})$, where $v$ is the valuation embedding. Partition $S_n$ into nonempty intersections with cosets of $\Lambda$. On each such coset, fixing any representative gives coordinates $A\subseteq\mathbb Z^{d_n}$ via the unique coefficients of the prime-factorial generators. Adding the set
\[
B=\left\{\sum_{p\in\mathcal P_n}e_p v(p!): e_p\in\{0,1\}\right\}
\]
stays in the original coset and amounts exactly to $A+B_{d_n}$. Distinct input cosets stay disjoint. The added factorial-product budget is at most $n-k_n$, so
\[
S_n+B\subseteq v(U_n);
\]
if an added subset uses less than this budget, pad the concatenated positive parts with $1$'s, which does not change the product. This is why one works with the denominator product rather than the multinomial numerator.

Rossi's Theorem 1 gives a constant $C_1$ such that $|A|\le M(k_n)\le M(n)\le\exp(C_1Y_n)$ eventually, using the monotonicity $U_k\subseteq U_n$ from singleton padding. By (1),
\[
\begin{split}
|A+B_{d_n}|&\ge |A|(1+|A|^{-1/d_n})^{d_n}\\
&\ge |A|\exp\!\big[c_0(\epsilon)Y_n
          \log(1+\exp(-C_1/c_0(\epsilon)))\big].
\end{split}
\]
Write the positive coefficient of $Y_n$ as $\kappa_\epsilon$. Sum this over all nonempty cosets, proving for all sufficiently large $n$
\[
\boxed{M(k_n)\le e^{-\kappa_\epsilon Y_n}\,M(n).} \tag{2}
\]
This is an exponential growth-ratio estimate, not an asymptotic equivalence for $M$. It would not follow from the two-sided order bounds for $\log M$ alone. If desired one can derive the same estimate for *any* finite subset of $U_{k_n}$ with its cardinality in place of $M(k_n)$, from the same fiber argument. Crucially, overlaps between added prime subsets and existing factorial representations are included exactly in the lattice-sumset inequality, not assumed absent.

## 3. Counting the extreme-factor products and proving Theorem B

Fix $\delta\in(0,1/2)$. Consider all products of factorials of small parts $b<n^{1/2-\delta}$ with total part size at most $n$, including empty product. Their possible prime divisors are at most $n^{1/2-\delta}$. At each such prime $p$, the exponent is at most $n/(p-1)\le n$ by Legendre's bound applied to each factorial; there are at most $n^{1/2-\delta}$ possible primes, even without primality estimates. Therefore the number $N_{\rm small}(n)$ of possible products satisfies
\[
 \log N_{\rm small}(n)\le n^{1/2-\delta}\log(n+1)=o(Y_n). \tag{3}
\]
The encoding is injective on products by unique prime factorization; no uniqueness of factorial representation is needed.

The product of factorials of large parts $b>n^{1/2+\delta}$ with total size at most $n$ has strictly fewer than $n^{1/2-\delta}$ parts. Counting all ordered lists of at most $\lfloor n^{1/2-\delta}\rfloor$ elements of $\{1,\ldots,n\}$ (and the empty list) only overcounts. Thus the count $N_{\rm large}(n)$ of large-factor products has
\[
 \log N_{\rm large}(n)
 \le \log(\lfloor n^{1/2-\delta}\rfloor+1)
      + n^{1/2-\delta}\log n
 =o(Y_n). \tag{4}
\]
Both estimates follow since $n^{-\delta}(\log n)^{3/2}\to0$.

Call a product $D\in U_n$ bad if there **exists** a representing partition whose total small-plus-large part size is at least $\epsilon n$. For such a representation, the product splits as $D=D_sD_mD_l$. Its middle-part mass is an integer at most $k_n=\lfloor(1-\epsilon)n\rfloor$, so $D_m\in U_{k_n}$ (singleton padding). By (3),(4), *all* bad products together lie in an image of at most
\[
 \exp(o(Y_n))M(k_n)
\]
triples. Counting an image by its domain is valid even when distinct triples yield identical products. Combining with (2), the fraction of bad products is at most
\[
 \exp\big(-\kappa_\epsilon Y_n+o(Y_n)\big)
 \le e^{-\kappa_\epsilon Y_n/2}
\]
for all sufficiently large $n$. This proves Theorem B, with its universal statement on the representations of each good product, rather than a sampling law on partitions.

## 4. Logarithmic rate consequence

For every positive integer $b$,
\[
 b\log b-b\le\log(b!)\le b\log b
\]
(the upper bound uses $j\le b$, the lower an integral of $\log t$). Consequently any representation of a product $D$ of total size $n$ obeys
\[
 \left|\log D-\sum_i b_i\log b_i\right|\le n.
\]
For a good product in Theorem B, the middle parts have logarithms between $(1/2-\delta)\log n$ and $(1/2+\delta)\log n$, and the extremes have $\log b_i$ between $0$ and $\log n$ and mass less than $\epsilon n$. Therefore
\[
 \left|\frac{\sum_i b_i\log b_i}{n\log n}-\frac12\right|
 \le \delta+\epsilon/2 .
\]
Also $n\log n-n\le\log(n!)\le n\log n$. Uniformly in $D\in U_n$ one has $0\le \log D\le\log(n!)$, either because $n!/D$ is a positive integer or by the factorial inequality. Thus normalization by $\log(n!)$ rather than $n\log n$ changes $\log D$ ratio by $O(1/\log n)$. For given $\zeta$, choose $\epsilon,\delta$ positive with $\delta+\epsilon/2<\zeta$ and then $n$ large enough for the uniform error smaller than the unused gap. The event in Theorem A is a subset of the bad-products event. This proves its bound and convergence in probability. Since both ratios lie in $[0,1]$, convergence in every finite positive moment follows directly. Finally $\sum_n\exp(-cY_n)<\infty$ (eventually $Y_n>n^{1/3}$), so any cross-$n$ coupling converges almost surely by a countable sequence of rational $\zeta\downarrow0$ and Borel–Cantelli.

In particular the empirical rate measure of the source converges to a point mass in Wasserstein distance of every finite positive order; equivalently a uniformly sampled *distinct* ordinary permutation-source-code nominal per-letter rate is asymptotic to half of the full possible maximum. This does not concern a uniformly sampled partition, composition, codebook, or permutation, each of which would give a different weight to collisions. No claim is made about a first correction or central limit at the concentration point.

## 5. Priority and exact scope

Source primary PDF p.8 §8 Question 3 verified directly; the upper count used in §2 is Rossi Theorem 1 (p.2) and Lemma 4 (p.3), with the older Andrews–Knopfmacher–Zimmermann prime factorial distinguishability argument clearly credited: *On the number of distinct multinomial coefficients*, J. Number Theory 118 (2006), 15–30, DOI https://doi.org/10.1016/j.jnt.2005.08.012 and arXiv:math/0509470. Rossi's proof likewise credits Erdős and Graham, *On products of factorials*, Bull. Inst. Math. Acad. Sinica 4 (1976),337–355. These are direct counting/independence priors; here the independent prime-factorial subgroup and standard Brunn–Minkowski inequality are combined to force exponential growth ratios, then empirical concentration. The classical Brunn–Minkowski theorem itself, of course, is not new. For background on the ordinary permutation source-coding normalization see Nguyen–Varshney–Goyal, *Concentric permutation source codes*, IEEE Trans. Commun. 58 (2010),3154–3164, arXiv:0909.0704v4, Appendix B; Rossi's §7 already derives the count and average density, not the distribution. Huber arXiv:2608.02667v2 studies Sidon subsets and pair-sum multiplicities, not this uniform logarithmic law. The independently published Hexagon work on fixed-arity multinomial collisions (Rossi §8 Question 2) is distinct from Question 3; no claim about Q2 here.

Direct current search: AI Proof Watch https://aiproofwatch.com/problems/distinct-multinomial-coefficients still lists the logarithmic distribution under research opportunities, alongside recent counting result. Direct Hexagon source and keyword catalogue identify that source and a separate work on fixed-arity Question 2, not this law. Direct WRS archive at 13,749 papers/13,943 versions: exact 2612.00750 zero, distinct multinomial coefficients 9 broad indexed hits unrelated (distinct-prime parity of multinomial simplices is not this distribution), factorial products 49 broad indexed terms no matching distinct-spectrum distribution title, permutation source coding 5 unrelated. Direct Project Diderot catalogue 330 works: multinomial coefficients only unrelated spectral entropy article; Rossi matches substring crossing in other subjects, no matching source or law. Live internal repo code search exact source ID 2612.00750 zero (indexed default at 51a4a24709fd28db9607da695d03fa662f873438); broad keywords gave unrelated multinomial coefficient calculations. Conventional searches exact author, source and distribution produce Rossi, AI Proof Watch, and other unrelated multinomial probability models, not uniform distinct values. Scope of registry searches limited and novelty remains provisional; this is a proof candidate for the named Q3, not a first-ever claim or an assertion of external expert acceptance. No claim of answering AKZ conjectures already addressed by Rossi, of proving the unknown leading asymptotic constant for $M(n)$, or of settling source questions 1–2.

[Fixed-shift factorial spectra](All-Fixed-Shifts-and-Permutohedra.md) · [Hypercube audit](Audit-Hypercube.md) · [Formal lane audit](Audit-Formal.md).

[Actual finite Lean theorem](PrimeFactorialExpansion-Lean/README.md): 53 checked declarations, independently root-replayed fresh module and importer with 106 standard-or-fewer axiom reports, no warnings or admissions. Formalizes actual factorial-product valuation, normalized fixed-shift semigroup, independent prime-factorial digit cube and finite growth via classical Plünnecke–Ruzsa, and exact bad-signature image-count upper bound across all representations. The Plünnecke route is an alternative to the prose Brunn–Minkowski argument, not a claim of new additive-combinatorics machinery. Prime availability and asymptotic concentration remain audited prose.
