# Short factorial-divisor ratios: exact rare-jump intensity and the conditional critical subordinator

## Abstract and exact historical scope

For \(n\ge2\) and \(h\ge0\) integer put
\[
 Y_h(n)=\log\frac{\tau((n+h)!)}{\tau(n!)},\qquad
 w_r=\log(1+1/r)\quad(r=1,2,\ldots).
\]
We prove an exact unconditional dilute-window distribution: if \(n\) is uniform on the integers in \([X,2X)\), and \(h=h_X\ge2\) satisfies \(h/\log X\to0\), then for every fixed \(t>0\)
\[
 \frac{\log X}{h}\Pr(Y_h(n)\ge t)
 \longrightarrow \sum_{\{r:w_r\ge t\}}\frac1r.
\]
The same limit holds with \(>\) in place of \(\ge\), including the discrete jump thresholds. The unconditional growing-window mean in every fixed polylogarithmic range is \(\mathbb EY_h(n)\sim C_0 h/\log X\), with \(C_0=\sum_{r\ge1}w_r/r\). More generally the dilute measures converge vaguely on \((0,\infty)\) to \(\sum_{r\ge1}r^{-1}\delta_{w_r}\). Under an explicit uniform Hardy–Littlewood linear-forms hypothesis, the entire critical process \(Y_{\lfloor t\log X\rfloor}(n)\) converges to a driftless subordinator with precisely this Lévy measure, and the first passage to the factorial divisor doubling threshold has a continuous limiting law. The critical parameter is \(\log n\), not \((\log n)^2\). Unconditionally the logarithmic window cannot have a constant normal order at any positive fixed coupling.

The source is P. Erdős, S. W. Graham, A. Ivić, C. Pomerance, *On the number of divisors of n!*, Analytic Number Theory (1996), 337–355, DOI 10.1007/978-1-4612-4086-0_19 [EGIP]. We read the actual authors' manuscript https://math.dartmouth.edu/~carlp/factorial.pdf, printed pp. 4–5, Theorem 2, Corollary 1, equations (4)–(6) and the final paragraph of §3. Theorem 2 gives the uniform one-step approximation and Corollary 1 gives its complete limit-point set. Both are prior and explicitly used here. The final paragraph of §3 states a density-one convergence to one for \(h=o((\log n)^2)\) and a constant normal order \(g(c)>1\) when \(h\sim c\log n\). These assertions as printed are inconsistent; the present results give the dilute law, the actual critical probabilistic picture under the stated hypothesis, and unconditional failure of every constant critical normal order. The contradiction of the printed normal-order claims by modern prime cluster results and the valid sublogarithmic convergence were already recognized on the Plasma source card https://erdosproblems.ai/wiki/library/factorials_binomials/erdos_1996_number_divisors, so we claim no first correction, nor first calculation of the one-step mean.

The original Erdős–Graham 1980 monograph question, printed p.83, is Erdős problem 420. Plasma's 2026 theorem [Plasma] settles its topological tail-density questions for every monotone divergent shift bounded by \(\log n\), not the one unresolved uniform pointwise divergence for some \(h=(\log n)^C\). No pointwise divergence is claimed here. Our invariant law and all probability statements concern ordinary random integer starting points, not the existence of a single selected start. The conditional law is clearly separated from the unconditional dilute and mean assertions.

## 1. Statements

All logarithms are natural. Let \(X\) be real and tend to infinity, let \(\mathcal I_X=[X,2X)\cap\mathbb Z\), and choose \(n\) uniformly from \(\mathcal I_X\). Write \(L=\log X\). For any fixed \(A>0\), consider positive integer deterministic \(h\le L^A\).

**Theorem 1 (unconditional mean and dilute law).** Uniformly in such \(h\),
\[
 \mathbb E_X Y_h=(C_0+o(1))\,h/L,\qquad
 C_0=\sum_{r=1}^{\infty}\frac{\log(1+1/r)}r\in(0,\infty). \tag{1}
\]
If \(h\ge2\) and \(h/L\to0\), then for every \(t>0\)
\[
 \lim_{X\to\infty}\frac Lh\Pr_X(Y_h\ge t)
 =\lim_{X\to\infty}\frac Lh\Pr_X(Y_h>t)
 =\sum_{r:w_r\ge t}\frac1r. \tag{2}
\]
The sum is finite, and may be empty. In particular for \(0<t\le \log2\) it is the harmonic sum \(H_{\lfloor (e^t-1)^{-1}\rfloor}\), with the threshold interpreted exactly, not with numerical rounding. For each bounded Lipschitz function \(f\) with compact support in \((0,\infty)\),
\[
 \frac Lh\mathbb E_X f(Y_h)\longrightarrow
 \sum_{r\ge1}\frac{f(w_r)}r. \tag{3}
\]
For \(h=1\) formula (1) and (3) still hold. At the jump \(t=\log2\), the strict-tail formula (2) is not asserted for \(h=1\), since a prime gives exactly the jump \(\log2\), not a larger value.

