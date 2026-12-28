# Uniform logarithmic spectrum growth for shifted factorial products, including all rank-stratified permutohedral vertex spectra

Internally audited companion to the exact Rossi Question 3 manuscript (uniform *distinct* ordinary multinomial rates), not a new named-source count. Primary source Giovanni Rossi, *The Asymptotic Order of the Number of Distinct Multinomial Coefficients*, Hexagon 2612.00750v1, https://hexagonmath.org/pdf/2612.00750v1, Theorem 2 and §6, physical pp.2,6, already establishes counting order for the rank-stratified vertex counts of permutohedral faces; does not give their empirical logarithmic law. We use Rossi Theorem 1 upper bound, AKZ prime factorial independence, and the Brunn–Minkowski lattice expansion lemma from our parent manuscript, all explicitly credited. Dates 28 December 2026 UTC; two independent mathematical reviews pending.

## Statement

For every fixed integer $j\ge0$, for $n\ge1$ write
\[
V_{n,j}=\left\{\prod_i(b_i+j)!:\ b_i\in\mathbb Z_{>0},\ \sum_i b_i=n\right\},
\quad v_j(n)=|V_{n,j}|,\quad V_{0,j}=\{1\}.
\]
Let $D_{n,j}$ be uniform on **distinct products** in $V_{n,j}$. Then for every $\zeta>0$, for all sufficiently large $n$,
\[
\mathbb P\left(\left|\frac{\log D_{n,j}}{\log(n!)}-\frac12\right|\ge\zeta\right)
\le \exp(-c_{j,\zeta}\sqrt{n/\log n})
\]
with $c_{j,\zeta}>0$. Hence the limiting empirical log spectrum is the point mass at $1/2$, with all finite absolute moments and almost-sure convergence under any coupling of the uniform laws across $n$. The finite-$n$ ratios for shifted products need not lie in $[0,1]$, but are uniformly bounded for fixed $j$.

Stronger: for every fixed $\epsilon\in(0,1)$ and $\delta\in(0,1/2)$, all but an $e^{-c_{j,\epsilon,\delta}\sqrt{n/\log n}}$ fraction of the distinct products in $V_{n,j}$ have **every** representation with all but $\epsilon n$ of the total budget carried by parts $n^{1/2-\delta}\le b_i\le n^{1/2+\delta}$. No claim for growing shift $j(n)$, finer fluctuations, or uniform *partitions* rather than values.

The cases $j=0$ are denominators of the ordinary multinomial spectrum (parent full Q3). For $j=1$, $V_{r,1}$ is exactly Rossi's rank-$r$ vertex-count spectrum $V_r$ of faces of the ordinary permutohedron in its stable range $N\ge 2r$ with $N$ labels. Consequently, for every sequence $N_r\ge2r$ and $r\to\infty$, a uniformly chosen distinct vertex count among its $r$-faces obeys the displayed law with $n=r$. This is not a uniformly chosen face, and there is no claim for $N_r<2r$.

## 1. Exact normalized semigroup and size upper

Set $c_j=(j+1)!$ and
\[
W_{n,j}=c_j^{-n}V_{n,j}
=\left\{\prod_i \frac{(b_i+j)!}{c_j^{b_i}}:\sum_i b_i=n\right\}.
\]
These are finite subsets of positive rationals; normalization by common scalar is a bijection. The normalized singleton is $1$, hence $W_{k,j}\subseteq W_{n,j}$ for $k\le n$, and $W_{k,j}W_{\ell,j}\subseteq W_{k+\ell,j}$. For unnormalized $D\in V_{n,j}$, the sum of all factorial arguments is $\sum_i(b_i+j)=n+j\#\{i\}\le(j+1)n$. Padding by ordinary $1!$ gives $V_{n,j}\subseteq U_{(j+1)n}$. Rossi's Theorem 1 therefore implies $\log|W_{n,j}|\le C_j Y_n$, $Y_n=\sqrt{n/\log n}$, all sufficiently large $n$. This uses only the known upper bound, not any exact growth constant.

Fix $\epsilon\in(0,1)$ and $k=\lfloor(1-\epsilon)n\rfloor$. Choose all primes $p$ with $j+1<p\le a\sqrt{n\log n}$ for sufficiently small fixed $a=a(\epsilon)>0$. Chebyshev bounds as in parent show $d=\#\{p\}\ge c_\epsilon Y_n$ and $\sum p\le n-k$. Each normalized factor $p!/c_j^{p-j}$ has budget $p-j\ge1$, hence subset products belong to $W_{n-k,j}$. The vectors of these rational factors in the integer valuation group on primes $\le (j+1)n$ are linearly independent: at the largest prime with nonzero coefficient, its own factorial contributes valuation1, smaller factorials contribute0, and $c_j$ has no this prime divisor by choice. Negative valuations at primes dividing $c_j$ make no difference in this ambient free abelian group. Their integer span is a subgroup isomorphic to $\mathbb Z^d$, no primitive/direct-summand assumption needed. Decompose $W_{k,j}$ in valuation coordinates into cosets of the subgroup. Adding all subsets corresponds in each coset to $A+\{0,1\}^d$ for finite $A\subset\mathbb Z^d$, distinct cosets stay disjoint, and the sumset lies in $W_{n,j}$ by semigroup multiplication and singleton normalization. For finite nonempty $A$, $|A+\{0,1\}^d|\ge(|A|^{1/d}+1)^d$ by classical Brunn–Minkowski on $A+[0,1]^d$, whose further sum with $[0,1]^d$ is exactly $(A+\{0,1\}^d)+[0,1]^d$. Since $|A|\le e^{C_jY_n}$, ratio is at least $\exp[\kappa_{j,\epsilon}Y_n]$ with fixed $\kappa_{j,\epsilon}=c_\epsilon\log(1+e^{-C_j/c_\epsilon})>0$. Summing over cosets yields
\[
v_j(k)/v_j(n)\le e^{-\kappa_{j,\epsilon}Y_n}. \tag{1}
\]

