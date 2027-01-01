# Exact typical all-scale law for distinct smooth components in consecutive integers: Erdős problem 461

Blake Stone — January 1, 2027

## Abstract

Erdős and Graham ask whether the number of distinct \(t\)-smooth components among any \(t\) consecutive integers is bounded below by a constant times \(t\). The worst-case lower bound remains open. We determine the complete typical asymptotic, with no lower restriction on the rate at which \(t\to\infty\). When \(x\) is sampled uniformly on a dyadic block and \(\log t/\log X\to\alpha\in[0,1]\), the distinct fraction converges in probability to
\[
 J(\alpha)=1-\int_{\max(1,\alpha^{-1}-1)}^{\alpha^{-1}}\omega_B(u)\,du,
\]
where \(\omega_B\) is the Buchstab function, with \(J(0)=1-e^{-\gamma}\). For \(1/2\le\alpha\le1\), the expression reduces to \(1+\log\alpha\). We also establish the full empirical distribution of the normalized logarithms of the smooth components, including its atom at the fully smooth endpoint, and the induced distribution of logarithmic multiplicities of the smooth-component values. The analytic inputs are the classical Dickman–Buchstab theory for global counts and the Matomäki–Radziwiłł short-interval theorem. The local transfer handles the moving prime cutoff, even arbitrarily slowly growing lengths. No independence of the actual neighboring integers or improvement of the all-interval lower bound is claimed.

## 1. Literal question and theorem

