# Typical sharp minima and exact minimizing-column laws for comparable three-prime binomial rows

Blake Stone — January 2, 2027. A probabilistic arithmetic refinement of the 1978 Erdős–Szekeres question (Erdős problem 700), complementary to the known extremal close-prime triples. No new solution to part (b) or unrestricted part (a)/(c) is claimed.

## Abstract

Let \(f(n)=\min_{2\le k\le n/2}\gcd(n,\binom nk)\), as in Erdős and Szekeres. For all but a vanishing proportion of ordered distinct prime triples \(p<q<r\) in any fixed comparable range \([AX,BX]\), we prove \(f(pqr)=p\), the smallest possible value. We determine the complete asymptotic law of the number of minimizing columns, normalized by \(p\), and of the first minimizing column, divided by \(qr\). The former is a product of two independent uniforms times an explicit piecewise macroscopic factor; the latter is a hitting time of a two-dimensional rotation, with a finite limiting law. These describe typical equality with the lower bound, not with the upper bound \(pq\). The proof combines exact Lucas digit restrictions, a uniform discrepancy estimate outside a small exceptional set of prime pairs, and the classical prime exponential sum bound of Vinogradov–Vaughan.

## 1. Statements and relation to the 1978 questions

Fix \(0<A<B<\infty\). For sufficiently large real \(X\), sample a triple \((p,q,r)\) uniformly from distinct primes with \(AX\le p<q<r\le BX\). Write \(n=pqr\), and set
\[
 W(p,q,r)=\#\{2\le k\le n/2:\gcd(n,\tbinom nk)=p\}.
\]
Put \(K(p,q,r)=\min\{k/(qr):2\le k\le n/2,\ \gcd(n,\binom nk)=p\}\), with \(K=\infty\) if this set is empty. We will prove that whenever finite, K is a positive integer.

Let \(a<b<c\) be the order statistics of three independent continuous uniforms on \([A,B]\). Independently, let \(U,V\) be independent \(\mathrm{Uniform}[0,1]\) random variables. For \(t>0\) write \(\{t\}=t-\lfloor t\rfloor\) and define
\[
 \mathcal L(t)=\operatorname{Leb}\{u\in[0,1/2]:\{tu\}\le\{t\}\}
 =\frac{\lfloor t/2\rfloor\{t\}+\min(\{t/2\},\{t\})}{t}.       \tag{1}
\]
This follows by splitting the interval \(0\le tu\le t/2\) into unit intervals and a possible final incomplete interval. In particular \(\mathcal L(t)>0\) except for positive integers \(t\). Define the random variable
\[
 K_*=\min\big\{\ell\ge1:\{\ell c/b\}<U,\quad
                                  \{\ell b/c\}<V\big\}.       \tag{2}
\]
The minimum is finite almost surely, as shown below.

**Theorem 1.** Jointly in distribution,
\[
 \boxed{\left(\frac pX,\frac qX,\frac rX,\frac{W(p,q,r)}p,K(p,q,r)\right)
 \ \Longrightarrow\
 \left(a,b,c,\mathcal L(ac/b^2)UV,K_*\right).}                 \tag{3}
\]
In particular with probability tending to one, \(f(pqr)=p\). The proportion of triples with \(f(pqr)\ne p\) is \(O_{A,B}(X^{-\eta})\) for some absolute \(\eta>0\). All finite-dimensional events in the limiting law (including every fixed integer cutoff for K) are determined by (1)–(2). For example, for fixed \(s>0\),
\[
 \lim_{X\to\infty}{\mathbb E}\left[(W/p)^s\right]
       =\frac{ {\mathbb E}[\mathcal L(ac/b^2)^s]}{(s+1)^2}.    \tag{4}
\]
Conditional on \(a,b,c\), the normalized count limit divided by \(\mathcal L(ac/b^2)\) has the product-uniform distribution, whose CDF on \(0<z<1\) is \(z(1-\log z)\). Its dependence with the first index is explicit through the same U,V in (2). No independence between the two witness statistics is asserted.

For the particularly simple range \([X,2X]\), one has \(0<ac/b^2<2\) almost surely, so the macroscopic factor is
\[
 \mathcal L(t)=
 \begin{cases}1/2,&0<t<1,\\
 1-1/t,&1\le t<2.
 \end{cases}                                                 \tag{5}
\]
The discontinuity at the integer seam \(t=1\) is real: a higher digit of the upper index resets.

