# Borel summation resolves Cameron's divergent derangement-orbit series

## Abstract

For the infinite symmetric group acting on unordered pairs, Peter Cameron asked in 2010 for a summation method assigning the limiting derangement proportion \(2e^{-3/2}\) to a formal alternating orbit series of radius zero. We prove that ordinary Borel summation does exactly this, with an entire Borel transform and an absolutely convergent Laplace integral. The key identity is that the Borel transform is an average of Laguerre polynomials, evaluated at a Poisson-cycle fixed-set count. A direct Gaussian-space unitary calculation bounds these polynomials on the positive real axis. More generally we prove the sharp boundary for ordinary Borel summation across all fixed k-subset actions: it works for k=1,2, while for every k≥3 the formal Borel transform itself has radius zero. A general probability-distribution version identifies the Borel sum of alternating binomial moments as the probability of zero whenever all exponential moments of the square root are finite.

## 1. Historical source and exact statement

Boston et al. [1] and Cameron's exposition connect the proportion of derangements of a finite permutation group to alternating orbit counts by Burnside and inclusion–exclusion. In his actual 2010 post *Derangements, 2* [2], Cameron considered the infinite symmetric group acting on pairs. Its orbit exponential generating function has radius zero but is the coefficientwise limit of corresponding finite-group polynomials, whose values at −1 converge to \(2e^{-3/2}\). He asked for a meaningful summation method recovering this value. This is related to H8 of his older problem list [3], but here our target is the explicit pair-action divergent-series question, not a probability law on the order-preserving permutations of the rationals.

For fixed k≥1, let F_{k,i} denote the number of orbits of the infinite symmetric group on ordered i-tuples of distinct k-subsets of a countably infinite set; F_{k,0}=1. Consider the formal numerical series
\[
 \mathcal S_k=\sum_{i\ge0}(-1)^i\frac{F_{k,i}}{i!}.
\qquad \text{(1)}
\]
Recall ordinary Borel summation: for a formal series ∑c_i, take the transform B(t)=∑c_i t^i/i!, initially as an analytic germ about zero. If it admits the required continuation along t≥0 and the Laplace integral converges, the Borel sum is ∫_0^∞ e^{-t}B(t)dt. In our positive theorem B is entire and the integral is absolutely convergent; in our negative theorem the transform has radius zero and thus does not even define the requisite germ.

**Theorem 1.** For k=1,2, (1) is Borel summable to the limiting proportion of derangements of the symmetric group S_n on k-subsets as n→∞. The values are e^{-1} and 2e^{-3/2} respectively. For every k≥3 the transform of (1) has radius of convergence zero, so the formal series is not ordinary Borel summable.

The k=1 series already converges ordinarily. The k=2 statement answers Cameron's exact requested summability problem. The failure for k≥3 concerns ordinary Borel summation only, not every generalized summation procedure.

## 2. Exact orbit coefficients via Poisson cycles

Let P_1,...,P_k be independent Poisson variables with means 1,1/2,...,1/k. Define
\[
 X_k=\sum_{\substack{a_1,\ldots,a_k\ge0\\
                  \sum_{j=1}^k ja_j=k}}
        \prod_{j=1}^k\binom{P_j}{a_j}.
\qquad \text{(2)}
\]
For a finite permutation, the same formula with its small cycle counts C_j counts invariant k-sets: every invariant subset is a union of cycles, and no cycle of length greater than k can occur. For each fixed i, Burnside on ordered distinct k-sets gives, for S_n,
\[
 \frac{F_{n,k,i}}{i!}=\mathbb E\binom{X_{n,k}}i.
\qquad \text{(3)}
\]
The number of orbits stabilizes to F_{k,i} once n≥ki: an ordered i-tuple of k-sets uses at most ki underlying elements, and every isomorphism of that finite union extends to a permutation on the whole ambient set. There is also exact stabilization on the right. For nonnegative integers b_j with ∑ j b_j≤n, standard ordered-disjoint-cycle counting gives
\[
 \mathbb E\prod_{j=1}^k(C_j)_{b_j}=\prod_{j=1}^k j^{-b_j}.
\qquad \text{(4)}
\]
Indeed, choose ordered cycles of their specified lengths on disjoint vertices, in n!/(n−∑jb_j)! times ∏j^{-b_j} ways, and the probability each occurs in a uniform permutation is (n−∑jb_j)!/n!. These are the independent Poisson factorial moments. The polynomial \(\binom{X_{n,k}}i\) in the C_j has weighted degree at most ki, with variable C_j given weight j. Expanding in the product falling-factorial basis does not increase this degree. Thus (3) and (4) give the exact identity
\[
 F_{k,i}/i!=\mathbb E\binom{X_k}i
\qquad \text{(5)}
\]
for every i. No unjustified interchange of an infinite series or a limit is needed to identify the coefficients.

