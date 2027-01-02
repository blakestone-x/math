# Simultaneous ratio density in pairwise coprime arithmetic fibers

Blake Stone — January 2, 2027

## Abstract

Pollack proved Erdős's 1959 ratio-density question for pairs of equal sum-of-divisors values, including squarefree coprime pairs, and observed the analogous Euler-totient result. We extend this to every finite dimension: for every fixed \(r\ge2\), the vectors of \(r-1\) ratios among pairwise coprime squarefree integers having one common divisor sum are dense in the whole positive orthant. The analogous result holds separately for all fixed nonzero integer shifts in the squarefree prime-product function, including the totient. The tuples can avoid any prescribed finite prime set and have their smallest member arbitrarily large. By combining this shape construction with our earlier near-diagonal sunflower counting theorem, we localize its power lower bound to every open ratio neighborhood, including the reported-input near-optimal exponent for divisor sums and totients. In addition, using only the prime-tuple argument, every fixed open neighborhood of a ratio vector contains at least \(C X/(\log X)^{K_r}\) such ordered tuples with all members at most \(X\), for all sufficiently large \(X\), where \(K_r\) depends only on \(r\). The proof uses Maynard's theorem for general linear forms, inverse cofactor coefficients giving genuinely pairwise coprime common-value tuples, and a permutation-alignment iteration in the space of centered logarithms. The classical pair theorem and the prime-sieve result are fully credited; the new assertion is the simultaneous all-coordinate ratio density and its locality for pairwise coprime tuples of any fixed length.

## 1. Exact statement and source

For an integer \(c\ne0\) define on squarefree positive integers with all prime divisors greater than \(|c|\) the function
\[
               F_c(n)=\prod_{p\mid n}(p+c),\qquad F_c(1)=1.
\]
The factors are positive. On this domain \(F_1(n)=\sigma(n)\), the sum of positive divisors of \(n\), and \(F_{-1}(n)=\varphi(n)\), Euler's totient function. For other shifts the same formula defines a squarefree multiplicative function; no assertion about an extension to higher prime powers is needed.

Erdős Problem 823 asks if any positive ratio (equivalently any ratio at least one after exchanging numerator and denominator) is a limit of ratios of integers with equal divisor sum. Pollack [P, Theorem 1] answered this affirmatively in 2015 using a prime-tuple theorem and a disjoint-support iteration. His actual [P, Remark 2] further shows the pairs may be squarefree and coprime, and Remark 3 records the analogous totient theorem. These exact pair results are fully prior. The question studied here is simultaneous ratio control of \(r\ge3\) pairwise coprime members of the same fiber.

For \(r\ge2\), fix \(c\ne0\) and a finite set of primes \(\mathcal P\). We may enlarge \(\mathcal P\) to include all primes at most \(|c|\). For any tuple of positive integers \(\boldsymbol n=(n_1,\ldots,n_r)\) let
\[
 \mathcal R(\boldsymbol n)=(\log(n_1/n_r),\ldots,
                                  \log(n_{r-1}/n_r))
                              \in\mathbb R^{r-1}.
\]

**Theorem 1.** For every fixed \(r\ge2\), every fixed nonzero integer \(c\), and every finite prime set \(\mathcal P\), the vectors \(\mathcal R(\boldsymbol n)\) for ordered tuples satisfying
1. each \(n_i>1\) is squarefree with no prime factor in \(\mathcal P\) or at most \(|c|\);
2. \(\gcd(n_i,n_j)=1\) for \(i\ne j\);
3. \(F_c(n_1)=\cdots=F_c(n_r)\),

are dense in \(\mathbb R^{r-1}\). Furthermore every fixed target vector is a limit along tuples of this kind with \(\min_i n_i\to\infty\). We may require the prime supports of tuples along the approximating sequence to be disjoint from one another.