**Theorem 2 (unconditional critical constraints).** For every fixed \(c>0\), \(Y_{\lfloor cL\rfloor}\) is tight in distribution, and its upper tails are uniformly integrable. Every subsequential law has mean \(cC_0\). For every finite \(M>0\) one has
\[
\limsup_{X\to\infty}\Pr_X(Y_{\lfloor cL\rfloor}>M)>0,
\qquad \liminf_{X\to\infty}\Pr_{n\le X}(Y_{\lfloor c\log n\rfloor}>M)>0. \tag{4}
\] For ordinary natural-density statements with \(h(n)\sim c\log n\), no finite constant \(g(c)\) can satisfy \(\exp Y_{h(n)}\to g(c)\) in natural density. Nor can this convergence be to infinity. The unconditional assertions do not specify a unique subsequential law.

We use the following explicit **uniform prime-tuples hypothesis (HL\(_{\log}\))** only in Theorem 3. For every fixed \(k,R,T\), positive integer labels \(r_i\le R\), and distinct integer offsets \(1\le j_i\le T\log X\), let
\[
 A_i(n)=\{r_i\mid n+j_i,\quad (n+j_i)/r_i\text{ prime}\}.
\]
For a prime \(\ell\) write \(e_{\ell,i}=v_\ell(r_i)\) and let
\[
 d_\ell(\mathbf r,\mathbf j)
 =\Pr_{a\bmod \ell^{1+\max_i e_{\ell,i}}}
       \bigl(v_\ell(a+j_i)=e_{\ell,i}\ \text{for every }i\bigr),
\]
where equality of valuations means divisibility by the exact power and nondivisibility by the next, also for a zero residue. Define
\[
 \mathfrak S(\mathbf r,\mathbf j)
 =\prod_{\ell}\frac{d_\ell(\mathbf r,\mathbf j)}
                         {(1-1/\ell)^k}. \tag{5}
\]
The hypothesis is the uniform additive-error asymptotic
\[
 \Pr_X\left(\bigcap_{i=1}^k A_i(n)\right)
 = \frac{\mathfrak S(\mathbf r,\mathbf j)}{L^k}
          +o_{k,R,T}(L^{-k}). \tag{6}
\]
All offsets may vary with \(X\); the error is uniform. This is a strong, specifically stated Hardy–Littlewood conjecture for linear forms in short logarithmic shifts, not a consequence of the prime number theorem, ordinary fixed-tuple asymptotics, GRH, or Plasma's theorem. Its singular series includes the probability of the divisibility constraints \(r_i\mid n+j_i\). For fixed \(r_i\), one may alternatively derive the equivalent form by first using CRT to restrict \(n\) to the relevant residue class modulo \(\operatorname{lcm}(r_i)\), and then applying a uniform linear-prime-tuple conjecture to quotient forms in that progression. Inadmissible congruences have zero singular series; for all large \(X\) they indeed give no prime event when the forced prime is fixed. Since the offsets are distinct and the labels bounded, proportional linear forms do not occur on a compatible progression. We do not assume the unproved hypothesis for our unconditional results.

**Theorem 3 (conditional continuous-time critical law).** Under (6), for every fixed \(T>0\), the process
\[
 Y_X(t)=Y_{\lfloor tL\rfloor}(n),\qquad 0\le t\le T,
\]
converges in distribution in the usual Skorokhod \(J_1\) space of right-continuous paths with left limits to
\[
 S_t=\sum_{r\ge1} w_r N_r(t), \tag{7}
\]
where \(N_r\) are independent Poisson processes of rate \(1/r\). Its Lévy measure, Laplace exponent and mean are exactly
\[
 \nu=\sum_{r\ge1}\frac{\delta_{w_r}}r,\quad
 \mathbb E e^{-zS_t}
  =\exp\!\left(t\sum_{r\ge1}\frac{e^{-z w_r}-1}{r}\right)
   \quad(z\ge0),\quad \mathbb E S_t=tC_0. \tag{8}
\]
It has infinite activity, finite variation on bounded intervals, zero drift and strictly increasing paths almost surely. For each \(t>0\) its law is atomless, has support \([0,\infty)\), and has variance \(t\sum_r w_r^2/r>0\). Thus the critical normal order is genuinely a distribution, not a constant.

If
\[
 K(n)=\min\{h\ge1:Y_h(n)\ge\log2\},
\]
then conditionally under (6)
\[
 K(n)/\log n \ \Longrightarrow\
 \mathcal T=\inf\{t\ge0:S_t\ge\log2\},\qquad
 \Pr(\mathcal T\le t)=\Pr(S_t\ge\log2). \tag{9}
\]
The last distribution function is continuous. For each fixed \(t>0\), both sides of its complementary event have positive probability. The law satisfies \(\mathcal T\le\) the first rate-one Poisson arrival, almost surely. We do not assert convergence of the empirical means of \(K(n)/\log n\), which would require a separate long-window uniform-integrability theorem.

## 2. Exact jump approximation and uniform tail estimate

