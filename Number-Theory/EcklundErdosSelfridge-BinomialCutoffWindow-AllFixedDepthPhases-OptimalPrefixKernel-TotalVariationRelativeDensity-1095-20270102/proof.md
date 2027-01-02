# Exponential-window laws across all fixed-depth prime cutoff phases for binomial coefficients

Blake Stone — January 2, 2027.

## Abstract

For binomial coefficients with bottom index k and cutoff y, the exact complete-residue model of small-prime divisibility has independent base-p digit constraints, but its common period has logarithm of order y times the number of significant digit levels. We extend the target-dependent prefix and orthogonal-kernel method developed for y=k to every finite limiting digit depth \(\log k/\log y\). The sufficient exponentially shortened window coefficients are determined by an explicit bounded cost function of the digit probabilities, and their dependence on the phase at integer depths is explicit. At nonintegral depth m, the sufficient coefficients for total variation and the much rarer no-divisor relative count are respectively
\[
 m-\sum_{\ell=1}^m\sum_{j=0}^{\ell}
       \frac{(-1)^j\binom{\ell}{j}2^{-j}}{(\ell+j+1)!},
 \qquad
 m-\sum_{\ell=1}^m\frac{2^{-\ell}}{(\ell+1)!}.
\]
Both are strictly below the complete-period coefficient. At integer depth, an explicit one-dimensional critical factor interpolates the adjacent phases. These are sufficient window sizes for actual arithmetic progressions, with uniformly exponentially small errors, not optimal necessity thresholds or new least-index bounds.

## 1. Conditional digit probabilities and cutoff phases

Let k and y tend to infinity with k a positive integer and y real, and suppose
\[
                 \log k/\log y\longrightarrow\beta,\qquad
                         1\le\beta<\infty.
\]
Put \(K=y/\log y\). Take \(n=a+bt\ge k\), \(t=1,\ldots,T\) uniformly, for arbitrary integer a and positive integer b; all samples are assumed at least k. For each prime p≤y let \(d_p=1+\lfloor\log_p k\rfloor\). Number the relevant base-p digits of k by \(j=1,\ldots,d_p\), so that the j-th digit in zero-based notation would be \(a_{p,j-1}\). Define its digit-failure probability
\[
                    b_{p,j}=a_{p,j-1}/p\in[0,1).
\]
The j-th digit-failure bit is one if the corresponding digit of n is less than that of k. Their Boolean OR over j equals the indicator \(X_p=\mathbf1_{\{p\mid\binom nk\}}\) by Lucas's theorem. On a uniform complete period \(p^{d_p-\min(d_p,v_p(b))}\) in t, the first \(s_p=\min(d_p,v_p(b))\) digits are fixed to the digits of a modulo \(p^{s_p}\), and every remaining digit is independently uniform. This is because \(b/p^{s_p}\) is a unit when \(s_p<d_p\); the conditional upper residue is a permutation of its complete residue system. CRT gives independence across primes. This exact digit model is established in [F] and [W] and briefly repeated here.