For context, the original paper by Erdős–Szekeres [ES, pp.98–99, (6)–(9)] establishes \(p(n)\le f(n)\le n/Q(n)\) for composite non-prime-power n, with \(Q(n)\) the greatest prime-power divisor, and asks for equality with the upper bound, infinitely many cases \(f(n)>\sqrt n\), and improvement of the upper bound for every composite n. In the present squarefree triple family \(Q(n)=P(n)=r\), so the upper bound is \(pq\), distinct from the lower bound p. Theorem 1 shows that the *lower* bound is attained for almost every comparable triple and describes the abundance and location of its minimizing columns. This does not rule out the known close-prime triples attaining \(pq>\sqrt n\). Nor does it describe a density among all integers n with unrestricted sizes and numbers of prime factors.

## 2. Exact digit reduction for every comparable triple

Lucas' theorem states that, for a prime \(s\), \(\binom Nk\) is not divisible by s exactly when every digit of k in base s is at most the corresponding digit of N. In particular if \(s\mid N\) and \(s\nmid\binom Nk\), then \(s\mid k\) (look at the lowest digit). Applied to the squarefree integer \(n=pqr\), this implies \(\gcd(n,\binom nk)\ne1\) for \(0<k<n\): otherwise all three primes divide k. Every nontrivial divisor of n is at least p, giving the lower bound.

If the gcd equals p, both q and r must be absent, so \(k=qr\ell\) for an integer \(1\le\ell\le p/2\). Conversely if this range of k is q-free and r-free in its binomial coefficient, the gcd cannot be 1 and must equal p. (Also \(p\nmid qr\ell\), so Lucas directly forces p to divide that binomial coefficient.) Hence W and K are exactly the cardinality and first index of those \(\ell\) satisfying
\[
 q\nmid\binom{pr}{r\ell},\qquad
 r\nmid\binom{pq}{q\ell},                                    \tag{6}
\]
after removing the common final zero digit from upper and lower indices in each corresponding base. This removal is exact.

Put
\[
 t=r/q,\quad \tau=pr/q^2,\quad U_p=\{pt\},\quad V_p=\{p/t\}.
\]
For fixed A,B the quotient \(pr< B^2 X^2\) is less than \(q^3\) for large X, so each of \(pr,r\ell\) has at most three base-q digits. Similarly \(pq<r^2\) (because \(p<q<r\)); \(q\ell<pq\) and both have at most two base-r digits. In base r the upper digit of \(q\ell\) is automatically no greater than that of pq, and the bottom digit condition is exactly
\[
                     \{\ell/t\}<V_p.                         \tag{7}
\]
We use strict inequality because equality of these fractions would give \(r\mid p-\ell\), impossible for \(1\le\ell\le p/2<r\). The analogous q digit condition is \(\{\ell t\}<U_p\). The top base-q digit is automatically no greater since \(r\ell<pr\).

It remains to impose the middle base-q digit. Write
\[
 D_q(w)=\big\lfloor rw/q\big\rfloor\bmod q
 \quad(w\in\mathbb Z).
\]
The additional exact criterion is \(D_q(\ell)\le D_q(p)\). The formula
\[
             D_q(w)/q=\{rw/q^2\}-\{rw/q\}/q                 \tag{8}
\]
follows by Euclidean division of \(\lfloor rw/q\rfloor\) by q. Thus, outside points with
\[
             \big|\{\tau\ell/p\}-\{\tau\}\big|\le 1/q,       \tag{9}
\]
the middle digit inequality is precisely
\(\{\tau\ell/p\}\le\{\tau\}\).
If \(\tau\) is close to an integer, this remains a valid comparison: the two exceptional neighborhoods are only of the fractional value in (9), not an artificial wrapped comparison. On \(0\le\ell/p\le1/2\) the function \(\{\tau u\}\) is affine between its finitely many resets, with slope \(\tau\) bounded above and below by positive constants depending on A,B. The strip (9) is contained in \(O_{A,B}(1)\) intervals of total u-length \(O_{A,B}(1/q)\), and hence contains \(O_{A,B}(1)\) integer values of \(\ell\). Likewise the exact interval domain
\[
 I_\tau=\{u\in[0,1/2]:\{\tau u\}\le\{\tau\}\}                 \tag{10}
\]
is a union of \(O_{A,B}(1)\) intervals, up to endpoints. Combining (6)–(10), we have the deterministic formula
\[
 W=\#\{1\le\ell\le p/2:\ \ell/p\in I_\tau,\
                 \{\ell t\}<U_p,\ \{\ell/t\}<V_p\}
                  +O_{A,B}(1).                             \tag{11}
