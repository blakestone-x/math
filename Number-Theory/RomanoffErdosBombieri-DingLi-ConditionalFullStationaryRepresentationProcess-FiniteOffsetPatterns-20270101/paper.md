# Conditional stationarity and all finite-offset pattern laws for Romanoff representations

January 1, 2027. Companion to the single-integer profinite mixed-Poisson theorem, for independent review.

## Abstract

For every fixed integer base $g\ge2$, conditional on an explicit uniform Hardy–Littlewood prime-tuple hypothesis, we identify the complete stationary limit of the representation counts $r_g(n+t)=\#\{a\ge1:n+t-g^a\text{ prime}\}$ at any finite collection of distinct fixed offsets. The limit is a Cox process on the integers: given a single uniform profinite residue $U$, the counts at different offsets are independent Poisson variables with parameters $W^{(g)}(U+t)/\log g$, where $W^{(g)}$ is the finite-sieve martingale limit from the single-integer companion. In particular this gives the exact conditional asymptotic density of every finite represented/unrepresented word, not only a positive lower density of a pairwise intersection. The new ingredient is a uniform-in-the-limit mixed singular-series tail estimate for differences $g^a-g^b-\Delta$, in contrast to unshifted power differences; the additive error in the multiplicative-order count is controlled over all prime divisors of a product of at most $L^2$ such differences. We give explicit finite-model approximation and the exact covariance/spectral decomposition of the limiting process. The known Romani–Bombieri finite model and Ding–Li's different conditional shifted-sumset theorem under a weaker hypothesis are fully credited. We do not claim unconditional pattern densities.

## 1. Precise theorem and assumption

For a fixed $g\ge2$ write $r_g(n)=\#\{a\ge1:n-g^a\in\mathbb P\}$, with zero value when $n\le0$. Let $U$ denote Haar uniform on $\widehat{\mathbb Z}$. For $y\ge2$, put
\[
 P_y=\prod_{p\le y}p,\quad v_y=\prod_{p\le y}(1-1/p),\quad
 L_y=\mathop{\rm lcm}_{p\le y,p\nmid g}\operatorname{ord}_p(g),
 \quad W_y(u)=\frac1{v_yL_y}\sum_{a=1}^{L_y}{\bf1}_{\gcd(u-g^a,P_y)=1}.
 \tag{1}
\]
An empty lcm is one. For primes dividing $g$, positive powers are identically zero modulo $p$; the other residues are periodic with the indicated period. The single-integer companion [B, Theorem(a)] proves that $W_y(U)$ is a nonnegative mean-one martingale converging almost surely and in every finite $L^p$ to $W(U)$, with
\[
 E_y:=\mathbb E(W-W_y)^2=\mathbb EW^2-\mathbb EW_y^2
       \ll_g (1+\log\log y)^{C_g}/\log y. \tag{2}
\]
The effective bound and the convergence themselves are unconditional, as is the full collection of arithmetic moment upper bounds $\sum_{n\le X}r_g(n)^m\ll_{g,m}X$ credited to classical Erdős for $g=2$.