Put \(P(m)\) for the largest prime factor of \(m\ge2\), and define the integer cofactor \(r(m)=m/P(m)\). The exact factorial prime exponent is
\[
 a_p(m)=\sum_{j\ge1}\lfloor m/p^j\rfloor,\qquad
 \frac{\tau(m!)}{\tau((m-1)!)}
 =\prod_{p^e\parallel m}\left(1+\frac{e}{a_p(m-1)+1}\right). \tag{10}
\]
Every factor in (10) is at least one and at least one is strictly larger than one. The uniform theorem of [EGIP, Theorem 2] reads
\[
 \frac{\tau(m!)}{\tau((m-1)!)}=1+\frac{P(m)}m+O(m^{-1/2}).
\]
Taking logarithms, since both the ratio and its comparison are at least one, gives
\[
 \log\frac{\tau(m!)}{\tau((m-1)!)}=
 w_{r(m)}+O(m^{-1/2}),\qquad
 Y_h(n)=\sum_{j=1}^h w_{r(n+j)}+O(hX^{-1/2}) \tag{11}
\]
uniformly for \(n\in\mathcal I_X\), \(1\le h\le L^A\).

For every fixed \(R\), when \(r\le R\) and \(m\in[X,3X]\), the condition \(r(m)=r\) is equivalent for large \(X\) to \(m=r p\) for a prime \(p\). Indeed \(p=m/r>R\) and \(p>\sqrt m\), hence the factor \(p\) is the unique largest prime factor of \(m\) and occurs to exponent one. More generally this equivalence holds whenever the prime quotient satisfies \(p>\sqrt m\). In this case its own contribution in (10) is exactly
\[
 \frac{a_p(m)+1}{a_p(m-1)+1}=\frac{r+1}{r},
\]
since \(a_p(m)=r\), \(a_p(m-1)=r-1\) and \(p^2>m\). Thus for every \(m\) with \(r(m)\le R\) and large \(X\) the actual logarithmic increment is at least \(w_{r(m)}\), not merely approximately so. Moreover if \(h\ge2\) and a window contains such a jump, its full logarithmic factorial ratio is strictly larger than this weight, because at any other step (10) is strictly greater than one. This distinction determines the strict threshold limit in (2).

Let
\[
 C_r(n,h)=\sum_{j=1}^h 1_{\{r(n+j)=r\}},\quad
 Z_R(n,h)=\sum_{r\le R}w_r C_r(n,h),\quad
 U_R(n,h)=\sum_{j=1}^h w_{r(n+j)}1_{\{r(n+j)>R\}}.
\]
Then \(Y_h=Z_R+U_R+O(hX^{-1/2})\), \(U_R\ge0\). For fixed \(R\), uniformly in \(h\) in the claimed range, the prime number theorem gives
\[
 \mathbb E_X C_r(n,h)=(1+o_R(1))\frac h{rL}
 \quad(1\le r\le R). \tag{12}
\]
In fact for each fixed \(j\) the count of \(m=n+j\) of form \(r p\) equals the number of primes in the interval \([(X+j)/r,(2X+j)/r)\), of length \(X/r\), up to \(O(1)\) from integer endpoints. The two endpoints are uniformly \((1+o(1))X/r,(2+o(1))X/r\) because \(j\le L^A\). PNT gives \((1+o_R(1))X/(rL)\); summing over \(j\) proves (12).

The tail estimate is uniform in \(R\ge1\):
\[
 \mathbb E_X U_R(n,h)
 \ \ll\ \frac h{RL}+\frac h{\sqrt X}. \tag{13}
\]
To prove it, first consider \(m=n+j\) with \(P(m)\le\sqrt m\). Then \(r(m)\ge\sqrt m\) and \(w_{r(m)}\le1/r(m)\le X^{-1/2}\); summation over \(j\) gives the second term. Otherwise \(m=r p\), \(r<\sqrt m\le\sqrt{3X}\), and for a fixed \(r\) we may upper bound the count among \(n\in\mathcal I_X\) by \(\pi(3X/r)\). For \(r\le\sqrt{3X}\), PNT's elementary upper bound gives \(\pi(3X/r)\ll X/(r L)\) with an absolute constant since \(\log(3X/r)\ge\frac12\log(3X)\). Using \(w_r\le1/r\), the expected sum over \(r>R\) is \(\ll L^{-1}\sum_{r>R}r^{-2}\ll1/(R L)\) for each \(j\), proving (13), including \(R>\sqrt{3X}\).

Combining (11)–(13), first for each fixed \(R\) and then \(R\to\infty\), proves (1), since \(C_0\le\sum_{r\ge1}r^{-2}\) and the deterministic error \(h/\sqrt X\) is \(o(h/L)\). It also proves that \(Y_h\to0\) in probability for \(h=o(L)\), including bounded \(h\).

## 3. Uniform pair estimate and dilute rare-jump law