\]
The error is an absolute bound on the difference of two counts, not an expectation.

## 3. Generic prime pairs and rotation discrepancy

We give explicit slack exponents to avoid invoking unproved generic independence of primes. Put
\[
 H=\lfloor X^{1/80}\rfloor,\qquad \Delta=X^{-1/8}.
\]
A pair of integers \(AX\le q<r\le BX\) is called good if, for every integer vector \((h_1,h_2)\ne(0,0)\) with \(|h_i|\le H\),
\[
       \|h_1t+h_2/t\|\ \ge\ \Delta,\qquad t=r/q,             \tag{12}
\]
where \(\|z\|\) is distance to the nearest integer.

**Lemma 2.** The number of non-good integer pairs is \(O_{A,B}(X^{2-1/40})\). In particular the proportion of non-good prime pairs in the comparable range is \(O_{A,B}(X^{-1/40}(\log X)^2)\).

Proof. The ratio t lies in the compact interval \([1,B/A]\). A violation means that for some integer m of magnitude \(O_{A,B}(H)\) one has
\[
                    |h_1t^2-mt+h_2|<(B/A)\Delta.           \tag{13}
\]
The displayed polynomial is nonzero. For a quadratic with integer nonzero leading coefficient, the set where its absolute value is at most a small number \(\epsilon\) has measure \(O(\sqrt\epsilon)\), and is the union of at most two intervals: complete the square and compare distances between square roots of an interval of width \(2\epsilon/|h_1|\), using \(\sqrt{x+\delta}-\sqrt x\le\sqrt\delta\). For a nonconstant linear polynomial the measure is \(O(\epsilon)\) since its coefficient is a nonzero integer; a constant nonzero integer never violates the bound for small enough \(\epsilon\). Thus for each choice in (13) the bad t set has length \(O_{A,B}(\sqrt\Delta)\) in at most two intervals. For each integer q in the comparable range the number of integers r with r/q in these intervals is \(O_{A,B}(X\sqrt\Delta+1)\). Summing over q and then over the \(O_{A,B}(H^3)\) choices yields
\[
 O_{A,B}(X^2H^3\sqrt\Delta+XH^3).
\]
The exponents are \(3/80-1/16=-1/40\) and \(3/80-1<-1/40\). The final assertion follows from the prime number theorem, which gives \(\asymp_{A,B}X^2/(\log X)^2\) distinct ordered prime pairs. \(\square\)

For any good pair, any consecutive interval J of integers \(\ell\) of length at most \(BX+1\), and any rectangle \(R=[0,s)\times[0,v)\subset[0,1)^2\), the absolute count error is
\[
 \left|\#\{\ell\in J:(\{\ell t\},\{\ell/t\})\in R\}
             -|J|sv\right|
 \ll_{A,B} X/H+\Delta^{-1}(\log(2H))^2.                      \tag{14}
\]
Indeed the two-dimensional Erdős–Turán–Koksma discrepancy inequality in count form bounds it by a constant times
\[
 \frac{|J|}{H+1}+
 \sum_{0<\max(|h_1|,|h_2|)\le H}
   \frac1{\max(1,|h_1|)\max(1,|h_2|)}
   \left|\sum_{\ell\in J}e\big(\ell(h_1t+h_2/t)\big)\right|,
\]
where \(e(z)=e^{2\pi i z}\). The geometric sum is at most \(1/\|h_1t+h_2/t\|\le\Delta^{-1}\) by (12), independent of the integer starting point, and the coefficient weights sum to \(O((\log(2H))^2)\). The discrepancy inequality is classical; it is also a direct consequence of multiplying the ordinary one-dimensional Selberg upper/lower trigonometric approximations for interval indicators. No condition of growing minimum length of J is needed.