Fix an ordered tuple of distinct integer offsets $\mathbf t=(t_1,\ldots,t_s)$. The hypothesis here is the following shifted-power version of the uniform Hardy–Littlewood conjecture. For each fixed $m,M\ge1$ and residue $c\bmod M$, and each assignment of labels $j_1,\ldots,j_m$ in $\{1,\ldots,s\}$, assume that uniformly over distinct positive integer shifts
\[
 b_i=g^{a_i}-t_{j_i},\qquad a_i\ge1,\quad
 b_i\le X/(\log X)^2,
\]
one has
\[
 \#\{X<n\le2X:n\equiv c\bmod M,\ n-b_i\text{ prime for }1\le i\le m\}
 =\frac X{(\log X)^m}(S_{M,c}(\mathbf b)+o_{g,\mathbf t,m,M}(1)).
 \tag{HL}_{\mathbf t}
\]
The usual residue-restricted series is
\[
 S_{M,c}(\mathbf b)=\frac1M
 \prod_{p\mid M}\frac{\prod_i{\bf1}_{c\not\equiv b_i\bmod p}}{(1-1/p)^m}
 \prod_{p\nmid M}\frac{1-\#\{b_i\bmod p\}/p}{(1-1/p)^m}. \tag{3}
\]
This is a precise strong uniform prime-tuple hypothesis, including all fixed orders and progressions. One can instead assume the sum of absolute errors over each retained exponent tuple family is $o(X)$; only that follows through in the proof. We do not deduce this hypothesis from the fixed-shift conjecture, GRH, or the much weaker uniform lower bound for prime pairs in [DL]. Compared to [B], the hypothesis only adds the finitely many fixed additive shift types.

Put
\[
       \lambda_j(U)=W(U+t_j)/\log g.
\]
Each is defined almost surely, simultaneously for all countably many integer offsets by Haar translation invariance.

**Theorem 1.** Under $(\mathrm{HL})_{\mathbf t}$, for any fixed residue cylinder $C=\{u\equiv c\bmod M\}$ and any nonnegative integer vector $\mathbf k=(k_1,\ldots,k_s)$,
\[
 \begin{split}
 &\lim_{X\to\infty}\frac1X\#\{1\le n\le X:
       n\equiv c\bmod M,\ r_g(n+t_j)=k_j\ \ (1\le j\le s)\}\\
 &\quad=\mathbb E\!\left[
      {\bf1}_{C}(U)\prod_{j=1}^s e^{-\lambda_j(U)}
                                \frac{\lambda_j(U)^{k_j}}{k_j!}\right].
 \end{split} \tag{4}
\]
All joint mixed ordinary and factorial moments also converge, with the same conditional Poisson description.

In particular if $(\mathrm{HL})_{\mathbf t}$ holds for every finite distinct offset list, then the full stationary integer-indexed process converges in finite-dimensional distribution, jointly with any fixed residue information, to independent conditional counts given $U$ with parameter $\lambda(U+t)=W(U+t)/\log g$ at site $t$. This does not assert *unconditional* independence: the parameters depend on the same profinite residue, and their correlations are computed in §5. For a finite offset set $A$ and disjoint offset set $B$, the exact density of the word requiring each $a\in A$ to be represented and each $b\in B$ not represented is, conditionally on the indicated hypothesis,
\[
 \mathbb E\!\left[\prod_{a\in A}(1-e^{-\lambda(U+a)})
                  \prod_{b\in B}e^{-\lambda(U+b)}\right]. \tag{5}
\]
A cylinder indicator can be included in this formula. Cases $A$ or $B$ empty use the empty product one. The formula covers, for example, all finite shifted intersections and all finite forbidden words.

There is also an unconditional statement about the model: every expression in (4) or (5) is the limit of explicit finite residue sums obtained by replacing $W$ with $W_y$, with absolute error at most $C_{g,\mathbf k,s} E_y$ (or $C_{g,s} E_y$ for a binary word), including restrictions to any fixed cylinder after all its prime divisors are included. This makes the conditional density formula quantitative in terms of an unconditional effective tail (2); it does not give an arithmetic convergence rate without a quantitative form of the prime hypothesis.

## 2. The shifted order-series and singular-series tail

The only new arithmetic tail required for the finite-offset limit concerns cross differences. To keep the dependence explicit, let $\Delta$ be any fixed integer, and for a positive integer $L$ let
\[
 \mathcal D_L(\Delta)=\{(a,b):1\le a,b\le L,\ g^a-g^b-\Delta\ne0\}.
\]
If $\Delta=0$ the omitted pairs are exactly $a=b$. If $\Delta\ne0$, the equation $g^a-g^b=\Delta$ has at most finitely many positive solutions: the smaller power divides $\Delta$ and is at most $|\Delta|$, and the larger is the smaller plus $|\Delta|$ so is at most $2|\Delta|$. This exact finite collision observation will also ensure distinct actual prime shifts in §3.