We require only a classical upper bound sieve for two linear forms, with no unproved prime-pair asymptotic. For each fixed \(R\), define \(M_R=\sum_{r\le R}C_r(n,h)\). Then, uniformly for \(1\le h\le L^A\),
\[
 \mathbb E_X[M_R(M_R-1)]\ll_R h^2/L^2. \tag{14}
\]
We spell out the congruences and the average over shifts. Suppose \(r,s\le R\) and \(1\le i,j\le h\), \(i\ne j\). Simultaneous divisibilities \(r\mid n+i,s\mid n+j\) either are incompatible (contribute zero) or give a single progression \(n=a+b u\) with \(b=\operatorname{lcm}(r,s)\le R^2\). The two prime quotients then are
\[
 (b/r)u+(a+i)/r,\qquad (b/s)u+(a+j)/s .
\]
Their determinant, between coefficients and constant terms, is \(b(j-i)/(rs)\), nonzero; if one of the affine forms has a nontrivial common divisor of coefficients, it cannot be prime in our large interval. The linear coefficients are bounded by \(R^2\), and constant terms by \(O_R(h+1)\) upon taking \(a\in[0,b)\). Standard Selberg upper-bound sieve for two primitive nonproportional affine forms gives, uniformly for these forms and interval \(u\) of length \(X/b+O(1)\), the upper bound
\[
 \ll_R \frac X{L^2}\prod_{\substack{\ell\mid |j-i|\\ \ell>2}}
                      \left(1+\frac1{\ell-2}\right). \tag{15}
\]
For clarity, for any prime \(\ell>2\) not dividing the bounded leading coefficients, the forbidden residues in \(u\) are two unless \(\ell\mid j-i\), in which case there is one; their factor relative to two independent prime conditions is then \((\ell-1)/(\ell-2)\). The finitely many bounded-coefficient exceptional primes are absorbed in the constant depending on \(R\); a parity obstruction or a fixed prime divisor makes the count zero for large \(X\). The standard uniform upper bound for a two-dimensional sieve follows by counting residues modulo squarefree \(d\) with an error at most \(2^{\omega(d)}\), and taking a fixed small power of \(X\) as the sieve level. One may use [HR, upper-bound sieve for two linear forms] directly; neither the offset magnitude nor the absolute starting point affects these residue-count errors. The logarithms of both prime quotients are \(L+O_R(1)\).

Let \(g(d)=\prod_{\ell\mid d,\ell>2}(1+1/(\ell-2))\). It has bounded average:
\[
 \sum_{d\le h}g(d)
 \le h\sum_{\substack{e\text{ odd}\\e\text{ squarefree}}}
           \frac1e\prod_{\ell\mid e}\frac1{\ell-2}
 = h\prod_{\ell>2}\left(1+\frac1{\ell(\ell-2)}\right)
 \ll h. \tag{16}
\]
Here the Euler product converges absolutely, and the inequality follows by expanding the finite multiplicative product in divisors of \(d\) and using \(\lfloor h/e\rfloor\le h/e\). Summing (15) over differences and ordered sites gives \(O_R(Xh^2/L^2)\). If \(i=j\) but \(r\ne s\le R\), both prime-quotient events are impossible for large \(X\), by uniqueness of the largest prime factor; equal labels and sites are excluded from the factorial count. Dividing by \(|\mathcal I_X|\sim X\) proves (14). This also gives for each fixed \(R\)
\[
 \Pr_X(M_R\ge2)=O_R((h/L)^2),\qquad
 \Pr_X(M_R=1,\ C_r=1)=(1+o_R(1))h/(rL)
 \quad(h/L\to0). \tag{17}
\]
Indeed \(\mathbb E[C_r;M_R\ge2]\le\mathbb E[M_R(M_R-1)]\).

Fix \(t>0\). Put \(J(t)=\{r:w_r\ge t\}\), which is finite because \(w_r\downarrow0\). If \(J(t)\ne\emptyset\), choose \(R\ge\max J(t)\); otherwise choose any sufficiently large \(R\). On the event that precisely one visible jump \(r\in J(t)\) occurs, \(Y_h\ge t\) and indeed \(Y_h>t\) for \(h\ge2\) by the exact argument after (11). Thus (17) proves the lower bound in (2), after multiplying by \(L/h\), including zero if \(J(t)\) is empty.

For the upper bound, choose a fixed \(\delta>0\) such that \(t-w_r\ge2\delta\) whenever \(w_r<t\) (the largest weight strictly below \(t\) exists, and \(t>0\)). Also take \(2\delta<t\). In the event \(M_R\le1\) with no visible jump in \(J(t)\), \(Z_R\le t-2\delta\). The deterministic error in (11) is eventually at most \(\delta/2\), since \(h\le L^A\). Therefore \(Y_h\ge t\) requires \(U_R\ge\delta\). Markov and (13) give
\[
 \frac Lh\Pr_X(U_R\ge\delta)\ll\frac1{\delta R}
                         +\frac{L}{\delta\sqrt X}. \tag{18}
\]
The event \(M_R\ge2\) has normalized probability \(O_R(h/L)\to0\), and a visible jump in \(J(t)\) has normalized probability tending to \(\sum_{r\in J(t)}1/r\) by (17). Taking \(X\to\infty\) at fixed \(R,\delta\), then \(R\to\infty\), proves the upper bound. The gap choice \(\delta\) is independent of \(R\), so no hidden shrinking-threshold error occurs. This proves (2) for both strict and weak events at all fixed positive thresholds.

For (3), extend \(f\) by zero at zero and use its Lipschitz constant \(K_f\). Equations (11), (13) give
\[
 \frac Lh|\mathbb E_X f(Y_h)-\mathbb E_X f(Z_R)|
 \le K_f\frac Lh(\mathbb E_X U_R+O(hX^{-1/2}))
 \ll_f 1/R+L/\sqrt X .
\]
The event \(M_R=0\) contributes zero, the events with one visible jump give the stated finite \(R\) sum by (17), and \(M_R\ge2\) contributes \(o_R(h/L)\) by boundedness of \(f\) and (14). Take \(R\to\infty\). The proof of this vague limit and (1) does not require \(h\ge2\), unlike the precise strict-tail lower bound at a jump threshold. This establishes Theorem 1.