## 2. Counting extreme factors in normalized coordinates

Small parts satisfy $b<n^{1/2-\delta}$. Their unnormalized factorial products use only primes $\le n^{1/2-\delta}+j$. When their total budget is at most $n$, their total factorial-argument size is at most $(j+1)n$. Every prime exponent is thus bounded by $(j+1)n$, and the small-product count is at most $\big((j+1)n+1\big)^{n^{1/2-\delta}+j}$. Their normalized products require also the normalization exponent $c_j^{-s}$ for total small budget $s\in\{0,\dots,n\}$; this contributes at most a factor $n+1$. Thus the count of all normalized small-factor products is $\exp(o(Y_n))$. Large parts satisfy $b>n^{1/2+\delta}$, so there are at most $n^{1/2-\delta}$, with each integer $b\le n$. Counting ordered lists, which also determines their normalization, again bounds their normalized factor products by $\exp(o(Y_n))$. Both estimates include the empty product.

If some representation of $D\in V_{n,j}$ has extreme total budget at least $\epsilon n$, its normalized product in $W_{n,j}$ splits into these two extreme factors and a middle normalized product of remaining integer budget at most $k$, lying in $W_{k,j}$ by nesting. The bad normalized values thus number at most $\exp(o(Y_n))v_j(k)$, as a product image (no uniqueness needed). Divide by $v_j(n)$ and use (1) to obtain the stated stretched-exponential exception, uniformly over all representations of each good value.

## 3. Actual logarithmic limit including shift

For each positive $b$ and fixed $j$, 
\[
0\le \log((b+j)!)-\log(b!)\le j\log(b+j)\le C'_j b .
\]
For example, $b+j\le (j+1)b$ and $\log b\le b$ give such a fixed constant. Thus uniformly over partitions,
\[
\left| \log D-\sum_i b_i\log b_i\right|\le (C'_j+1)n .
\]
For any good representation the normalized sum with denominator $n\log n$ differs from $1/2$ by at most $\delta+\epsilon/2$ because all middle part logarithms are in $(1/2\pm\delta)\log n$ and every extreme logarithm is between $0$ and $\log n$. Replacing $n\log n$ by $\log(n!)$ costs uniformly $O_j(1/\log n)$ from elementary Stirling bounds. Thus choosing fixed $\delta+\epsilon/2<\zeta$ proves the theorem. Uniform boundedness follows directly because all raw products are in $U_{(j+1)n}$, giving $\log D\le \log(((j+1)n)!)$; its ratio to $\log(n!)$ is bounded for fixed $j,n\ge2$. All finite moments follow by boundedness; any coupling converges almost surely by the first Borel–Cantelli lemma.

For the rank application, an ordinary permutohedral face on $N$ labels is indexed by an ordered partition of the labels into $N-r$ positive block sizes $a_i$. Its dimension is $\sum_i(a_i-1)=r$, and its vertex count $\prod_i a_i!$. The positive increments $b_i=a_i-1$ sum to $r$ and have at most $r$ positive entries. If $N\ge2r$, then $N-r\ge r$ and every partition of $r$ into positive increments can be padded by zero increments (singleton blocks) to exactly $N-r$ blocks. Assigning labels to any such block sizes gives a face. Thus the set of distinct counts is exactly $V_{r,1}$, as already observed in source §6; the empirical law is the new conclusion.

## 4. Priority and scope

Parent literal Question3 manuscript and source upper count explicitly credited. This is a structural extension to every fixed shift, with no separate named open-problem count. Primary Rossi Theorems1–2 and §6 are the exact counting priors, not the distribution. AKZ prime valuation independence and Brunn–Minkowski are classical, not first claims. Direct current WRS/Diderot and internal repository checks for Rossi source ID/title/factorial products/permutation source coding in parent found no direct distribution match. Further conventional searches for empirical rank-stratified vertex count and shifted factorial spectra returned Rossi's counting theorem and unrelated partition/face enumeration; priority remains provisional. No external acceptance, no exact leading counting constant, no asymptotic for all uniformly sampled faces, no growing shifts.

Two independent mathematical/source audits passed. All finite absolute moments; standard Wasserstein W_p only for p≥1. Historical priority and external review remain provisional. [Hypercube audit](Audit-Hypercube.md) · [Formal lane audit](Audit-Formal.md).

[Actual finite Lean theorem](PrimeFactorialExpansion-Lean/README.md): 53 checked declarations, independently root-replayed fresh module and importer with 106 standard-or-fewer axiom reports, no warnings or admissions. Formalizes actual factorial-product valuation, normalized fixed-shift semigroup, independent prime-factorial digit cube and finite growth via classical Plünnecke–Ruzsa, and exact bad-signature image-count upper bound across all representations. The Plünnecke route is an alternative to the prose Brunn–Minkowski argument, not a claim of new additive-combinatorics machinery. Prime availability and asymptotic concentration remain audited prose.