For a squarefree $d$ coprime to $g$, let $o_d=\operatorname{ord}_d(g)$, $o_1=1$. Fix $b$. Any solutions in $a$ to
\[
                  g^a\equiv g^b+\Delta\bmod d \tag{6}
\]
lie in one residue class modulo $o_d$ (or there are none). Indeed all powers of $g$ form a cyclic subgroup in the invertible residue classes, and equality of two powers means their exponent difference is a multiple of the order. This does not assume the entire unit group cyclic or the right side invertible. Hence the number of pairs $(a,b)$ in $\mathcal D_L(\Delta)$ satisfying divisibility by $d$ is at most
\[
                      L^2/o_d+L. \tag{7}
\]
We cannot in general discard the additive $L$ as in the unshifted case. To control it simultaneously for all divisor configurations use the product
\[
 Q_L(\Delta)=\prod_{(a,b)\in\mathcal D_L(\Delta)}
                         |g^a-g^b-\Delta|.
\]
The factors are nonzero integers and each is at most $2g^L+|\Delta|$. Thus for $L\ge2$,
\[
                     \log Q_L(\Delta)\ll_{g,\Delta}L^3. \tag{8}
\]
The product may equal one, which causes no issue. Splitting primes at $L^4$ as in [B, Eq.(9)] gives for its distinct prime divisors
\[
 \sum_{p\mid Q_L(\Delta)}p^{-1}
 \le \sum_{p\le L^4}p^{-1}
         +O_{g,\Delta}(L^3/(L^4\log L))
 \le \log\log L+O_{g,\Delta}(1).
\]
Consequently for every fixed $A>0$,
\[
 \sum_{d\mid Q_L(\Delta)\atop d\ {\rm squarefree}}
          A^{\omega(d)}/d
 \le \prod_{p\mid Q_L(\Delta)}(1+A/p)
 \ll_{g,\Delta,A}(1+\log L)^A. \tag{9}
\]
Together with (7), this is the precise control of the rounding term, whose normalized contribution is $O_{g,\Delta,A}((1+\log L)^A/L)=o(1)$.

For clarity [B, Eq.(8)–(11)] gives the elementary convergent weighted order series
\[
 \sum_{d\ {\rm squarefree},\ (d,g)=1}\frac{A^{\omega(d)}}{d o_d}<\infty,\qquad
 \sum_{o_d\ge H}\frac{A^{\omega(d)}}{d o_d}
 \ll_{g,A}(1+\log H)^A/H\quad(H\ge2).
 \tag{10}
\]
It follows there from the prime-divisor reciprocal sum of $\prod_{h\le T}(g^h-1)$, with log size $O_g(T^2)$; no distribution of multiplicative orders is assumed. If $d$ is a nonempty squarefree product of primes $>y$ and coprime to $g$, then $d>y$ and $d\mid g^{o_d}-1$, so $o_d>\log_g y$.

For $y$ exceeding every prime divisor of $g$, define
\[
 F_{A,y}(a,b;\Delta)=
 \prod_{p>y,\ p\mid g^a-g^b-\Delta}(1+A/p)
           \quad ((a,b)\in\mathcal D_L(\Delta)).
\]
Expand $F_{A,y}-1$ over nonempty squarefree $d$ with primes $>y$. Every divisor occurring in some summand divides $Q_L(\Delta)$, and each corresponds to at most (7) signed ordered pairs. Hence (9),(10) yield
\[
 \frac1{L^2}\!\sum_{(a,b)\in\mathcal D_L(\Delta)} (F_{A,y}-1)
 \ll_{g,\Delta,A}
   \frac{(1+\log\log y)^A}{\log y}
       +\frac{(1+\log L)^A}{L}, \tag{11}
\]
for all $L\ge2$ and sufficiently large $y$, with a harmless change of constants for small $y$. More generally for a fixed real $q\ge1$ the same estimate, with $A$ replaced by a larger fixed $A_q$, bounds the average of $F_{A,y}^q-1$, because $(1+A/p)^q\le1+A_q/p$ for all primes. In particular all fixed power averages are bounded uniformly in $L,y$ above any fixed initial $y_0$, and we have the crucial vanishing in the order we need, namely
\[
 \lim_{y\to\infty}\limsup_{L\to\infty} L^{-2}
    \sum_{\mathcal D_L(\Delta)}
                  (F_{A,y}-1)^q=0. \tag{12}
\]
The corresponding claim with $F^q-1$ also holds. We used $(F-1)^q\le F^q-1$. All omitted pairs with zero difference are excluded rather than included as prime-divisor products of zero.