By (10), the set of integers \(\ell\) with \(\ell/p\in I_\tau\) is a union of \(O_{A,B}(1)\) consecutive intervals (possibly isolated endpoints), with total length \(p\mathcal L(\tau)+O_{A,B}(1)\). Applying (14) to them all and then (11) gives the uniform conditional count formula
\[
  \frac{W(p,q,r)}p
      =\mathcal L(pr/q^2)U_pV_p+O_{A,B}(X^{-1/80})          \tag{15}
\]
for every good comparable pair q,r and every comparable prime \(p<q\). Here \(X/H\) dominates the smaller \(\Delta^{-1}(\log(2H))^2\) error, and p is bounded below by AX. In particular the formula is uniform even when the macroscopic ratio approaches an integer seam.

## 4. Distribution of the digit phases over the primes

To obtain the exact probabilistic law rather than just the deterministic expression (15), we establish independence of \((U_p,V_p)\) from the scaled prime sizes. This step uses only a classical linear prime exponential sum estimate, not a prime-tuple conjecture.

Fix any integer vector \(h=(h_1,h_2)\ne0\), now fixed as X increases. For a good pair q,r put \(\theta=h_1t+h_2/t\). Dirichlet approximation with denominator cutoff \(Q_0=\lfloor X^{3/4}\rfloor\) gives relatively prime integers a,d with \(1\le d\le Q_0\) and
\[
                  |\theta-a/d|\le1/(dQ_0)\le d^{-2}.        \tag{16}
\]
For all sufficiently large X, depending on the fixed h, one has \(d> X^{1/160}\). Otherwise \(0<\max_i|dh_i|\le H\), yet \(\|d\theta\|\le Q_0^{-1}<\Delta\), contrary to (12) for the nonzero vector dh. The same reasoning holds uniformly for all pairs designated good. Thus \(X^{1/160}<d\le X^{3/4}\).

The standard Vinogradov–Vaughan estimate (e.g. Davenport, Multiplicative Number Theory, Ch.25; Montgomery–Vaughan, Multiplicative Number Theory I, §13) says that for (16),
\[
 \sum_{m\le Y}\Lambda(m)e(m\theta)
   \ll (Yd^{-1/2}+Y^{4/5}+\sqrt{Yd})\,(\log(2Y))^4.         \tag{17}
\]
When \(Y\) is comparable to X, its right side is \(O_{A,B}(X^{1-\eta_0})\) for some fixed \(\eta_0>0\), e.g. \(\eta_0=1/500\), absorbing logarithms. Consequently for every subinterval \(J\subset[AX,BX]\),
\[
                   \sum_{p\in J,\ p\ \mathrm{prime}} e(p\theta)
                      =O_{A,B}(X^{1-\eta_0}/\log X).        \tag{18}
\]
To see this uniformly for J, subtract prefixes (17) at the two endpoints and first remove prime powers \(p^j,\ j\ge2\), at cost \(O_{A,B}(\sqrt X(\log X)^2)\). Partial summation with \(1/\log v\) on J has supremum and total variation \(O_A(1/\log X)\); this yields (18), with an arbitrarily smaller fixed \(\eta_0\) if needed. The frequency h is fixed, so the implicit threshold X may depend on it, but the displayed error bound is uniform for good q,r and all J.

Let \(\mathcal Z_X=(p/X,q/X,r/X,U_p,V_p)\) for the uniform prime-triple sample. We claim
\[
                  \mathcal Z_X\Longrightarrow(a,b,c,U,V). \tag{19}
\]
Here the laws on the phase torus may also be treated as laws on \([0,1]^2\), because the limiting endpoints have zero mass. For a direct proof consider boxes \(J_1\times J_2\times J_3\subset[A,B]^3\) with fixed interval endpoints, and a fixed torus Fourier character \(e(h_1U_p+h_2V_p)\). For h zero the restriction \(p<q<r\) and the prime number theorem imply that normalized scalar counts converge to those of three ordered uniform coordinates. This follows either by ordinary Riemann partitions whose cells do not intersect the order boundaries, or by the weak convergence of the three independent counting distributions of primes scaled by X, conditioned on distinctness and strict order. For nonzero h, sum first over good pairs \(q<r\) in the required boxes. Each p sum is over the interval determined by \(p\in XJ_1,p<q\), so (18) applies; multiplying by \(O(X^2/(\log X)^2)\) prime pairs and dividing by the total \(\asymp X^3/(\log X)^3\) triples gives \(O(X^{-\eta_0})\). Non-good pairs have negligible total normalized contribution by Lemma 2, since the character is bounded by one. Thus the nonzero character integrals vanish. Trigonometric polynomial approximation on the compact torus, followed by ordinary step-function approximation of continuous functions in the three real coordinates, proves the joint convergence and independence in (19). In particular this proves the required prime digit-phase statement without assuming that primality is independent of arbitrary residue conditions.