## 4. Unconditional critical nondegeneracy and uniform integrability

For \(h=\lfloor cL\rfloor\) with fixed \(c>0\), (1) gives a bounded mean and thus tightness of the nonnegative \(Y_h\). It also gives upper-tail uniform integrability. To see this carefully, for each fixed \(R\), (12), (14) imply \(\sup_X\mathbb E_X Z_R^2<\infty\) (for large \(X\)); indeed \(Z_R\le(\log2)M_R\) and the first and second factorial moments of \(M_R\) are bounded. By (11), \(Y_h=Z_R+V_R\) with
\[
 \limsup_{X\to\infty}\mathbb E_X|V_R|\ll c/R. \tag{19}
\]
For any \(M>0\), if \(Y_h>M\) then either \(Z_R>M/2\), or \(|V_R|>M/2\). The exact elementary bound
\[
 Y_h\,1_{\{Y_h>M\}}
 \le Z_R\,1_{\{Z_R>M/2\}}+2|V_R|
\]
holds: if \(Z_R\le M/2\) and \(Y_h>M\), then \(Z_R<|V_R|\); if \(Z_R>M/2\), use \(Y_h\le Z_R+|V_R|\). The bounded second moment makes the expectation of the first term tend to zero uniformly in large \(X\) as \(M\to\infty\) at fixed \(R\). Then \(R\to\infty\) in (19) proves uniform integrability. The mean of every subsequential law is therefore \(cC_0\).

We now prove (4) using the actual Mastrostefano theorem [M19, Theorem 1.1]. For every fixed integer \(m\ge0\) there exists \(\epsilon_m>0\) such that, for every fixed \(0<\lambda<\epsilon_m\), a positive lower proportion of starts \(u\le X\) have exactly \(m\) primes in \([u,u+\lambda\log u]\). Its stated initial-segment version suffices for (4), without any dyadic strengthening.

(a) For ordinary natural density over \(n\le X\), any fixed \(c>0\) and \(h(n)\sim c\log n\), take \(m\) so large that \((m-1)\log2>M\), and \(\lambda<\min(\epsilon_m,c/2)\). The source theorem gives a positive lower density of starts \(n\) with at least \(m-1\) primes in \((n,n+h(n)]\), losing at most one possible prime at the left endpoint. Every prime \(p=n+j\) contributes exactly \(\log2\) to (10). Hence \(\exp Y_{h(n)}\) exceeds \(e^M\) on a set of positive lower natural density. This alone excludes every finite constant normal order under ordinary natural density. Bounded dyadic means and geometric summation also give bounded ordinary means, excluding convergence to infinity.

