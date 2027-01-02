# Uniform typical-numerator lower bounds for divisor-restricted Egyptian fractions

Blake Stone — January 2, 2027

## Abstract

Erdős's 1983 and 1998 question about the worst-case number of distinct divisors needed to represent each integer up to a practical denominator was solved affirmatively by Campbell in December 2026, and our earlier December 30 manuscript sharpened his constant to a lower bound \(\log\log n\log\log\log n-O(\log\log n)\). We now prove the same additive-error scale for *almost every numerator*, uniformly over every sufficiently large integer denominator \(n\), practical or not. For every fixed \(\varepsilon>0\), all but a proportion at most \(\exp[-c_\varepsilon(\log n)^{1-\varepsilon}]\) of numerators require at least \(\log\log n\log\log\log n-C_\varepsilon\log\log n\) distinct divisors of \(n\). Nonrepresentable numerators have infinite shortest length. Thus the earlier worst-case lower bound extends to almost all numerators, and to their mean for practical denominators. The quantitative input and weighted multiscale optimization are the exact results of the preceding manuscript, fully credited; the contribution here is a pattern-by-pattern exceptional-set transfer with uniform control. No first historical solution, first leading coefficient, or matching upper bound is claimed.

## 1. Statement and antecedents

For \(n\ge2\) and \(1\le m\le n\), define
\[
 \ell_n(m)=\min\{|D|:D\subseteq\{d:d\mid n\},\ \sum_{d\in D}d=m\}
\]
with minimum of an empty family \(+\infty\). All divisors are positive and distinct. Equivalently \(\ell_n(m)\) is the minimum number of distinct unit fractions summing to \(m/n\) whose denominators divide \(n\), since \(d\mapsto n/d\) is a bijection of the divisor set. Fractions \(m/n\) are not required to be reduced.

An integer \(n\) is practical exactly when all these lengths are finite. Write \(f(n)=\max_{1\le m\le n}\ell_n(m)\) in this case. Campbell [C, equations (1),(2)] cites Erdős's literal 1983 and 1998 question \(f(n)/\log\log n\to\infty\) along practical integers. His Theorem 1 gives the uniform lower bound \(\frac1{128}\log\log n\log\log\log n\), settling the historical question. Our earlier December 30 paper [P] sharpens the worst-case bound to
\[
 f(n)\ge \log\log n\log\log\log n-O(\log\log n)
                      \quad(n\ {\rm practical},\ n\to\infty),
\]
with a scale-dependent divisor envelope and dual-weight optimization of Campbell's multiscale constraints. Neither the historical solution nor this worst-case coefficient improvement is new here. We import the earlier envelope and use the same dual weights, but extend the conclusion from the single worst numerator to almost all numerators and make the exceptional fraction uniformly stretched-exponentially small.

**Theorem.** For every fixed \(0<\varepsilon<1\) there are finite positive constants \(C_\varepsilon,c_\varepsilon\) and an integer \(n_0(\varepsilon)\) such that every integer \(n\ge n_0(\varepsilon)\), practical or not, satisfies
\[
 \frac1n\#\left\{1\le m\le n:
  \ell_n(m)\le \log\log n\,\log\log\log n
                                -C_\varepsilon\log\log n\right\}
     \le \exp[-c_\varepsilon(\log n)^{1-\varepsilon}].           \tag{1}
\]
For nonpractical \(n\), the conclusion does not assert that most numerators are representable: nonrepresentable ones have length \(+\infty\) by definition.

In particular, for every fixed \(0<\delta<1\), the same bound on the exceptional fraction holds, for all sufficiently large \(n\) depending additionally on \(\delta\), with threshold \((1-\delta)\log\log n\log\log\log n\). For a practical denominator, a uniform random numerator therefore obeys the lower bound with probability tending to one, uniformly over denominators. The mean obeys
\[
          \frac1n\sum_{m=1}^n\ell_n(m)
              \ge \log\log n\log\log\log n-O(\log\log n)
                        \quad(n\ {\rm practical},\ n\to\infty). \tag{2}
\]
The constants in (2) are absolute, by using any one fixed \(\varepsilon\), for example \(1/2\). This strengthens the typical and mean lower bounds, not the existing worst-case coefficient. The actual optimal lower scale or constant and any matching upper bound are not asserted.

## 2. The previously proved scale-dependent envelope