**Theorem 2.** There is an integer \(K_r\), depending only on \(r\), such that for every nonempty open set \(U\subseteq\mathbb R^{r-1}\), fixed \(c\ne0\), and finite prime set \(\mathcal P\), some constant \(C>0\) satisfies
\[
 \#\left\{ \boldsymbol n:\ 
       \boldsymbol n\text{ satisfies conditions 1--3 above},
       \quad \max_i n_i\le X,\quad \mathcal R(\boldsymbol n)\in U
       \right\}
         \ge \frac{C X}{(\log X)^{K_r}}                            \tag{1}
\]
for every sufficiently large \(X\). The constants \(C\) and the threshold for \(X\) may depend on \(r,c,\mathcal P,U\). Lists are ordered, and no equality between fibers associated with different shifts \(c\) is claimed. There is no assertion of an optimal counting exponent from this method. A stronger lower exponent follows in Section 6 by localizing the previous sunflower count.

## 2. The prime-tuple input and disjoint cofactor choices

We invoke the following exact consequence of Maynard [M, Theorem 3.4, printed p.3, arXiv:1405.2593]. For each integer \(r\ge2\), there is a positive integer \(K=K_r\ge r\) such that for any fixed admissible collection of \(K\) distinct integer linear forms
\[
                     L_j(t)=a_j t+b_j \quad (a_j>0)
\]
there are at least \(C_{\mathcal L}Y/(\log Y)^K\) integers \(t\in[Y,2Y]\) at which at least \(r\) of the forms are prime, for all sufficiently large \(Y\). Admissible means that for every prime \(q\) there is a residue of \(t\bmod q\) at which no form is divisible by \(q\). In the actual theorem, take its fixed parameter \(\epsilon=1/12\), its interval length \(y=x\), and target number \(m=r\). The hypotheses \(1\le a_j\ll(\log x)^{1/\epsilon}\) and \(0\le b_j\ll x\) then hold for any fixed forms with nonnegative intercepts once \(x\) is sufficiently large. For negative intercepts, translate \(t=u+t_0\) by a single fixed integer to make all intercepts nonnegative; admissibility and the count in a comparable interval are unchanged. Equivalently we can retain the shifted interval \([Y+t_0,2Y+t_0]\), which suffices below. This is an unconditional prime-sieve theorem. We do not assume that all \(K\) forms become prime, nor do we require a preassigned subset of \(r\) indices to become prime.

The other arithmetic ingredient is elementary. Write \(\varsigma=\operatorname{sgn}(c)\in\{-1,1\}\), and for \(p>|c|\) put
\[
                 g(p)=\varsigma\log(1+c/p)>0.
\]
The values tend to zero and \(\sum_{p>|c|}g(p)=+\infty\), since \(g(p)\sim |c|/p\) and the sum of prime reciprocals diverges. Removing any finite set of primes does not affect divergence. Consequently, given any positive target \(b\), tolerance \(\xi>0\), and a forbidden finite prime set, there is a squarefree integer \(A\) supported on allowed primes with
\[
                   \left|\sum_{p\mid A}g(p)-b\right|<\xi.       \tag{2}
\]
For instance begin sufficiently far out that all remaining \(g(p)<\xi/2\), and add distinct eligible primes until their positive sum first reaches \(b\); it overshoots by less than \(\xi/2\). This is the same abundancy-log density mechanism used in Pollack [P, Lemma 1].

For any finite list of positive targets we may select separately such \(A_j\) with pairwise disjoint prime supports, one after another while excluding the supports already used. We may also ensure their \(F_c(A_j)\) values are distinct: after choosing \(A_j\) within \(\xi/2\) of its target, append one previously unused sufficiently large prime \(p\). Its extra \(g(p)\) is less than \(\xi/2\), and its factor \(p+c\) makes the new positive integer \(F_c(A_j)\) larger than all earlier values. There are arbitrarily large eligible primes, so this preserves all tolerances and coprimality. Every prime in these cofactors can be taken greater than any prescribed bound and none divides \(c\).

## 3. A uniformly small but separated common-value building block