## 5. The count and first minimizing-column laws

First combine (15),(19). The function \((a,b,c,u,v)\mapsto\mathcal L(ac/b^2)uv\) is bounded and continuous except possibly where \(ac/b^2\) is a positive integer. This is a finite union of surfaces in the fixed positive compact coordinate range and thus has zero limiting Lebesgue measure; indeed for fixed b,c each equation has at most one a. The discontinuities of fractional parts at 0 and 1 are already harmless in (19). The continuous-mapping theorem for functions whose discontinuity set has limit probability zero, and the negligible pairs exception, show the count convergence in (3). Since \(W/p\le1/2\), boundedness also gives the moment convergence (4) for \(s>0\), and integration over one uniform variable gives the displayed CDF of UV.

Next fix a positive integer \(M\). For any \(\ell\le M\) and the comparable family, the top and middle q-digit constraints in (6) hold automatically once \(D_q(p)\ge \lceil (B/A)M\rceil\): indeed \(D_q(\ell)=\lfloor r\ell/q\rfloor\) for large X and is at most \((B/A)M\). The failing condition \(D_q(p)<\lceil (B/A)M\rceil\) implies by (8) that \(\{pr/q^2\}\ll_{A,B,M}1/X\). Its probability tends to zero, by the macroscopic convergence in (19): for any fixed \(\epsilon>0\) enclose it in the closed \(\epsilon\)-neighborhood of the finitely many integer seams in the \(\tau\)-range, take the limsup, then let \(\epsilon\downarrow0\). The range restriction \(\ell\le p/2\) also holds automatically for every fixed M for large X. At r there was no middle-digit restriction beyond the automatic one. Thus with probability tending to one, for every \(\ell\le M\) it is a minimizing-column witness exactly when
\[
               \{\ell t\}<U_p,\qquad \{\ell/t\}<V_p.         \tag{20}
\]
For each fixed M the indicators in (20), considered as functions of the five coordinates in (19), have discontinuities only where \(\ell t\) or \(\ell/t\) is an integer, or where one of the two phases equals the given fractional part. For \(\ell\le M\) the first possibility involves finitely many ratio values, each of Lebesgue measure zero in y,z; the second has zero probability by independent continuous uniforms. Hence these finitely many witness indicators converge jointly with the count function in distribution, via (19) and (15), to their counterparts on (2).

To conclude that the first-index variable has a genuine finite distribution on the positive integers, for almost every \(t=c/b\) the three numbers \(1,t,1/t\) are rationally linearly independent. Indeed each nontrivial relation gives a nonzero quadratic polynomial in t with integer coefficients, hence a countable union of finite sets. The ratio c/b has an absolutely continuous law (condition on b and vary c). For all these generic ratios the positive integer sequence \((\{\ell t\},\{\ell/t\})\) is equidistributed on the two-dimensional torus: every nonconstant torus character has vanishing Cesàro sum by the geometric series, and the Weyl criterion applies. Since \(U,V>0\) almost surely, the open rectangle \((0,U)\times(0,V)\) contains some term, proving \(K_*<\infty\) a.s.

For each M the event \(K\le M\) depends on the indicators just handled, so \(\Pr(K>M)\to\Pr(K_*>M)\), jointly with the macroscopic and count variables in the sense of bounded continuous tests on those variables and the indicator. As \(M\to\infty\) the latter tail vanishes. Truncate K at M and use this tightness to obtain the joint limit with K itself, on the discrete space of positive integers augmented by \(\infty\) (or equivalently its compactified space). This also proves \(f(n)=p\) with probability tending to one, since whenever \(K<\infty\) the absolute lower bound is attained. It proves the entire law (3).