We now establish the mixed singular-series limit. Let $m_j\ge0$ be integers, with total $m=\sum m_j\ge1$, and assign the $m$ coordinate slots their fixed labels $j$ in these multiplicities. The exponent tuples $\mathbf a$ have exponents in $\{1,\ldots,L\}$, distinct **within each common label**. Exclude any tuple where two of the actual integer shifts $g^{a_i}-t_{j_i}$ coincide. It is equivalent for our limiting averages to remove all exponents at most a fixed integer $a_0(\mathbf t,g)$: by the finite collision observation and increasing $a_0$ so $g^a>\max_j|t_j|$, all actual shifts then are positive and distinct across labels whenever needed. We will do that consistently; it loses only $O_{m,a_0}(L^{m-1})$ exponent tuples before averaging a fixed finite cutoff, and all retained tuples have nonzero differences. We do not discard terms of an actual untruncated series by counting them without a bound.

Let $S^{(y)}_{M,c}$ denote (3) restricted to primes at most $y$, including all $p\mid M$. On every retained tuple the local log factor for $p>2m$ equals
\[
 (m-\nu_p)/p+O_m(p^{-2}),\qquad
       m-\nu_p\le\sum_{i<j}{\bf1}_{p\mid g^{a_i}-g^{a_j}-(t_{j_i}-t_{j_j})}
\]
where $\nu_p$ is the number of distinct shift residues. Thus exactly as in [B, §3], taking $y_0$ to include all prime divisors of $g,M$ and the primes at most $2m$, the full and truncated series are bounded by a fixed constant times
\[
       G_{y_0}(\mathbf a)=\prod_{i<j}F_{A_m,y_0}
                          (a_i,a_j;t_{j_i}-t_{j_j})
\]
for a fixed sufficiently large $A_m$, and the ratio of the full series to a nonzero truncated series lies between $e^{-C_m/y}$ and $e^{C_m/y}G_y(\mathbf a)$. If the truncated series is zero, the full one is also zero.

For every fixed power, the average of $G_{y_0}$ to that power on the retained tuples, normalized by $L^m$, is uniformly bounded: apply Hölder over the finitely many pairs, use at most $L^{m-2}$ choices for all unused coordinates for each specified pair, and then (11) for arbitrarily large fixed powers. The same telescoping product $\prod H_i-1=\sum_i(H_i-1)\prod_{\ell<i}H_\ell$ and Hölder, using (12), shows $G_y-1$ has power averages tending to zero after first taking $\limsup_{L\to\infty}$ and then $y\to\infty$. The domains have total normalized mass at most one, so no additional normalization is required; pairs with zero differences never arise. Cauchy–Schwarz with the uniform $G_{y_0}$ bound proves
\[
  \lim_{y\to\infty}\limsup_{L\to\infty}
    L^{-m}\!\sum_{\mathbf a\ {\rm retained}}
        |S_{M,c}(\mathbf b)-S^{(y)}_{M,c}(\mathbf b)|=0. \tag{13}
\]
Both full and truncated averages are uniformly bounded. This proof treats all mixed labels, including arbitrary positive or negative fixed offsets. It is not reliant on a fixed prime-order cutoff valid for each distinct large difference.