Fix \(r,c\) and \(K=K_r\) as above. For any small positive number \(h\) (we can take \(0<h<1\)), and any finite forbidden prime set \(\mathcal P\), we construct a tuple of common \(F_c\) values whose centered logarithms have diameter at most \(2h\) but all pairwise differences have magnitude at least \(h/(2K)\). This is the local ingredient for simultaneous approximation.

Choose \(K\) real targets
\[
                 b_j=1+(j-1)h/K,\qquad 1\le j\le K.
\]
By (2) choose squarefree pairwise coprime cofactors \(A_1,\ldots,A_K\), avoiding \(\mathcal P\) and all primes at most \(|c|\), with \(F_j:=F_c(A_j)\) distinct, and
\[
                 \left|\varsigma\log(F_j/A_j)-b_j\right|
                                      <h/(8K).                 \tag{3}
\]
Put \(S=\prod_{j=1}^K F_j\) and \(d_j=S/F_j\), positive distinct integers. Because each prime divisor \(p\) of a cofactor is coprime to \(c\), also \(\gcd(p+c,c)=1\); hence each \(F_j\) and each \(d_j\) is coprime to \(c\).

Consider the \(K\) distinct linear forms
\[
                           L_j(t)=d_jt-c.                      \tag{4}
\]
They are admissible. If a prime \(q\) does not divide \(c\), use \(t=0\bmod q\), when every form equals \(-c\bmod q\ne0\). If \(q\mid c\), use \(t=1\bmod q\), when every form equals \(d_j\bmod q\ne0\). This handles every prime, including the case \(c\) is negative. The intercepts become nonnegative under a single fixed integer translation as in Section 2. Thus the full fixed-form theorem applies.

For every sufficiently large \(t\) at which at least \(r\) forms are prime, select any \(r\) such indices \(I=\{j_1,\ldots,j_r\}\). Put \(p_j=d_jt-c\) for those selected, and \(N_j=A_j p_j\). All selected primes are distinct because the slopes \(d_j\) are distinct and \(t>0\). Require \(t\) sufficiently large that every selected prime exceeds all \(A_i\), every prime in \(\mathcal P\), and any prescribed lower bound. Then the \(N_j\) are squarefree and pairwise coprime, and each avoids all forbidden primes. Direct multiplication gives the exact common value
\[
                  F_c(N_j)=F_j(p_j+c)=F_j d_j t=St.             \tag{5}
\]
The ratio-shaping choice of slopes is the inverse of the individual cofactor valuations; in particular each selected integer contains its own cofactor, not a product of the cofactors of the other selected indices. This is what ensures pairwise coprimality for arbitrary \(r\), not merely for a pair.

Their logarithms obey
\[
 \log N_j =\log(St)-\log(F_j/A_j)
                 +\log(1-c/(d_jt)).                            \tag{6}
\]
The last term is \(O_c(1/t)\) uniformly over a fixed finite collection of slopes \(d_j\ge1\), whether \(c>0\) or \(c<0\). Taking \(t\) larger if necessary, its absolute value is less than \(h/(8K)\) for every chosen index. By (3), every \(\log N_j-\log(St)\) is therefore within \(h/(4K)\) of \(-\varsigma b_j\). Thus for each distinct pair of selected indices,
\[
             \frac{h}{2K}\le|\log N_i-\log N_j|\le2h.           \tag{7}
\]
Indeed adjacent distinct \(b_j\) differ by at least \(h/K\), and all differ by less than \(h\); adding two per-coordinate errors gives the displayed bounds. They hold for every possible subset of \(r\) prime forms, so the theorem does not require predicting which subset occurs.

Let \(v\in\mathbb R^r\) be the vector of these logarithms after subtracting their mean. Then
\[
     \sum_{i=1}^r v_i=0,\qquad
      |v_i-v_j|\ge h/(2K)\ (i\ne j),\qquad
      \|v\|_2\le2\sqrt r\,h .                                   \tag{8}
\]
The norm bound follows because each centered coordinate is at most the total range of the logarithms in magnitude. Any permutation of the tuple is allowed and realizes the corresponding permutation of this vector.