## 6. Quantitative exceptional count for the equality

Although quantitative prime phase equidistribution was not needed uniformly in a growing cutoff for the limiting law, we can get a polynomially small exception probability for the minimal gcd by elementary integer counting.

Choose \(\epsilon=X^{-1/1000}\). For a good pair q,r, the number of comparable integers \(p<q\) with \(U_p<\epsilon\) or \(V_p<\epsilon\) is \(O_{A,B}(X\epsilon+X/H+\Delta^{-1}(\log(2H))^2)=O_{A,B}(X\epsilon)\) by (14), applied to the consecutive candidate p interval and the two rectangles with one side \(\epsilon\). Endpoints where equality holds cause no trouble: for the upper bound use slightly enlarged half-open rectangles, e.g. side \(2\epsilon\).

We also require \(\mathcal L(\tau)\) not too small. In the fixed comparable range, \(0<T_-\le\tau\le T_+<\infty\) with constants depending only on A,B. If \(\{\tau\}\ge\epsilon\), then the initial interval \(0\le u\le\min(1/2,\epsilon/\tau)\) is contained in (10), so
\(\mathcal L(\tau)\ge c_{A,B}\epsilon\) for some \(c_{A,B}>0\). For fixed q,r, \(\tau=pr/q^2\) is an affine function of p of slope between two positive constant multiples of \(X^{-1}\). The set of comparable integers p with \(\{\tau\}<\epsilon\) has \(O_{A,B}(X\epsilon+1)\) members: intersect each of the finitely many unit fractional-value strips with the p interval, and count their integers. Thus for each good pair, outside \(O_{A,B}(X\epsilon)\) integer p choices, the main term in (15) is at least \(c_{A,B}\epsilon^3\). Because \(X^{-3/1000}\gg X^{-1/80}\), the count in (15) is positive for all such p for sufficiently large X, in particular for all prime p satisfying these conditions.

The total number of bad prime triples is therefore bounded by \(O(X^3\epsilon+X^{3-1/40})\): we may count all integers p,q,r for an upper bound, using Lemma 2 for non-good pairs and the preceding estimates for each good pair. Dividing by \(\asymp X^3/(\log X)^3\) shows that the proportion of exceptions is \(O_{A,B}(X^{-1/2000})\), absorbing the logarithms. This proves the asserted quantitative equality statement unconditionally, without any uniform shrinkage version of the prime phase theorem (19).

## 7. Source scope and independent checks

[ES] P. Erdős and G. Szekeres, *Some number theoretic problems on binomial coefficients*, Austral. Math. Soc. Gazette 5 (1978), 97–99, actual PDF https://static.renyi.hu/~p_erdos/1978-46.pdf . Printed pp.98–99 Eq.(6) smallest-prime lower bound, Eq.(7) greatest-prime-power upper bound, Eq.(8) strict square-root question and Eq.(9) logarithmic upper bound. The authors also note equality with the lower bound for infinitely many \(3qr\), with fixed least prime 3. We make no first such existence claim. The current literal registry sometimes uses greatest prime instead of greatest prime power, but for the squarefree triple family both coincide. Current Formal Conjectures actual 700.lean lines69–134 https://raw.githubusercontent.com/google-deepmind/formal-conjectures/main/FormalConjectures/ErdosProblems/700.lean records part (b) solved and parts (a),(c) open, and describes the separate prime-power variant.

[Pr] GPT 5.6 Sol Pro prompted by Liam Price, *Large Binomial GCDs* (2026), https://www.overleaf.com/read/pmnwkfnhhxhn#82956e , as identified in the actual current 700.lean lines29–31 and 115–121 (formal proof PALOMAR-2026-12-04-000028). That registry records the accepted result \(f(pqr)=pq>\sqrt{pqr}\) on infinitely many close triples; the accessible contemporaneous writeup describes the Lucas–Maynard construction, not a typical comparable-triple law. The manuscript's Overleaf URL could not be opened directly in the present source check. No first part (b) claim.

