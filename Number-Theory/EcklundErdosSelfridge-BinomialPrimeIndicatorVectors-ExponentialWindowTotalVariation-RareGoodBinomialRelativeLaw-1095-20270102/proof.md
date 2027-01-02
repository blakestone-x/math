# Exponentially shortened windows for the complete small-prime binomial divisor vector

Blake Stone — January 2, 2027.

## Abstract

Uniform complete-period sampling makes the prime-divisibility indicators of a binomial coefficient with a fixed bottom index independent, but the complete CRT period for all primes p≤k has logarithm asymptotic to 2k. We prove a uniform total-variation approximation to the entire product law in much shorter **actual** windows. For every fixed \(\epsilon>0\), every arithmetic progression of at least
\[
               \exp\big((4(2-\log(2\pi))+\epsilon)k\big)
\]
top indices at least k has its complete small-prime divisor indicator vector within \(e^{-c_\epsilon k/\log k}\) in total variation of the exact conditional CRT product law, for all sufficiently large k. The coefficient \(4(2-\log(2\pi))=0.64849\ldots\) comes from the mismatch variance of a typical target bit pattern. The assertion is uniform over progression steps and initial terms. Separately, the exponentially rarer event that no prime p≤k divides the binomial coefficient has a relative counting asymptotic on all actual windows of length at least \(\exp((2(1-\gamma)+\epsilon)k)\), coefficient approximately \(0.84557\). This rare-event result is proved directly, not inferred from total variation. We use the orthogonal product-kernel lower and upper polynomials from our preceding actual-minimum work, now applied simultaneously to typical target patterns. A target-dependent residue-class refinement further reduces the sufficient coefficients to \(0.56581034245\ldots<0.566\) for full-vector total variation and \(0.66434881036\ldots<0.665\) for the relative good-binomial count, uniformly in every progression. Neither a sharp threshold nor a first-index claim is made.

## 1. Statement and conditional model