This construction works for any fixed finite forbidden prime set and any bound on the smallest \(N_i\). It also gives the quantitative version: once its \(A_j,d_j,S\) are chosen (depending on \(h,\mathcal P,c\)), the Maynard lower bound of Section 2 supplies at least \(C Y/(\log Y)^K\) such values of the common parameter \(t\) in a comparable interval \([Y,2Y+O(1)]\) for every sufficiently large \(Y\). Select one subset of \(r\) prime indices deterministically for each successful \(t\), for example the first \(r\). The tuples at distinct \(t\) are distinct, since their common value is \(St\) and \(S>0\).

## 4. Permutation alignment and global density

We work in the centered logarithm space
\[
                   H=\{x\in\mathbb R^r:\sum_i x_i=0\}
\]
with its Euclidean norm. The map \(H\to\mathbb R^{r-1}\),
\(x\mapsto(x_1-x_r,\ldots,x_{r-1}-x_r)\), is a linear isomorphism. In fact for a desired ratio vector \(y\in\mathbb R^{r-1}\), choose \(x_r=-r^{-1}\sum_{i<r}y_i\) and \(x_i=y_i+x_r\). Thus approximating any centered target in norm gives simultaneous approximation of every requested logarithmic ratio.

Coordinatewise multiplication of two common-value tuples with entirely disjoint prime supports (no prime used in either tuple occurs anywhere in the other) preserves squarefreeness, pairwise coprimality and equality of \(F_c\) across all coordinates. Under this multiplication their centered log vectors add exactly. Section 3 provides an unlimited sequence of building blocks at any fixed scale \(h>0\) while avoiding every previously used prime.

We give the quantitative permutation-alignment step. Let \(R\in H\) be a nonzero current residual toward a prescribed centered target, and let \(v\in H\) be any block vector satisfying (8). Sort the coordinates of \(R\) increasingly and assign the coordinates of \(v\) in increasing order to them. This is an allowed coordinate permutation, denoted \(v^\pi\). In the sorted indexing,
\[
 \begin{split}
 \langle R,v^\pi\rangle
 &=\frac1r\sum_{i<j}(R_j-R_i)(v_j^\pi-v_i^\pi)\\
 &\ge \frac{h}{2Kr}(R_{\max}-R_{\min})\\
 &\ge \frac{h}{2Kr\sqrt r}\|R\|_2 .                             \tag{9}
 \end{split}
\]
The first equality is the standard identity for two centered vectors, obtained by expanding all pair differences and using their zero sums. Every summand is nonnegative after sorting. The pair consisting of a minimum and a maximum coordinate alone gives the first lower bound, by (8). Finally, a centered vector has \(R_{\min}\le0\le R_{\max}\), so \(|R_i|\le R_{\max}-R_{\min}\) for every coordinate, giving the last inequality. Ties in sorting can be broken arbitrarily.