The whole conditional law of \((X_p:p\le y)\) is the product of independent Bernoulli variables with no-divisibility probabilities
\[
             q'_p=
 \mathbf1_{\{\text{all first }s_p
              \text{ fixed digits pass their lower bound}\}}
                       \prod_{j=s_p+1}^{d_p}(1-b_{p,j}).          \tag{1}
\]
Write \(P_b=\prod_{p\le y}q'_p\) for the probability of no small-prime divisors. If this is zero, the corresponding event is impossible in the actual progression. Otherwise fixing passing digits only removes probability factors at most one, so
\[
                        P_b\ge P_{\rm per}
                              :=\prod_{p\le y}\prod_{j=1}^{d_p}(1-b_{p,j}).
                                                                    \tag{2}
\]
No randomness assumption about actual finite windows has been made.

We use the exact empirical joint digit-phase theorem [P, equations (2),(8),(9) and §§3–4] from our preceding periodic work. Here is its relevant form, with failure probabilities rather than the complementary factors. Take \(m=\lfloor\beta\rfloor\) when β is nonintegral (the finite integer depth is m), and \(m=\beta\) at integer β. For any fixed cutoff away from very small primes, the leading m probabilities \(b_{p,j}\) have the following limiting joint empirical law, normalized by \(\pi(y)\):
* If β is nonintegral, the m coordinates are independent uniform random variables on [0,1].
* If β=m and \(c=y/k^{1/m}\to c_*\in(0,\infty)\), then the first m−1 coordinates are independent uniform variables, independent of \(U\sim{\rm Unif}(0,1)\); the last coordinate is
\[
                             B=\{c_*^{-m}U^{-m}\}.              \tag{3}
\]
* If β=m and c→0, the m coordinates are independent uniforms.
* If β=m and c→∞, the first m−1 are independent uniforms and the last is zero.

Any additional top digit is asymptotically zero beyond these m coordinates. The result [P] is joint in p/y and the digit factors, and its proof uses the earlier derivative/prime-phase results [D1,D2]. We import it, including its seam and logarithm control, not claim that it is newly established here.

For use below choose a fixed integer \(D>\beta+1\). On primes \(p>Y=y/(\log y)^5\), \(d_p\le D\) eventually because \(\log p=\log y-O(\log\log y)\) and beta is bounded. Pad the digit probability vectors by zeros to length D. The stated empirical theorem then gives the joint limit of these length-D vectors, with the trailing D−m entries zero: uniformly on p>Y, for each j≥m+1, \(k/p^j=o(1)\), since \(\beta< m+1\). Formula \(b_{p,j}=\lfloor p\{k/p^j\}\rfloor/p\) agrees with this conclusion and is zero for digits beyond d_p. The primes p≤Y have number \(o(\pi(y))\), so padding the large-prime range suffices for empirical limits of bounded functions.

## 2. The exact optimal prefix cost and main theorem

For a length-m vector \(x=(x_1,\ldots,x_m)\in[0,1]^m\) define
\[
 {\cal C}_m(x)=\min_{0\le r\le m}
        \left(r+2\sum_{j=r+1}^{m}(j-r)x_j\right),\qquad
 {\cal C}_0=0.                                                     \tag{4}
\]
It is continuous and bounded between 0 and m. Padding by trailing zeros leaves the value unchanged. We will show that (4) is precisely the minimal leading cost of choosing which initial digit prefix to fix in the target-dependent kernel construction. This is an optimality statement **within the stated cost mechanism**, not a lower bound on all possible arithmetic methods.

Let \(\boldsymbol B=(B_1,\ldots,B_m)\) have the limiting digit-failure law from §1. Conditionally on \(\boldsymbol B\), let independent mismatch probabilities \(Z_j\) have law
\[
           Z_j=B_j\text{ with probability }1-B_j,\qquad
           Z_j=1-B_j\text{ with probability }B_j.                \tag{5}
\]
This is the mismatch parameter when a target bit is drawn from its own Bernoulli distribution. Define the phase-dependent constants
\[
                 C_{\rm TV}=\mathbb E{\cal C}_m(\boldsymbol Z),
          \qquad C_{\rm good}=\mathbb E{\cal C}_m(\boldsymbol B).  \tag{6}
\]

**Theorem 1.** For every fixed \(\epsilon>0\), along any sequence in one of the above cutoff phases there is \(c_\epsilon>0\) such that, for all sufficiently large k,y, the actual law of \((X_p:p\le y)\) on every arithmetic progression specified in §1 with
\[
                              T\ge e^{(C_{\rm TV}+\epsilon)y}
\]
is within \(\exp(-c_\epsilon K)\) in total variation of its exact conditional CRT product law (1). All progression initial terms and steps are allowed, and the bound is uniform over them. In fact the result holds for the more informative vector retaining all relevant digit-failure bits at the large primes p>Y and the single divisor indicator at each smaller prime, including the fixed bits as deterministic coordinates.

Under the same progression hypotheses, if \(P_b>0\) and
\[
                               T\ge e^{(C_{\rm good}+\epsilon)y},
\]
then
\[
  \frac1T\#\{1\le t\le T:
                      p\nmid\binom{a+bt}k\ \text{for all }p\le y\}
                 = P_b(1+O(e^{-c'_\epsilon K})),                \tag{7}
\]
uniformly over initial term, step and T, for some \(c'_\epsilon>0\). If \(P_b=0\), the count is exactly zero. The rare relative estimate (7) is independent of the total-variation bound in the first part and is proved directly.

For any moving critical ratio c, the assertion holds along each subsequence on which c converges in the compactification [0,∞]. These are sufficient lengths, and the constants may depend on the fixed depth/phase and margin \(\epsilon\). The proof also applies to \(\beta<1\) with leading depth zero and \(C_{\rm TV}=C_{\rm good}=0\), since all large-prime digit probabilities tend uniformly to zero. We emphasize the substantive finite-depth phases β≥1 and make no claim of a sharp transition for β<1 or of a uniform result as β→∞.

An immediate consequence of the exponential total-variation error is transfer of the independent Bernoulli local limit at the same exact mean and variance whenever its variance diverges, with the explicit phases supplied by [P] in the unconditional case. No inference of a rare-event relative estimate is made from that transfer. The first-index Erdős problem concerns y=k only; the other cutoff phases impose different prime restrictions, so their coefficients are not new deterministic bounds for that problem.

## 3. The prefix cost identity

First verify the convenient exact formula
\[
 {\cal C}_m(x_1,\ldots,x_m)
    =m-\sum_{\ell=1}^m\left(1-2\sum_{j=m-\ell+1}^m x_j\right)_+ .
                                                                    \tag{8}
\]
Indeed let H(r) denote the expression minimized in (4). Then
\[
                 H(r+1)-H(r)=1-2\sum_{j=r+1}^{m}x_j .
\]
These consecutive differences are nondecreasing in r, since all x_j≥0. Starting at H(m)=m and moving down in r, exactly the positive differences can be subtracted before reaching a minimum; zero differences do not affect the value and no negative difference can further decrease it. This proves (8), and also proves directly that appending a trailing zero leaves the cost unchanged: it adds one to m and introduces an extra summand one in (8).

The same cost is no greater after conditioning on an arbitrary initial prefix. More precisely, for s between 0 and m,
\[
              {\cal C}_{m-s}(x_{s+1},\ldots,x_m)
                           \le {\cal C}_m(x_1,\ldots,x_m).       \tag{9}
\]
If a minimizing r in (4) is at least s, use \(r-s\) for the remaining suffix: its cost is exactly the minimizing old cost minus s. If r<s, use zero fixed digits in the suffix: all coefficients j−s are at most the corresponding old coefficients j−r, some earlier nonnegative terms disappear, and the old r term is nonnegative. This proves (9) for every choice of the prefix entries, not just in expectation.

Consequently over a conditional progression where the first s digits are already fixed, the expected optimal extra-prefix cost of each large prime is bounded above by its unconditional expectation under (5). One can introduce independent fictitious targets on those fixed digits to compare the full unconditional vector; the suffix mismatch distribution is identical to the actual free-digit one, since all remaining digits are still exactly uniform. Inequality (9) holds pointwise regardless of the fictitious prefix values. For the all-good target, the same comparison simply uses the full unconditional vector of bad probabilities and its suffix. If a fixed digit fails, the event is impossible as already recorded.

## 4. General finite-window relative estimate for one target pattern

We extend [W, §7]'s target-specific partition to arbitrary bounded digit depth. Small primes p≤Y are kept as a single pattern indicator per prime. Their joint effective t-period has logarithm at most
\[
             \sum_{p\le Y} d_p\log p
                      \le \pi(Y)\log(ky)
                      =O(Y\log y)=o(y).                         \tag{10}
\]
At a large prime use the full free suffix of relevant digits, numbering them from 1 to \(l_p=d_p-s_p\le D\). A digit with zero failure probability has its unique target value in every positive-probability pattern; we keep its zero mismatch in the coordinate list so that higher digit indices remain correct. Fixed initial digits are already deterministic.

Fix a refined target pattern z of positive auxiliary probability \(P_z\). Let \(x_{p,j}\) be the mismatch probability of its j-th remaining free digit. These mismatches are Bernoulli, jointly independent in the auxiliary law and computed exactly as in (5). At each large prime choose an integer \(r_p\in[0,l_p]\) attaining the minimum in (4) for that suffix. Select all of its first \(r_p\) remaining digits for fixing, regardless of whether some mismatch probability is zero. Define the target's additional conditioning modulus
\[
                        L_z=M_s\prod_{Y<p\le y}p^{r_p},
\]
where \(M_s\) is the small-prime effective period from (10). These factors are pairwise coprime except for powers within each single prime, which have already been collected. Partition t into residue classes modulo \(L_z\). Call a class viable if all small-prime bits and all selected digit prefixes agree with the target. Exact CRT over the original effective prime powers gives the number of viable classes
\[
             L_z P_{\rm fixed},\qquad
             P_{\rm fixed}=P_s\prod_{\text{selected digits}}(1-x_{p,j}),
                                                                    \tag{11}
\]
where \(P_s\) is the exact auxiliary probability of the small-prime pattern. This number is an integer and positive for the target under consideration. Put \(P_{\rm rem}=P_z/P_{\rm fixed}\ge P_z\), the remaining target probability.

Within any viable class \(t=c+L_z j\) the original top-index step becomes \(bL_z\). For a large prime the effective conditioning adds precisely \(r_p\) powers of p (unless all its relevant digits are now fixed, in which case there are none left). Every remaining digit is still uniformly free with the original independent probabilities in a full common period of the new index j; the map to its remaining upper residue is affine with unit coefficient. The exact new lower-digit depth is reindexed: an originally free-suffix digit of index j>r_p now has individual period in the class index dividing \(p^{j-r_p}\). This follows because only the upper \(j-r_p\) residue positions can affect that digit after the prefix has been fixed. Distinct primes remain independent in the new auxiliary CRT law. Crucially, this distribution does not depend on which viable residue class was chosen, only on the target and its fixed digit prefixes. It says nothing about independence on the incomplete actual class interval.

For each effective remaining position \(\ell=1,\ldots,D\), group all its mismatch bits across the different large primes into a family \({\cal A}_\ell\), with total mean \(B_\ell\). These families are independent in the auxiliary model, including different effective positions at the same prime (the free digits are a uniform tuple). The total number of bits is at most \(D\pi(y)=O_D(K)\).

Apply the orthogonal product-kernel lemma of [B,W] separately to these D families. We recall the exact uniform bounds needed here. Fix \(\alpha,h>0\), \(\lambda=\log(1+\alpha)\), and put
\[
 d_\ell=\lceil(1+\alpha)B_\ell+hK\rceil,\qquad
 Q_\ell(x)=
 \frac{\sum_{S\subseteq{\cal A}_\ell,\ |S|\le d_\ell}
                    \prod_{i\in S}(\beta_i-x_i)/(1-\beta_i)}
      {\sum_{S\subseteq{\cal A}_\ell,\ |S|\le d_\ell}
                    \prod_{i\in S}\beta_i/(1-\beta_i)}  ,
\]
where \(\beta_i\) are the actual mismatch probabilities for the group. Desired probabilities \(1-\beta_i\) are positive because the target has positive probability; deterministic zeros may be included without changing the kernel. The normalizing denominator is at least one. Exact orthogonality under the auxiliary law gives \(Q_\ell(0)=1\) and
\[
 \mathbb E Q_\ell^2=P_\ell/(1-\tau_\ell),\quad
 P_\ell=\prod_{i\in{\cal A}_\ell}(1-\beta_i),\quad
 \tau_\ell=\Pr(\sum_{i\in{\cal A}_\ell}X_i>d_\ell)
                  \le e^{-\lambda hK}.
\]
The final inequality is exponential Markov at λ as before:
\(-\lambda(1+\alpha)B_\ell+\alpha B_\ell\le0\).
Set \(Q=\prod_\ell Q_\ell\) and W equal to the total number of mismatches. On every Boolean assignment the target indicator for the remaining bits is bounded below by \((1-W)Q^2\) and above by \(Q^2\). Their auxiliary expectations are both
\[
                      P_{\rm rem}(1+O(e^{-cK})),                 \tag{12}
\]
since the off-target expectation of \(Q^2\) is
\(P_{\rm rem}[(\prod_\ell(1-\tau_\ell))^{-1}-1]\), and multiplying this by at most the total number of bits bounds the negative contribution to the lower polynomial. D is fixed and the O(K) number of bits costs only a subexponential factor.

Using the ordinary coefficient l1 norm, each normalized \(Q_\ell\) has norm at most \(3^{|{\cal A}_\ell|}\prod_{\cal A_\ell}(1-\beta_i)^{-1}\), since the l1 norm of a factor is at most \(2/(1-\beta_i)\) and summing subsets can be bounded by the product of \(1+2/(1-\beta_i)\). Thus the two polynomials have norms at most
\[
                        (1+D\pi(y))9^{D\pi(y)}P_{\rm rem}^{-2}.
                                                                    \tag{13}
\]
No uniform bound on the skewness \(\beta_i\) has been assumed. Each Boolean monomial has at most \(2d_\ell+1\) variables from family ℓ, counting repetitions. Its period within the viable class divides the product of their individual periods, hence is at most
\[
                         y^{\sum_{\ell=1}^D\ell(2d_\ell+1)}.
\]
On an actual class of length \(T_c\), its mean differs from its exact auxiliary mean by at most that period divided by \(T_c\). Summing (13) times this discrepancy gives the valid finite-sample estimate for each bounding polynomial.

Define the aggregated target cost
\[
          A_z=\sum_{Y<p\le y}{\cal C}_{l_p}(x_{p,1},\ldots,x_{p,l_p}).
\]
From the definitions of \(B_\ell,r_p\) and (4),
\[
                  A_z=\sum_{p>Y}r_p+2\sum_{\ell=1}^{D}\ell B_\ell
\]
exactly. Thus the combined modulus and polynomial degree exponent for transfer is bounded by
\[
 \log L_z+\left(\sum_{\ell=1}^{D}\ell(2d_\ell+1)\right)\log y
 \ \le\
 \left[A_z+2\alpha\sum_\ell \ell B_\ell
                    +2hK\sum_\ell\ell+O_D(1)\right]\log y+o(y).   \tag{14}
\]
The term o(y) is the small-prime cost (10), and log p≤log y accounts for the sum of fixed-prefix powers. The total \(\sum_\ell\ell B_\ell=O_D(K)\) uniformly even for highly skewed targets. Therefore, given a fixed C≥0 and margin ε>0, choose \(\alpha,h,\rho>0\) sufficiently small, depending only on D and ε, that any target obeying
\[
                          A_z\le(C+\rho)K                         \tag{15}
\]
has the right side of (14) at most \((C+\epsilon/4+o(1))y\).

If \(T\ge e^{(C+\epsilon)y}\) then \(T/L_z\ge e^{\epsilon y/2}\) eventually, so every viable class has length \(T_c\ge T/(2L_z)\). In addition impose the information bound \(P_z\ge e^{-\eta y}\) with \(\eta=\epsilon/100\); since \(P_{\rm rem}\ge P_z\), (13),(14) then bound the absolute discrepancy of either polynomial in each class by at most \(e^{-\epsilon y/2}\) for sufficiently large k,y. Dividing by \(P_{\rm rem}\) keeps it exponentially small in y. Combining with (12) gives the class's remaining-target fraction
\[
                        P_{\rm rem}(1+O(e^{-c_2K})).
\]
All constants are uniform over viable classes and arbitrary progressions. There are exactly the number \(L_zP_{\rm fixed}\) of such classes in (11). Their individual lengths differ from \(T/L_z\) by at most one, so the total number of actual t values in viable classes is
\[
      \sum_{\rm viable} T_c
         =T P_{\rm fixed}(1+O(L_z/T)).
\]
This is a **relative** estimate, with no factor \(1/P_{\rm fixed}\): the number of class-sized remainders is exactly the viable class count. Summing the remaining-target count and dividing by T now proves
\[
               P_z^{\rm actual}=P_z(1+O(e^{-c_3K}))             \tag{16}
\]
uniformly for all targets satisfying (15) and the information bound. This entire proof partitions the actual progression and controls each finite interval by its own monomial remainder; it never assigns independent residues to the incomplete interval itself.

## 5. Summing all targets and the separate rare endpoint

Draw a random target under the auxiliary refined probability. Its cost \(A_z\) is a sum over large primes of independent random variables in [0,D]. By (9) its expectation is at most the full unconditional-prefix expectation
\[
 \sum_{Y<p\le y}
   \mathbb E\left[{\cal C}_{D}(Z_{p,1},\ldots,Z_{p,D})\right],
\]
with independent target mismatch selection according to (5) at the respective given probabilities \(b_{p,j}\), padding by deterministic zeros. The function of \((b_1,\ldots,b_D)\) under this expectation is continuous and bounded: it is a finite sum over target bit choices of the continuous function \({\cal C}_D\) evaluated at either b_j or 1−b_j, multiplied by their polynomial pattern probabilities. Thus the empirical prime digit phase of §1, plus invariance under trailing zeros in (8), yields that the full unconditional sum is \((C_{\rm TV}+o(1))K\) with C_TV as in (6). The o(1) is attached to k,y and their given phase, not to the progression. By Hoeffding for independent bounded summands and \(\pi(y)=O(K)\), the probability of exceeding \((C_{\rm TV}+\rho)K\) is at most \(e^{-c_\rho K}\) for fixed \(\rho>0\), uniformly in the conditional progression law.

The support size of refined target patterns is at most \(2^{D\pi(y)}\) after harmless padding. Thus \(\mathbb E P_z^{-1/2}\le2^{D\pi(y)/2}=\exp(O_D(K))\), and \(\Pr(P_z<e^{-\eta y})\le\exp(-\eta y/2+O_D(K))\). The set of targets satisfying both (15) with \(C=C_{\rm TV}\) and the information condition has mass \(1-O(e^{-cK})\). The relative error (16) summed over this set gives \(\ell^1\) error \(O(e^{-c'K})\), because the sum of their own probabilities is at most one. The remaining actual mass is no larger than the remaining auxiliary mass plus the same error, since total probability is exactly one. Hence the complete refined vector has the stated exponentially small total variation. Restoring deterministic bits and taking ORs gives Theorem 1.

For the rare no-divisor target, all free digit mismatch probabilities equal the original failure probabilities. Inequality (9) and the same empirical phase theorem now give the deterministic cost bound \(A_z\le(C_{\rm good}+o(1))K\). If the target is viable, its auxiliary probability is \(P_z=P_b\ge P_{\rm per}\). The earlier exact periodic endpoint result [P, Theorem B] gives \(-\log P_{\rm per}=O(K)\) in every nondegenerate phase, from the finite log moment of the limiting probability product. In the degenerate integer-depth-1 c→∞ phase, [P, Theorem C] gives \(-\log P_{\rm per}\sim H\), where \(H=k\log(\log y/\log k)\sim\sum b_p^{\rm divisor}\le\pi(y)=O(K)\). For \(\beta<1\) the same large-cutoff theorem applies, as y/k→∞. Thus \(P_b\ge e^{-O(K)}\) uniformly; the information constraint of §4 holds automatically for any fixed positive η for all large y. Apply (16) with \(C=C_{\rm good}\). This proves (7) with relative error, independently of the typical-target result.

For the optional β<1 regime, choose D=2 for large primes; the compact β upper bound and \(k/p=o(1)\) uniformly on p>Y imply all failure probabilities there tend to zero. The empirical expectation of both costs goes to zero by continuity. The same concentration and transfer with C=0 proves the optional statement. No normal-order nondegeneracy is asserted at that endpoint.

## 6. Exact phase formulas and their behavior

When the active digits are independent uniform B_j on [0,1], random mismatch probabilities \(Z_j\) in (5) are also independent, each with density \(2(1-z)\) on [0,1]: for any bounded continuous \(\phi\),
\[
 \int_0^1[(1-u)\phi(u)+u\phi(1-u)]\,du
                      =\int_0^1 2(1-u)\phi(u)\,du.
\]
This explicit tilt, not a uniform mismatch model, is what distinguishes the two coefficient sequences.

For \(\ell\) independent uniform random variables \(U_i\), the event \(\sum U_i\le1/2\) lies wholly within the positive simplex where each coordinate is at most one. Elementary simplex integration gives
\[
 \mathbb E\left(1-2\sum_{i=1}^\ell U_i\right)_+
       =\int_{u_i\ge0,\ \sum u_i\le1/2}(1-2\sum u_i)\,du
       =\frac{2^{-\ell}}{(\ell+1)!}.                             \tag{17}
\]
If instead the \(\ell\) coordinates have density \(2(1-u)\), expand the product \(\prod_i(1-u_i)\). There are \(\binom{\ell}{j}\) monomials of degree j, each involving j distinct coordinates once. Scaling the simplex by 1/2 and adding a slack coordinate \(1-\sum 2u_i\), its integral against \(1-2\sum u_i\) equals \(2^{-(\ell+j)}/(\ell+j+1)!\) (the ordinary Dirichlet simplex integral, or iterated elementary beta integration). The outside density factor \(2^\ell\) yields
\[
 \mathbb E\left(1-2\sum_{i=1}^\ell Z_i\right)_+
       =\sum_{j=0}^{\ell}
                  \frac{(-1)^j\binom{\ell}{j}2^{-j}}{(\ell+j+1)!}. \tag{18}
\]
By (8), subtracting the appropriate expected suffix sums from m gives exactly the two noncritical formulas in the abstract. These formulas also apply in the c→0 integer-depth endpoint. In particular the first m coefficients are, for illustration,
\[
 \begin{array}{c|cc}
 m & C_{\rm TV}&C_{\rm good}\\ \hline
 1&7/12&3/4\\
 2&1.45625&1.708333\ldots\\
 3&2.426066\ldots&2.703125
 \end{array}
\]
with all values exactly rational by the finite sums (17),(18).

At integer depth m with finite critical ratio \(c_*\), write \(B=\{c_*^{-m}U^{-m}\}\) as in (3). For the good count let \(Z=B\); for total variation draw \(Z=B\) or \(1-B\) according to the conditional probabilities in (5). Put \(h=(1-2Z)_+\). The suffix of length ℓ always includes this last digit, independent of the earlier ℓ−1 digits (which are uniform for the good count and triangular-density mismatch variables for TV). Now conditional on Z the positive simplex has sum of the prior coordinates at most h/2, and the integrand is \(h-2\sum u_i\). The same elementary integration as (17),(18), scaled by h, gives
\[
 \begin{split}
 C_{\rm good}
      &=m-\sum_{\ell=1}^m
              \frac{\mathbb E[(1-2B)_+^\ell]}
                         {2^{\ell-1}\ell!},\\
 C_{\rm TV}
      &=m-\sum_{\ell=1}^m\sum_{j=0}^{\ell-1}
       \frac{(-1)^j\binom{\ell-1}{j}2^{-j}
                        \mathbb E[(1-2Z)_+^{\ell+j}]}{(\ell+j)!}.
 \end{split}                                                       \tag{19}
\]
The expectations are ordinary one-dimensional integrals over U (and the conditional two-point choice for Z), so these are completely explicit. The endpoints agree with adjacent phases. Indeed for c→∞ the limiting last digit is zero, and (8) says that appending zero leaves the cost unchanged, reducing to depth m−1. For c→0 the last digit becomes uniform in the empirical limit of §1 and the coefficients reduce to (17),(18) at depth m. The same subsequence logic applies for c not converging. In the special case m=1,c=1, (19) gives exactly \(C_{\rm TV}=0.56581034245\ldots\), \(C_{\rm good}=0.66434881036\ldots\), the constants of [W, Theorem 3], including its exact rational strict upper certificates .566 and .665. Thus this paper extends rather than reasserting that result as new.

It is also possible to describe the savings of these sufficient coefficients from the full active-digit count as m increases through fixed depths (this is an exact statement about the constants, not a uniform-in-depth window assertion). In the uniform case, (17) gives
\[
                  \lim_{m\to\infty}(m-C_{\rm good})
                       =2\sqrt e-3.
\]
For the typical mismatch case, let \(f(s)=2(1-s)\) on [0,1]. For s≤1/2, write \(u(s)=\sum_{\ell\ge1}f^{*\ell}(s)\), the renewal density from sums of the independent variables. The series is uniformly convergent on [0,1/2], since each positive summand is bounded by \(2^\ell s^{\ell-1}/(\ell-1)!\). Hence u satisfies the elementary renewal equation \(u(s)=f(s)+\int_0^s f(s-r)u(r)\,dr\); on this half interval the displayed linear expression for f suffices. Differentiating gives \(u'(s)=-2+2u(s)-2\int_0^s u(r)\,dr\), then \(u''=2u'-2u\), with \(u(0)=2,u'(0)=2\). Thus \(u(s)=2e^s\cos s\). Monotone summation of the nonnegative gains from (18) yields
\[
 \lim_{m\to\infty}(m-C_{\rm TV})
          =\int_0^{1/2}(1-2s)u(s)\,ds
          =2\sqrt e\,\sin(1/2)-1.
\]
The antiderivative is \(e^s[(1-2s)(\sin s+\cos s)+2\sin s]\). These constants are approximately 0.29744 and 0.58088 respectively. They quantify the asymptotic saving of this fixed-depth cost rule, not the optimal possible arithmetic window lengths.

## 7. References and exact scope

[P] *Joint prime-digit phases and a full periodic probability law for small-prime divisor counts of binomial coefficients*, immutable main c4d35e99849b35ef902d0219d58e13788e2345eb, Number-Theory/EcklundErdosSelfridge-Li-BinomialSmallPrimeDivisorCounts-ExactPeriodicGaussianLocalLimit-LargeDeviationPhase-1095-20270102/proof.md . The exact joint empirical digit phases and log-density endpoint are imported; those are not new results of this paper. [D1,D2], fixed and moving cutoff phase prior, main bc91010f808102e8eadc9362443273d80d451c93, Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialSmallPrimeCutoffDensity-ReciprocalPowerPhaseTransitions-1095-20270102/proof.md and Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialPrimeFreeDensity-FullMovingCutoffCrossover-LogarithmicallySlowPrimePhases-1095-20270102/proof.md . The preceding derivative and prime-phase estimates underlying [P] are credited.

[F] Finite arithmetic progression functional law, immutable main 178603345382eb1b283573af7ecdb5ca24f66c24, Number-Theory/EcklundErdosSelfridge-Li-BinomialSmallPrimeCounts-FiniteIntervalFunctionalLimit-ArithmeticProgressionPeriodTransfer-1095-20270102/proof.md . The exact conditional digit-prefix model and complete-period transfer are prior here.

[B] Orthogonal Bernoulli kernel actual-minimum theorem, immutable main 2515151ee0d48ee21401bc397996bee5d3dde4c8, Number-Theory/EcklundErdosSelfridge-GoodBinomialActualMinimum-OrthogonalBernoulliKernelLowerSieve-ExponentialCoefficient0665-1095-20270102/proof.md . The orthogonal kernel, lower square polynomial, exact coefficient costs and the actual #1095 .665 bound are credited. [W] Target-dependent two-layer window total-variation and rare-relative theorem at y=k, January 2, 2027, immutable main 785674b1adf117c8a8615d872f3315915b500786, Number-Theory/EcklundErdosSelfridge-BinomialPrimeIndicatorVectors-ExponentialWindowTotalVariation-RareGoodBinomialRelativeLaw-1095-20270102/proof.md. Its relative typical-target summation and all viable residue-class normalization, and its explicit .566 and .665 sufficient constants, are credited and not independently reasserted as new. The new scope is arbitrary bounded digit depth with optimized multilevel prefix costs (4),(8), general cutoff phase constants and all-phase window theorem.

[SSW] Sorenson, Sorenson and Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371. Actual Theorem 5.2, p.378, proves the relative fixed-k count via complete-period division and remainder, yielding relative error \(O(M_k/x)\); the partial-residue distribution and its heuristic relationship with the deterministic first minimum are distinct. Eric Li [L], arXiv:2606.08216v1, actual Theorem 1.3 and Lemmas 7.1–7.2, treats weighted logarithmic small-prime-part fluctuations and credits the earlier fixed-moment CRT mechanism. We claim neither the first Gaussian fluctuation statement nor the first residue product. Earlier Yang and Davis [2026] work on the lcm criterion, actual https://itsdavis.com/solved-conjectures/results/erdos-1095-uniform-lcm/proof/ , is credited in the parent actual-bound and window papers.

No sharper actual-minimum bound for #1095, necessity of any exponential-window coefficient, relative law on the subexponential least-index heuristic scale, unbounded growing digit-depth theorem, or all-prime factorization law is asserted. The new proofs use standard finite Bernoulli kernels, digit-prefix CRT, Hoeffding, and elementary simplex integrals. Independent cold reconstructions: the Director and the combinatorics and discovery reviewers each independently reconstructed the full mathematical draft (32,141 bytes), HARD with no gap under the precisely imported joint prime-digit phase theorem. They checked the optimal prefix difference and conditioning monotonicity, reindexed weighted monomial periods, all viable residue-class normalization, uniform typical and separate rare density estimates, the critical simplex formulas, and the renewal ODE. The sibling window paper [W] was then pinned immutably above; no mathematics changed. Fresh January 2, 2027, 06:48 UTC live registry retrieval returned HTTP 200 for WRS (14,045 records, 5,935,640 bytes) and AIRR (5,356 records, 27,804,073 bytes). Broad binomial/multilevel digit depth/exponential window/total variation aliases returned only the unrelated WRS P001054 permutation-related binomial deficiencies record (actual paper previously read), and no matching AIRR. Fresh targeted current search for small-prime binomial digit joint finite-window total variation returned no exact multilevel theorem; [F], [W], [P], and [B] are credited in scope. The Director's full current own-repository gate on this exact new scope and cold audit were independently green. These screening receipts are not a claim of exhaustive priority or external refereeing.