For finite $y$, uniform exponents in $\{1,\ldots,L\}$ become uniform residues modulo the common period $L_y$ as $L\to\infty$. Deleting the bounded initial exponents and rejecting repeats within a label affects only $O(L^{m-1})$ tuples, negligible for the fixed finite product (which is bounded uniformly in the exponents at fixed $y$). CRT and (1) therefore give
\[
 \lim_{L\to\infty} L^{-m}\!\sum_{\mathbf a\ {\rm retained}}
      S^{(y)}_{M,c}(\mathbf b)=
  \mathbb E\!\left[{\bf1}_{C}(U)
             \prod_{j=1}^s W_y(U+t_j)^{m_j}\right]. \tag{14}
\]
Indeed the condition $U\not\equiv b_i\bmod p$ is exactly $U+t_{j_i}\not\equiv g^{a_i}\bmod p$, and each exponent slot is independently uniform in one complete period. As $y\to\infty$ the expectation converges to the same with $W$ by [B, Theorem(a)] and Hölder; all fixed shifts preserve the $L^p$ norms under Haar translation. Combining (13),(14) yields
\[
 \lim_{L\to\infty} L^{-m}\!\sum_{\mathbf a\ {\rm retained}}
      S_{M,c}(\mathbf b)=
  \mathbb E\!\left[{\bf1}_{C}(U)
             \prod_{j=1}^s W(U+t_j)^{m_j}\right].
 \tag{15}
\]

## 3. Arithmetic factorial moment transfer

Let $X<n\le2X$. Omit all exponents $a\le a_0$ as above, and those with $g^a>X/(2(\log X)^2)$. The remaining exponent range has upper endpoint $A_X\sim(\log X)/\log g$, and actual shifts are positive, distinct across different labels, and at most $X/(\log X)^2$ for sufficiently large $X$. Omission affects the count vector only on a set of relative size $o(1)$: each fixed excluded low exponent contributes at most $\pi(2X+\max|t_j|)\ll X/\log X$ integers, and there are only $O_{g,\mathbf t}(\log\log X)$ terminal exponents whose powers can occur in the interval. Thus the union bound over these finitely many labels and omitted exponents gives probability $O_{g,\mathbf t}(\log\log X/\log X)$.

All mixed moment orders are uniformly integrable on such intervals and on full initial intervals. To see this directly, for every fixed $q\ge1$ the sum $\sum_j r_g(n+t_j)$ has $q$th moment bounded uniformly by applying the classical single-base moment bounds [B, §5] on shifted enlarged intervals:
\[
 (\sum_j r_g(n+t_j))^q\le s^{q-1}\sum_j r_g(n+t_j)^q.
\]
This also works unconditionally with nonpositive arguments assigned zero. Thus, exactly as in [B, Eq.(21)], Cauchy–Schwarz and a higher ordinary moment bound allow us to replace any fixed joint factorial moment of the full counts by that of their truncated versions at $o(1)$ error, even on a cylinder.

Expand the product of falling factorials $\prod_j(r_g(n+t_j))_{m_j}$ for the retained exponents. This sums precisely over tuples distinct within each label (because the factorial counts ordered distinct exponents), with no restriction needed across labels other than the already ensured distinct actual shifts. Consequently $(\mathrm{HL})_{\mathbf t}$ applies to every tuple. Its uniform error sums to $o(1)$ after division by $X$, since there are only $O((\log X)^m)$ tuples. Formula (15) and $A_X/\log X\to1/\log g$ yield
\[
 \lim_{X\to\infty}X^{-1}\!\!\sum_{\substack{X<n\le2X\\n\equiv c\bmod M}}
          \prod_j(r_g(n+t_j))_{m_j}
 =\mathbb E\!\left[{\bf1}_{C}(U)\prod_j\lambda_j(U)^{m_j}\right].
 \tag{16}
\]
The same limit holds over the full interval $n\le X$ by summing finitely many dyadic blocks and then letting the number grow; the omitted lower portion is bounded by a constant times its relative length using the uniform moment bounds. For $m=0$ this is CRT equidistribution. All steps use just fixed orders and fixed offsets, and the absolute averaged-error version of the hypothesis suffices. In particular we make no claim uniform over an offset list that itself grows with $X$.