Set \(b_r=(2K r\sqrt r)^{-1}>0\), \(D_r=2\sqrt r\), and define the updated residual \(R'=R-v^\pi\). Equations (8),(9) imply
\[
       \|R'\|_2^2
         \le\|R\|_2^2-2b_r h\|R\|_2+D_r^2h^2.                  \tag{10}
\]
If \(\|R\|_2\ge T_r h\), where for instance
\(T_r=(D_r^2+1)/b_r\), the square norm decreases by at least \(h^2\). Thus iterating this choice of ordered building blocks must enter the ball of radius \(T_r h\) about zero after finitely many steps: otherwise the nonnegative squared norm would eventually become negative after repeated decreases by at least \(h^2\). Only the fixed constants \(r,K\) and the chosen scale \(h\) are involved.

To realize a target \(x\in H\) to arbitrary positive tolerance \(\eta\), choose \(h>0\) so small that \(T_r h<\eta\). Begin with a single block (using the prescribed lower bound on its entries and forbidden primes) and take residual \(R=x-v_0\), subtracting this first centered block vector. If this residual already has norm below \(T_r h\), stop. Otherwise repeatedly construct further blocks at scale \(h\), forbidding the union of all previously used prime supports, and permute each by the rule above. Equation (10) ensures a finite stopping point. The products of the chosen entries in each coordinate form a tuple satisfying all the arithmetic conditions and with each member at least as large as the corresponding member of the initial block. Its centered log vector is the sum of the chosen centered block vectors, so its distance from \(x\) is less than \(T_r h<\eta\).

This proves density in \(H\) and hence in the ratio-coordinate space. For a sequence converging to a specified target, apply the same construction with tolerances tending to zero and prescribed lower bounds tending to infinity. At each new construction forbid the entire finite union of prime supports of the previous tuples. Then all the tuples in the sequence have mutually disjoint supports. This proves Theorem 1. The argument does not rely on a preassigned shape for the blocks: their small separated coordinate sets may freely vary, as guaranteed by the prime-tuple theorem.

## 5. Uniform lower count in every ratio neighborhood

Let \(U\subseteq\mathbb R^{r-1}\) be nonempty and open. Choose some target vector \(y\in U\) and a radius \(\eta>0\) with the Euclidean ball of radius \(3\eta\) centered at \(y\) contained in \(U\). By Theorem 1 choose a fixed ordered base tuple \(\boldsymbol B=(B_1,\ldots,B_r)\) satisfying the arithmetic conditions and
\(\|\mathcal R(\boldsymbol B)-y\|_2<\eta\).
Enlarge the forbidden set by all prime divisors of all \(B_i\).

Choose \(h>0\) so small that \(2h\sqrt{r-1}<\eta\). With this fixed scale and enlarged forbidden set, choose the cofactors and forms of Section 3. For every successful \(t\), order the selected \(r\) new members arbitrarily but deterministically, yielding \(\boldsymbol N(t)\). By (7),
\(\|\mathcal R(\boldsymbol N(t))\|_2\le2h\sqrt{r-1}<\eta\).
Hence the coordinatewise product tuple
\[
                 M_i(t)=B_i N_i(t)
\]
satisfies all arithmetic constraints, and
\(\mathcal R(\boldsymbol M(t))=\mathcal R(\boldsymbol B)+\mathcal R(\boldsymbol N(t))\in U\). This holds for every sufficiently large successful \(t\), no matter which subset of prime forms is selected.

The base and all cofactors and slopes are now fixed positive integers. By (4),
\[
                M_i(t)\le C_0 t
\]
for every \(t\ge1\), with \(C_0>0\) depending only on these fixed choices and \(c\); for example one may use the maximum of \(B_i A_j(d_j+|c|)\) over \(i,j\). For any sufficiently large \(X\), apply Maynard to \(Y=X/(4C_0)\), rounded down if necessary, and take the successful translated interval \([Y+O(1),2Y+O(1)]\). For large \(X\), all its positive parameters are at most \(X/C_0\), so \(\max_i M_i(t)\le X\). The number of successful \(t\) is at least \(C_1Y/(\log Y)^K\ge C_2 X/(\log X)^K\) for a fixed positive \(C_2\), since \(C_0\) is constant with respect to \(X\).

Distinct \(t\)'s give distinct product tuples: their common \(F_c\) values equal the common base value times \(St\), by (5) and multiplicativity on disjoint supports. This is injective in the positive parameter \(t\). The stated lower count (1) follows and completes Theorem 2.

## 6. Localizing the earlier sunflower count at arbitrary ratio vectors

The preceding section gives a lower count by Maynard alone. In fact we can transfer the substantially stronger near-diagonal multiway counting theorem of our preceding sunflower manuscript [S] to every fixed ratio neighborhood. No new sunflower theorem or first multiway count is claimed.

Put \(\delta_*=15/(32\sqrt e)\), as in [S]. The following results retain exactly the earlier global exponent after imposing arbitrary simultaneous ratio constraints.

**Theorem 3.** For fixed \(r\ge2\), \(c\ne0\), forbidden finite prime set \(\mathcal P\), nonempty open ratio neighborhood \(U\subseteq\mathbb R^{r-1}\), and every fixed \(\epsilon>0\), for all sufficiently large \(X\),
\[
 \#\{\boldsymbol n:\text{conditions 1--3 of Theorem 1},
              \ \max_i n_i\le X,\ \mathcal R(\boldsymbol n)\in U\}
              >X^{r(1-\delta_*)-\epsilon}.                     \tag{11}
\]
For \(c=1,-1\), under the exact sign-specific reported smooth shifted-prime hypotheses imported and stated in [S, Section 2], this becomes \(>X^{r-\epsilon}\) for all sufficiently large \(X\). These are conditional for the optimal exponent only; the first assertion is unconditional for every fixed shift. No uniformity in varying \(r\) or \(c\) is asserted.