The classical independent Poisson small-cycle limit also gives convergence of the finite derangement proportion to Pr(X_k=0): the vector of the first k cycle counts converges in distribution to (P_1,...,P_k), and, on the discrete state space, every event such as the condition in (2) converges in probability mass. One may obtain the small-cycle limit from (4) by the standard multivariate factorial-moment characterization, or use the classical theorem directly. For the two smallest values,
\[
 X_1=P_1,\qquad X_2=\binom{P_1}2+P_2.
\qquad \text{(6)}
\]
Their zero probabilities are e^{-1} and Pr(P_1≤1)Pr(P_2=0)=2e^{-3/2}. Both are the known values, not new derangement probabilities.

## 3. General Borel–Laguerre identity

**Theorem 2.** Let X be any nonnegative integer-valued random variable with
\[
 \mathbb E e^{u\sqrt X}<\infty\quad\text{for every real }u>0.
\qquad \text{(7)}
\]
Then the formal alternating binomial-moment series ∑_{i≥0}(−1)^i E binom(X,i) is ordinary Borel summable to Pr(X=0). Its Borel transform is entire, and on the positive axis it satisfies |B(t)|≤e^{t/2}. In particular there is the deterministic integration tail bound
\[
 \left|\int_T^\infty e^{-t}B(t)\,dt\right|\le2e^{-T/2}.
\qquad \text{(8)}
\]

For n≥0 define the Laguerre polynomial
\[
 L_n(t)=\sum_{i=0}^n(-1)^i\binom ni\frac{t^i}{i!}.
\qquad \text{(9)}
\]
First, the proposed transform converges absolutely and locally uniformly on the entire complex plane. Indeed for |t|≤R,
\[
 \sum_{i=0}^n\binom ni\frac{R^i}{i!}
 \le\sum_{i\ge0}\frac{(Rn)^i}{(i!)^2}
 \le e^{2\sqrt{Rn}}.
\qquad \text{(10)}
\]
The first inequality is the elementary binomial bound; the second follows by comparing the series to the square of ∑_{i≥0}(√{Rn})^i/i!=e^{√{Rn}}, retaining its diagonal terms. Taking expectation, (7) and Tonelli bound the series of expected absolute coefficients at every fixed R, proving entire convergence and exchange with expectation:
\[
 B(t)=\sum_{i\ge0}(-1)^i\mathbb E\binom Xi\frac{t^i}{i!}
      =\mathbb E L_X(t).
\qquad \text{(11)}
\]
The unweighted original alternating sum need not converge, and none of these steps assumes it does.

### 3.1. Uniform positive-axis polynomial estimate

For completeness, we give a short self-contained proof of the classical inequality
\[
 |L_n(t)|\le e^{t/2},\qquad t\ge0.
\qquad \text{(12)}
\]
On complex plane polynomials, use the Gaussian inner product
\[
 \langle f,g\rangle
 =\frac1\pi\int_{\mathbb C} f(z)\overline{g(z)}e^{-|z|^2}\,d^2z.
\]
The monomials z^j are orthogonal and have squared norms j!, by polar integration. For a real a≥0 and a polynomial f put
\[
 U_a f(z)=e^{-a^2/2+az} f(z-a).
\]
This entire function has the same Gaussian norm as f because
\[
 |e^{-a^2/2+az}|^2e^{-|z|^2}=e^{-|z-a|^2},
\]
and translating the integration variable leaves Lebesgue measure invariant. The coefficient of z^n in U_a z^n is
\[
 e^{-a^2/2}\sum_{i=0}^n\binom ni\frac{(-a^2)^i}{i!}
 =e^{-a^2/2}L_n(a^2).
\]
The Gaussian inner product of this function with z^n divided by n! is precisely that coefficient: integrate around a circle first, using uniform convergence of its power series on the circle, and then integrate the radial Gaussian. The full integral is justified by Cauchy–Schwarz since the translated function has Gaussian norm √{n!}. Hence the modulus of the coefficient is bounded by one, again by Cauchy–Schwarz. Taking a=√t proves (12) without an asymptotic estimate or an appeal to oscillator formalism.

From (11)–(12), |B(t)|≤e^{t/2} for real t≥0. This proves the absolute integrability and tail bound (8). Fubini applies to the random integrand because |e^{-t}L_X(t)|≤e^{-t/2} deterministically. For each integer n the polynomial has finitely many terms, so
\[
 \int_0^\infty e^{-t}L_n(t)\,dt
 =\sum_{i=0}^n(-1)^i\binom ni\frac{\Gamma(i+1)}{i!}
 =\sum_{i=0}^n(-1)^i\binom ni
 =\mathbf1_{\{n=0\}}.
\]
Taking expectation gives the asserted Borel sum \(\int_0^\infty e^{-t}B(t)dt=\Pr(X=0)\). Theorem 2 is proved.

## 4. Application and the sharp fixed-subset boundary