## 4. Joint conditional moment determinacy, and model error

Let $N_X$ be uniform on the first $X$ positive integers and simultaneously regard $N_X$ as an element of $\widehat{\mathbb Z}$. The laws of $( (r_g(N_X+t_j))_{j=1}^s,N_X)$ are tight by the moment bounds and compactness of the profinite space. Every subsequential joint limit has second coordinate Haar. By uniform integrability, (16) passes to any such joint limit $(R_1,\ldots,R_s,U)$ for every fixed cylinder and joint order. Extending from cylinders to the generated Borel sigma-field by monotone class identifies
\[
   \mathbb E\!\left(\prod_j(R_j)_{m_j}\,\big|\,U\right)
                      =\prod_j\lambda_j(U)^{m_j}
                        \quad\text{a.s.} \tag{17}
\]
simultaneously for all order vectors, outside a countable union of null sets. In particular this is a statement about the conditional law at almost every fixed $U$, with a finite parameter vector there. No unconditional mixed moment-determinacy assumption is made.

For any real $z_j\ge0$, monotone convergence of the product of the binomial expansions gives
\[
 \mathbb E\!\left(\prod_j(1+z_j)^{R_j}\,\big|\,U\right)
 =\sum_{m_1,\ldots,m_s\ge0}
      \prod_j\frac{(\lambda_j(U)z_j)^{m_j}}{m_j!}
 =\exp\left(\sum_j\lambda_j(U)z_j\right).
\]
This identifies the multivariate probability generating function with the product of the Poisson generating functions. For example it is finite for all positive real arguments, so its nonnegative coefficient power series extends to an entire function of the complex variables. The one-variable identity theorem applied in each successive variable identifies it on all of $\mathbb C^s$, hence identifies its coefficients. Equivalently the joint moment generating function is finite and has the independent-Poisson form in a neighborhood of zero. Thus the conditional variables are mutually independent Poisson with these exact means. Every subsequential joint limit is the same; therefore the full limit exists and (4) follows. The mixed ordinary moments are linear combinations of the factorial moments. Formula (5) follows either by summing the conditional point probabilities or directly by the joint weak law on a discrete space.

Given the whole sequence of conditional finite means on the common full-measure set of $U$, one can construct the limit for all integer offsets explicitly: let independent uniform random variables on $[0,1]$ indexed by the integers also be independent of $U$, and use each to sample the Poisson count of parameter $\lambda(U+t)$. This gives consistency of all finite laws and is stationary under integer translation because Haar $U$ is translation-invariant and the uniforms are identically distributed. It is a conditional-independent Cox process; conditional independence is in the fixed-offset indexing, not a statement that two different representations at the same site are themselves independent indicators in the finite-$X$ arithmetic sample.

Finally each conditional point probability or binary word expression is a product of functions $f(w)=e^{-w/\log g}(w/\log g)^k/k!$, $e^{-w/\log g}$, or $1-e^{-w/\log g}$ on $w\ge0$. Each such function and its first two derivatives are bounded for fixed $g,k$. Therefore their product has a bounded Hessian on the nonnegative orthant, with a bound depending only on the indicated fixed pattern. Use multivariate Taylor's formula at $(W_y(U+t_j))_j$ for the increment to $(W(U+t_j))_j$. Translation by $t_j$ preserves the finite residue sigma-field $\mathcal F_y$ and Haar probability, so
\[
 \mathbb E(W(U+t_j)\mid\mathcal F_y)=W_y(U+t_j).
\]
Thus the entire linear Taylor term has conditional expectation zero given $\mathcal F_y$. The quadratic error bound is a constant times $\sum_j(W(U+t_j)-W_y(U+t_j))^2$; taking expectation and using translation invariance gives $O_{g,s,\mathbf k}(E_y)$. A cylinder indicator can be included: once its prime divisors lie below $y$, the prime-power lift coordinates are conditionally independent of all mod-$p$ coordinates relevant to $W$, as in [B, §4]. The same conditional cancellation holds after extending $\mathcal F_y$ by that lift. This proves the finite-model approximation asserted in the theorem.