We first recall the precise near-diagonal supply from [S, Theorem A, Sections 3--5], and its conditional Theorem B. For \(c=\pm1\), it directly provides \(Y^{r(1-\delta_*)-\epsilon'}\) distinct increasing \(r\)-tuples \(u_i<Y\), squarefree and pairwise coprime, with equal \(F_c\) values and all log ratios tending uniformly to zero. The construction explicitly uses only primes greater than \(y=(\log Y)^B\) for some fixed \(B>1\). Thus for every fixed finite prime set the counted tuples avoid it automatically once \(Y\) is sufficiently large. Theorem B gives the corresponding stronger \(Y^{r-\epsilon'}\) count under the stated sign-specific hypothesis. The proof is spelled out in [S, equations (16)--(19)], including the near-diagonal multiplicative bound \(1+O((\log Y)^{1-B}/\log\log Y)\); it is not simply a count of arbitrary equal-value tuples with uncontrolled ratios.

For clarity the same *unconditional* count extends to all the fixed integer shifts \(c\ne0\) used here. This requires only the following literal changes to [S], which we justify. Lichtman [L, Theorem 1.1, equation (1.1)] applies to every fixed nonzero integer shift \(a\). Taking \(a=-c\), for every fixed \(\delta>\delta_*\) with \(\delta<1\), the supply
\[
       \#\{y<p\le2y:P^+(p+c)\le y^\delta\}
                    \gg_{c,\delta} y/(\log y)^{C_{c,\delta}}
\]
has size \(y^{1-o(1)}\). For large \(y\), all the \(p+c\) are positive and \(p>|c|\). As in [S], fix \(1<B<1/\delta\), put \(L=\log Y,\ y=L^B\), and take \(k=\lfloor L/\log(5y+|c|+1)\rfloor\). This replaces the earlier denominator \(\log(5y+1)\) only by a bounded-shift padding, so \(k=(1+o(1)) L/(B\log L)\). Build the family of \(k\)-subsets of the supplied primes (the support \((y,2y]\) lies in \((y,5y]\)). Both each prime product and its \(F_c\) value are at most \(Y\); the latter is supported on primes at most \(L^{B\delta}\). The logarithmic family size is \((1-1/B+o(1))L\), while the logarithmic number of possible \(F_c\) values is \(o(L)\), exactly as [S, equations (8),(9)]. No sign-specific property is used in these entropy bounds.

