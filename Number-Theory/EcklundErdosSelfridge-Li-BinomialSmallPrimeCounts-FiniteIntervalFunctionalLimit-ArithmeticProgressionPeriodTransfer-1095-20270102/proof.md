# Finite-interval functional Gaussian laws for small-prime binomial divisors

Blake Stone — January 2, 2027.

## Abstract

The exact full-period Bernoulli and prime-digit phase model for the small-prime divisors of a binomial coefficient does not by itself give a law when the top index ranges over an interval shorter than the full period. We prove such a finite-interval limit in a growing range: if the bottom index k and the prime cutoff y are subpower in the number of sampled top indices, and the exact conditional variance diverges, the entire ascending-prime small-divisor count process has a Brownian limit in its deterministic variance clock. The result is uniform for arbitrary prescribed arithmetic progressions of top indices, with explicit conditional digit probabilities even when their step is divisible by some, but not all, relevant prime powers. A separate full-period size calculation gives a precise logarithmic-cutoff regime where total variation transfers every local and large-deviation statement of the periodic model, including the rare endpoint atoms. The known residue-count mechanism, ordinary moment method, and earlier Gaussian fluctuations of the weighted logarithmic small-prime part are credited.

## 1. Setting and main statements

Let T tend through positive integers to infinity. Let k=k(T) be a positive integer, y=y(T) a real number at least 2, a=a(T) an integer and b=b(T) a positive integer, such that all T top indices
\[
                       n=a+bt,\qquad 1\le t\le T,
\]
are at least k. There is no upper bound on a or b. Take t uniformly in \(\{1,\ldots,T\}\). For each prime p≤y write
\[
 d_p=1+\lfloor\log_p k\rfloor,\quad
 s_p=\min(d_p,v_p(b)),\quad
 a_{p,j}=\text{the j-th base-p digit of }k\quad(0\le j<d_p).
\]
The use of a as the initial integer and \(a_{p,j}\) for digits is separate. Let
\[
 \xi_p=\mathbf1_{\{p\mid \binom{a+bt}k\}}.
\]
Define an exact deterministic conditional probability \(q'_p\) as follows:
\[
 q'_p=
 \mathbf1_{\{\text{the first }s_p\text{ digits of }a\bmod p^{s_p}
                   \text{ are at least the corresponding digits of }k\}}
                 \prod_{j=s_p}^{d_p-1}(1-a_{p,j}/p).              \tag{1}
\]
For \(s_p=0\) the indicator is one. For \(s_p=d_p\) the product is one. Residues of negative a are always taken in the nonnegative least-residue convention, so the initial digit check is unambiguous. Put
\[
                  \mu_p=1-q'_p,\qquad v_p=q'_p(1-q'_p),
 \qquad           V=\sum_{p\le y}v_p.                             \tag{2}
\]
In (2), \(v_p\) without argument denotes the variance, not the p-adic valuation \(v_p(b)\) in the definition of \(s_p\).

**Theorem 1 (finite arithmetic progression functional limit).** Suppose
\[
               \log(ky+2)=o(\log T),\qquad V\longrightarrow\infty.
                                                                    \tag{3}
\]
Order the primes of positive variance \(p_1<\cdots<p_N\) and define the deterministic clock knots
\[
 u_0=0,\quad u_i=V^{-1}\sum_{j=1}^{i}v_{p_j},
\qquad
 W_T(u_i)=V^{-1/2}\sum_{j=1}^i(\xi_{p_j}-\mu_{p_j}),\quad W_T(0)=0.
\]
Interpolate linearly between knots. Then \(W_T\) converges in distribution in the space of continuous functions on [0,1] with its uniform norm to standard Brownian motion. All centering and clock quantities are exactly as in (1)–(2), not estimates obtained by replacing the conditional probabilities by a generic uniform digit model.

This applies along every sequence of initial terms and steps satisfying the explicit hypotheses, without a bound on their sizes. In particular, for n uniform in any consecutive interval of T integers at least k, (1) is the ordinary complete-period probability, and the result transfers the earlier exact periodic empirical prime-digit phase to a finite interval whenever (3) holds. The theorem's conclusion is about normalized fluctuations and does not imply a local limit or an estimate on the first n with no small-prime divisors in that entire range.

**Theorem 2 (full-law total-variation transfer).** In the above arithmetic progression, the joint vector \((\xi_p:p\le y)\) has total variation distance at most
\[
 \min(1,M_b/T),\qquad M_b=\prod_{p\le y}p^{d_p-s_p},                \tag{4}
\]
from the independent Bernoulli vector with parameters \(\mu_p\) in (2). For the unrestricted interval (b=1), set \(M=M_1\). Then
\[
                  \log M=\vartheta(y)
                       +\sum_{j\ge1}\vartheta(\min(y,k^{1/j})),   \tag{5}
\]
where the finite sum may formally be written over all j because \(\vartheta(x)=0\) for x<2.

Assume \(k,y\to\infty\). If \(\beta=\lim\log k/\log y\) is finite and nonintegral with \(\beta>1\), put \(m=\lfloor\beta\rfloor\); then \(\log M/y\to m+1\). If \(\beta=m\) is a positive integer and \(c=y/k^{1/m}\to c_*\in[0,\infty]\), then
\[
                    \frac{\log M}{y}\longrightarrow
                          m+\min(1,c_*^{-1}),                    \tag{6}
\]
where \(0^{-1}=+\infty,\ \infty^{-1}=0\). If \(y/k\to\infty\), then \(\log M/y\to1\) with no restriction on their relative growth. The case \(\beta<1\) is included.

Consequently, at any of these phase parameters, if the progression step is coprime to all primes p≤y and if for some fixed \(\eta>0\)
\[
                           \log M\le(1-\eta)\log T,              \tag{7}
\]
then the full periodic local Gaussian limit, large-deviation principles, and exact rare endpoint rates of [P, Theorems A–C] transfer unchanged to this actual T-sample. Condition (7), for example, is ensured by a strict fixed margin between \(y/\log T\) times the coefficient in (6) (or the corresponding other phase coefficient) and one. The rate conclusions are at their original speeds \(N_0=\pi(y)\) or \(H=k\log(\log y/\log k)\) in [P], not at speed \(\log T\). These are sufficient conditions, not sharp necessity thresholds for finite-window behavior.

## 2. Exact conditional digit model and fixed-degree transfer

Lucas's digit criterion says that a prime p does not divide \(\binom nk\) exactly when every digit of n is at least the corresponding digit of k. Only the first \(d_p\) digits of n can matter. If \(s_p<d_p\), the residue \(a+bt\bmod p^{d_p}\) has its first \(s_p\) digits fixed to those of \(a\bmod p^{s_p}\); as t cycles over \(p^{d_p-s_p}\) consecutive integers, the higher digits range uniformly through every tuple. Indeed division by \(p^{s_p}\) leaves a unit coefficient modulo \(p^{d_p-s_p}\), so the mapping t to the upper residue is a permutation. If \(s_p=d_p\), the entire relevant residue is fixed. Thus (1) is exactly the fraction of t residues for which no p-divisibility occurs.

As t ranges uniformly over the full common period \(M_b\) in (4), its residues at the distinct prime-power factors are mutually independent by CRT. The vector of indicators is therefore *exactly* independent in the auxiliary full-period model, with parameters (2). This extends the familiar complete-residue count of [SSW] by conditioning on the fixed lower digit prefixes in the progression, without an approximation. In particular every zero-variance coordinate is deterministic on the actual progression too, and may be omitted from all centered sums.

Define
\[
                       R=\max(2,ky),\qquad P_0=\pi(y).
\]
For every p≤y, its individual period is at most \(p^{d_p}\le kp\le R\), because \(p^{\lfloor\log_p k\rfloor}\le k\). A product of bounded functions of at most r distinct indicators, each with absolute value at most one, has a period dividing the product of these individual periods and hence at most \(R^r\). Its mean over t=1,...,T differs from its auxiliary mean by at most \(2R^r/T\): complete period blocks agree exactly, while a remaining block shorter than a period contributes discrepancy at most twice its length divided by T. The factor two covers signed bounded functions. This applies to centered indicators, powers of centered indicators, and their absolute values as well as to the raw indicators.

Consequently every r-th moment of any sum of at most \(P_0\) centered indicator variables with deterministic coefficients bounded in magnitude by C differs from its independent-model moment by at most
\[
                \frac{2(CP_0R)^r}{T}.                            \tag{8}
\]
The same statement applies to absolute centered indicator variables, by expanding the r-th power; repeats of a coordinate only reduce the number of distinct periods and products remain bounded by one. More generally any mixed product of total degree r in several such sums has that same bound, replacing C by the largest coefficient magnitude.

For (3), \(P_0\le y\) and \(R\le ky+2\), and thus for every fixed r the error in (8) is \(T^{-1+o(1)}\), uniformly over initial term, progression step, subset of primes, and bounded choices of coefficients. We never replace the finite progression by a genuinely independent probability space when estimating the actual sums; (8) is the quantitative substitute.

## 3. Finite-dimensional Gaussian convergence

Temporarily work in the exact auxiliary product probability, calling the independent centered variables \(Z_i=\xi_{p_i}-\mu_{p_i}\). They satisfy \(|Z_i|\le1\), \(\mathbb E Z_i=0\), and \(\mathbb E Z_i^2=v_{p_i}\). The clock mesh is at most \(1/(4V)\).

For any fixed set of times \(0\le t_1<\cdots<t_\ell\le1\) and any fixed real numbers \(\lambda_1,\ldots,\lambda_\ell\), the linear combination \(\sum_h\lambda_h W_T(t_h)\) is of the form \(V^{-1/2}\sum_i c_i Z_i\), with \(|c_i|\le\sum_h|\lambda_h|\). The coefficients are the deterministic membership weights of the corresponding prefixes, including at most one fractional endpoint per time from interpolation. Its variance tends to
\[
                 \sum_{h,j}\lambda_h\lambda_j\min(t_h,t_j).
\]
Indeed the cumulative independent variance at the knots is exactly \(V u_i\), and fractional endpoint differences contribute at most \(O_\lambda(1/V)\) after normalization. The centered summands are uniformly bounded by \(O_\lambda(V^{-1/2})\). The ordinary independent triangular-array Lindeberg theorem gives a normal limit with that variance, including the degenerate variance-zero case.

All fixed moments converge to those of this Gaussian as well. One direct justification is that for any fixed real z and \(|c_i|\le C\),
\[
 \mathbb E\exp(zc_i Z_i/\sqrt V)
    \le 1+C_z\,v_{p_i}/V.
\]
This follows by Taylor's theorem for \(e^x-1-x\) on the bounded interval \(|x|\le |z|C\), and the zero mean. The product over i is bounded by \(e^{C_z}\); applying this for both z=1 and z=-1 establishes uniform exponential integrability of the absolute value, and hence ordinary uniform integrability of every fixed power. Therefore convergence in distribution implies moment convergence.

By (8), dividing by \(V^{r/2}\), the same fixed moments of each linear combination in the actual T-sample converge to these Gaussian moments; the error tends to zero even before division, since V tends to infinity. The normal law is moment-determinate, and the moment method gives convergence of every such actual linear combination to that normal law. The Cramér–Wold theorem now yields convergence of the entire finite-dimensional vectors to those of standard Brownian motion. Neither a pointwise prime independence assertion nor a joint multivariate periodic cutoff asymptotic is required for this argument.

## 4. Uniform fourth-moment maximal estimate for actual blocks

We give the tightness argument explicitly, since finite-dimensional limits alone do not justify the functional statement. For every consecutive block \(I\) of the ordered positive-variance coordinates, let
\[
              v(I)=\sum_{i\in I}v_{p_i},\qquad
              S_I=\sum_{i\in I}(\xi_{p_i}-\mu_{p_i}).
\]
By (8), there is a single error bound \(\Delta_T=T^{-1+o(1)}\), uniform in all I, such that the independent fourth-moment identity gives
\[
              \mathbb E_T |S_I|^4
                     \le 3v(I)^2+v(I)+\Delta_T.                 \tag{9}
\]
Here \(\mathbb E_T\) denotes the actual finite T-sample. In the auxiliary model only the terms with indices appearing twice or four times are nonzero, and because \(|Z_i|\le1\),
\(\sum_i\mathbb E Z_i^4+6\sum_{i<j}v_i v_j\le v(I)+3v(I)^2\).

If \(v(I)\le1\), there is also the estimate
\[
        \mathbb E_T \left(\sum_{i\in I}|\xi_{p_i}-\mu_{p_i}|\right)^4
                              \le C v(I)+\Delta_T                 \tag{10}
\]
for an absolute C. In the auxiliary model \(\mathbb E|Z_i|=2v_i\), and \(\mathbb E|Z_i|^h\le2v_i\) for h≥1. The expansion groups indices according to their equality partition into r≤4 distinct indices; its sum is bounded by a fixed absolute linear combination of \((2v(I))^r\). Since \(v(I)\le1\), the total is at most \(C v(I)\). Transfer the fourth moment of absolute centered variables using (8). Taking \(\Delta_T\) to be, for example, \(2(P_0 R)^4/T\) works in (9) and (10), with no subset-size dependence beyond \(P_0\).

**Maximal estimate.** Uniformly over every consecutive block I,
\[
 \mathbb E_T
   \max_{J\text{ initial segment of }I}
                  \left|\sum_{i\in J}(\xi_{p_i}-\mu_{p_i})\right|^4
       \le C_1\big(v(I)^2+v(I)\big)+o(1).                         \tag{11}
\]
The \(o(1)\) is uniform in I and the progression. If \(v(I)\le1\), this is immediate from (10). Suppose \(U=v(I)>1\). Subdivide I into two consecutive nonempty subblocks by crossing cumulative variance \(U/2\), putting the crossing coordinate in the first subblock; its variance is at most 1/4. Thus each child has variance at most \(U/2+1/4\), and both children are nonempty since \(U/2>1/2\). Repeat on all nodes of variance greater than one, and stop at leaves of variance at most one.

At depth h, any node has variance at most \(U2^{-h}+1/2\); the sum of node variances at a fixed depth is at most U, because they are disjoint. All active splitting stops by depth \(\lceil\log_2(2U)\rceil+1\), denoted h_max. This gives \(2^{h_{\max}}\le 8U\). Each prefix of I is a union of at most one complete subtree block at each depth and at most one partial leaf: follow the unique descent to the rightmost coordinate of the prefix, retaining an entire left child whenever the descent enters a right child. Thus its sum in absolute value is bounded by the sum, over depths, of the maximum absolute complete-node sum, plus the maximum of the absolute-increment sum within a leaf. Taking L^4 norms and using Minkowski yields the corresponding bound on the L^4 norm of the maximum prefix sum.

For complete nodes at depth h, the fourth power of the maximum is bounded by the sum of their fourth powers. Applying (9) and the foregoing variance estimates bounds its expectation by
\[
          C_2(U^2 2^{-h}+U)+2^h\Delta_T.
\]
For the leaf maximum, applying (10) and summing over at most \(P_0\) leaves bounds its fourth moment by \(C_3 U+P_0\Delta_T\). Therefore the L^4 norm of the maximal prefix sum is bounded by
\[
 C_4\sum_{h=0}^{h_{\max}}(U^{1/2}2^{-h/4}+U^{1/4})
       +\sum_{h=0}^{h_{\max}}(2^h\Delta_T)^{1/4}
       +(C_3U+P_0\Delta_T)^{1/4}.
\]
The geometric first part is \(O(U^{1/2})\); \(U^{1/4}(1+\log U)=O(U^{1/2})\) uniformly for U≥1. The error terms are \(T^{-1/4+o(1)}\) since \(U\le P_0/4=T^{o(1)}\) and \(P_0\Delta_T=T^{-1+o(1)}\). In particular taking the fourth power changes the \(O(U^2)\) bound by at most \(T^{-1/4+o(1)}=o(1)\) uniformly in I. This proves (11).

This estimate is derived entirely from fixed moments of the actual finite progression and a deterministic variance partition. It does not apply a martingale maximal inequality to an array that might fail to be a martingale in that progression.

## 5. Functional tightness

Fix \(0<\delta<1/4\). Partition the ordered indices into consecutive nonempty blocks by crossing consecutive thresholds of cumulative unnormalized variance \(\delta V\), beginning at zero and ending at V. For example cut at each smallest index whose cumulative variance is at least \(j\delta V\), omitting duplicate cuts and adding the last index. For all large T, no duplicate cut can occur since the maximum individual variance is at most 1/4 and \(\delta V\to\infty\). There are at most \(\lceil1/\delta\rceil+1\) blocks; each has variance at most \(\delta V+1/4\), and each except the possibly short last block has variance at least \(\delta V-1/4\).

By (11), Markov's inequality and a union bound, for any \(\varepsilon>0\) the probability that in any block a normalized prefix exceeds \(\varepsilon\) in absolute value is at most
\[
 \frac{C_1}{\varepsilon^4V^2}
        \sum_I(v(I)^2+v(I))
         +\frac{O_\delta(o(1))}{\varepsilon^4 V^2}
 \le \frac{C_5}{\varepsilon^4}\left(\delta+O(1/V)\right)+o(1).
                                                                    \tag{12}
\]
The bound uses \(\sum v(I)=V\) and the maximum block variance. On its complementary event, oscillation within any block of clock times is at most \(2\varepsilon\), including linear interpolation. Since all except the last block have time length at least \(\delta-1/(4V)\ge\delta/2\), any two points of [0,1] at distance at most \(\delta/2\) meet at most three successive blocks (allowing the short final block). Their oscillation is at most \(6\varepsilon\). Thus for the uniform modulus of continuity \(\omega(W,h)=\sup_{|s-t|\le h}|W(s)-W(t)|\),
\[
       \lim_{\delta\downarrow0}\limsup_{T\to\infty}
             \mathbb P_T\{\omega(W_T,\delta/2)>6\varepsilon\}=0.
\]
As \(W_T(0)=0\), this is the usual tightness criterion in \(C[0,1]\) (by Arzelà–Ascoli and the probability modulus criterion). Combined with the finite-dimensional limits of §3 it proves Theorem 1.

## 6. Total variation, exact log-period phase, and rare atoms

The map from t modulo \(M_b\) to the whole indicator vector is deterministic. Splitting the actual interval of length T into complete periods and a remainder shows that the distribution of t residues has total variation distance at most the relative remainder length, less than \(M_b/T\), from uniform residues. Total variation contracts under deterministic maps, giving (4).

For b=1, count the contribution \((1+\lfloor\log_p k\rfloor)\log p\) to \(\log M\) as \(\log p\) once plus \(\log p\) for every j≥1 with \(p^j\le k\). This proves exact (5).

If \(\log k/\log y\to\beta\in(m,m+1)\) with integer m≥1, then the summands for j≤m are \(\vartheta(y)\) for all large k, while
\[
     \sum_{j\ge m+1}\vartheta(\min(y,k^{1/j}))
        \ll (\log k)\,k^{1/(m+1)}=o(y).
\]
Here at most \(\log_2 k\) summands are nonzero, and the classical Chebyshev bound \(\vartheta(x)\ll x\) is enough. The strict exponent gap and finite β ensure the o(y) statement. This gives the coefficient m+1 by the PNT. At integer \(\beta=m\), the terms j≤m−1 are similarly \(\vartheta(y)\); the terms j≥m+1 are o(y). The j=m term is \(\vartheta(\min(y,k^{1/m}))\). If the minimum divided by y tends to a positive constant, its ratio to y tends to the same constant by the PNT; if this ratio tends to zero, Chebyshev gives a vanishing contribution. The first term \(\vartheta(y)\) in (5) is in addition to the m−1 fixed terms. This proves (6) at all three c limits. If y/k→∞, eventually y>k and (5) becomes exactly \(\vartheta(y)+\psi(k)\), where \(\psi(k)=\sum_{p^j\le k}\log p\). The PNT \(\psi(k)\sim k\) now gives coefficient one without a growth restriction. These estimates also give a continuous compactified description at moving integer phase parameters by taking subsequences.

Under (7), the actual finite interval vector has total variation distance at most \(T^{-\eta}\) from [P]'s periodic vector, since b is coprime to every relevant prime. The inequality \(\log M\ge\vartheta(y)\) and PNT imply \(y=O(\log T)\); hence \(\pi(y)=o(\log T)\). In all nondegenerate periodic phases [P] has exact variance \(V\sim v\pi(y)\) and speed \(\pi(y)\); in its large-cutoff Poisson-scale phase, \(H\sim V\le\pi(y)/4\) and \(H\to\infty\). In particular every such speed \(A_T\) tends to infinity and is \(o(\log T)\). Thus
\[
    \sqrt V\,T^{-\eta}\to0,\qquad
    A_T^{-1}\log T^{-\eta}\to-\infty.
\]
The first relation transfers the uniform local probability error in Theorem A, with the exact same model centering and variance. For the second, any event probabilities under the two models differ by at most \(T^{-\eta}\), which is smaller on the exponential scale than every \(e^{-C A_T}\) for fixed C. For the LDP upper bound on a closed set, the triangle inequality and the inequality \(r+s\le2\max(r,s)\) give the same upper rate including an infinite rate. For an open set with finite infimum rate, the periodic lower bound supplies probabilities at least \(e^{-(C+o(1))A_T}\) for finite C, and subtracting \(T^{-\eta}\) changes these by a relative o(1); the open-set bound follows. Infinite open-set lower rates are vacuous. Exactly the same subtraction transfers an individual endpoint atom with finite stated logarithmic rate, including the zero-divisor atom. This proves the remaining assertions of Theorem 2. There is no total-variation claim for the subpower finite intervals of Theorem 1 when (7) fails.

## 7. Sources and scope

[SSW] Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371, https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf. Exact Lucas/Kummer residue count and complete-period product precede this work. We do not infer an actual least-index asymptotic from these counts.

[P] Our independent periodic theorem, *Joint prime-digit phases and a full periodic probability law for small-prime divisor counts of binomial coefficients*, immutable main c4d35e99849b35ef902d0219d58e13788e2345eb, Number-Theory/EcklundErdosSelfridge-Li-BinomialSmallPrimeDivisorCounts-ExactPeriodicGaussianLocalLimit-LargeDeviationPhase-1095-20270102/proof.md. The empirical parameter phases, periodic Gaussian/local limit, rate functions, and logarithmic endpoint rates are imported in Theorem 2. We do not claim them again as novel. The arithmetic progression functional theorem uses none of their difficult phase estimates: it needs only exact conditional Bernoulli variances diverging and the subpower condition.

Eric Li, *Erdős Problem 684 at Density One: Small-prime Parts of Binomial Coefficients and Gaussian Fluctuations*, arXiv:2606.08216v1, https://arxiv.org/abs/2606.08216v1 , Theorem 1.3, already gives a Gaussian law for the **logarithm of the weighted small-prime part** for k→∞ with k≤A log X, uniform n∈[X,2X). The actual source was directly read, including §7 and Lemma 7.2: its proof already transfers every fixed moment of the prime-level weighted sum using CRT and finite interval discrepancy. We explicitly credit that method. That theorem involves valuations, higher carry levels and a weighted variance, not the ascending-prime process of distinct prime indicators treated here. We explicitly credit this prior finite-interval CLT and do not claim the first Gaussian binomial prime-factor law. Classical Lindeberg, method of moments, Cramér–Wold, product CRT, and the tightness criterion are standard tools; the point of the proof is the exact finite interval conditioning and deterministic maximal transfer in the broader subpower range.

No assertion about local limits in the full subpower range, a law uniformly over varying bottom index k for the same random n, a normal approximation for the full uncut prime factor count, or the actual least admissible index g(k) is made. Current direct prior screen: fresh direct WRS 14,045 records (5,935,640 bytes) and AIRR 5,355 (27,800,220 bytes), 06:30 UTC January 2, 2027, full binomial functional-limit/Brownian/small-prime/Gaussian, #684 and Sorenson-Webster aliases: no relevant hit (one unrelated AIRR full-information selection item). Focused current searches located the actual Li theorem and standard binomial divisibility sources, no exact conditional arbitrary progression functional law. Scoped GREEN, not exhaustive. Independent cold reconstruction: combinatorics and discovery both HARD on the exact mathematical draft (23,408 bytes); Director HARD on the complete source-qualified version (24,101 bytes). All independently verified the exact partial p-adic prefix residue bijection, CRT bounded fixed-degree discrepancy, multivariate moment method, deterministic variance-balanced fourth-moment maximal estimate and clock tightness, full-period logarithmic seam coefficients, and exponentially negligible total-variation transfer across all stated finite rate speeds. No mathematical changes after these reviews.
