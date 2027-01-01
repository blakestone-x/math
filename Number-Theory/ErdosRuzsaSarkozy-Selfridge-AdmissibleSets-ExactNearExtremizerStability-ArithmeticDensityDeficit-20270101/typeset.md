# Sharp near-extremizer stability for distinct-product admissible sets: the Selfridge level and the exact arithmetic density deficit

Blake Stone — January 1, 2027

## Abstract

The structural theorem in [P] shows that every distinct-product admissible set of positive upper natural density is contained, except for a set of natural density zero, in a fixed completely additive level set \(F(n)=1\) whose nonzero prime values have summable prime reciprocals. This gives the strict sharp upper bound \(1/e\), historically attributed to Ruzsa by Erdős. Here we prove a quantitative inverse theorem at this bound. Every near-extremal admissible set is close on its high-density subsequences to a Selfridge level (exactly one prime factor from a fixed prime set): that prime set has harmonic mass \(1+O(\sqrt{\varepsilon})\), square-reciprocal mass \(O(\varepsilon)\), and the remaining nonzero prime values of the certificate have harmonic mass \(O(\varepsilon)\). The conclusion holds in upper-natural symmetric-difference density if the original set has near-extremal lower density. We also establish an exact first/second-order arithmetic expansion of the density deficit: the harmonic-mass deviation has quadratic coefficient \(1/(2e)\), the unit-prime square-reciprocal mass has coefficient \(1/(2e)\), and each wrong prime value \(v\) has first-order coefficient \(c(v)/e\), where \(c(-k)=1-1/(k+1)!\) for positive integers \(k\) and \(c(v)=1\) otherwise. These three orders are sharp. The proof uses a general compound-Poisson inverse estimate and an explicit one-exceptional-jump expansion.

## 1. Results and scope

A set \(A\subseteq\mathbb N\) is admissible when equal products of any two finite subsets of \(A\) imply equal cardinalities. Write \(\overline d,\underline d\) for natural upper and lower density. The parent result [P, Theorem 1] establishes, for \(\overline d(A)>0\), a rational-valued fixed completely additive function \(F\) with
\[
 d(A\setminus\{F=1\})=0,\qquad
                   \sum_{p:F(p)\ne0}1/p<\infty.             \tag{1}
\]
Its Corollary 2 proves \(\overline d(A)<1/e\), with supremum \(1/e\) approached by the classical Selfridge levels. Erdős' 1980 survey [1, printed p. 114] already attributes this upper-density bound to Ruzsa; Erdős–Ruzsa–Sárközy [2, remark after Theorem 4, p. 2] state the same upper bound for the nonzero levels of totally additive functions and give a sharp lower example. These historical claims, and the recent work of Li [3] and Yu [4], are credited; the present result is an inverse theorem and a quantitative deficit law, not a first density-bound claim.

For a fixed completely additive \(F:\mathbb N\to\mathbb R\) with summable nonzero prime reciprocals let
\[
 A_F=\{n:F(n)=1\},\quad
 S_F=\{p:F(p)=1\},\quad
 \mu=\sum_{p\in S_F}\frac1p,\quad
 V=\sum_{p\in S_F}\frac1{p^2},\quad
 B=\sum_{p:F(p)\notin\{0,1\}}\frac1p .
\]
Define the arithmetic cost
\[
 W=\sum_{p:F(p)\notin\{0,1\}}\frac{c(F(p))}p,\qquad
 c(v)=
 \begin{cases}
    1-1/(k+1)!,&v=-k,\quad k=1,2,\ldots,\\
    1,&\text{otherwise},
 \end{cases}                                                \tag{2}
\]
and put
\[
 \mathcal D(F)=\tfrac12(\mu-1)^2+\tfrac12 V+W .
\]
Always \(B/2\le W\le B\). Let \(\delta_F=1/e-d(A_F)>0\); existence of the ordinary density and strict positivity follow from [P, §6], or the proof recalled below.

**Theorem 1 (exact arithmetic stability).** As \(\delta_F\to0\), uniformly over all such \(F\),
\[
 |\mu-1|=O(\sqrt{\delta_F}),\qquad V+B=O(\delta_F),            \tag{3}
\]
and
\[
 \boxed{\displaystyle e\delta_F
                  =\mathcal D(F)+O(\delta_F^{3/2}).}         \tag{4}
\]
Conversely, as \(\mathcal D(F)\to0\) the density deficit tends to zero and
\[
                 e\delta_F=\mathcal D(F)+O(\mathcal D(F)^{3/2}).
                                                               \tag{5}
\]
Thus these three arithmetic requirements characterize extremizing sequences of completely additive levels. The error constants are absolute. No boundedness, sign, integrality or finite support of prime values is assumed beyond the reciprocal summability.