Put \(L=\log n\), \(\ell=\log L\), and \(D_n(e^t)=\#\{d\mid n:\log d\le t\}\). We use the exact scale-dependent estimate [P, Section 2, equation (1) of the manuscript]. For all sufficiently large \(n\), uniformly on \(1\le s\le \ell/2\), set
\[
 t=Le^{-s},\qquad A(s)=\ell-s-2\log\ell,\qquad
 W(s)=\frac{t(s+3)}{A(s)},\qquad B(s)=\frac{t}{W(s)}
                                =\frac{A(s)}{s+3}.
\]
Then
\[
                     \log D_n(e^t)\le W(s).                   \tag{3}
\]
The functions \(W,B\) are positive and strictly decreasing on the indicated interval. The proof of (3) in [P] is elementary: split a divisor into prime factors at most \(y=t/(\log t)^2\) and greater than \(y\). The possible small-factor exponent choices contribute logarithm at most \(2t/\log t\le2t/A(s)\). Label all large-prime occurrences of \(n\) individually, including multiplicities. Their number is at most \(L/\log y\), and any large-factor divisor uses at most \(t/\log y\) occurrences. The binomial bound gives a logarithmic count at most \(t(1+s)/\log y\le t(1+s)/A(s)\), with floors controlled by the monotonicity of \(r(1+\log(M/r))\) for \(r\le M\). The inequality \(\log y\ge A(s)>0\) holds uniformly. Adding the two bounds yields (3) independently of any practical or squarefree assumption. The monotonicity of \(W\) follows from its logarithmic derivative \(-1+1/(s+3)+1/A(s)<0\), and that of \(B\) follows directly. This is the exact imported envelope and its proof from [P], not a new estimate.

For the present purpose choose a fixed number
\(0<\theta<\min\{\varepsilon,1/2\}\), for example
\(\theta=\min\{\varepsilon/2,1/4\}\).
Take as the scale step and number of scales
\[
  a=\frac1{\log\ell},\qquad
  s_j=1+(j-1)a,\qquad
  J=1+\left\lfloor\frac{\theta\ell-1}{a}\right\rfloor,
  \qquad t_j=Le^{-s_j}\quad (1\le j\le J).                       \tag{4}
\]
These definitions are valid for all sufficiently large \(n\). We have \(J\sim\theta\ell\log\ell\), \(s_J=\theta\ell+O(a)\) with \(s_J\le\theta\ell\), and
\[
            L^{1-\theta}\le t_J\le t_j\le L/e.                 \tag{5}
\]
In particular (3) applies at every chosen scale. Write \(W_j=W(s_j)\), \(B_j=B(s_j)\), and introduce \(1/W_0=0\).

## 3. Every fixed count pattern has a quantitative density bound

Let \(k\) be a nonnegative integer with \(k\le\ell^2\); its precise value is chosen below. For every numerator \(m\) with \(\ell_n(m)\le k\), select one representing denominator subset deterministically, denoted \(A_m\subseteq\{d:d\mid n\}\). Thus
\[
               m/n=\sum_{d\in A_m}1/d,\qquad |A_m|\le k .
\]
Record the number \(r_i\) of denominators in each band
\((e^{t_{i+1}},e^{t_i}]\) for \(1\le i<J\), and the number \(r_J\) in \([1,e^{t_J}]\). Denominators larger than \(e^{t_1}\) need not be recorded. Every resulting count vector \(r=(r_1,\ldots,r_J)\) is nonnegative with \(\sum_i r_i\le k\). There are at most \((k+1)^J\) possible vectors. Let \(\mathcal M_r\) be the set of selected numerators with a given vector.

For any \(j\), the partial sum at denominators at most \(e^{t_j}\) has at most
\[
                 \prod_{i=j}^{J} D_n(e^{t_i})^{r_i}
\]
possible values, by counting the choices in each band separately. Given one such partial sum, the remaining at most \(k\) reciprocal terms contribute a nonnegative total no greater than \(ke^{-t_j}\). Hence \(m/n\) lies in an interval of that length. Among grid points \(m/n\), this interval contains at most \(nke^{-t_j}+1\le n(k+1)e^{-t_j}\) points, the latter inequality using \(t_j\le\log n\). Consequently
\[
             \frac{|\mathcal M_r|}{n}
             \le(k+1)\exp\!\left[-t_j+
                  \sum_{i=j}^J r_i\log D_n(e^{t_i})\right]
                        \quad(1\le j\le J).                    \tag{6}
\]
This is Campbell's exact multiscale localization argument [C, Lemma 2, equations (55)–(67)] and the corresponding argument of [P, Section 3], applied to *every* individual count class. The earlier proofs choose a large class under the assumption that every numerator is representable by at most \(k\) terms. Here that assumption is unnecessary, and we will instead bound every class uniformly. The grid rounding is included exactly. Choosing only one representation per numerator avoids multiplicity issues. The classes may be empty; (6) is still valid.

## 4. Dual weighting forces a large-deficit scale

Suppose a count vector \(r\) with \(\sum_i r_i\le k\) were to satisfy
\[
            \sum_{i=j}^J r_i\log D_n(e^{t_i})\ge (1-a)t_j
                       \quad\hbox{for every }1\le j\le J.       \tag{7}
\]
Here \(a=1/\log\ell\to0\) is the step from (4). Using (3), multiply the analogous inequalities with \(W_i\) by the nonnegative numbers
\(w_j=1/W_j-1/W_{j-1}\) and sum. Since \(\sum_{j\le i}w_j=1/W_i\), the coefficient of every \(r_i\) is exactly one. It follows that
\[
 \begin{split}
 k&\ge \sum_i r_i
    \ge (1-a)\sum_{j=1}^J t_j(1/W_j-1/W_{j-1})\\
  &=(1-a)\left((1-e^{-a})\sum_{j=1}^{J-1}B_j+B_J\right).
 \end{split}                                                    \tag{8}
\]
The equality is finite summation by parts: \(t_{j+1}=e^{-a}t_j\), so the coefficient of \(1/W_j\) for \(j<J\) is \(t_j-t_{j+1}\) and the last coefficient is \(t_J\). The weighting identity is exactly that in [P, Section 4]. The difference from that earlier argument is our multiplicative threshold in (7) and the shorter scale range, allowing a uniform deficit if (7) fails.

Since \(B\) is decreasing and positive,
\[
 \begin{split}
  a\sum_{j=1}^{J-1}B_j
     &\ge\int_1^{s_J}\frac{\ell-s-2\log\ell}{s+3}\,ds\\
     &=(\ell-2\log\ell+3)\log((s_J+3)/4)-(s_J-1)\\
     &=\ell\log\ell-O_\theta(\ell).
 \end{split}                                                     \tag{9}
\]
For the last identity, \(s_J=\theta\ell+O(a)\), so
\(\log((s_J+3)/4)=\log\ell+\log(\theta/4)+O_\theta(1/\ell)\).
All lower-order terms in the displayed integral are \(O_\theta(\ell)\) as \((\log\ell)^2=o(\ell)\). Its absolute value is \(O_\theta(\ell\log\ell)\).

The multiplier \((1-a)(1-e^{-a})/a\) equals \(1-O(a)\) as \(a\to0\). Because \(a\ell\log\ell=\ell\), its loss on the integral in (9) is only \(O_\theta(\ell)\). Also \(B_J\ge0\). Equations (8),(9) therefore show that some finite \(K_\theta>0\), independent of \(n,k,r\), satisfies
\[
                       k\ge\ell\log\ell-K_\theta\ell            \tag{10}
\]
for all sufficiently large \(n\) if (7) holds. This includes all arbitrary prime multiplicities via (3).

We now choose the integer bound
\[
        k=\left\lfloor\ell\log\ell-(K_\theta+1)\ell\right\rfloor .
\]
It is nonnegative and at most \(\ell^2\) for all sufficiently large \(n\). Equation (10) is impossible for this \(k\). Therefore *every* admissible pattern of at most \(k\) total denominators has some scale \(j\) with
\[
                 \sum_{i=j}^J r_i\log D_n(e^{t_i})<(1-a)t_j .
\]
The existence of this failed scale is deterministic for every pattern, and its index may depend on the pattern. Inserting it into (6), then applying (5), yields the uniform bound
\[
                 |\mathcal M_r|/n
             \le(k+1)e^{-a t_j}
             \le(k+1)\exp[-aL^{1-\theta}].                     \tag{11}
\]

## 5. Sum all patterns and conclude

There are at most \((k+1)^J\) patterns. Thus (11) gives
\[
 \frac1n\#\{m:\ell_n(m)\le k\}
    \le \exp\big[(J+1)\log(k+1)-aL^{1-\theta}\big].             \tag{12}
\]
Since \(J=O_\theta(\ell\log\ell)\), \(k\le\ell^2\), and
\(a=1/\log\ell\), the first exponent is \(O_\theta(\ell(\log\ell)^2)\), which is \(o(aL^{1-\theta})\). Hence for all sufficiently large \(n\) (12) is at most
\(\exp[-\frac12 aL^{1-\theta}]\).
As \(\varepsilon>\theta\), \(aL^{\varepsilon-\theta}=L^{\varepsilon-\theta}/\log\ell\to\infty\). The last bound is therefore at most
\(\exp[-\frac12 L^{1-\varepsilon}]\) for sufficiently large \(n\), increasing the threshold \(n_0(\varepsilon)\) if necessary. This proves (1) with \(C_\varepsilon=K_\theta+1\) and, for example, \(c_\varepsilon=1/2\). The integer floor is exact since finite representation lengths are integers. If desired one may use a smaller positive constant \(c_\varepsilon\) with the same asymptotic statement.

For a practical denominator all representation lengths are finite and nonnegative. The mean is at least \((k+1)\) times the nonexceptional fraction in (1); the error from that fraction is \(o(1)\) even after multiplication by \(\ell\log\ell\). Thus (2) follows, taking \(\varepsilon=1/2\). For fixed \(\delta>0\), eventually \(C_\varepsilon<\delta\log\ell\), so the real threshold in the abstract leading-order consequence is smaller than the one in (1) and has the same exceptional bound. No density assertion about the set of practical denominators is used. This completes the proof.

## 6. Scope and references

The main new conclusion, relative to [P], is the almost-all numerator and mean lower bound at the same scale and additive-error order as the known worst-case theorem. It is simply a quantitative pattern-by-pattern transfer of the earlier method; we do not claim a stronger divisor-estimate input or a first leading coefficient one. It is uniform in every denominator, including nonpractical denominators. The unrestricted Egyptian fraction question #304 is different, as its denominators need not divide \(n\); our lower bound does not constrain that problem. Neither do we determine the optimal worst-case upper scale in the wider group of Erdős Problem 18 questions. There are substantial prior upper-bound results for constructed practical denominators and for factorials, distinct from the present lower-bound statement.

[C] John M. Campbell, *On a problem due to Erdős related to practical numbers*, arXiv:2612.01830v1, 1 December 2026, actual primary text https://arxiv.org/html/2612.01830v1 . Equations (1),(2) define the quantity and quote Erdős's historical 1983/1998 question; Lemma 1 gives the factor-16 bound on small divisors; Lemma 2 gives the multiscale pattern argument; Theorem 1 proves the historical lower bound with coefficient \(1/128\). All these are prior.

[P] Blake Stone, *A strengthened universal lower bound for divisor representation complexity of practical numbers*, December 30, 2026, actual [immutable manuscript source](https://github.com/blakestone-x/math/blob/9a8df702ce4cad7db618d61749a1a7d9ee9d8698/Number-Theory/Campbell-ErdosPracticalNumbers-UniversalRepresentationLowerBound-LeadingConstantOne-20261230/manuscript.tex), [immutable PDF](https://github.com/blakestone-x/math/blob/9a8df702ce4cad7db618d61749a1a7d9ee9d8698/Number-Theory/Campbell-ErdosPracticalNumbers-UniversalRepresentationLowerBound-LeadingConstantOne-20261230/manuscript.pdf). Sections 2 and 4 contain exactly the scale-dependent divisor envelope (3) and dual weights used in (8), with worst-case \(f(n)\ge\ell\log\ell-O(\ell)\). Both were directly re-read from the canonical repository, not inferred from the README; we import the prior result and acknowledge its earlier priority. Its reference [2], de la Bretèche, *Nombre de valeurs polynomiales qui divisent un entier*, Math. Proc. Cambridge Philos. Soc. 131 (2001), 193–209, Theorem 3, is the older small-divisor count antecedent.

[O] OpenAI, *Short Egyptian fractions*, September 25, 2026, Theorem 1.1, public release https://github.com/openai/math/tree/main/preprints/Short-Egyptian-fractions-September-25-2026 . This is the unrestricted denominator upper length \(O(\log\log n)\), not the divisor-restricted question. It is expressly distinct.

Prior receipt: current targeted searches for Campbell 2612.01830 and practical-divisor shortest-length typical/uniform numerator lower bound returned Campbell's worst-case result and unrelated unrestricted Egyptian-fraction estimates, but no matching exceptional-fraction result. Fresh 02:13 UTC full-record WRS 14,045 and AIRR 5,307 scan of practical divisor representation/numerator/shortest and Campbell practical/divisor aliases returned zero. Own exact prior [P] positively identified and fully credited, with no novelty claim for its coefficient or method. This revised draft replaces the earlier 17,815-byte proof (which had an independently audited weaker multiplicative threshold and redundant refinements) by a stronger typical additive-error result using the actual own prior. Independent cold review of the revised proof is pending.


Final independent audit receipt: comb and discovery cold HARD the revised exact 16,624-byte mathematical version, including occurrence-labeled envelope, integer grid rounding, telescoping dual-weight identity, Riemann integral and O(ℓ) loss, every-pattern failed-scale deficit, and stretched exponential. Root cold HARD the same revised exact version at 02:25 UTC, and checked the exact earlier December 30 coefficient-one priority. All three independent cold reviews complete. Final scope frozen: almost-all numerator and mean improvement with the exact previous worst-case scale and additive error; no novelty for first coefficient one, no matching upper or first historical solution.