## 5. Covariance and exact Fourier spectrum of the stationary model

The limit law even exposes the long-range dependence left by the common profinite environment. This is different from an iid Poisson approximation. Let $\mu=1/\log g$. For the stationary process just constructed, conditional independence gives
\[
 \mathbb ER_t=\mu,\qquad
 \operatorname{Cov}(R_0,R_t)=
       \frac{\mathbb E(W(U)W(U+t))-1}{(\log g)^2}
                         +{\bf1}_{t=0}\mu. \tag{18}
\]
The first summand is an unconditional exact covariance of the model, identified as the limiting arithmetic covariance under the hypothesis by the higher-moment uniform integrability. Its Fourier spectrum can be written explicitly.

Characters of $\widehat{\mathbb Z}$ are indexed by fractions $\theta=a/q\bmod1$ in reduced form, $q\ge1$, with value $\chi_\theta(u)=\exp(2\pi i\,a u/q)$ depending on $u\bmod q$. We take $\widehat W(\theta)=\mathbb E(W(U)\overline{\chi_\theta(U)})$. For $p$ prime, the local function $w_p(x)=(1-1/p)^{-1}{\bf1}_{x\not\equiv0\bmod p}$ has Fourier coefficient one at the trivial character and $-1/(p-1)$ at every nontrivial character, by summing the geometric progression over residue classes. For $q$ squarefree with primes at most $y$, the CRT product $u\mapsto\prod_{p\le y}w_p(u-g^b)$ therefore has Fourier coefficient
\[
          \frac{\mu_{\rm Mob}(q)}{\varphi(q)}
                              \exp(-2\pi i a g^b/q)
\]
at the character $a/q$: in the CRT character decomposition every prime factor of the reduced denominator $q$ contributes a nontrivial character, and translation by $g^b$ gives the displayed phase. The symbol $\mu_{\rm Mob}$ is the Möbius function (not the process mean). For non-squarefree $q$ the coefficient is zero, since the product depends only on the squarefree modulus $P_y$ and any non-squarefree reduced denominator is not a character of that quotient.

Averaging over the exponent period in (1), and then using the $L^2$ limit and $L_q\mid L_y$ for all sufficiently large $y$, yields the exact Fourier coefficients
\[
 \widehat W(a/q)=
 \begin{cases}
 \displaystyle\frac{\mu_{\rm Mob}(q)}{\varphi(q)L_q}
          \sum_{b=1}^{L_q} e^{-2\pi i a g^b/q},
                   &q\text{ squarefree},\\[2mm]
 0,&q\text{ not squarefree},
 \end{cases}
 \quad L_q=\mathop{\rm lcm}_{p\mid q,p\nmid g}\operatorname{ord}_p(g).
 \tag{19}
\]
The formula includes $q=1$ giving mean one. There is no coprimality restriction between $q$ and $g$; primes dividing $g$ give constant exponent residues zero, as before. The characters on finite quotients form orthonormal bases there, and their union is complete in $L^2(\widehat{\mathbb Z})$ by density of cylinder functions. Parseval and translation then give the absolutely uniformly convergent covariance series
\[
 \mathbb E(W(U)W(U+t))-1
      =\sum_{\theta\in\mathbb Q/\mathbb Z,\ \theta\ne0}
                         |\widehat W(\theta)|^2 e^{2\pi i\theta t},
                  \quad t\in\mathbb Z. \tag{20}
\]
For a real function the signed exponent convention can be reversed without change because the coefficients at $\theta$ and $-\theta$ have equal squared magnitude. Absolute convergence follows from $\sum|\widehat W|^2=\mathbb EW^2<\infty$. Combining (18),(20), the spectral measure of the centered stationary counts, with covariance represented as Fourier coefficients on $\mathbb R/\mathbb Z$, is
\[
       \mu\,dx+
       \frac1{(\log g)^2}\sum_{\theta\ne0}
                     |\widehat W(\theta)|^2\delta_\theta. \tag{21}
\]
Here $dx$ is normalized Haar measure on the circle. This is the sum of the white-noise part from conditional Poisson variability and a pure point part from the common congruence environment.