For a prime set \(S\) of finite reciprocal mass put
\[
            E_S=\{n:\sum_{p\in S}v_p(n)=1\}
\]
(the Selfridge exact-one-factor level). This set has the ordinary density
\[
           d(E_S)=\Bigl(\prod_{p\in S}(1-1/p)\Bigr)\sum_{p\in S}1/p
                             \le1/e.
                                                               \tag{6}
\]
The product and sum both converge, and the formula follows by the finite-prime geometric law and summable tails.

**Corollary 2 (all near-extremal admissible sets).** There are absolute \(C,\varepsilon_0>0\) such that whenever \(A\) is admissible and \(\overline d(A)\ge1/e-\varepsilon\), where \(0<\varepsilon<\varepsilon_0\), there is a fixed prime set \(S\) with
\[
 \left|\sum_{p\in S}\frac1p-1\right|\le C\sqrt\varepsilon,\qquad
          \sum_{p\in S}\frac1{p^2}\le C\varepsilon,\qquad
              \overline d(A\setminus E_S)\le C\varepsilon.  \tag{7}
\]
In fact \(S=S_F\) for a certificate (1) satisfying (3)–(4) with \(\delta_F\le\varepsilon\). For every sequence \(x_j\to\infty\) attaining upper density of \(A\),
\[
 \limsup_j\frac{\#((A\triangle E_S)\cap[1,x_j])}{x_j}
                                             \le C\varepsilon .\tag{8}
\]
If in addition \(\underline d(A)\ge1/e-\varepsilon\), then \(\overline d(A\triangle E_S)\le C\varepsilon\). No upper-symmetric-difference estimate is asserted from upper density alone: admissible subsets of a fixed Selfridge level may occupy alternating long intervals.

The estimates \(O(\sqrt{\delta_F})\) and \(O(\delta_F)\) in (3), and each of the leading coefficients in (4), are sharp for the arithmetic parameters of completely additive certificates in the sense specified in Section 5. We do not claim a stability theorem for the separate finite varying-\(A\) extremal problem, or a new fixed-cardinality periodic deficit law.

## 2. An inverse theorem for a general compound-Poisson atom

Let \(\nu\) be any finite nonnegative measure on \(\mathbb R\setminus\{0\}\). A compound-Poisson variable \(X\) of intensity measure \(\nu\) is the sum of a Poisson number of independent jumps with law \(\nu/\nu(\mathbb R)\); the zero-intensity case is the constant zero. Split by sign,
\[
 X=X_+-X_-,\quad X_\pm\ge0 \text{ independent},\qquad
        \lambda_+=\nu((0,\infty)),\quad
        \lambda_-=\nu((-\infty,0)).
\]
The negative jump sizes in \(X_-\) are the magnitudes of the negative jumps of \(X\). Put \(d_X=1/e-\mathbb P(X=1)\).

We recall the elementary bound used in [P]. For any compound-Poisson sum of positive jumps and any \(c>0\), condition on the iid jump sizes \(J_j>0\), extending their sequence indefinitely. The partial sums strictly increase, so at most one index \(n\ge1\) can yield \(c\). If the Poisson count has parameter \(\lambda\), its probability of yielding that index is at most \(e^{-\lambda}\lambda^n/n!\le1/e\). The maximum over \(\lambda\) is at \(\lambda=n\), and \(m_n=e^{-n}n^n/n!\) decreases because \(m_{n+1}/m_n=e^{-1}(1+1/n)^n<1\). Thus \(m_1=1/e\), \(m_2=2/e^2<1/e\). Conditioning on \(X_-\) proves \(\mathbb P(X=1)\le1/e\). This fact does not require the jumps to be arithmetic.

**Lemma 3 (uniform inverse).** For every finite \(\nu\), as \(d_X\to0\),
\[
 |\lambda_+-1|=O(\sqrt{d_X}),\qquad
 \lambda_-+\nu((0,\infty)\setminus\{1\})=O(d_X).              \tag{9}
\]
All constants are absolute. In the equality case \(\mathbb P(X=1)=1/e\) the intensity measure is exactly the unit point mass at \(1\).

To prove it, when \(d_X\) is sufficiently small one must have \(\lambda_+>0\). Condition on \(X_-\) and the positive iid jumps. If \(J_1\ne1+X_-\), the event \(X=1\) can occur only at a positive partial-sum index \(n\ge2\), with conditional probability at most \(m_2\). If \(J_1=1+X_-\), the unique possible index is \(n=1\), with probability \(\lambda_+e^{-\lambda_+}\). Hence, with \(b=\mathbb P(J_1=1+X_-)\),
\[
 \mathbb P(X=1)
          \le b\,\lambda_+e^{-\lambda_+}+(1-b)m_2
          \le \max(\lambda_+e^{-\lambda_+},m_2).             \tag{10}
\]
For \(d_X<1/e-m_2\), this forces \(\lambda_+e^{-\lambda_+}\ge1/e-d_X\). The uniquely maximized smooth function \(\lambda e^{-\lambda}\) has second derivative \(-1/e\) at \(\lambda=1\), tends to zero at both ends of \((0,\infty)\), and is strictly increasing then decreasing on either side. Hence \(|\lambda_+-1|=O(\sqrt{d_X})\) for small \(d_X\). Also bounding the first term of (10) by \(b/e\) yields \(1-b\le d_X/(1/e-m_2)\).

Independence gives \(b\le\sup_{c\ge0}\mathbb P(X_-=c)\). Every positive atom of \(X_-\) is at most \(1/e\) by the same increasing-jump proof, whereas its zero atom is \(e^{-\lambda_-}\). Thus if \(d_X\) is small enough that \(b>1/e\), one obtains \(e^{-\lambda_-}\ge b\ge1-Cd_X\), whence \(\lambda_-=O(d_X)\). Moreover
\[
        b\le\mathbb P(J_1=1)+\mathbb P(X_->0).
\]
Therefore \(1-\mathbb P(J_1=1)=O(d_X)\), and \(\lambda_+\) is bounded, giving \(\nu((0,\infty)\setminus\{1\})=O(d_X)\). This proves (9). If \(d_X=0\), the same inequalities give exactly \(\lambda_+=1,\lambda_-=0,\mathbb P(J_1=1)=1\), the asserted equality characterization. Conversely that measure gives a rate-one Poisson count and equality.

Now write
\[
        \lambda=\nu(\{1\}),\qquad
        \rho=\nu|_{\mathbb R\setminus\{0,1\}},\qquad
        \eta=\rho(\mathbb R).
\]
Then \(X=N_\lambda+Y_\rho\) with independent unit-jump Poisson count \(N_\lambda\) and residual compound-Poisson variable of total intensity \(\eta\). Under (9), \(\lambda-1=O(\sqrt{d_X})\), \(\eta=O(d_X)\).

**Lemma 4 (exact local deficit).** Uniformly when \(\lambda\) is near one and \(\eta\) near zero,
\[
 e d_X=\tfrac12(\lambda-1)^2+
      \eta-\sum_{k\ge1}\frac{\rho(\{-k\})}{(k+1)!}
      +O\!\left(|\lambda-1|^3+\eta|\lambda-1|+\eta^2\right). \tag{11}
\]
The estimate does not require a moment bound on the residual jump law.

For the event of no residual jumps the atom at 1 is \(e^{-\eta}p_1(\lambda)\), where \(p_n(\lambda)=e^{-\lambda}\lambda^n/n!\). For exactly one residual jump of value \(v\ne0,1\), it contributes only when \(1-v\) is a nonnegative integer. In the excluded-value range this occurs exactly at \(v=-k\) with \(k\ge1\), and the total contribution is \(e^{-\eta}\sum_{k\ge1}\rho(\{-k\})p_{k+1}(\lambda)\). Two or more residual jumps have total probability \(O(\eta^2)\), irrespective of their sizes. Thus
\[
 \mathbb P(X=1)
 =e^{-\eta}\!\left[p_1(\lambda)+
                 \sum_{k\ge1}\rho(\{-k\})p_{k+1}(\lambda)\right]
                   +O(\eta^2).
\]
Taylor expansion at \(\lambda=1\) gives \(p_1(\lambda)=e^{-1}(1-(\lambda-1)^2/2)+O(|\lambda-1|^3)\). The other Poisson masses have a uniform Lipschitz constant in \(\lambda>0\): \(p_n'(\lambda)=p_{n-1}(\lambda)-p_n(\lambda)\) for \(n\ge1\), of modulus at most one. Hence their weighted error is \(O(\eta|\lambda-1|)\). Expanding \(e^{-\eta}\) proves (11). This identifies the asymmetry between a wrong positive jump and a negative unit jump: their linear costs are \(1/e\) and \(1/(2e)\), respectively.

## 3. Translate the inverse and expansion to the prime parameters

The finite-prime congruence law and summable nonzero-prime tails show
\[
 d(A_F)=\mathbb P(X_F=1),\qquad
 X_F=\sum_{p:F(p)\ne0}F(p)V_p,
\]
where the independent \(V_p\) have law \(\mathbb P(V_p=k)=(1-1/p)p^{-k}\), \(k\ge0\). To justify this directly, for any finite prime set first truncate its exponents, use periodic density via the Chinese remainder theorem, then let the exponent cutoffs increase. The probability (or uniform upper counting fraction) that some nonzero prime outside that set divides the integer is at most the corresponding reciprocal-prime sum. This tends to zero and proves convergence of the exact level indicator, not just weak convergence of its law.

The geometric generating function gives the finite compound-Poisson intensity
\[
           \nu_F=\sum_{p:F(p)\ne0}\sum_{k\ge1}
                                \frac1{kp^k}\,\delta_{kF(p)} . \tag{12}
\]
Here \(\delta_v\) denotes a unit point mass at \(v\). The total intensity is \(\sum_{p:F(p)\ne0}-\log(1-1/p)<\infty\); equivalently independent Poisson variables for these countably many atoms have finite total count almost surely. The characteristic function of (12) equals the product of geometric characteristic functions. If any \(F(p)>0\), the positive jumps include all multiples \(kF(p)\) with positive intensities. The strict argument in [P, §6] then yields \(d(A_F)<1/e\), since for each conditioned \(c>0\) there is positive probability the very first jump exceeds \(c\). If no prime value is positive then the level has density zero. Thus \(\delta_F>0\).

Apply Lemma 3 to (12), with \(d_X=\delta_F\). Let \(\lambda=\nu_F(\{1\})\), \(\eta=\nu_F(\mathbb R\setminus\{0,1\})\) as before. Then
\[
             |\lambda-1|=O(\sqrt{\delta_F}),\qquad
                                    \eta=O(\delta_F).
\]
Every nonunit nonzero prime contributes its first jump \(F(p)\ne0,1\) to \(\eta\) with intensity \(1/p\); every unit-value prime contributes the second jump \(2\) with intensity \(1/(2p^2)\). Consequently
\[
                 B\le\eta,\qquad V/2\le\eta .               \tag{13}
\]
Only the first jump of a unit-value prime is counted in \(\mu\). All remaining contributions to \(\lambda\) come from \(k\ge2\) on nonunit primes with \(F(p)>0\) and \(kF(p)=1\). Their intensity is at most
\[
 \sum_{p:F(p)\notin\{0,1\}}\ \sum_{k\ge2}\frac1{kp^k}
                     \ll\sum_{p:F(p)\notin\{0,1\}}\frac1{p^2}
                     \le B^2.
\]
Therefore \(\lambda=\mu+O(B^2)\), yielding (3) with absolute constants. These bounds also show \(\max_{p:F(p)\notin\{0,1\}}1/p=O(\delta_F)\) when the set is nonempty, and \(\max_{p\in S_F}1/p=O(\sqrt{\delta_F})\).

For the expansion, the residual intensity of jumps \(k\ge3\) on unit primes satisfies
\[
 \sum_{p\in S_F}\sum_{k\ge3}\frac1{kp^k}
       \ll \sum_{p\in S_F}p^{-3}\le V^{3/2}.
\]
Residual higher jumps on nonunit primes cost \(O(B^2)\) as above. The second unit-prime jumps yield exactly \(V/2\). All first jumps of nonunit primes contribute \(B\) to \(\eta\); the ones with negative integral value \(-k\) contribute the indicated subtractions \(\rho(\{-k\})/(k+1)!\) in (11) with first-jump weight \(1/p\). The omitted higher-jump corrections to this subtraction are bounded in absolute value by their total intensity, hence \(O(B^2)\). Inserting these estimates in (11) gives
\[
 e\delta_F
 =\tfrac12(\mu-1)^2+\tfrac12 V+
   \sum_{p:F(p)\notin\{0,1\}}\frac{c(F(p))}{p}
  +O\!\left(|\mu-1|^3+(V+B)|\mu-1|
                   +(V+B)^2+V^{3/2}+B^2\right).             \tag{14}
\]
Here replacement of \(\lambda\) by \(\mu\) in the quadratic term costs \(O(B^2|\mu-1|+B^4)\), absorbed by the displayed bound near the extremum. The residual mass \(\eta\) is \(O(V+B)\) since all higher intensities are bounded by these sums. Every error in (14) is \(O(\delta_F^{3/2})\) by (3). This proves (4).

Conversely if \(\mathcal D(F)\to0\), then \(|\mu-1|=O(\sqrt{\mathcal D})\), \(V+B=O(\mathcal D)\), since \(W\ge B/2\). Hence \(\lambda\to1\) and \(\eta\to0\), and the one-exceptional-jump proof of (11) applies without using any inverse estimate. Equation (14) gives (5), proving the full equivalence of the arithmetic conditions and asymptotic extremality.

## 4. Apply to distinct-factor admissible sets

Let \(A\) have upper density at least \(1/e-\varepsilon\), with \(\varepsilon>0\) small. Theorem 1 of [P] gives (1), with \(d(A_F)\ge\overline d(A)\). Thus \(0<\delta_F\le\varepsilon\), and Theorem 1 here gives (3) for its prime set \(S=S_F\). For every integer not divisible by a prime with \(F(p)\notin\{0,1\}\),
\[
                    F(n)=\sum_{p\in S}v_p(n).
\]
The upper natural density of the excluded integers is at most \(B\) by the union bound \(\lfloor x/p\rfloor\le x/p\). Since \(A\setminus A_F\) has upper natural density zero, this proves the one-sided proximity in (7).

For the two-sided estimate, for every real \(x\ge1\) one has the exact finite identity
\[
 \#((A\triangle E_S)\cap[1,x])
 =\#(E_S\cap[1,x])-\#(A\cap[1,x])
                         +2\#((A\setminus E_S)\cap[1,x]).
\]
Divide by \(x\). On any subsequence attaining \(\overline d(A)\), the first term tends to \(d(E_S)\le1/e\) by (6), the second to \(-\overline d(A)\le-1/e+\varepsilon\), and the last upper limit is \(O(\varepsilon)\). This proves (8). If the lower density is at least \(1/e-\varepsilon\), precisely the same bound holds for the global upper limit.

The lower-density proviso is real. For each arbitrarily near-maximal fixed Selfridge level \(E_S\) of density \(D<1/e\), let \(A\) consist of its elements lying in alternating huge intervals \([b_{2j},b_{2j+1})\), with \(b_{j+1}/b_j\to\infty\). This is admissible by heredity. It has upper density \(D\) and lower density zero, because counted or omitted whole terminal intervals dominate their preceding prefixes. For any fixed set \(E\) of ordinary density \(d_E\), its symmetric difference with \(A\) has upper density at least \(\max(d_E,|D-d_E|)\ge D/2\), using the two subsequences and the cardinality-difference lower bound. Thus no unconditional upper symmetric-difference stability with an ordinary-density candidate can follow from near-maximal upper density alone.

## 5. Sharpness of the arithmetic deficit scales and coefficients

The exact expansion also gives simple sequences that independently realize each leading term. All examples below use finite prime sets, so they are ordinary-density admissible sets even for the repetition-allowed condition. They concern the stated parameters of the chosen certificates; we do not claim uniqueness of a certificate for the same set.

**Harmonic-mass deviation.** Let \(t_j\downarrow0\) be any sequence of positive real numbers. Choose a finite consecutive prime block beginning at so large a prime that every reciprocal is \(o(t_j^2)\), and stop as soon as its reciprocal sum reaches \(1+t_j\). The divergence of the prime reciprocal series guarantees this, with overshoot \(o(t_j^2)\) (choose an explicit bound such as reciprocal at most \(t_j^3\)). Give these primes value one and all others zero. Then \(\mu=1+t_j+o(t_j^2)\), \(V\le(\max1/p)\mu=o(t_j^2)\), \(B=0\). Equation (5) yields \(\delta_F\sim t_j^2/(2e)\). Thus \(|\mu-1|\) genuinely has the \(\sqrt{\delta_F}\) scale and coefficient.

**Square-reciprocal cost.** Take one prime \(q_j\to\infty\) with value one. Fill the remainder of the unit-prime reciprocal mass to one using a finite block of much larger primes whose maximal reciprocal is \(o(q_j^{-2})\). Stop on first reaching one. Then \(\mu-1=o(q_j^{-2})\), \(V=q_j^{-2}+o(q_j^{-2})\), and \(B=0\). Equation (5) gives \(\delta_F\sim1/(2e q_j^2)\), realizing the exact square-reciprocal coefficient.

**Wrong-prime value.** Fix any real \(v\ne0,1\), take a prime \(q_j\to\infty\) with value \(v\), and choose a finite block of much larger unit primes with reciprocal overshoot \(o(q_j^{-1})\) past one and square-reciprocal sum \(o(q_j^{-1})\). Then \(\mu-1=o(q_j^{-1})\), \(V=o(q_j^{-1})\), \(B=1/q_j\) and \(W=c(v)/q_j\). Equation (5) gives \(\delta_F\sim c(v)/(e q_j)\). This realizes every displayed coefficient, including the least linear cost \(1/(2e)\) for the negative-unit prime value and cost \(1/e\) for a positive nonunit or a negative noninteger value.

The construction of each auxiliary block is elementary: choose its first prime so large that its reciprocal has the required small bound, then use reciprocal-prime divergence to reach the fixed finite target. Every later prime has an even smaller reciprocal, so both the overshoot and the square-reciprocal estimate follow. In particular all three orders in (3) are optimal.

## References and scope

[P] B. Stone, *Distinct-product admissibility has an asymptotic additive certificate: the sharp 1/e density bound* (January 1, 2027), immutable parent https://github.com/blakestone-x/math/blob/c2ca5e05eac5cfb9a6b105c54563f2ffef3f8d48/Number-Theory/ErdosRuzsaSarkozy-Li-AdmissibleDistinctProducts-ExactAsymptoticAdditiveCertificate-SharpOneOverEDensity-20270101/paper.md . Theorem 1 gives (1) for the distinct-factor hypothesis under positive upper natural density; §6 supplies the independent geometric/compound-Poisson proof of the sharp level-set bound. The new results are the inverse estimate, exact deficit expansion, and all-admissible stability consequences here.

[1] P. Erdős, *A survey of problems in combinatorial number theory*, Annals of Discrete Mathematics 6 (1980), 89–115, https://www.renyi.hu/~p_erdos/1980-03.pdf . Actual printed p. 114, subset-property P and attribution of sharp strict upper density \(1/e\) to Ruzsa, checked directly.

[2] P. Erdős, I. Ruzsa Jr., A. Sárközy, *On the number of solutions of f(n)=a for additive functions*, Acta Arith. 24 (1973), 1–9, DOI 10.4064/aa-24-1-1-9, https://users.renyi.hu/~p_erdos/1973-16.pdf . Actual p. 2 Theorem 4 gives the near-\(1/e\) example and following text asserts the sharp upper bound for fixed totally additive functions. No first claim to this bound.

[3] S. Li, *A negative answer to Erdős Problem #786*, arXiv:2609.37471v1, https://arxiv.org/html/2609.37471v1 . Actual Theorems 1–2 establish upper-log density \(1/2\) and uniform finite absolute deficit; his §1 proposes the sharp varying-finite constant. The present result is not about that finite extremal question.

[4] Y. Yu, *Erdős Problem #786(i) Holds for All Admissible Periodic Sets: Erdős Problem #786(i): The Sharp Density Deficit for Periodic Sets with at Most k Period Primes*, Zenodo 10.5281/zenodo.24804837, indexed aiXiv:2612.01929, https://aixiv.online/abs/2612.01929 . Actual abstract reports a strict bound and sharp deficit in the number of period primes. The full PDF could not be retrieved in the present check, so no theorem input is taken from it and we do not claim novelty of the fixed-cardinality periodic deficit. Our theorem controls the full signed prime values of arbitrary completely additive certificates, and all near-extremal positive-density sets through [P].

**Audit scope.** Current broad searches of #786, Selfridge, near-extremal admissible sets and totally additive level-set density stability found the credited historical and recent periodic results, not a matching arbitrary signed prime-value deficit identity. Live raw WRS 14,045 and AIRR 5,197 records yielded no relevant semantic match (nearby additive-basis Poisson records concern a different problem). The parent proof's broad own-repository and untruncated category gate applies to the exact source and target. Two independent cold mathematical audits accepted the compound-Poisson inverse and expansion, arithmetic error bounds, high-density subsequence scope, and all sharp constructions.