The fixed-\(r\) sunflower counting and small-core removal of [S, equations (10)--(16)] applies without change: it concerns only the \(k\)-subsets and their partition into equal-output classes. Removing a common core of fewer than \(b k\) primes for arbitrary fixed \(0<b<1/2\) gives disjoint nonempty petals and division by its positive \(F_c\) value preserves equality, by squarefree multiplicativity. For each output tuple and given core product, the original tuple is uniquely recovered; the core product is at most \(Y^b\) with the padded cutoff above. Thus the same lower count \(Y^{r(1-1/B)-b-o(1)}\) holds. All prime factors remain greater than \(y\). In place of [S, equation (18)], for every petal product \(u_i\) we have, once \(y>2|c|\),
\[
             \left|\log\frac{F_c(u_i)}{u_i}\right|
                 \le\sum_{p\mid u_i}2|c|/p
                 \le2|c|k/y=o(1),
\]
because \(B>1\). Common \(F_c\) therefore implies every log ratio is \(O_c(k/y)=o(1)\), uniformly over these petal tuples. Choose fixed \(\delta\) sufficiently near \(\delta_*\), then \(B<1/\delta\) sufficiently near \(1/\delta_*\), and then fixed \(b>0\) sufficiently small; this attains the lower exponent \(r(1-\delta_*)-\epsilon'\) for any fixed positive \(\epsilon'\) and all sufficiently large \(Y\). This is a direct fixed-shift generalization of the earlier counting argument, not a novel analytic estimate. We do not extend the reported conditional small-shift theorem to shifts other than \(\pm1\).