(b) To deduce the dyadic limsup in (4), apply (a) with any fixed \(c'<c\) and \(h(n)=\lfloor c'\log n\rfloor\). Partition \([1,X]\) into dyadic blocks \([2^j,2^{j+1})\), taking first only dyadic integer \(X=2^J\). If the fraction of such good starts tended to zero on every block as \(j\to\infty\), the total fraction would tend to zero by a geometric sum, contradicting the positive lower initial-segment density. Hence infinitely many such blocks have a fraction bounded below. On every sufficiently large block with base \(X_0=2^j\) one has \(c'\log n\le c\log X_0\) for \(n<2X_0\); monotonicity in the integer window length transfers the inequality to \(Y_{\lfloor c\log X_0\rfloor}\). This proves the asserted positive dyadic limsup for every \(M\).

No unconditional positive dyadic liminf or nondegeneracy of every subsequential dyadic law is deduced from this initial-segment theorem alone. Our exact unconditional scope is tightness, uniform integrability, common subsequential mean \(cC_0\), and failure of a constant normal order in ordinary natural density. The conditional theorem below supplies the unique nondegenerate law.

Since \(h(n)\sim c\log n\) is included in \(h(n)=o((\log n)^2)\), even this literal corrected nonconvergence suffices to contradict the first printed normal-order assertion of [EGIP, §3]. The true unconditional dilute convergence for \(h=o(\log n)\) follows directly from (1) and Markov's inequality. No claim here of the first known contradiction is made.

## 5. Conditional average singular series with cofactor labels

Assume now (6). We prove a marked version of Gallagher's singular-series averaging, rather than assume independence of different cofactor types. Fix \(k,R,T\); fix positive-length intervals \(I_i\subset[0,T]\), with endpoints arbitrary fixed real numbers; and fix labels \(r_i\le R\). Let integers \(j_i\) range independently over \(J_i(X)=\{j\ge1:j/L\in I_i\}\), each having \(|J_i(X)|\sim |I_i|L\). We claim
\[
 \frac1{\prod_i |J_i(X)|}
 \sum_{\substack{j_i\in J_i(X)\\j_i\ {\rm distinct}}}
             \mathfrak S(\mathbf r,\mathbf j)
       \longrightarrow \prod_{i=1}^k\frac1{r_i}. \tag{21}
\]
All objects are defined by (5), including local divisibility factors.

Write \(H=\lceil TL\rceil+1\); thus \(\log H\sim\log L\). Take \(z=\frac14\log H\), tending to infinity. For all large \(X\), \(z>R,k+2\). If \(\ell>z\), no \(r_i\) is divisible by \(\ell\), so the local factor in (5) is the usual
\[
 \frac{1-\nu_\ell/\ell}{(1-1/\ell)^k},
 \quad
 \nu_\ell=|\{-j_1,\ldots,-j_k\}\bmod\ell|.
\]
When no two offsets coincide modulo \(\ell\), \(\nu_\ell=k\) and the factor equals \(1+O_k(\ell^{-2})\). Otherwise it is \(1+O_k(\ell^{-1})\), and the prime divides the nonzero integer
\(D=\prod_{i<i'}|j_i-j_{i'}|\le H^{k(k-1)/2}\) (with \(D=1\) for \(k=1\)). Thus
\[
 \sum_{\ell>z,\,\ell\mid D}\frac1\ell
 \le \frac{\log D}{z\log z}
 =O_k(1/\log\log H)\longrightarrow0.
\]
Also \(\sum_{\ell>z}\ell^{-2}\to0\). Taking logarithms of the positive factors (since \(\ell>k\)), the infinite product for \(\ell>z\) is consequently \(1+o_k(1)\), uniformly over all distinct offsets; it is well defined by absolute convergence away from the finitely many collision primes. If a small-prime factor is zero, the full series is zero and the same multiplicative comparison is still valid.

The finite small-prime factor
\[
 \mathfrak S_z=\prod_{\ell\le z}d_\ell/(1-1/\ell)^k
\]
is nonnegative and bounded by \(O_k((\log z)^k)\) by the classical Mertens product. It depends on the offsets only through residues modulo
\[
 Q_z=\prod_{\ell\le z}\ell^{1+\max_i e_{\ell,i}}
      \le R^k\prod_{\ell\le z}\ell .
\]
Here the extra powers divide \(\prod_i r_i\). The prime number theorem, even its crude Chebyshev bound after enlarging the fixed constants or decreasing the chosen coefficient \(1/4\), gives \(\prod_{\ell\le z}\ell\le e^{2z}=H^{1/2}\) for large \(X\). Thus \(Q_z\ll_{k,R} H^{1/2}\). The distribution of each \(j_i\bmod Q_z\) for a uniform integer in its interval is within total variation \(O(Q_z/|J_i(X)|)=O_{I_i,k,R,T}(H^{-1/2})\) of uniform: the residue counts differ from \(|J_i(X)|/Q_z\) by at most one. The joint independent offset distribution is within the sum of these bounds of the product-uniform distribution. Therefore its expected \(\mathfrak S_z\) differs from the exact CRT uniform average by \(O_{I_i,k,R,T}(H^{-1/2}(\log z)^k)=o(1)\).

Under independent uniform offset residues modulo \(Q_z\), the local factors split over primes by CRT. At a fixed prime \(\ell\) and a uniform base residue \(a\) modulo \(\ell^{1+\max_i e_{\ell,i}}\), each \(a+j_i\) is independent uniform conditional on \(a\). Its valuation equals \(e_{\ell,i}\) with probability
\(\ell^{-e_{\ell,i}}(1-1/\ell)\).
Consequently the exact average of the local ratio \(d_\ell/(1-1/\ell)^k\) is \(\ell^{-\sum_i e_{\ell,i}}\). Multiplying gives exactly \(\prod_i 1/r_i\) once \(z>R\). Excluding repeated offsets changes the normalized small-prime average by at most \(O_{I_i,k,T}(H^{-1}(\log z)^k)=o(1)\), by a pair union bound for independent uniform integers in sets of length comparable to \(H\). The large-prime multiplicative error is uniform and the normalized small-prime average is bounded. This proves (21), including labels repeated several times, arbitrary overlapping offset intervals, and exact local effects of the bounded cofactor divisibility.

## 6. Conditional marked Poisson process and weighted limit

For fixed finite \(R,T\), form the random point measure
\[
 \mathcal N_{X,R}=\sum_{1\le j\le TL}
        \sum_{r\le R}
        1_{\{r(n+j)=r\}}\delta_{(j/L,r)}
        \quad\text{on }[0,T]\times\{1,\ldots,R\}.
\]
For each fixed label and fixed large \(X\), the prime-quotient equivalence in §2 is exact; likewise at most one label can occur at a given site. We compute the joint factorial moments of counts in finitely many pairwise disjoint rectangles \(I\times\{r\}\) (using intervals with arbitrary fixed endpoints). A joint factorial moment of total order \(k\) expands into sums over an ordered list of distinct offsets within each same-label rectangle. Distinct rectangles with different labels may formally allow two identical offsets, but their corresponding event is impossible for large \(X\) by uniqueness of the largest prime factor. Therefore the total sum may be restricted to pairwise distinct offsets across all rectangles, and there is no hidden extra multiplicity on equal labels. By (6), the total accumulated additive error is \(o(L^{-k})O_{k,T}(L^k)=o(1)\). By (21) and the exact cardinalities \(|J_i|\sim |I_i|L\), the factorial moment tends to
\(\prod_i |I_i|/r_i\). These are exactly the joint factorial moments of independent Poisson variables with means \(|I|/r\) in each rectangle.

The joint moments determine the law: ordinary moments are finite sums of factorial moments; the Poisson product has moment generating function finite on all bounded real vectors and is moment-determinate. Tightness of the finite integer count vectors follows from their bounded first moments, and standard moment convergence via bounded higher moments transfers every moment to each subsequential limit. Hence the counts converge jointly to those independent Poisson variables. It follows that the finite marked point measures converge weakly in distribution to independent Poisson point processes on each label of intensity \(dt/r\). One direct justification is to approximate integrals against continuous test functions on compact time intervals by step functions on fine intervals, using the bounded expected total mass from (12) and noting that the limit has no atom at any prescribed endpoint. Joint count convergence then identifies every limiting random measure. Tightness of random finite measures on the compact marked space follows from bounded expected mass. This gives the claimed measure convergence without presupposing a prime-process theorem.

For fixed \(R\), the cumulative weighted path
\[
 Z_{X,R}(t)=\sum_{r\le R}w_r
             C_r(n,\lfloor tL\rfloor)
\]
converges in the \(J_1\) topology to \(S^{(R)}_t=\sum_{r\le R}w_rN_r(t)\). Indeed the limiting point measure is almost surely finite and simple, has no atom at \(0,T\), and has no coincident time points between any labels. Near any such point measure, weak convergence of integer-valued marked point measures matches the exact number and labels of all atoms with their locations tending to the corresponding distinct limit locations. A piecewise linear time change matching the ordered atom times, fixing the endpoints, gives uniform convergence of paths after time change (indeed exact equality of the cumulative weights under it). The continuous mapping theorem proves the \(J_1\) claim.

The remaining labels have uniformly negligible total weight. For finite \(T\), using (11), (13) at \(h=\lfloor TL\rfloor\), uniformly for \(0\le t\le T\),
\[
 \mathbb E_X\sup_{0\le t\le T}|Y_X(t)-Z_{X,R}(t)|
 \ll T/R+T L/\sqrt X. \tag{22}
\]
This follows because the omitted weights are nonnegative and monotone in the number of steps, and the deterministic error in (11) is at most \(O(TL/\sqrt X)\). On the limiting side, choose a countable independent collection of Poisson processes; then for every \(T\)
\[
 \mathbb E\sum_{r\ge1}w_rN_r(T)=T\sum_r w_r/r<\infty.
\]
The nonnegative series therefore converges almost surely, and its tail tends to zero in \(L^1\) in supremum norm on \([0,T]\), since each constituent path is monotone:
\[
 \mathbb E\sup_{0\le t\le T}|S_t-S_t^{(R)}|
       =T\sum_{r>R}w_r/r\ll T/R. \tag{23}
\]
Uniform limits of right-continuous paths with left limits have the same path regularity. Equations (22)–(23), and finite \(R\) convergence, prove the full \(J_1\) convergence by the standard converging-together argument, since \(J_1\) distance is bounded above by supremum distance when the identity time-change is used. For completeness, any bounded Lipschitz test functional on that metric space has expectation error bounded by its Lipschitz constant times the expected truncated difference plus the error for fixed \(R\); taking \(X\to\infty\) then \(R\to\infty\) proves weak convergence.

For finite \(R\) the Laplace transform is the product of the independent Poisson Laplace transforms, giving (8) in the limit by absolute convergence (use \(|e^{-z w_r}-1|\le z w_r\)). The independent stationary increments survive the limit by finite-dimensional convergence or directly from the independent Poisson processes. Finite mean (8), variance \(t\sum w_r^2/r\) (the centered series converges in \(L^2\) since the variance sum converges), and zero drift follow. There are infinitely many jump points in every positive-length rational interval almost surely: the sum of their event probabilities for the independent \(N_r\) diverges because \(\sum1/r=\infty\). Taking the countable intersection over rational intervals, the resulting path is strictly increasing almost surely. Its finite variation is the finite total accumulated weight just proved.

We verify atomlessness and full support, including the infinite discrete labels. Restrict first to labels \(r=p\) that are odd primes bigger than \(\max(3,t)\). In every finite set of these labels the numbers \(w_p=\log((p+1)/p)\) are rationally linearly independent. To see this, an integer relation exponentiates to a product of powers of rational ratios equal to one; the largest prime with a nonzero coefficient divides its own denominator and divides no numerator or denominator of a smaller odd prime label (its predecessor is even, hence not an odd prime label). The valuation at that largest prime therefore forces its coefficient to vanish, a contradiction. Thus the sum of these finitely many Poisson variables times \(w_p\) has every atom corresponding to a unique count vector, whose probability is at most the product of their largest individual point masses. Since \(t/p<1\), the largest point mass is \(e^{-t/p}\) (Poisson zero). That product tends to zero as the finite prime sets exhaust all the chosen primes, by divergence of \(\sum_p1/p\). Adding the remaining independent labels cannot increase maximal point mass: conditioning on their total gives a mixture of translates. Hence \(S_t\) is atomless.

For full support, let \(x\ge0\), \(\epsilon>0\). Choose a fixed sufficiently large label \(r\) with \(w_r<\epsilon/4\), and choose an integer \(m\ge0\) with \(m w_r\) within \(\epsilon/4\) of \(x\). Choose \(R\ge r\) so large that the expected remaining tail \(t\sum_{s>R}w_s/s<\epsilon/8\). With positive probability the finite Poisson vector has \(N_r(t)=m\) and all other \(N_s(t)=0\), \(s\le R\); independently the tail is less than \(\epsilon/2\) with probability at least \(3/4\) by Markov's inequality. Thus \(S_t\) has positive probability in the \(\epsilon\)-neighborhood of \(x\), even if \(x=0\). Its support is exactly \([0,\infty)\), and it is not a constant.

Finally \(K(n)\le\lfloor tL\rfloor\) if and only if \(Y_X(t)\ge\log2\), by monotonicity of the exact factorial divisor ratio and the definition of \(K\). The limiting law at the fixed \(t>0\) is atomless, so our conditional result implies convergence of those probabilities to \(\Pr(S_t\ge\log2)\). The limiting distribution function is continuous in \(t\), since \(\mathbb E|S_t-S_s|=C_0|t-s|\) and each fixed positive-time law has no atom at \(\log2\). It tends to zero as \(t\downarrow0\) by Markov, and to one as \(t\to\infty\) since the first arrival of label one has rate one and creates a full \(\log2\) jump. The almost surely strictly increasing right-continuous path definition of \(\mathcal T\) gives exactly the stated event \(\{\mathcal T\le t\}=\{S_t\ge\log2\}\); alternatively these events identify the distribution function directly. Since \(\log n/L\to1\) uniformly on \(\mathcal I_X\), ordinary Slutsky transfer gives (9) as written. Full support of \(S_t\) ensures both limits lie strictly between zero and one for \(t>0\).

## 7. Source and novelty qualifications

[EGIP] P. Erdős, S. W. Graham, A. Ivić, C. Pomerance, *On the number of divisors of n!*, Analytic Number Theory, Progr. Math. 138 (1996), 337–355, DOI 10.1007/978-1-4612-4086-0_19. Actual authors' manuscript https://math.dartmouth.edu/~carlp/factorial.pdf , Theorem 2, Corollary 1 and final §3 paragraph, printed pp.4–5; equations (4)–(6). The exact first-step theorem and complete one-step limit-point set are prior, not claimed here.

[EG80] P. Erdős and R. L. Graham, *Old and New Problems and Results in Combinatorial Number Theory*, Monographies de L'Enseignement Mathématique 28 (1980), printed p.83, problem of factorial-divisor ratios. Current formulation https://erdosproblems.ai/wiki/problems/arithmetic_functions/E0420 .

[Plasma] Plasma AI, October 23 2026, *Divisor counts of shifted factorials*, actual source repository https://github.com/plasma-ai/erdos-420 and source claim https://erdosproblems.ai/wiki/problems/arithmetic_functions/E0420/claims/2026_10_23_plasma_ai . It establishes cofinal topological density in \((1,\infty)\) under the specified monotone logarithmic shifts, not a natural-density limit law. The source card https://erdosproblems.ai/wiki/library/factorials_binomials/erdos_1996_number_divisors already explicitly records the inconsistency in the printed historical claims and the elementary valid sublogarithmic convergence. We credit this and make no first correction claim.

[HR] H. Halberstam and H.-E. Richert, *Sieve Methods*, Academic Press, 1974, upper-bound Selberg sieve for two affine linear forms (the classical prime-pair upper sieve). We use its standard uniform form in (15) with bounded leading coefficients and varying shifts bounded by a power of \(\log X\), and provide the full congruence and averaging argument after the sieve estimate.

[M19] D. Mastrostefano, *Positive proportion of short intervals containing a prescribed number of primes*, arXiv:1812.11784v1, actual Theorem 1.1, pp.1–2, https://arxiv.org/pdf/1812.11784v1 . This explicitly gives positive lower proportion for initial segments at sufficiently small fixed \(\lambda>0\) depending on the prescribed prime count. We use exactly that scope, not an unsupported dyadic version.

[Ga76] P. X. Gallagher, *On the distribution of primes in short intervals*, Mathematika 23 (1976), 4–9. The generalized conditional marked averaging in §5 is proved explicitly here; the ordinary prime-only Gallagher singular-series idea is prior and credited. Our conditional hypothesis (6) is stated in full and is not asserted as a published unconditional theorem.

The new contribution is unconditional rare-jump intensity and exact mean/critical tightness, and the conditional all-cofactor Lévy process and its first-passage law, not the already proved topological density, not the ordinary prime-only Poisson conjecture, and not the still-open pointwise divergence of #420. Current targeted search and full live raw WRS14,045/AIRR5,303 at 01:07 UTC returned no matching factorial-divisor rare-jump/marked critical law. Canonical own Number-Theory tree 34f0d64cdb15f852e2bf1b255395a6e61304eeb2 broad exact aliases returned only unrelated partition power product and absolute divisor-gap measure. Director independently reconstructed the rare-jump limit, nonconstant ordinary-density critical behavior, marked CRT mean and conditional process, including exact strict atom thresholds and the dyadic-limsup distinction. The actual Dartmouth Theorem 2 and §3 paragraph and Mastrostefano Theorem 1.1 were inspected directly. No unconditional pointwise divergence or unconditional critical process is claimed.