For positive integers \(n,t\), define
\[
 s_t(n)=\prod_{\substack{p<t\\p\mid n}}p^{v_p(n)},\qquad
 f(x,t)=|\{s_t(x+i):1\le i\le t\}|.
\tag{1}
\]
This is the strict prime cutoff from Erdős and Graham, *Old and new problems and results in combinatorial number theory*, 1980, printed pp.91–92, and [Erdős problem 461](https://www.erdosproblems.com/461). The actual problem asks whether \(f(x,t)\gg t\) for every \(x,t\), with one absolute constant. They report \(f(x,t)\gg t/\log t\). More recent work by Ege Öztaş [2] supplies machine-checked \(t^{1-\varepsilon}\) lower bounds; Adam McKenna [3] analyzes the stringent structure of potential exceptional intervals along which the linear lower bound fails, without excluding them. We address the distinct question of the exact typical distinct fraction. These exceptional intervals, if they exist, are not excluded by our theorem.

Write \(\rho\) for the Dickman function (\(\rho(v)=1\) on \(0\le v\le1\), \(v\rho'(v)=-\rho(v-1)\) for \(v>1\)), and \(\omega_B\) for the Buchstab function (\(\omega_B(v)=0\) for \(v<1\), \(\omega_B(v)=1/v\) for \(1\le v\le2\), \((v\omega_B(v))'=\omega_B(v-1)\) for \(v>2\)). We write \(\gamma\) for Euler's constant; the classical limit \(\omega_B(v)\to e^{-\gamma}\) as \(v\to\infty\) is used below.

For \(X\to\infty\), let \(t=t(X)\) be any integer tending to infinity; \(x\) is sampled uniformly from the integers in \((X,2X]\). Put \(U=1/\alpha\) when \(0<\alpha<1\), and define probability measures on \([0,\infty)\) by
\[
 \begin{split}
 \nu_0(dv)&=e^{-\gamma}\rho(v)\,dv,\\
 \nu_\alpha(dv)&=\rho(v)\omega_B(U-v)1_{0\le v<U-1}\,dv
                         +\rho(U)\delta_U(dv) \quad(0<\alpha<1),\\
 \nu_1&=\delta_1.
 \end{split}
\tag{2}
\]
Here \(\delta_a\) is the unit mass at the real point \(a\). Endpoint values of the density do not matter. We derive these global laws directly from classical counts in Section 3, including their normalization. Their global versions are classical in the literature on the largest smooth divisor; our local empirical and distinct-component conclusions are the contribution.

For each position \(i\) in the interval, let
\[
 V_i=\frac{\log s_t(x+i)}{\log t},\qquad
 Q_i=\#\{1\le j\le t:s_t(x+j)=s_t(x+i)\},\qquad
 W_i=\frac{\log Q_i}{\log t}.
\tag{3}
\]
These quantities are defined for all sufficiently large \(t\ge2\).

**Theorem 1.** If \(t=t(X)\to\infty\), \(t\le X\), and \(\log t/\log X\to\alpha\in[0,1]\), the random empirical probability measures
\[
 \nu_{x,t}^{\rm emp}=\frac1t\sum_{i=1}^t\delta_{V_i}
\tag{4}
\]
converge weakly in probability to \(\nu_\alpha\). In particular, for every bounded continuous test function \(g\), the empirical average of \(g(V_i)\) converges in probability to its \(\nu_\alpha\)-integral. For \(0\le\alpha<1\),
\[
 \frac{f(x,t)}t\longrightarrow J(\alpha):=\nu_\alpha((1,\infty))
                          \quad\text{in probability}.
\tag{5}
\]
At \(\alpha=1\), the empirical measure tends to \(\delta_1\) and \(f(x,t)/t\to1=J(1)\) in probability (the latter conclusion does **not** follow merely from that weak convergence at its atom). If \(t>X\), no further restriction on \(t\) is needed: \(f(x,t)/t\to1\) and the empirical law tends to \(\delta_1\) uniformly in \(x\in(X,2X]\).

Thus the distinct fraction profile is
\[
 \boxed{
 J(0)=1-e^{-\gamma},\qquad
 J(\alpha)=1-\int_{\max(1,\,1/\alpha-1)}^{1/\alpha}\omega_B(v)\,dv
                           \quad(0<\alpha\le1).}
\tag{6}
\]
For \(\alpha\in[1/2,1]\), one has \(J(\alpha)=1+\log\alpha\). The function is continuous at every point of \([0,1]\). In particular the theorem applies for every choice \(t\to\infty\) with \(\log t=o(\log X)\), including an arbitrarily slowly growing \(t\), to give the positive limiting fraction \(1-e^{-\gamma}\approx0.43854\). More generally, without requiring \(\log t/\log X\) to have a limit, for any deterministic sequence \(t=t(X)\to\infty\),
\[
 \frac{f(x,t)}t-J\!\left(\min(1,\log t/\log X)\right)\longrightarrow0
                       \quad\text{in probability}.
\tag{7}
\]
This is uniform in the sense of arbitrary deterministic parameter sequences, not a simultaneous statement about all \(t\) chosen after observing a given \(x\). The distinction matters for short intervals.

**Theorem 2.** Under the same hypotheses, the joint empirical law of \((V_i,W_i)\) converges weakly in probability to the pushforward of \(\nu_\alpha\) under
\[
                        v\mapsto (v,(1-v)_+).
\tag{8}
\]
For \(t>X\) the result holds uniformly with limiting pair \((1,0)\). In fact the logarithmic multiplicity relation underlying (8) is deterministic, valid uniformly for every \(x\) and large \(t\): for each fixed \(\varepsilon>0\),
\[
 \frac1t\#\{i: |W_i-(1-V_i)_+|>3\varepsilon\}
                 =O_\varepsilon(t^{-\varepsilon})
\tag{9}
\]
once \(t\) is sufficiently large depending on \(\varepsilon\). The atom at zero in the limiting distribution of \(W_i\) has mass \(J(\alpha)\) when \(\alpha<1\); at \(\alpha=1\) it has mass one. This is a logarithmic multiplicity law, not a statement that every value with vanishing normalized log multiplicity occurs exactly once.

Theorem 1 yields, for every prescribed \(\alpha\), a sharp typical distinct fraction and not just a lower bound. It does not claim the worst-case uniform bound of Problem 461.

## 2. Deterministic count and multiplicity comparisons

We first record two elementary facts valid regardless of how \(x\) or the prime residues are chosen.

If the same component \(d=s_t(x+i)\) occurs at two distinct positions, then \(d\mid(i-j)\), since it divides both row integers. Because all row differences have absolute value at most \(t-1\), every \(d\ge t\) occurs exactly once. On the other hand there are at most \(t^{1-\varepsilon}\) distinct positive integers less than \(t^{1-\varepsilon}\). Consequently for each fixed \(0<\varepsilon<1\)
\[
 \frac1t\#\{i: V_i\ge1\}\ \le\ \frac{f(x,t)}t
 \ \le\ \frac1t\#\{i:V_i\ge1-\varepsilon\}+t^{-\varepsilon}.
\tag{10}
\]
The upper bound counts all rows in the upper region as potentially distinct; this can only overcount. Thus a local empirical law having no atom at the critical threshold \(1\) suffices to determine the fraction.

For any value \(d\), its occurrence count is at most \(t/d+1\), because all positions sharing this value are congruent modulo \(d\). With (3) this gives
\[
 W_i\le (1-V_i)_++\frac{\log2}{\log t}.
\tag{11}
\]
To obtain the lower side of the logarithmic comparison, fix \(0<\varepsilon<1/3\). Partition \(0\le V_i<1\) into bins of width \(\varepsilon\), truncated at 1. For a bin with left endpoint \(u\), the number of possible component values in it is at most \(t^{u+\varepsilon}\). The total number of positions in that bin whose value occurs fewer than \(t^{1-u-2\varepsilon}\) times is at most \(t^{1-\varepsilon}\), by multiplying the number of possible values by the multiplicity cap. When the cap is below one there are no such positions, since observed values occur at least once. If a position in that bin satisfies \(W_i<(1-V_i)-3\varepsilon\), then \(W_i<1-u-3\varepsilon\) and hence certainly falls under the smaller-multiplicity count just bounded. There are at most \(1+1/\varepsilon\) bins. For the positions \(V_i\ge1\) both \(W_i\) and \((1-V_i)_+\) are zero by injectivity. Together with (11) this proves (9). For larger \(\varepsilon\) the assertion follows, if necessary, by the same estimate with a smaller tolerance and an appropriately stated positive exponent; the theorem and subsequent uses need only \(0<\varepsilon<1/3\). More explicitly, for \(\varepsilon\ge1/3\) the lower discrepancy never exceeds one since \(0\le W_i\) and \((1-V_i)_+\le1\), and the upper discrepancy in (11) is at most one for \(t\ge2\); with strict \(>3\varepsilon\) the exceptional set is empty. Thus (9) has the stated exponent for all \(\varepsilon>0\).

This proof explains why the logarithmic multiplicity profile does not require a separate arithmetic concentration theorem. It is an exact consequence of the number of possible small component values and the divisibility constraint.

## 3. Global law of the normalized component

For an integer \(t\ge3\) put \(y=t-1\), so that the smooth primes are precisely \(p\le y\) and the rough primes are precisely \(p>y\). Using \(\log y\) instead of \(\log t\) changes their ratio by \(1+O(1/(t\log t))\), which is harmless for weak limits; we justify this at the end of the section. Write
\[
 \Psi(w,y)=\#\{d\le w:P^+(d)\le y\},\qquad
 \Phi(w,y)=\#\{m\le w:P^-(m)>y\},
\]
with 1 included in both counts.

We shall use two standard global inputs, with exact uniformity checked against their sources. The classical Dickman asymptotic states
\(\Psi(y^s,y)/y^s\to\rho(s)\) for each fixed \(s>0\) as \(y\to\infty\) (indeed for \(s\) in compact intervals away from zero). The following rough-number form holds:
\[
 \Phi(w,y)\ll w/\log y\quad(w\ge y\ge2),
\quad
 \frac{\log y}{w}\Phi(w,y)
   =\omega_B\!\left(\frac{\log w}{\log y}\right)+o_\eta(1)
             \quad(w\ge y^{1+\eta},\ y\to\infty)
\tag{12}
\]
uniformly for every fixed \(\eta>0\), with no *upper* restriction on \(w\).

For precision the actual K. Fan [5], Corollary 1.2 (printed p.124), establishes uniformly \(w\ge y\ge2\)
\[
 |\Phi(w,y)-w\mu_y(\log w/\log y)|
 \le 4.434084\,w(\log y)^{-3/4}
                   \exp(-\sqrt{\log y/6.315}),
 \quad
 \mu_y(u)=\int_1^u y^{v-u}\omega_B(v)\,dv.
\tag{13}
\]
This is an unconditional form of the classical de Bruijn estimate. Because \(0\le\omega_B\le1\), \(\log y\mu_y(u)\le1\), giving the first bound of (12) for large \(y\), and increasing the constant handles the remaining finite range. Further, \(\omega_B\) is uniformly continuous on \([1,\infty)\) since it is continuous there and has a finite limit. With \(s=(u-v)\log y\),
\[
 \log y\,\mu_y(u)=\int_0^{(u-1)\log y}e^{-s}\omega_B(u-s/\log y)\,ds.
\]
If \(u\ge1+\eta\), restrict to \(0\le s\le B\) for fixed \(B\) and eventually large \(y\), where uniform continuity gives convergence to \(\omega_B(u)\int_0^B e^{-s}ds\) uniformly in \(u\); the remaining integral and missing tail of the exponential are bounded by \(2e^{-B}\). First let \(y\to\infty\) and then \(B\to\infty\). Combining with (13) proves the exact uniform (12); in particular it covers arbitrarily slowly growing \(t\).

Define the measure of logarithmic harmonic weights of smooth \(d\) by
\[
 H_y=\frac1{\log y}\sum_{\substack{d\ge1\\P^+(d)\le y}}
                          \frac1d\,\delta_{\log d/\log y}.
\]
On any fixed compact of the nonnegative real line, these measures converge weakly against continuous tests with compact support to \(\rho(v)\,dv\). Indeed for each \(0\le a<b<\infty\), by Abel summation
\[
 \frac1{\log y}\sum_{\substack{y^a<d\le y^b\\P^+(d)\le y}}\frac1d
     =\int_a^b \frac{\Psi(y^s,y)}{y^s}\,ds+O(1/\log y)
             \longrightarrow\int_a^b\rho(s)\,ds.
\tag{14}
\]
The two boundary terms have magnitude at most \(2/\log y\), because \(\Psi(w,y)\le w\). Dominated convergence uses the pointwise Dickman asymptotic and the same upper bound 1. The atom of \(d=1\) has weight \(1/\log y\) and vanishes. For any subinterval \([a,b]\), including moving endpoints in a compact interval, the elementary upper bound by the sum over all positive integers also gives
\[
                      H_y([a,b])\le b-a+O(1/\log y).
\tag{15}
\]
This follows from the harmonic sum by integral comparison, including the endpoints. It allows narrow transition bands to be removed uniformly.

Let \(Z\) tend to infinity, \(y\to\infty\), and \(U_y=(\log Z)/\log y\). First suppose \(U_y\to U\) with \(1<U<\infty\). For uniformly sampled integers \(n\le Z\) there is the unique exact factorization
\(n=d m\) with \(d=s_t(n)\) \(y\)-smooth and \(m\) \(y\)-rough. The terms with \(m=1\) are the fully smooth integers, yielding probability \(\Psi(Z,y)/Z\to\rho(U)\) by the classical compact-\(u\) Dickman asymptotic (or squeeze \(U_y\) between fixed \(U\pm\eta\) using monotonicity of \(\Psi(Z,y)\) in its smooth cutoff with \(Z\) fixed). Their logarithms \(\log n/\log y\) converge in probability to \(U\), even if the average is weighted by the smooth event: any lower cutoff \(n\le Z y^{-\eta}\) is at most a fraction \(y^{-\eta}\) of all integers. Values larger than \(U+\eta\) cannot occur eventually. Thus for this part the limiting contribution is precisely \(\rho(U)\delta_U\).

For the remaining \(m>1\), necessarily \(m>y\) and \(d\le Z/y\). For a bounded continuous compactly supported test \(g\) on the logarithmic component,
\[
 \frac1Z\sum_{\substack{d\le Z/y\\P^+(d)\le y}}
         g(\log d/\log y)\,(\Phi(Z/d,y)-1)
\tag{16}
\]
is its exact contribution; if \(Z/d=y\), the term is zero so the weak versus strict endpoint is harmless. Replacing \(\Phi-1\) by \(\Phi\) has total error at most \(\|g\|_\infty/y\), because the number of such \(d\) is at most \(Z/y\). On the region \(v_d=\log d/\log y\le U_y-1-\eta\), approximation (12) changes (16) into
\[
 \int_{[0,U_y-1-\eta]}g(v)\omega_B(U_y-v)\,dH_y(v)+o_\eta(1).
\tag{17}
\]
The error is \(o_\eta(1)\) times bounded harmonic mass on the compact support of \(g\), by (15). The omitted band \(U_y-1-\eta<v_d\le U_y-1\) contributes only \(O(\eta)+o(1)\) by the first bound in (12) and (15). For fixed \(\eta>0\) with \(U-1-\eta>0\), uniform continuity of \(\omega_B\) away from 1, convergence of the endpoint and (14)–(15) show that (17) tends to
\(\int_0^{U-1-\eta}g(v)\rho(v)\omega_B(U-v)\,dv\).
If needed, we can first cut a further arbitrarily small neighborhood of the moving endpoints and use (15) there. Let \(\eta\downarrow0\). This proves the density part in (2).

If \(U_y\to\infty\), the term \(m=1\) has no contribution to fixed compact tests in the logarithmic component scale: a fully smooth integer with log component at most fixed \(A\) satisfies \(n\le y^A= o(Z)\). In (16), all \(d\) in a fixed compact range \(v_d\le A\) have \(U_y-v_d\to\infty\) uniformly. Then (12) and \(\omega_B(u)\to e^{-\gamma}\), followed by (14), give the limit \(e^{-\gamma}\int g(v)\rho(v)\,dv\), with no restriction on \(y\) beyond divergence. There is no hidden upper restriction on \(Z/y\) in (12).

For both regimes the resulting probability measures are tight. A useful elementary bound, uniform also when \(U_y\to\infty\), is
\[
 \frac1Z\sum_{n\le Z}\log s_t(n)
 =\sum_{p\le y}\log p\sum_{j\ge1}\frac{\lfloor Z/p^j\rfloor}{Z}
 \le\sum_{p\le y}\frac{\log p}{p-1}\ll\log y.
\tag{18}
\]
We used the elementary prime weighted harmonic bound, which follows from Mertens or PNT. Markov gives a uniform tail \(O(1/A)\) for the normalized log component above \(A\). Therefore compact-test convergence implies weak probability convergence and shows the displayed limiting densities plus atoms have total mass one. In particular it is not necessary to import an independent normalization identity for the Dickman integral in the \(U=\infty\) case.

These arguments apply first to sampling \(n\le Z\). To use the dyadic long interval \((X,2X]\) with the same \(t=t(X)\), subtract the cumulative weighted averages at \(Z=X\) and \(Z=2X\), with factors \(1,2\) as appropriate to normalize by \(X\). Both have the same parameter limit \(U\) (including \(\infty\)) because \(\log(2X)-\log X=\log2\) and \(\log y\to\infty\). Thus the limits remain the same. The bound (18) likewise yields the same tightness on a dyadic block by a factor two. Replacing \(\log y\) by \(\log t\) changes the argument of compact continuous tests uniformly by \(o(1)\) on every fixed compact, with the uniformly small tails handled by (18). This completes the proof of the global dyadic law \(\nu_\alpha\) for \(0\le\alpha<1\).

## 4. Transferring the complete law to a typical short interval

For each fixed nonnegative integer \(j\), let
\[
 a_{j,t}(n)=e^{-j\,\log s_t(n)/\log t}.
\tag{19}
\]
This function is real, completely multiplicative and in \([0,1]\) for every \(n\), because \(s_t\) is completely multiplicative and positive. For example its value at a prime is \(p^{-j/\log t}\) if \(p<t\) and 1 otherwise. Both the function and the cutoff may vary with \(X\).

We use the actual Matomäki–Radziwiłł 2016 Theorem 1 [6], printed pp.1015–1016, in its uniform-in-function formulation. For \(2\le h\le X\) it bounds the difference between the \(h\)-short average of an arbitrary real multiplicative \([-1,1]\)-valued function and its \((X,2X]\)-average by \(\delta+C'\log\log h/\log h\) for all but
\[
 O\!\left(X\left[
 \frac{(\log h)^{1/3}}{\delta^2 h^{\delta/25}}+
 \frac1{\delta^2(\log X)^{1/50}}\right]\right)
\]
integers \(x\in[X,2X]\). In particular for any integer sequence \(h\to\infty\), \(h\le X\), and any such moving functions, the average difference tends to zero in probability (first fix \(\delta>0\), then let \(\delta\downarrow0\)). The endpoint convention \([x,x+h]\) in the theorem differs from the \(h\) integers \(x+1,\ldots,x+h\) here by one bounded term divided by \(h\), and the long interval convention also changes by at most \(O(1/X)\). We use no complex-valued generalization or conjectural prime correlations.

Apply this uniformly valid theorem with \(h=t(X)\), \(a_{j,t}\), individually for finitely many fixed \(j\). For \(0\le\alpha<1\), Section 3 proves convergence of their global dyadic averages to \(\int e^{-jv}\,d\nu_\alpha(v)\), since these are bounded continuous tests. Therefore
\[
 \int e^{-jv}\,d\nu_{x,t}^{\rm emp}(v)
                 \longrightarrow \int e^{-jv}\,d\nu_\alpha(v)
                        \quad\text{in probability}
\tag{20}
\]
for every fixed \(j\ge0\), and for any finite list simultaneously by a union bound.

Here is an explicit passage from (20) to weak convergence, so that no unsupported short-interval smooth-number statement is assumed. Map \(v\in[0,\infty)\) to \(z=e^{-v}\in(0,1]\) and take the pushforward of the empirical measure on the compact interval \([0,1]\). Equation (20) is convergence in probability of all fixed polynomial moments to those of the pushforward of \(\nu_\alpha\). By Weierstrass approximation, it implies for every continuous \(G:[0,1]\to\mathbb R\) convergence in probability of the corresponding integral: given a tolerance approximate \(G\) by one fixed polynomial, use the finite moment statement, and bound the two approximation errors by the uniform norm. The limiting probability measure has no mass at \(z=0\), because \(\nu_\alpha\) is a probability measure on finite \(v\). Consequently the empirical measures are tight in probability on the original half-line: choose a continuous cutoff in \(z\) which equals one near zero and has arbitrarily small limiting integral, then apply the just-proved convergence. Equivalently the direct expectation bound (18) with each row's \(n=x+i\le3X\) also gives such tightness by Markov. For a bounded continuous \(g\) in \(v\), multiply by a continuous cutoff at large \(v\); the resulting function is continuous in \(z\) with value zero at \(z=0\), so use the compact result and bound the removed tails. This proves convergence for every bounded continuous test as asserted in Theorem 1. If weak convergence in a metrized probability-measure space is desired, a countable convergence-determining family on compact intervals and the same tightness argument give it in probability; the individual test statement already supplies all our consequences.

For \(0\le\alpha<1\), the law \(\nu_\alpha\) in (2) has no atom at \(1\): its only possible atom is at \(U=1/\alpha>1\). Therefore the fraction of positions with \(V_i\ge1\) converges in probability to \(\nu_\alpha([1,\infty))\), by squeezing the indicator between continuous functions with margins tending to zero. For the upper bound in (10), choose fixed \(0<\varepsilon<1\); the same reasoning applies at \(1-\varepsilon\). Letting \(\varepsilon\downarrow0\) in (10) proves (5), including the \(\alpha=0\) case. Integrating the density in (2) from zero to one yields (6), as \(\rho(v)=1\) there. For \(\alpha>0\) the upper integration cutoff is \(\min(1,U-1)\), which becomes the lower cutoff \(\max(1,U-1)\) after substituting \(s=U-v\). At \(\alpha=0\) the integral is \(e^{-\gamma}\). On \(1/2\le\alpha<1\), \(U\in(1,2]\), so the integral is \(\int_1^U ds/s=\log U=-\log\alpha\). These computations also verify continuity at \(\alpha=0\) using \(\omega_B(v)\to e^{-\gamma}\), and at all other parameters by continuity of integrals with their finite moving endpoints.

## 5. The endpoint \(\alpha=1\), arbitrarily long intervals and the joint law

Suppose \(t\le X\) and \(\log t/\log X\to1\). A row \(n\in(X,3X+1]\) is not fully \(t\)-smooth only if divisible by a prime \(p\ge t\). The number of such integers in the whole range \(1\le n\le3X+1\) is
\[
 \le\sum_{t\le p\le3X+1}\frac{3X+1}{p}
       =o(X)
\tag{21}
\]
by Mertens's reciprocal sum, since \(\log\log(3X+1)-\log\log t\to0\), including endpoint terms \(p=t\) negligible. For uniformly sampled \(x\in(X,2X]\), each row position lies in the range in (21), and its probability of not being \(t\)-smooth is therefore \(o(1)\) uniformly in \(i\le t\). Hence by linearity of expectation and Markov, the fraction of rows not fully \(t\)-smooth is \(o(1)\) in probability. Every fully smooth row has \(s_t(x+i)=x+i\); all these values are distinct. Therefore the distinct fraction tends to 1. Moreover those rows satisfy \(\log s_t(x+i)/\log t=\log(x+i)/\log t\to1\) uniformly (in \(x,i\) on this range). This proves the empirical limit \(\delta_1\) separately, avoiding an illegitimate threshold-continuity argument at the atom.

If \(t>X\), every row lies in \(1\le n\le x+t\le3t+1\). Any non-fully-smooth row is \(n=p\), \(2p\), or \(3p\), where \(p\ge t\) is prime; taking the crude bound \(O(\pi(3t+1))=O(t/\log t)\) suffices. Even if an integer at a very small boundary endpoint requires a harmless bounded adjustment, all rows with \(p\ge t\) have quotient at most \(3+1/t\), hence integer at most 3 for \(t>1\). Thus the fraction of fully smooth rows tends to 1 uniformly in \(x\) and \(t>X\), giving distinct fraction 1 in the limit. In addition, for any fixed \(0<\eta<1\), at most \(t^{1-\eta}\) integers in the whole box satisfy \(x+i<t^{1-\eta}\); all other rows satisfy \(1-\eta\le \log(x+i)/\log t\le1+\log(3+1/t)/\log t\). As \(\eta\) is arbitrary this yields the empirical limit \(\delta_1\) uniformly. The continuity \(J(1)=1\) follows also from (6).

The arbitrary nonconvergent-parameter statement (7) is now a compactness consequence: if it failed along a deterministic sequence \(t(X)\to\infty\), take a subsequence with failure probability bounded away from zero and \(\min(1,\log t/\log X)\) converging in the compact interval \([0,1]\). If infinitely often \(t>X\), use that already-proved uniform case after passage to a subsequence. Otherwise pass to \(t\le X\) and use the parameter-convergent theorem. Continuity of \(J\) contradicts the failure. This precisely states the kind of uniformity proved, without claiming that a single exceptional set works for all lengths at once.

Finally (9) says the deterministic fraction of rows for which \(W_i\) differs substantially from \((1-V_i)_+\) tends to zero as \(t\to\infty\), uniformly in \(x\). The map \(v\mapsto(v,(1-v)_+)\) is continuous. For any bounded continuous test on the plane, restrict \(V_i\) to a large compact interval using the previously proved tightness in probability (or the uniform endpoint result); \(W_i\) is always in \([0,1]\). On that compact, uniform continuity of the test and (9) make the difference between its evaluation at \((V_i,W_i)\) and at \((V_i,(1-V_i)_+)\) negligible. The single-variable empirical weak convergence gives the latter limiting integral. This proves (8). The mass at zero in the induced \(W\)-law is exactly the mass \(\nu_\alpha([1,\infty))\), equal to \(J(\alpha)\) for \(\alpha<1\) and to one at \(\alpha=1\). We emphasize the distinction between this atom and actual singleton count rates given in Theorem 1.

## 6. Attribution and limitations

[1] P. Erdős and R. L. Graham, *Old and new problems and results in combinatorial number theory*, Monographies de L'Enseignement Mathématique 28 (1980), printed pp.91–92; actual live [Erdős problem 461](https://www.erdosproblems.com/461). The exact question is uniform over all intervals, and their reported lower bound is \(t/\log t\).

[2] Ege Öztaş (with disclosed Codex and Claude assistance), *Two uniform lower bounds for distinct smooth components in consecutive integers*, Dec.8, 2026, actual Palomar registry entry [PALOMAR-2026-12-08-000022](https://delphi.science/r/palomar/PALOMAR-2026-12-08-000022), with machine-checked claims \(f(n,t)\ge\lfloor\sqrt t\rfloor\) and \(f(n,t)\ge t^{1-\varepsilon}\) for sufficiently large \(t\) uniformly in \(n\). Its actual abstract explicitly leaves the linear bound open.

[3] Adam McKenna (with disclosed AI assistance), *Logarithmic gaps for distinct smooth components in short intervals*, Dec.27, 2026, aiXiv 2612.11489, DOI [10.5281/zenodo.25698270](https://doi.org/10.5281/zenodo.25698270), actual [61-page manuscript](https://aixiv.online/pdf/2612.11489). Theorem 1 and Corollary 3 constrain any normalized exceptional failure sequence and explicitly leave the unrestricted bound open (printed pp.1–4). Our typical-coordinate law does not assert that these exceptional intervals are impossible.

[4] W. D. Banks and I. E. Shparlinski, *Integers with a large smooth divisor*, Integers 7 (2007), #A17, actual [primary text](https://math.colgate.edu/~integers/h17/h17.pdf). Its Introduction and Theorem 1 already study the cumulative global largest-smooth-component distribution via partial convolutions of Dickman and Buchstab functions, with finer asymptotic terms in its stated range; Section 2 recalls the classical Dickman asymptotic. These global distribution antecedents are explicitly credited. We supply a direct weak-limit argument covering the needed moving cutoffs without the lower growth restriction from their particular second-order formula, not a first global convolution claim.

[5] Kai (Steve) Fan, *Numerically explicit estimates for the distribution of rough numbers*, Journal of Number Theory 260 (2024), 120–150, DOI [10.1016/j.jnt.2024.01.008](https://doi.org/10.1016/j.jnt.2024.01.008), actual [publisher-edition PDF on author site](https://stvfan.github.io/files/papers/Numerically%20explicit%20estimates%20for%20the%20distribution%20of%20rough%20numbers.pdf). Corollary 1.2 (printed p.124) is the all-\(w\ge y\ge2\) de Bruijn estimate (13), directly checked; its error is \(o(w/\log y)\) uniformly in \(w\). The classical Buchstab function properties are standard and explicitly imported.

[6] K. Matomäki and M. Radziwiłł, *Multiplicative functions in short intervals*, Annals of Mathematics 183 (2016), 1015–1056, [actual primary PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf), Theorem 1 on printed pp.1015–1016. It explicitly allows the multiplicative function, interval length and tolerance to vary uniformly, as used in (19)–(20). Its Corollary 6 concerns local counts of fully smooth numbers; we credit that antecedent while working with complete log-component distributions and distinct/multiplicity counts.

No result concerning joint largest prime factors of consecutive integers is needed. No claim is made that the global limiting density, the Dickman or Buchstab functions, or the short-interval multiplicative-function theorem is new. Our contribution is the sharp local empirical law, the exact typical distinct-fraction profile for the literal Erdős–Graham statistic, and the deterministic multiplicity relation with its local distribution. The source does not ask this typical asymptotic in place of the stronger uniform linear lower bound, and we do not claim the latter is settled.

Direct current searches for Problem 461, smooth-component distinct short consecutive blocks, the Dickman–Buchstab normal order, and multiplicities identified the original and [2–3] and the global largest smooth divisor literature, no matching typical all-scale fraction or local log-multiplicity law. The canonical own tree at 72cb5ab4909eb3b281b7527cb313e7c14fe63683 was independently screened by root for `SmoothComponent|DistinctSmooth|461|SmoothPart` with no exact match. Live registry snapshots on January 1, 2027 near 23:40 UTC (WRS 14,045 entries, AIRR 5,298 entries) returned zero matching aliases for the precise distinct-smooth-component/consecutive-block scope. Root and discovery independently reconstructed the complete 29,809-byte mathematical manuscript, including the uniform rough-number estimate, logarithmic harmonic smooth measure, moving multiplicative-function tests, exact deterministic threshold and multiplicity bins, and boundary scales. These are scoped internal checks, not external peer review or a priority claim.
A second independent cold reviewer (combinatorics lane) reconstructed the final 30,314-byte manuscript without mathematical changes, including the Dickman–Buchstab rough cutoff, moving multiplicative tests and large-window boundary cases; internal receipt HARD.