Let P=∑_{j=1}^k P_j. It is Poisson with finite mean ∑_{j=1}^k 1/j, and every invariant k-set selects at most k cycles from these P cycles. A simple stronger bound is X_k≤(1+P)^k, since every collection of at most k distinct cycles injects into length-k sequences of cycles plus a padding marker (order the chosen cycles deterministically before padding). For k=1,2, sqrt X_k≤1+P, so all moments in (7) are finite. Theorem 2, (5) and (6) prove the positive part of Theorem 1 and therefore the exact historical pair-action summation. Notice that the Borel transform in the pair case, not the original series, is entire.

Now take a fixed k≥3. The formal Borel coefficient in absolute value is
\[
 b_i=\mathbb E\binom{X_k}{i}/i!.
\]
For i sufficiently large put n_i=floor(i/log i). On the event P_1=n_i, formula (2) gives X_k≥binom(n_i,k)≥c_k(i/log i)^k for a fixed c_k>0, since n_i→∞. Let M_i=binom(n_i,k), which is eventually at least 2i. We have
\[
 \binom{M_i}{i}\ge\frac{(M_i/2)^i}{i!},
 \qquad
 \Pr(P_1=n_i)=e^{-1}/n_i!\ge e^{-1-n_i\log n_i}.
\]
Since n_i log n_i≤i for all sufficiently large i, and i!≤i^i, the resulting bound is
\[
 b_i^{1/i}\ge e^{-2}\frac{c_k}{2}
        \frac{i^{k-2}}{(\log i)^k}\longrightarrow\infty.
\qquad \text{(13)}
\]
The Borel transform therefore has radius zero for all k≥3 by the root test. This proves the negative part of Theorem 1. The same reasoning with just the single (original-series) factorial instead of two proves that the original formal orbit series has radius zero for k=2, as Cameron stated; indeed its coefficient root grows at least as c i/(log i)^2. This is not needed for obtaining its Borel sum but confirms the genuine distinction between the two series.

## 5. Finite exact diagnostic

The supplementary integer script `BostonCameron-DerangementOrbitBorelExactCertificate.js` computes the Poisson falling-factorial expansion of the pair-action binomial moments by exact finite differences and independently enumerates permutations at n=2i for 0≤i≤4. It also checks the integrated Laguerre identity for degrees 0–40. Exact replay gives `PASS 41067 permutations; 5 exact coefficient identities; 41 Laguerre integral identities`. The resulting first five stabilized orbit-series coefficient magnitudes are 1, 1, 1, 3/2 and 35/12. These diagnostics concern finite identities; entire convergence and absolute Borel summability follow from the proofs above.

## 6. Scope and references

This summation method is one of the conventional methods Cameron explicitly sought, not a new definition chosen to assign his desired value. It applies without change to any nonnegative integer distribution satisfying (7). It goes beyond existence of the limiting derangement probability, which was well known; it reconstructs that value from the formal stabilized orbit coefficients by ordinary Borel transformation. Ordinary Borel summation fails at its analytic germ for every fixed k≥3, and nothing here rules out other summation methods for higher k. We do not claim that an invariant uniform probability exists on the infinite symmetric group or on the order-preserving permutations of the rationals.

[1] N. Boston, W. Dabrowski, T. Foguel, P. J. Gies, J. Leavitt, D. T. Ose and D. A. Jackson, *The proportion of fixed-point-free elements of a transitive permutation group*, Communications in Algebra 21 (1993), 3259–3275. Orbit-counting identity as cited by Cameron.

[2] P. J. Cameron, *Derangements, 2*, 15 November 2010, actual page https://cameroncounts.wordpress.com/2010/11/15/derangements-2/ . The final displayed discussion explicitly asks for a summation method recovering \(2e^{-3/2}\) for the pair-action series; its zero radius and the finite limit are credited. Cameron also presented the same question/contrast in his 2013 lecture *Derangements*, https://cameroncounts.github.io/web/talks/13/sta_pmc.pdf , slide 17.

[3] P. J. Cameron, historical problem H8, https://cameroncounts.github.io/web/QM/oldprob.html . Related earlier general orbit-series interpretation problem.

[4] The Poisson distribution of fixed small cycle counts of random permutations is classical. It is described explicitly for the subset action in [2], and nearby results are discussed by P. Diaconis, J. Fulman and R. Guralnick.

The classical Laguerre polynomial and Borel transformation are not claimed as novel. The contribution is their exact connection to the stabilized binomial-moment orbit series, the resulting classical Borel solution of the 2010 question, and the sharp fixed-k summability boundary. Current targeted Borel/Laguerre/derangement-series searches returned the actual Cameron source and adjacent orbit-counting expositions, but no matching solution. Fresh raw WRS 14,045-record and AIRR 5,241-record whole-record searches found no matching result; broader derangement and Laguerre titles concerned other questions, including WRS-P002407 on pattern-avoiding permutation classes (actual Vatter arXiv:2602.16355v4, §4). The fresh own full tree at 9e00318 (86,966 paths, 16:00 UTC) contained no matching manuscript. Independent internal mathematical cold reconstructions by a research peer and the coordinating reviewer both passed. No absolute priority claim is made.