[Tr] A. Tresmontant, independent proof of #700(b), 2026, author submission https://erdosproblemaday.com/submission/yzwb6a (access blocked in current tool), exact accessible extended proof review https://erdosproblemaday.com/day/700-tresmontant-elementary-proof-of-b-checked and current 700.lean lines117–119. This proves the close-triple obstruction \(f(pqr)>\sqrt{pqr}\) under \(q-p<r-q,\ 2(r-p)^2<p\); the reviewed construction again shows the exact upper-bound value pq on this exceptional family. Our result concerns the complementary large ensemble and does not contradict or subsume this extremal result.

[O] Yoshiharu Onishi, *Equality in a binomial gcd bound of Erdős and Szekeres*, November 20, 2026, actual author repository https://github.com/yoshiyoyoyo44/erdos700 , paper https://github.com/yoshiyoyoyo44/erdos700/blob/main/paper/erdos-700.pdf . Actual README lists Theorem 2.1 finite necessary-and-sufficient digit criterion for the upper-bound equality, Theorem 3.2 relative density one of primes \(P>m\) with \(f(mP)=m\) for each fixed m, and Theorem 4.2 fixed-cofactor prime-power exponents. We credit these as prior and do not claim any first general finite digit criterion or fixed-cofactor density. Our least prime grows with the two other primes at comparable scale, and typical equality is with the *opposite* lower bound p rather than the upper bound pq.

[CY] Zhoulin Cui and Zhishan Yang, *The distribution of greatest common divisors of binomial coefficients and their upper indices*, arXiv:2611.25794v1, November 19, 2026, actual https://arxiv.org/html/2611.25794v1 . Abstract and §1 concern asymptotic counts for every fixed integer d of rows/columns having gcd d, extending Ford–Konyagin fixed coefficient-ratio coprimality theorems; the source employs Kummer carries, Selberg and prime exponential sums. This is an important direct methodological antecedent. Here d=p grows at scale \(n^{1/3}\) and we determine the joint minimizing-column law and first index conditioned on comparable prime triples, not first gcd distribution generally.

[D] Cinna Davis with OpenAI Codex, *Erdős and Szekeres on the least binomial gcd*, December 2026, actual overview https://itsdavis.com/solved-conjectures/results/erdos-700-binomial-gcd/ and supporting proof *One binomial coefficient for several prime divisors* https://itsdavis.com/solved-conjectures/results/erdos-700-binomial-gcd/digits/ , directly read lines38–97. This work constructs a common index for selected primes under a large-digit-block condition on a much larger row with many divisor primes, using separation of Laurent frequencies before a discrepancy argument. The Laurent-expression method and common index are important antecedents; we claim neither as first. It does not supply the comparable-three-prime minimum/count/first-index joint law, which uses exact macroscopic digit seams and a conditional prime phase distribution. Its further exceptional savings on #700(c) are distinct and not claimed here.

The prime number theorem, Lucas' theorem, Erdős–Turán–Koksma discrepancy, Dirichlet approximation and Vinogradov–Vaughan exponential sum estimates are classical. For (17) see H. Davenport, *Multiplicative Number Theory*, 3rd ed., Springer 2000, Chapters 24–25, and H.L. Montgomery and R.C. Vaughan, *Multiplicative Number Theory I: Classical Theory*, Cambridge 2007, Ch.13. No new theorem about primes in short intervals or prime tuples is assumed.

Fresh current searches 2 January 2027, including Erdős 700, min gcd binomial three prime factors balanced/typical, Onishi, Price, Tresmontant, the direct Cui–Yang fixed-d paper and Davis's related-method part (c) proofs, found no exact comparable-triple law or first minimizing index distribution. Fresh WRS14,045 records gave WRS-P008139 (central binomial gcd excess, different problem); AIRR5,340 full raw title/abstract cross-query found only unrelated Lloyd-polynomial record. Root own d3d61b15 exact broad initial gate found no matching packet. Three independent cold mathematical audits (Director, combinatorics and discovery lanes) reconstructed the exact 26,270-byte mathematical proof, including the Lucas middle-digit strip, quadratic resonance counting, discrepancy and Dirichlet–Vaughan phase independence, seam continuity, first-index tightness and quantitative exceptional count. All passed without gaps. Final frozen editorial version; current source check is scoped, not a universal priority assertion.

The unresolved original global upper-bound equality classification and uniform all-composite polylogarithmic saving are not claimed. The new theorem is the exact comparison and law for three independently sampled primes in fixed comparable ranges.