Let k tend through positive integers to infinity, put \(K=k/\log k\), and take n=a+bt with \(1\le t\le T\) uniformly, where a is an integer and b a positive integer and all sampled n are at least k. There is no upper bound on a or b. Write
\[
                    X_p(n)=\mathbf1_{\{p\mid \binom nk\}},
                      \qquad  p\le k\text{ prime}.
\]
Let \(d_p=1+\lfloor\log_p k\rfloor\), and use the exact conditional product law of the indicators \(X_p\) when t is uniform over a full common period (as in [F]). Explicitly, \(s_p=\min(d_p,v_p(b))\), and the first \(s_p\) digits of n modulo \(p^{s_p}\) are fixed to those of a, while the remaining \(d_p-s_p\) digits are independent uniform over \(\{0,\ldots,p-1\}\). Thus the no-divisibility probability \(q'_p\) is zero if any fixed digit is smaller than its counterpart in k, and otherwise is
\[
                   q'_p=\prod_{j=s_p}^{d_p-1}(1-a_{p,j}/p),
\]
where \(a_{p,j}\) are the base-p digits of k. CRT makes these patterns independent at distinct primes. The same argument also gives the refined bit model used below.

Let \(\kappa=2-\log(2\pi)>0\) and \(a_*=1-\gamma>0\).

**Theorem 1.** For every \(\epsilon>0\) there exist \(c_\epsilon>0\) and a threshold depending on \(\epsilon\) such that, for every integer k beyond that threshold and every progression above with
\[
                         T\ge e^{(4\kappa+\epsilon)k},
\]
the total variation distance between the actual vector \((X_p:p\le k)\) and the exact conditional independent CRT law of that vector is at most \(e^{-c_\epsilon K}\).

In particular for b=1, the comparison law is the usual product of Bernoulli variables with no-divisibility probabilities given by the complete digit product, and no conditioning is required. This theorem concerns the entire indicator vector, not only the total count. We prove it for a more informative joint vector where the two relevant digit failures at each sufficiently large prime are kept separate. The uniform error also transfers the periodic Gaussian local limit for the count \(S=\sum X_p\), since its exact model variance is at most \(\pi(k)/4\); the same holds under a progression's conditional model whenever its exact variance diverges. We do not require this divergence for Theorem 1 itself.

**Theorem 2.** Under the same progression hypotheses, let \(P_b=\prod_{p\le k}q'_p\). If \(P_b=0\), there are no actual good values of n in the progression. If \(P_b>0\), then for every fixed \(\epsilon>0\), uniformly in a,b,T with
\[
                        T\ge e^{(2a_*+\epsilon)k},
\]
one has
\[
 \frac1T\#\{1\le t\le T:
                  p\nmid\binom{a+bt}k\text{ for all }p\le k\}
                         = P_b(1+O(e^{-c'_\epsilon K})),         \tag{1}
\]
for some \(c'_\epsilon>0\). The implicit constant and threshold depend only on \(\epsilon\). In particular in ordinary intervals \(P_b=P_{\rm per}\), the familiar product density of good-binomial indices. The result estimates the number in actual intervals of this length to relative accuracy. It does not imply that shorter windows of length \(\exp(O(k/\log k))\) have the same relative density, and does not improve the companion's deterministic first-index bound obtained by fixing additional digits.

We explicitly credit Li's prime-variance constant in his weighted carry CLT [L] as well as the mean constant \(1-\gamma\) in the same paper. The constants here concern the different observable, namely the entire vector of prime divisor indicators sampled in exponential-length windows. The orthogonal kernel is [B]'s exact lower-sieve construction. This paper adds its uniform two-sided target-pattern use, the typical-pattern concentration and information tail, and the resulting total-variation and rare relative-count theorem.

## 2. Separate low and upper digit coordinates

Choose \(Y=k^{2/3}\). For p≤Y retain \(X_p\) as one bit. These small-prime bits have joint period dividing
\[
        M_s=\prod_{p\le Y}p^{d_p-s_p},\qquad
        \log M_s\le \sum_{p\le Y}\log(kp)
                           =O(Y\log k)=o(k).                    \tag{2}
\]
For p>Y there are exactly two potentially relevant digits of k (since p²>k), with lower digit \(k-p\lfloor k/p\rfloor\) and upper digit \(\lfloor k/p\rfloor\). Refine the indicator into the lower digit-failure bit and the upper digit-failure bit: a digit fails if the corresponding digit of n is smaller than that of k. The prime divides the binomial coefficient exactly when at least one fails.

Within each large prime p, an initial digit is fixed precisely when its index is less than \(s_p\); omit deterministic bits, remembering their values. In the auxiliary complete-period t distribution, the remaining free bits are mutually independent Bernoulli variables, both within this prime and across primes. This follows from the permutation proof of the conditional CRT digit law in §1, including the s_p=0 case where a complete \(p^2\)-period samples the two digits independently. The bad probabilities of free lower bits are
\[
                       u_p=\{k/p\},
\]
and those of free upper bits are
\[
                       w_p=\lfloor k/p\rfloor/p\le k/p^2.
\]
Every free lower bit has an individual period in t dividing p. A free upper bit has period dividing p² (and if exactly one initial digit is fixed, it has period dividing p). Thus we can use p for the lower bound on the period cost and p² for the upper, without multiplying by the full common period. The two types are denoted by families \({\cal L},{\cal U}\).

If some free bit has probability zero or one, it is actually deterministic on its full period and on every finite interval; omit it too. Let N be the total number of remaining bits in the two large-prime families. We have \(N\le2\pi(k)=O(K)\) by the PNT. The upper bad mean, even if all upper bits are free, satisfies
\[
        \sum_{p>Y}w_p\le k\sum_{m>Y}m^{-2}=O(k^{1/3})=o(K).       \tag{3}
\]
The target refined vector will consist of the small-prime indicator bits and these separate free large-prime digit bits (fixed or omitted deterministic bits may subsequently be filled in). Its auxiliary product law is exact; the small-prime bits, one per distinct prime, are independent of all the other prime coordinates as well.

## 3. Two elementary prime sums

We will use
\[
 \sum_{Y<p\le k}u_p=(a_*+o(1))K,\qquad
 \sum_{Y<p\le k}u_p(1-u_p)=(\kappa+o(1))K.                       \tag{4}
\]
These are the same mean and variance integrals as in Li's prime-level analysis; we give the short unweighted derivation. Under the variable \(t=p/k\), for any fixed \(A\in(0,1)\) the empirical prime measure \((\log k/k)\sum_{Ak<p\le k}\delta_{p/k}\) converges weakly to Lebesgue measure on [A,1] by ordinary PNT on fixed-ratio intervals. The functions \(\{1/t\}\), \(\{1/t\}(1-\{1/t\})\) are bounded and piecewise continuous with finitely many seams on that interval. The lower range \(p<Ak\) contributes \(O((A+o(1))K)\) by the PNT; for fixed A the cutoff Y is smaller than Ak eventually. Thus the limiting integrals on (0,1] are exact. The j-th bands \(1/(j+1)<t\le1/j\) contribute
\[
 \int_0^1\frac{x}{(j+x)^2}dx
      =\log(1+1/j)-1/(j+1)
\]
to the first integral and
\[
 \int_0^1\frac{x(1-x)}{(j+x)^2}dx
      =(2j+1)\log(1+1/j)-2
\]
to the second, by substituting \(x=1/t-j\). Summing the first expression for j≤J gives \(\log(J+1)-H_{J+1}+1\to1-\gamma\). Summing the second gives \((2J+1)\log(J+1)-2\log(J!)-2J\to2-\log(2π)\) by Stirling. This proves (4). The inequalities for a subset of free lower bits are upper bounds by the full nonnegative sums in (4), uniformly over the progression.

## 4. The kernel two-sided probability transfer for a prescribed pattern

Fix a target vector z of the refined bits having positive auxiliary probability \(P_z\). Its small-prime pattern indicator is denoted \(I_s\); it is periodic modulo \(M_s\) and has mean \(P_s>0\). At each remaining free large-prime bit define the **mismatch** bit \(B_i\) to be one if the actual bit differs from its target value z_i, zero otherwise. In the auxiliary product measure, these are independent Bernoulli variables with probabilities \(\beta_i\), equal to the original bad probability if the target bit is zero, or to its complement if the target bit is one. Thus the desired probability at that coordinate is \(q_i=1-\beta_i>0\). There is no need for an upper bound on the individual mismatch probability away from one. Let
\[
                     B_{\cal A}=\sum_{i\in{\cal A}}\beta_i
                           \quad({\cal A}={\cal L},{\cal U}),
 \quad                     P_d=\prod_i q_i,\qquad P_z=P_sP_d.
\]

Let \(\alpha>0,\ \lambda=\log(1+\alpha)>0,\) and \(h>0\), fixed real constants to be chosen small relative to \(\epsilon\). Use the normalized orthogonal kernel [B] independently for \({\cal A}={\cal L},{\cal U}\):
\[
 d_{\cal A}=\lceil (1+\alpha)B_{\cal A}+hK\rceil,\quad
 K_{\cal A}(x)=\sum_{\substack{S\subseteq{\cal A}\\|S|\le d_{\cal A}}}
                                  \prod_{i\in S}\frac{\beta_i-x_i}{q_i},
 \qquad Q_{\cal A}=K_{\cal A}/K_{\cal A}(0).
\]
For clarity this kernel has its own notation K_A, distinct from \(K=k/\log k\). Orthogonality of the centered factors gives
\[
 \mathbb E K_{\cal A}(B)^2=K_{\cal A}(0),\quad
 P_{\cal A}K_{\cal A}(0)=1-\tau_{\cal A},\quad
 P_{\cal A}=\prod_{i\in{\cal A}}q_i,\quad
 \tau_{\cal A}=\Pr\big(\sum_{i\in{\cal A}}B_i>d_{\cal A}\big).
\]
The second identity follows by expanding the probability of at most \(d_{\cal A}\) mismatches. It does not require an identical-parameter distribution. Exponential Markov at \(\lambda\) gives
\[
 \tau_{\cal A}\le
 \exp(-\lambda d_{\cal A}+\alpha B_{\cal A})\le e^{-\lambda hK},
\]
because \((1+\alpha)\lambda>\alpha\). A degree exceeding the number of bits simply gives the full kernel and \(\tau_{\cal A}=0\).

Put \(Q=Q_{\cal L}Q_{\cal U}\) and \(W=\sum_i B_i\). Pointwise on the Boolean cube,
\[
      I_s(1-W)Q^2\ \le\ \mathbf1_{\{\text{whole target }z\}}
                               \ \le\ I_s Q^2.                   \tag{5}
\]
Indeed at no mismatch Q=1, and otherwise W≥1 and Q²≥0. Independence of the small pattern and these bits gives the exact auxiliary upper-expectation formula
\[
                \mathbb E_{\rm per} I_sQ^2
                       = P_z /[(1-\tau_{\cal L})(1-\tau_{\cal U})].
\]
The auxiliary lower expectation is at least \(P_z\) minus N times the off-target contribution of the upper polynomial. Consequently both expected bounds in (5) are
\[
                             P_z(1+O(e^{-cK}))                  \tag{6}
\]
with \(c>0\) depending only on \(\alpha,h\), for all large k. The factor N=O(K) is absorbed in the exponential slack. This is a two-sided extension of the lower polynomial used for the companion's actual existence proof.

Control ordinary monomial coefficient \(\ell^1\) norms. Each factor \((\beta_i-x_i)/q_i\) has coefficient sum at most \(2/q_i\), and \(K_{\cal A}(0)\ge1\). Thus
\[
        \|Q^2\|_1,\ \|(1-W)Q^2\|_1
                  \ \le\ (1+N) 9^N P_d^{-2}.                   \tag{7}
\]
We used \(\prod_i(1+2/q_i)\le3^N\prod_i q_i^{-1}\) before squaring, and the submultiplicativity of the \(\ell^1\) norm. In particular arbitrarily small desired coordinate probabilities are permitted; their cost appears transparently in \(P_d^{-2}\).

Any monomial in either polynomial has at most \(2d_{\cal L}+1\) lower and \(2d_{\cal U}+1\) upper mismatch variables, counting multiplicities. As indicators, repeated powers collapse, and the actual period in t of the product, multiplied by \(I_s\), is at most
\[
                 Q_{\max}=M_s k^{2d_{\cal L}+1+
                                       2(2d_{\cal U}+1)}.        \tag{8}
\]
The factor \(I_s\) is viewed here as a single periodic indicator, so it has no coefficient expansion overhead. Each event product is periodic and its finite T average differs from its auxiliary mean by at most \(Q_{\max}/T\) by division into complete periods and one remainder. The same remains true if both digit types at a prime occur, because their actual shared period divides the product bound. It follows from (7) that the discrepancy of either bound in (5) is at most
\[
                         \frac{(1+N)9^N P_d^{-2}Q_{\max}}{T}.     \tag{9}
\]
This is an exact finite progression estimate and uses no independence on the actual incomplete period. Equations (5)–(9) will be used uniformly over suitable target patterns.

## 5. Typical patterns and the full joint total-variation law

Draw z in the auxiliary refined product distribution, not from the actual interval. The random quantities \(B_{\cal L}(z),B_{\cal U}(z)\) are then sums of independent numbers in [0,1]: for an original bit with one-probability u the mismatch parameter equals u with probability 1−u, and 1−u with probability u. Its expectation equals \(2u(1-u)\). By (3),(4),
\[
 \mathbb E_{\rm per} B_{\cal L}(z)
                     \le (2\kappa+o(1))K,\qquad
 \mathbb E_{\rm per} B_{\cal U}(z)=O(k^{1/3})=o(K).
\]
For any fixed \(r>0\), Hoeffding's bounded independent sum inequality, and \(N\le2\pi(k)=O(K)\), therefore give
\[
 \Pr_{\rm per}\big(B_{\cal L}(z)>(2\kappa+r)K
                         \text{ or } B_{\cal U}(z)>rK\big)
                      \le 2e^{-c_r K},                           \tag{10}
\]
uniformly over the progression. This holds also if a family is empty, with a vanished tail in that case.

The information of the target pattern, \(-\log P_z\), also has a simple uniform tail bound. The support size of the whole refined vector is at most \(2^{2\pi(k)}=e^{O(K)}\) (small bits plus at most two bits at every larger prime). Hence
\[
       \mathbb E_{\rm per} P_z^{-1/2}
              =\sum_{z:P_z>0}\sqrt{P_z}
              \le \sqrt{|\operatorname{supp}P|}=e^{O(K)}
\]
by Cauchy–Schwarz and \(\sum P_z=1\). Thus for any fixed \(\eta>0\),
\[
                 \Pr_{\rm per}(-\log P_z>\eta k)
                      \le e^{-\eta k/2+O(K)}.                   \tag{11}
\]
This information control is independent of whether certain bits have highly skewed probabilities. It applies equally to all conditional progression laws.

Fix \(\epsilon>0\). Choose positive \(r,h,\alpha\), sufficiently small that
\[
              2(1+\alpha)(2\kappa+3r)+6h
                              \le 4\kappa+\epsilon/4,
\]
and set \(\eta=\epsilon/100\). Call a target typical if it satisfies the two inequalities inside (10) and \(-\log P_z\le\eta k\). The auxiliary mass of the atypical targets is at most \(e^{-c_1K}\) for some \(c_1=c_1(\epsilon)>0\) by (10),(11). For any typical target, (2),(8), with the chosen two degrees, give
\[
                  \log Q_{\max}
                        \le (4\kappa+\epsilon/4+o(1))k.
\]
The \(o(1)\) is uniform: the small-prime period cost is bounded by (2), rounding costs O(log k), and all constants have been fixed.

Also \(P_d\ge P_z\ge e^{-\eta k}\). If \(T\ge e^{(4\kappa+\epsilon)k}\), the discrepancy (9) is therefore at most
\[
      \exp\big(-(3\epsilon/4-2\eta-o(1))k\big)
                     \le e^{-\epsilon k/2}
\]
for all sufficiently large k, uniformly over typical targets and progression. Dividing this absolute error by \(P_z\) keeps it exponentially small in k, because \(\eta=\epsilon/100\). Combining (5),(6) yields
\[
                   P^{\rm actual}_z=P_z(1+O(e^{-c_2K}))
                       \qquad(z\text{ typical}),                \tag{12}
\]
for a uniform \(c_2>0\).

Now sum (12) over all typical patterns, without a count of how many there are: the error is **relative to each pattern's mass**, and \(\sum_z P_z=1\). Hence the sum of absolute probability differences on the typical set is \(O(e^{-c_2K})\). The actual mass of the atypical set is at most its auxiliary mass plus that same error, because total actual mass and total auxiliary mass are each exactly one. The contribution to the \(\ell^1\) difference on the complement is bounded by the sum of these two masses. We obtain total variation at most \(O(e^{-c_3K})\) for a constant \(c_3>0\), and by decreasing it slightly may express this as \(e^{-c_\epsilon K}\) for all large k. The refined vector maps deterministically to \((X_p:p\le k)\), restoring any deterministic bits and taking the Boolean OR of the two large-prime digit failures, so total variation again can only decrease. This proves Theorem 1.

For the local count consequence, the periodic independent Bernoulli local central limit theorem with variance \(V\to\infty\) holds for arbitrary parameters (as established in [P, Theorem A] by characteristic-function inversion; the analytic prime phase was not needed for that probabilistic argument). The distance just proved is \(o(V^{-1/2})\) since \(V\le\pi(k)/4\) by independence. Hence the uniform local Gaussian error and the weak Gaussian limit are unchanged for an actual progression, with its exact conditional mean and variance. In applications without conditioning the explicit variance constant and phase law are those of [P]. We make no inference from (12) for an arbitrary atypical pattern, and in particular total variation alone does not give the rare zero-divisor relative error.

## 6. The rare good-binomial event: a separate relative estimate

Consider now precisely the all-no-divisibility event. If a fixed initial digit at any prime is too small, then this is impossible even on the full period; this is exactly the case that the auxiliary probability \(P_b=\prod q'_p\) vanishes. Conversely if every fixed digit is adequate, then the remaining coordinate factors are all positive and \(P_b>0\). For the large primes retain target zero for each free lower and upper digit-failure bit; for small primes require all \(X_p=0\). The corresponding refined target has probability \(P_b\), and the mismatch means are the sums of the remaining bad probabilities:
\[
                     B_{\cal L}\le(a_*+o(1))K,\qquad
                     B_{\cal U}=o(K),
\]
uniformly, by (3),(4). These values are deterministic and do not use the typical-target argument.

We also have the uniform lower bound
\[
                 P_b\ge P_{\rm per}=\prod_{p\le k}q_p
                                \ge e^{-C K}                    \tag{13}
\]
for a constant C and all large k: adequate fixed initial digits only remove factors in (0,1] from the unconditional no-divisibility product. The final bound is the known exact residue-density asymptotic in our earlier [D] (with \(-\log P_{\rm per}\sim C_0 k/\log k\)) and [P]'s periodic endpoint rate, explicitly credited. We use only its coarse consequence (13), not any heuristic about the actual minimum.

Apply §§4–5's two-sided comparison to this single target. Choose \(\alpha,h>0\) small enough that
\[
                          2(1+\alpha)a_*+6h
                                        <2a_*+\epsilon/4.
\]
By (2),(8), \(\log Q_{\max}\le(2a_*+\epsilon/4+o(1))k\). In (9) the coefficient sum is only \(\exp(O(K))\) by (13), since \(P_d\ge P_b\). If \(T\ge e^{(2a_*+\epsilon)k}\), then the absolute discrepancy is at most \(e^{-\epsilon k/2}\) for all large k; division by \(P_b\ge e^{-CK}\) keeps it exponentially smaller than \(e^{-cK}\). Together with (6) this proves the relative count (1). Notice that this is a direct polynomial bound for the rare target, with separate degree costs, rather than a consequence of a total-variation estimate whose error might exceed the target probability.

For b coprime to all p≤k, or b=1, the same unconditional density occurs on each progression. For other b the probability is exactly the conditional product, which can be zero; we neither average over b nor assume independence of an adversarially chosen fixed prefix. This completes Theorem 2.

## 7. Stronger thresholds by fixing target-dependent high-mismatch lower digits

We can improve both preceding theorems without altering their simpler proofs. For any target pattern, fix the expensive lower mismatch coordinates entirely, leaving the others for the kernel. The set of fixed coordinates is allowed to depend on the target, since we estimate one target probability at a time before summing.

Define
\[
 \begin{split}
 G(u)&=(1-u)\min(1,2u)+u\min(1,2(1-u)),\\
 C_{\rm TV}&=\int_0^1 G(\{1/t\})\,dt
              =\sum_{j\ge1}\int_0^1\frac{G(u)}{(j+u)^2}\,du,\\
 C_{\rm good}&=\int_0^1\min(1,2\{1/t\})\,dt
              =1-\gamma-2\log\Gamma(3/2).
 \end{split}                                                       \tag{14}
\]
The series is convergent by \(G\le1\) and the \(j^{-2}\) bound. Numerically \(C_{\rm TV}=0.56581034245\ldots<0.566\) (an exact rational upper certificate is below) and \(C_{\rm good}=0.66434881036\ldots<0.665\) by [B]'s exact numerical certificate.

**Theorem 3 (stronger joint and rare transfer).** Theorem 1 holds with \(4\kappa\) replaced by \(C_{\rm TV}\), and Theorem 2 holds with \(2a_*\) replaced by \(C_{\rm good}\), with the same quantifiers, error forms, and arbitrary progression hypotheses. In particular full-vector total variation is exponentially small in \(k/\log k\) already for actual windows of length at least \(\exp(0.566k)\), and the actual relative good-binomial count (1) holds in every window of length at least \(\exp(0.665k)\).

### 7.1. Partitioning the actual interval for each fixed target

Work with the same refined vector as in §2, the same target z of positive auxiliary probability, and its corresponding mismatch probabilities \(\beta_i\). For this target define the set \({\cal J}\subseteq{\cal L}\) of lower-digit coordinates with \(\beta_i>1/2\). (Either choice at equality gives the same asymptotic cost.) Set
\[
                         D_z=M_s\prod_{p_i\in{\cal J}}p_i .
\]
The factors of this product are coprime: \(M_s\) involves only primes p≤Y, and each large prime labels at most one free lower mismatch coordinate. The t-residue modulo \(D_z\) fixes all small-prime bits and the selected lower bits. Call a residue class viable if it agrees with z at those bits. By CRT, exactly \(D_z P_{\rm fixed}\) of its residue classes are viable, where
\[
                       P_{\rm fixed}=P_s\prod_{i\in{\cal J}}q_i.
\]
This is an exact integer because it counts classes of a full period. The remaining target probability is \(P_{\rm rem}=P_z/P_{\rm fixed}\ge P_z\).

For each viable class \(t=c+D_z j\) intersected with \(1\le t\le T\), the remaining free lower bits and all remaining upper bits have the same one-coordinate auxiliary probabilities as in the original progression, and are independent on their new common period in j. To check this without assuming conditional independence on a finite interval, first consider a selected lower bit at prime p: it was free, so the original step b is a unit mod p, and \(D_z\) contains p exactly once. Hence in this class the new original-index step \(bD_z\) has p-adic valuation one, fixing the lower digit exactly while the upper digit is still uniform modulo p over its new complete period. At nonselected large primes D_z is a unit, and therefore leaves the original number of fixed digits and the free digit distribution unchanged. Small primes have no remaining random bits in this class. CRT across the remaining effective prime-power factors proves the assertion directly. Any original upper bit fixed by the old progression remains fixed; a newly fixed lower bit is not counted among the remaining mismatches.

Thus the two-sided kernel in §4 applies inside each viable class, with no small-prime factor, with lower mean
\[
                  B_{\rm rem}=\sum_{i\in{\cal L}\setminus{\cal J}}\beta_i,
\]
and upper mean \(B_{\cal U}\) unchanged. Periods in j are still bounded by p for free lower bits and p² for free upper bits (the latter may improve to p at a selected prime, but we do not need this saving). Every class has either \(\lfloor T/D_z\rfloor\) or \(\lceil T/D_z\rceil\) sampled integers. We will ensure \(T/D_z\) is exponentially large.

For the two kernels choose \(d_L=\lceil(1+\alpha)B_{\rm rem}+hK\rceil\) and \(d_U=\lceil(1+\alpha)B_{\cal U}+hK\rceil\) as before. Including the division into residue classes, the combined period-cost exponent is bounded by
\[
 \begin{split}
 \log D_z+(2d_L+1+2(2d_U+1))\log k
 &\le o(k)+
     [A_z+2\alpha B_{\rm rem}+4(1+\alpha)B_{\cal U}+6hK
                                                    +O(1)]\log k,\\
 A_z&=\sum_{i\in{\cal L}}\min(1,2\beta_i).
 \end{split}                                                       \tag{15}
\]
Indeed \(\log M_s=o(k)\), each fixed lower prime costs at most \(\log k\), and the leading lower degree from the remaining bits is \(2\sum_{\rm rem}\beta_i\log k\). Their sum is exactly at most \(A_z\log k\) because \(\min(1,2\beta)=1\) on the selected set and equals \(2\beta\) elsewhere. Neither the entropy of the fixed prefixes nor the number of viable classes is inserted as a multiplicative loss in (15): the class count is handled relatively below.

Suppose we have bounds \(A_z\le (C+r)K\), \(B_{\cal U}\le rK\), and \(P_z\ge e^{-\eta k}\), for some fixed C≥0, small positive r,η. Choose \(\alpha,h,r>0\), sufficiently small relative to a prescribed \(\epsilon>0\), so that (15) is at most \((C+\epsilon/4+o(1))k\). This is possible uniformly since \(B_{\rm rem}\le N=O(K)\). In particular if \(T\ge e^{(C+\epsilon)k}\), then \(T/D_z\ge e^{\epsilon k/2}\) eventually. Every class therefore has length at least \(T/(2D_z)\). Applying (7)–(9) to its remaining bits, \(P_{\rm rem}\ge P_z\ge e^{-\eta k}\) bounds the \(\ell^1\) normalization overhead by \(\exp(2\eta k+O(K))\) uniformly. The absolute discrepancy in each class average is at most
\[
            2\exp(-(3\epsilon/4-2\eta-o(1))k).
\]
Take \(\eta=\epsilon/100\); after dividing by the remaining target probability this error is exponentially small in k. The two-sided bracket expectation (6), with tail \(e^{-\lambda hK}\) again, shows for every viable class the actual fraction of remaining target successes is
\[
                            P_{\rm rem}(1+O(e^{-cK})),
\]
with the same uniform \(c>0\).

Finally sum these conditional counts over all viable classes. Their total number of sampled t values is exactly
\[
 \sum_{c\ {\rm viable}} T_c
       = (D_zP_{\rm fixed})(T/D_z+O(1))
       = T P_{\rm fixed}(1+O(D_z/T)).
\]
The \(O(1)\) discrepancy for each class is bounded by one, and the number of viable classes is exactly \(D_zP_{\rm fixed}\), so even very rare fixed prefixes do not inflate the error relative to \(T P_{\rm fixed}\). Multiplying by the uniformly controlled remaining fraction and dividing by T gives
\[
                      P^{\rm actual}_z=P_z(1+O(e^{-c'K})).       \tag{16}
\]
This proves the target-wise cost improvement, including all the class-size roundings even when \(T\) is not a multiple of \(D_z\). The actual finite progression was partitioned into its own residue classes, not supplemented with nonexistent uniformly sampled residues.

### 7.2. Typical effective cost and total variation

Under the auxiliary target law, the independent summands in \(A_z\) are in [0,1]. At an originally free lower bit of parameter u, the value \(\beta=u\) occurs with probability 1−u, while \(\beta=1-u\) occurs with probability u. The expected contribution \(\min(1,2\beta)\) is exactly \(G(u)\). For \(u\in[0,1/2]\),
\[
               G(u)=3u-2u^2,\qquad
               G(1-u)=G(u).
\]
Applying precisely the compact prime-band argument used for (4), since G is bounded and continuous, gives the unconditioned total
\[
            \sum_{Y<p\le k}G(\{k/p\})=(C_{\rm TV}+o(1))K .
\]
Every progression's free-coordinate expectation is bounded above by this total. By Hoeffding, for every fixed \(r>0\) the auxiliary probability \(A_z>(C_{\rm TV}+r)K\) is at most \(e^{-c_rK}\), uniformly, and the independent upper-mismatch and information tails (10),(11) are unchanged. Thus the set of targets satisfying all three requirements for (16), with \(C=C_{\rm TV}\) and \(\eta=\epsilon/100\), has auxiliary mass \(1-O(e^{-c_1K})\). Summing its uniform relative estimates, exactly as in §5, yields exponentially small total variation on the refined bit vector and hence its deterministic projection to the prime-indicator vector. There is no multiplication by the number of patterns or residue classes. This proves Theorem 3's first statement.

The coefficient is strictly smaller than the preceding \(4\kappa\): for \(0<u<1/2\) the difference \(4u(1-u)-G(u)=u-2u^2\) is positive, and the analogous difference holds on the reflected interval \(1/2<u<1\). This is a strict positive-measure gain in the integral in (14).

Here is a fully rational certificate for \(C_{\rm TV}<0.566\). Write \(f(u)=\sum_{j\ge1}(j+u)^{-2}\) on [0,1]. The positive function satisfies \(f<2,\ |f'|<4,\ f''<12\) by elementary integral bounds for the convergent series of reciprocal squares, cubes and fourth powers. On each half of the interval, G is a quadratic, \(0\le G\le1,\ |G'|\le3,\ |G''|=4\). Thus \(|(Gf)''|\le44<48\) on each half; at 1/2 apply separately on the two sides. On the uniform mesh with even denominator \(M=512\), the composite trapezoidal error in the integral is at most \(48/(12M^2)=4/M^2\) (the length-one bound follows by summing the usual elementary one-cell error, using the split at 1/2). At a mesh node \(u=i/M\), bound the tail \(j>J=1000\) of f by \(1/(J+u)\) from the decreasing integral test. To avoid huge rational denominators in finite summation, let \(Q=2^{64}\), and define integer upper numerators
\[
 U_i=\left\lceil\frac{QM}{JM+i}\right\rceil+
       \sum_{j=1}^{J}\left\lceil
                       \frac{QM^2}{(jM+i)^2}\right\rceil,
 \qquad
 g_i=3v_iM-2v_i^2,\quad v_i=\min(i,M-i).
\]
Then \(f(i/M)\le U_i/Q\), \(G(i/M)=g_i/M^2\). With weights \(w_i=1\) at the two endpoints and 2 otherwise, the upper trapezoidal estimate plus the rigorous error gives
\[
 C_{\rm TV}\le\frac{\sum_{i=0}^M w_i g_i U_i}{2M^3Q}
                     +\frac4{M^2}
              =\frac{175114139990546672625131997}
                     {309485009821345068724781056}
              <\frac{566}{1000}.                                \tag{17}
\]
The integer sum and final strict comparison are checked in the companion finite diagnostic `EcklundErdosSelfridge-TargetDependentWindowTV-ExactQuadratureCertificate-1095-20270102.py` (549 bytes, exact Fraction replay PASS); no floating-point quadrature is used in the bound. The approximate decimal value in (14) is merely descriptive. Equation (17) and any fixed strict margin between its right side and 0.566 justify the stated sufficient window length.

### 7.3. Rare good-binomial relative count at the sharper coefficient

When the conditional no-divisor event has positive probability, its target mismatch probabilities are simply the unconditioned allowed digit bad probabilities at the free coordinates. Thus
\[
               A_z\le (C_{\rm good}+o(1))K,\quad
               B_{\cal U}=o(K),\quad P_z=P_b\ge e^{-C_4 K}
\]
by the same prime integral for \(\min(1,2u)\), (3), and (13). These are uniform over the progression, independently of typical-pattern concentration. For any fixed \(\epsilon>0\) the target-wise (16) therefore applies with \(C=C_{\rm good}\) and arbitrary small fixed r,η (the information bound is automatic for sufficiently large k). This proves (1) at the sharper threshold for every viable progression; the zero case remains exactly impossible. For completeness the integral identity is
\[
 C_{\rm good}=1-\sum_{j\ge1}\int_0^{1/2}
                               \frac{1-2u}{(j+u)^2}\,du
       =1-\sum_{j\ge1}\left(\frac1j-2\log(1+1/(2j))\right)
       =1-\gamma-2\log\Gamma(3/2).
\]
The intermediate elementary integral and final Euler-product identity are exactly those in [B], with its certified strict numerical bound below 0.665. Thus Theorem 3's rare endpoint is at the same sufficient exponent as the companion's actual minimum, but now provides an actual **relative density** in every sufficiently long progression, not only an existence bound. It comes from estimating each viable conditioned residue class and then summing, and does not follow from total variation.

## 8. Comparisons and source scope

The full-period modulus for b=1 is \(M=\prod_{p\le k}p^{1+\lfloor\log_p k\rfloor}\); its exact logarithm is \(\vartheta(k)+\psi(k)=(2+o(1))k\). Simple remainder partition yields total variation upper bound M/T, useful only above that full-period scale. The present theorem's sufficient exponent coefficient \(C_{\rm TV}<0.566\) improves the simpler \(4\kappa=4(2-\log(2\pi))\), whereas the complete period has coefficient two. We do not claim either new coefficient is an optimal threshold. The stronger rare-window relative density theorem has the same sufficient coefficient as the preceding actual first-good-index bound, but its uniform relative count is distinct and uses all viable residue classes rather than one selected progression.

[EES] Ecklund, Erdős and Selfridge, Mathematics of Computation 28 (1974), 647–649, actual https://users.renyi.hu/~p_erdos/1974-01.pdf. Their Erdős–Selfridge function asks for the first admissible n>k+1. The residual periodic density and a fixed-k large-x count are studied by [SSW], Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, DOI 10.2140/obs.2020.4.371, https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf. Their actual Theorem 5.2, printed p.378, was reopened in full: it proves the relative asymptotic count by dividing x into complete periods (M_k) and one remainder, so its stated proof has relative error (O(M_k/x)). We credit the unconditional count itself; our relative law saves the leading exponential window size and is uniform over actual shifted arithmetic progressions. Neither the first-index lower bound nor a heuristic extrapolation of that residue density is claimed in this note. The exact historical lcm comparison and its finite exception classification in Yang and Davis (2026, actual https://itsdavis.com/solved-conjectures/results/erdos-1095-uniform-lcm/proof/) are credited separately and not reasserted as novel.

[L] Eric Li, *Erdős Problem 684 at Density One: Small-prime Parts of Binomial Coefficients and Gaussian Fluctuations*, arXiv:2606.08216v1, https://arxiv.org/html/2606.08216v1. Actual Theorem 1.3, Lemmas 7.1–7.2 and proof strategy directly read: the constant \(2-\log(2π)\) is the known prime-level weighted carry variance constant, and the fixed-moment finite-period transfer is also explicitly prior. His mean formula gives \(1-\gamma\). Our unweighted derivation (4) is the same band-integral mechanism, not a new numerical constant. His theorem concerns scalar weighted log small-prime parts in a logarithmic bottom-index range; here the different complete divisor-bit vector is controlled in total variation on exponential windows, including arbitrary conditional arithmetic progressions.

[B] Our companion *An orthogonal Bernoulli kernel lower sieve for the actual Erdős–Selfridge minimum: exp(0.665 k)*, mathematical core 20,751 bytes, January 2, 2027, immutable main 2515151ee0d48ee21401bc397996bee5d3dde4c8, https://raw.githubusercontent.com/blakestone-x/math/2515151ee0d48ee21401bc397996bee5d3dde4c8/Number-Theory/EcklundErdosSelfridge-GoodBinomialActualMinimum-OrthogonalBernoulliKernelLowerSieve-ExponentialCoefficient0665-1095-20270102/proof.md . Its exact finite product kernel and lower-square polynomial are imported and independently cold-audited. The Selberg square-weight framework and product-space orthogonality are classical. The target-dependent two-sided refinement, information-controlled uniform coefficient mass, and summation of relative typical-pattern errors are the additional arguments here. Earlier .804 split-Bonferroni actual bound immutable fe5610aee91900fbd350a07da64006dd3b34b999 is the source of separate lower and upper digit degree costs.

[D] Our inverse density all-log-order paper, immutable e959c5eba2f4885c2d358b7b4e8542a799e583b1, https://raw.githubusercontent.com/blakestone-x/math/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md. Its leading density exponent gives (13).

[P] Our periodic full local Gaussian and large-deviation law, immutable c4d35e99849b35ef902d0219d58e13788e2345eb, Number-Theory/EcklundErdosSelfridge-Li-BinomialSmallPrimeDivisorCounts-ExactPeriodicGaussianLocalLimit-LargeDeviationPhase-1095-20270102/proof.md, credited for independent-array local estimates and the endpoint log rate. [F] our conditional AP finite-interval functional Gaussian law, January 2, 2027, exact mathematical core 23,408 bytes, immutable main 178603345382eb1b283573af7ecdb5ca24f66c24, https://raw.githubusercontent.com/blakestone-x/math/178603345382eb1b283573af7ecdb5ca24f66c24/Number-Theory/EcklundErdosSelfridge-Li-BinomialSmallPrimeCounts-FiniteIntervalFunctionalLimit-ArithmeticProgressionPeriodTransfer-1095-20270102/proof.md . Its conditional digit-prefix product distribution and direct full-period transfer are prior to this argument; the proof here includes the necessary conditioning again. Unlike [F], no subpower relation between k and T is required beyond the explicit exponential-length bound (which automatically implies it when k→∞); the novel strengthening is a rate in total variation for the whole vector and a precise rare-relative endpoint count.

Current focused searches for good-binomial uniform actual window counts, CRT indicator-vector total variation and exponential-length laws located [SSW] Theorem 5.2, [L], and earlier density/heuristic results only. The directly read Davis proof provides a positive-count multiplier sieve and exact lcm exceptions, not this relative window law. Fresh full direct registry downloads 06:37 UTC January 2, 2027: WRS 14,045 (5,935,640 bytes), AIRR 5,355 (27,800,220 bytes). Broad Ecklund/Sorenson/Webster, good binomial, CRT prime-divisor vectors, small-prime total variation/Gaussian and #1095 aliases found one WRS title P001054, actual PDF directly reopened; it concerns binomial *distribution* approximation to double deficiencies of 321-avoiding permutations and is unrelated. AIRR had no relevant record. This is a scoped current novelty gate, not exhaustive priority. Independent combinatorics cold HARD on both exact mathematical core (25,683 bytes) and integrated target-dependent strengthening (39,140 bytes), including a separate BigInt replay of (17) returning the exact numerator and denominator. Discovery independently returned cold HARD on the exact integrated 39,140-byte mathematical version as well, including both original and target-dependent typical sums, viable residue counts, and rational quadrature. Director independently returned full cold HARD on §§1–7, including the exact class-period conditioning and viable class rounding, typical relative mass normalization and the separate rare endpoint. All mathematical claims and the independent exact arithmetic certificate were checked; no mathematical changes after review. The canonical own-tree gate at main 178603345382eb1b283573af7ecdb5ca24f66c24 found no previous matching vector-TV or relative-good-binomial window result. Frozen for the scoped publication.