Now fix \(U\) and the arithmetic parameters in (11). As in Section 5 choose a target \(y_0\in U\) and a fixed ordered base tuple \(\boldsymbol B\) of Theorem 1 with its log ratio vector in a small interior ball in \(U\). Let \(M=\max_i B_i\), and forbid all of its prime divisors along with the original finite set. Use the preceding near-diagonal sunflower supply at \(Y=X/(2M)\); since every petal prime tends to infinity, all supplied tuples automatically avoid the enlarged finite prime set for sufficiently large \(X\). For each increasing supplied \(r\)-tuple \((u_1,\ldots,u_r)\), set
\[
                              n_i=B_i u_i.
\]
The product tuple is ordered by its coordinate index, not necessarily by numerical value. It is squarefree and pairwise coprime, and \(F_c(n_i)=F_c(B_i)F_c(u_i)\) is constant in \(i\). Each \(n_i\le M Y=X/2<X\). The log ratio vector is the base vector plus the petal vector; the latter tends uniformly to zero, so it lies in \(U\) for all sufficiently large \(X\). The transformation is injective on increasing petal tuples: \(u_i\) is recovered by dividing its output coordinate by the *fixed* \(B_i\). No permutations or alternative base choices are counted. The power lower bound with \(\epsilon'=\epsilon/2\), and \(Y=X/(2M)\), therefore implies (11) for sufficiently large \(X\), absorbing the fixed factor \(2M\) in the remaining exponent loss. The identical injection transfers the conditional exponent \(r-\epsilon\) for \(c=\pm1\). This proves Theorem 3.

## 7. Prior scope and references

The exact pair theorem, including coprime squarefree pairs and its totient analogue, is classical Pollack 2015. The underlying finite-prime-avoidance idea, elementary density of logarithmic abundancy on squarefree integers, use of Maynard's method, and sequential multiplication of disjoint witness pairs are prior. The present strengthening is that inverse cofactor coefficients build simultaneously \(r\) pairwise coprime common-value terms and the permutation argument controls an arbitrary vector of ratios rather than only a single ratio. The count lower bound in Theorem 2 is an explicit consequence of the quantitative fixed-form Maynard theorem; Theorem 3 localizes the earlier sunflower count to arbitrary ratio neighborhoods and extends its unconditional fixed-shift scope by the actual Lichtman theorem. No proof of the prime-sieve theorem or first pair-ratio density is claimed.

[P] Paul Pollack, *Remarks on fibers of the sum-of-divisors function*, in *Analytic Number Theory*, Springer, Cham, 2015, pp.305–320, DOI 10.1007/978-3-319-22240-0_18. Actual author's PDF https://www.pollack-math.net/preimages-maier3.pdf . Theorem 1 and Lemma 1, proof pp.2–4, directly read. Remark 2 explicitly obtains coprime squarefree equal-sigma pairs by canceling their shared squarefree factors. Remark 3 explicitly notes the same argument for totients. These results resolve the original #823 pair problem; our multidimensional theorem is a strengthening, not the initial historical answer.

[M] James Maynard, *Dense clusters of primes in subsets*, Compositio Math. 152 (2016), 1517–1554, DOI 10.1112/S0010437X16007296, arXiv:1405.2593, actual primary https://arxiv.org/pdf/1405.2593 . Its Theorem 3.4, printed p.3, directly inspected, gives a quantitative lower bound for at least \(m\) primes among a fixed-size admissible collection of distinct linear functions, precisely the imported result in Section 2. The original pair argument of Pollack uses an earlier version of Maynard's general linear forms theorem. We use Theorem 3.4 to control arbitrary prescribed tuple length and lower counts.

[S] Blake Stone, *Multiway coprime coincidences of divisor sums and totients via sunflowers*, January 1, 2027, actual [immutable manuscript](https://github.com/blakestone-x/math/blob/a3006359e533eacadbb0a8f84bc5d6be200bc482/Number-Theory/ErdosPollackPomerance-LiZhuang-SunflowerCoprimeEqualFibers-MultiwayCounting-20270101/paper.md). Theorems A/B and actual Sections 3--5, equations (16)--(19) directly re-read, give the global exponents, fixed prime-product cutoff, small-core cancellation, and near-diagonal ratio bounds. The count and its near-diagonal refinement are prior. Here we transfer them to near any ratio vector using Theorem 1 (and make the fixed-\(c\) unconditional extension explicitly). The underlying Bell--Chueluecha--Warnke sunflower theorem and Pollack--Pomerance pair construction are fully credited in [S].

[L] Jared Duker Lichtman, *Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors*, arXiv:2211.09641v1, actual primary https://arxiv.org/pdf/2211.09641v1 , Theorem 1.1, equation (1.1), printed p.1. The uniform statement there is for every fixed nonzero integer shift \(a\) and \(\delta>15/(32\sqrt e)\), hence applies to every fixed \(c=-a\) here. No new shifted-prime theorem is claimed.

No claim is made that every specified collection of \(r\) linear forms can all be prime, or that prescribed separate equalities of sigma and totient can hold simultaneously for the same tuples. Exact previous results on large equal-value fibers, including near-maximal-dimensional multiplicity results from smooth shifted primes, concern counting tuples without simultaneous prescribed coordinate ratios.

Prior and independent cold receipts pending at this frozen mathematical draft. Current direct targeted searches for arbitrary ratio vectors in pairwise coprime equal-sigma/totient tuples returned Pollack's pair result and unrelated fiber literature, no exact finite-dimensional tuple-ratio statement.


Final scoped prior/audit receipt: current targeted direct searches for pairwise coprime equal-sigma/totient tuple ratio vectors return the exact Pollack pair antecedent and unrelated fiber literature, no matching simultaneous higher-dimensional ratio statement. Fresh 02:22 UTC full raw WRS 14,045 and AIRR 5,307 records with pairwise-coprime/equal-sigma/equal-totient/ratio-vector/Pollack–Maynard aliases yielded no exact higher-rank match. Complete, nontruncated own Number-Theory subtree at main a3006359e533eacadbb0a8f84bc5d6be200bc482 broad Sunflower|EqualSigma|EqualDivisorSum|823|Pollack.*Ratios|EqualTotient.*Ratio yielded only the exact prior sunflower count [S], directly read and credited. Independent cold comb and discovery HARD full integrated exact 28,848-byte version (both explicitly confirmed reading Section 6, the fixed-shift Lichtman/sunflower transfer and localized count); director root cold HARD same full version at 02:24 UTC, including arbitrary selected prime-form subsets, exact admissibility with shifted forms, pairwise coprimality, centered permutation alignment, and near-diagonal count transfer. All three independent claim reviews complete. Final freeze: simultaneous arbitrary ratio vectors in pairwise coprime tuples for each fixed shift separately, localized exponent unconditional and stronger σ/φ sign-specific conditional as stated. No first pair theorem or first global count; no assertion of simultaneous σ and φ equality.