The pure point part is nonzero for every $g$. If $p\mid g$, then for any reduced $a/p$ the exponential in (19) is identically one, and the coefficient equals $-1/(p-1)$. Hence the model is not mixing (in the usual measure-theoretic sense) even for the count observable: its covariances cannot tend to zero along all nonzero large shifts. Indeed choose integers $t_\ell$ divisible by all denominators up to $\ell$, with $t_\ell\to\infty$; by absolute convergence (20) tends along this sequence to $\operatorname{Var}(W)>0$. Mixing would force the covariance of the square-integrable count observable at lag $t$ to tend to zero, by truncating to bounded observables and using stationarity and Cauchy–Schwarz. This contradicts (18). These are exact structural properties of the unconditional mathematical model and, under the prime hypothesis, of the actual limiting stationary distribution. We make no claim that the finite arithmetic sequence is itself a stationary random process at fixed $X$.

## 6. Prior scope

[B] Single-integer companion, *A conditional mixed-Poisson law for Romanoff representations and Bombieri's density conjecture*, January 1, 2027. Exact theorem (a), (2)–(3), (8)–(11) and §5 supply the unconditional martingale convergence, effective order tail and classical arithmetic moment bounds; we use these explicitly and do not claim them anew. Immutable source: https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Number-Theory/RomanoffErdosBombieri-ConditionalNaturalDensity-ExactProfiniteMixedPoisson-AllIntegerBases-20270101/paper.md .

[DL] Yuchen Ding and Liangxun Li, *On a conjecture on Romanoff type sumsets*, arXiv:2606.06118v1 (4 June 2026), actual https://arxiv.org/html/2606.06118v1 , Theorem 1.1 and Conjecture 1.2, conditional positive lower density of $\mathcal R_\mathcal A\cap(\mathcal R_\mathcal A+2)$ under a much weaker uniform prime-pair lower-bound hypothesis. Their set $\mathcal A$ allows sums of powers with polynomial exponent growth; our result only concerns a single geometric progression but gives all finite-offset exact densities under the stronger all-order asymptotic hypothesis. Their 1950 Erdős all-moment antecedent and their own generalized moment theorem are credited. We are not improving their hypothesis or claiming the first positive lower-density result.

[DCR] G. M. Del Corso, I. Del Corso, R. Dvornicich, F. Romani, *On computing the density of integers of the form $2^n+p$*, Math. Comp. 89 (2020), 2365–2386, DOI10.1090/mcom/3537. The actual indexed primary postprint pp.3–4 B1/B2 finite model and Romani/Bombieri's model are prior. The present work starts from the already credited single-integer theorem and extends it to the full joint offset law; no priority is claimed for the finite model parameter, conjectural marginal Poisson mixture, numerical density computations, or classical Ramanujan-sum/equivalent Fourier identities underlying the finite coefficient computation.

Scope receipt (1 January 2027): fresh direct searches for finite-offset Romanoff count laws, profinite Poisson mixtures and stationary covariance returned the marginal model and shifted positive-lower-density work credited above, but no matching joint conditional process theorem. Raw WRS 14,045 and AIRR 5,246 entries were screened; own immutable full tree 694616f30fe7daa67ebfdb1335bc465a38ed5cc0 (87,273 paths) showed only the single-integer parent and distinct local-global recurrence work. Two independent cold reconstructions passed the entire joint mathematical proof, including the shifted order tail, conditional factorial determination and spectral measure. This is a conditional theorem throughout; the stated model and order estimates themselves are unconditional. No claim of unconditional arithmetic natural density is made.
