# Fine laws for divisors equal to one modulo arbitrary growing integers

Research manuscript, January 1, 2027. Companion to the prime-modulus marked-minimum law [P]. Independent cold review requested.

## Abstract

Hall's 1992 solution of Erdős's 1979 divisor-congruence density question applies to all moduli and is prior. Our prime-modulus companion [P] describes a finer discrete first-rank and marked least-divisor process. We extend that entire fine law to every sequence of arbitrary growing integer moduli, including highly composite integers and unbounded two-primary torsion. The correct prime-rank center is \(\lfloor\log_2\varphi(d)\rfloor\) when counting only prime factors coprime to \(d\). For the ordinary prime-factor ordering there is an independent, explicitly identified shift \(\omega(\gcd(n,d))\). We also classify this shift's finite and diverging-mean limits. The proof handles varying bounded-integer torsion by a subexponential determinant bound over the full unit group, not by incorrectly replacing a composite-modulus residue group with a cyclic group. The early-prefix injectivity and Siegel–Walfisz transfer work uniformly in every modulus. All assertions use natural density at a fixed modulus followed by the modulus tending to infinity. No first claim about Hall's old threshold is made.

## 1. Statement

Let \(d\ge3\) be an integer modulus, \(M_d=\varphi(d)\), and write
\[
 J_d=\lfloor\log_2 M_d\rfloor,\qquad \theta_d=\log_2 M_d-J_d.
\]
For an integer \(n\), let \(p_r(n)\) denote its \(r\)-th distinct prime factor in increasing order, and \(p_r^*(n;d)\) its \(r\)-th distinct prime factor not dividing \(d\). An eligible divisor is a divisor \(a>1\) of \(n\) with \(a\equiv1\pmod d\); such a divisor is automatically coprime to \(d\). Denote by \(D_d(n)\) the least eligible divisor, by \(R_d^*(n)\) the first successful rank using the filtered prime order \(p_r^*\), and by \(R_d(n)\) the first successful rank using the ordinary prime order \(p_r\). Explicitly a rank is successful when an eligible divisor has all its prime factors among the primes through that rank. If none exists the rank and least divisor are infinite. Put
\[
 L_d^*(n)=\frac{\log D_d(n)}{\log p_{J_d}^*(n;d)},\qquad
 H_d(n)=\omega(\gcd(n,d)).
\]
Undefined prime denominators may be assigned \(+\infty\) in the corresponding quotient statistic; for each fixed \(d\) these exceptions have density zero. As with [P], for each fixed \(d\) we take the natural-density law, that is, first let \(X\to\infty\) for uniform \(1\le n\le X\). These exact laws are then studied as \(d\to\infty\).

Consider any sequence \(d\to\infty\) along which:
- \(\theta_d\to\theta\in[0,1]\);
- for each fixed prime \(p\), \(1_{\{p\mid d\}}\) is eventually constant, with limit \(1_{\{p\in I\}}\), where \(I\) is some fixed set of primes.

Every growing sequence has such a subsequence, by compactness and diagonal extraction; we do not assert every combination of parameters is arithmetically attainable. Take independent geometric valuations \(E_p\) with \(\Pr(E_p=a)=(1-1/p)p^{-a}\), and define
\[
 W_I=\prod_{\substack{p\notin I\\ E_p\ge2}}\frac{E_p+1}{2}.
\]
As in [P], this is a finite product almost surely, \(W_I\ge1\), and \(W_I\le W_\varnothing\) whose expectation is finite. Independently let \(V_j=e^{T_j}\), \(j\in\mathbb Z\), where \(T_0=0\) and the spacings \(T_j-T_{j-1}\) for all integer \(j\) are independent mean-one exponential variables. Conditional on \(V\), define the probability law
\[
 \nu_j=\mathcal L\left(V_j+\sum_{i<j}B_i V_i\,\middle|\, V\right)
\]
of fair independent Bernoulli variables \(B_i\). The series is finite almost surely as a sum of positive terms.

**Theorem 1.** Along any stated subsequence, the law of \((R_d^*-J_d,L_d^*)\) converges to a pair \((R_{\theta,I},L_{\theta,I})\) described exactly as follows. Conditional on \(W_I,V\), take independent Poisson point measures of positive marks indexed by \(j\in\mathbb Z\), with intensity
\[
 \lambda_j\nu_j,\qquad \lambda_j=W_I2^{j-1-\theta}.                 \tag{1}
\]
The first occupied index is \(R_{\theta,I}\) and the least of all marks is \(L_{\theta,I}\). In particular for \(j\in\mathbb Z,\ t>0\),
\[
 \Pr(R_{\theta,I}>j,L_{\theta,I}>t)
 =\mathbb E\exp\left(-W_I2^{j-\theta}
    -W_I\sum_{h>j}2^{h-1-\theta}\nu_h((0,t])\right).                \tag{2}
\]
Both statistics are finite, the latter strictly positive and continuously distributed. The same conclusion holds for the centered ordinary rank and compensated energy
\[
 \left(R_d-H_d-J_d,\ \frac{\log D_d}{\log p_{J_d+H_d}(n)}\right).   \tag{3}
\]
The marked process itself converges on every fixed finite rank window, counting each actual eligible divisor once, according to the independent conditional intensities (1).

Thus the prime-modulus result is not merely an analogy: the same exact fine law holds for all moduli, with the change from \(d-1\) to \(\varphi(d)\) and the explicit omission of prime-power correction factors at primes dividing the modulus. The group may have very large total 2-torsion; only its fixed-integer torsion compared to \(d\) matters for the proof.

**Theorem 2 (ordinary-rank correction).** Write
\[
 \mu_d=\sum_{p\mid d}\frac1p.
\]
The variable \(H_d\) is independent of the filtered pair and marked process under the fixed-\(d\) natural-density law, for every \(d\). If along the subsequence of Theorem 1 also \(\mu_d\to\mu<\infty\), then
\[
 H_d\ \Longrightarrow\
 H_{I,\mu}=\sum_{p\in I}C_p+\operatorname{Pois}\left(\mu-\sum_{p\in I}1/p\right), \tag{4}
\]
where the \(C_p\) are independent Bernoulli(\(1/p\)), the Poisson variable is independent of them, and this whole limit is independent of \((W_I,V)\) and of the resulting marked process. The series in (4) is finite almost surely, and the Poisson parameter is nonnegative. In this case the raw centered rank \(R_d-J_d\), jointly with the energy in (3), converges to \((R_{\theta,I}+H_{I,\mu},L_{\theta,I})\). If instead \(\mu_d\to\infty\), then
\[
 \left(\frac{H_d-\mu_d}{\sqrt{\mu_d}},\
        R_d-H_d-J_d,\
        \frac{\log D_d}{\log p_{J_d+H_d}(n)}\right)
 \Longrightarrow (N,R_{\theta,I},L_{\theta,I}),                   \tag{5}
\]
where \(N\) is standard normal independent of the last pair. In particular \((R_d-J_d-\mu_d)/\sqrt{\mu_d}\) is asymptotically standard normal. These statements identify the additional raw-rank correction even in sequences where arbitrarily many small primes divide \(d\).

## 2. Independent model and varying group size

For fixed \(d\) the same CRT truncation argument as [P, §2] identifies the natural-density law of all variables with the independent geometric valuations \(E_p\). Infinitely many eligible primes \(p\equiv1\pmod d\) are selected almost surely, by their divergent reciprocal sum and Borel–Cantelli, and infinitely many coprime primes are selected. To transfer a finite rank window or the global minimum law, truncate to finite primes with its required ranks present and an eligible divisor below the truncation; the good event has probability tending to one, and finite-coordinate CRT probabilities converge. The least eligible divisor below the cutoff and the first successful rank are determined there, because later primes are strictly larger. Thus the law exists for each fixed modulus in the natural-density sense. This argument does not require a uniform relationship between \(d\) and the integer-sampling range \(X\).

The filtered variables use only valuations at primes not dividing \(d\); the excluded count \(H_d\) uses only valuations at primes dividing \(d\), and is therefore exactly independent of the filtered tuple and indeed all functions of filtered prime data. We work in this independent model henceforth.

Use
\[
 G_d=(\mathbb Z/d\mathbb Z)^\times,\qquad M=|G_d|=\varphi(d).
\]
For every fixed positive integer \(t\) we have the elementary bounds
\[
 |G_d[t]|\le t^{\omega(d)+1},\qquad
 \omega(d)=o(\log d),\qquad \log M=(1+o(1))\log d.                 \tag{6}
\]
Indeed the CRT decomposes \(G_d\) into the unit groups of the prime-power factors. The group of units of an odd prime power is cyclic, and the group of units of a power of two is a product of at most two cyclic groups (the first two powers included). On each cyclic factor the number of solutions to \(tx=0\), written additively, is at most \(t\). There are at most \(\omega(d)+1\) cyclic factors. If there are \(m\) distinct prime divisors, \(d\ge (m+1)!\), for their increasing sequence has \(i\)-th prime at least \(i+1\). This gives \(m=o(\log d)\) as \(d\to\infty\). Finally \(M=d\prod_{p\mid d}(1-1/p)\ge d2^{-\omega(d)}\), and \(M\le d\), proving the last estimate. In particular the torsion bound for each fixed \(t\) is \(d^{o(1)}\), uniformly over every sequence of moduli.

It is important that (6) is a fixed-\(t\) bound; the full unit group need not be cyclic or have uniformly bounded 2-torsion. The proof never takes \(t\) growing with the modulus at fixed factorial-moment order.

## 3. Finite-group marked Poisson lemma with subexponential torsion

We state the only change required to [P, Lemma 3]. Let \(k=k(d)\ge c\log d\) for a fixed \(c>0\), take \(k\) independent uniform elements \(g_i\) of \(G_d\), and any deterministic set \(\mathcal T\subset G_d\) of size \(A>0\) with \(2^k A/M\le C\). For a deterministic weight function \(h:\{0,1\}^k\setminus\{0\}\to[0,1]\) one has, uniformly in \(\mathcal T,h\),
\[
 \mathbb E\prod_{a\ne0}
   (1-h(a)1_{\{\sum_i a_i g_i\in\mathcal T\}})
 =\exp\left(-\frac AM\sum_{a\ne0}h(a)\right)+o(1).                \tag{7}
\]
Here and only here we write the finite abelian group additively; no particular cyclic coordinates are chosen.

For clarity we prove the changed estimates and their uniformity. For any fixed \(r\), consider distinct nonzero binary columns \(a^{(1)},\ldots,a^{(r)}\). If their rational rank is \(s\), choose \(s\) independent columns and an invertible \(s\times s\) integer minor \(D\). Its absolute determinant depends only on \(r\) and is bounded by \(r^{r/2}\). Conditional on the other rows' independent labels, the \(s\) sums have distribution uniform on a translate of the image of \(D:G_d^s\to G_d^s\). The adjugate identity implies its kernel is contained in \(G_d[|\det D|]^s\). By (6) the maximum point mass is
\[
 \frac{|G_d[|\det D|]|^s}{M^s}\le d^{o_r(1)} M^{-s}.
\]
Thus the probability of all \(r\) events is bounded by
\[
 d^{o_r(1)}(A/M)^s.                                             \tag{8}
\]
The factor \((A/M)^s\) follows by requiring only the \(s\) independent sums to be in \(\mathcal T\); no factor \(A^r\) is inserted. This is why even an exponentially large prefix target set causes no additional error. For \(s<r\), the exact row-pattern count from [P, Lemma 3] is at most \(C_r(2^s-1)^k\): the row span meets the cube in at most \(2^s\) points by projection to \(s\) independent coordinate columns, and equality would force every remaining coordinate to be zero or a duplicate coordinate projection, violating the distinct nonzero-column condition. Hence the contribution is bounded by
\[
 C_r d^{o_r(1)} C^s(1-2^{-s})^k=o(1)
\]
uniformly, using \(k\ge c\log d\). For full-rank tuples missing some singleton row pattern the number is at most \(r(2^r-1)^k\); (8) with \(s=r\) gives the same vanishing estimate. Typical full-rank tuples contain all singleton rows, and their hit probability is exactly \((A/M)^r\), by conditioning on the other labels and using the selected identity-pattern rows. This latter fact is true in every abelian group. Repeated columns in an unrestricted sum of weights have negligible contribution after multiplication by \((A/M)^r\), at most \(C_r2^{(r-1)k}(A/M)^r=o(1)\). Thus all fixed weighted factorial sums equal the corresponding powers of \(\frac AM\sum h\) up to \(o(1)\), uniformly. Finite Bonferroni inequalities and the uniformly bounded exponential-series remainder prove (7), exactly as in [P]. This preserves arbitrary deterministic mark weights and finitely many disjoint classes, conditional on any independent environment. The proof does not claim uniformity in the moment order \(r\); it is fixed first, which suffices for Bonferroni truncation.

## 4. Prefix residue injectivity and exact power correction for arbitrary moduli

Fix \(\delta\in(0,1/20)\) and define
\[
 z=\exp(d^\delta),\quad z_0=d^{4\delta},\quad
 m=\prod_{\substack{p\le z\\p\nmid d}}p^{E_p},\quad
 m_0=\prod_{\substack{p\le z_0\\p\nmid d}}p^{E_p},\quad
 \omega=\omega(m),\quad A=\tau(m),\quad W_d=A/2^\omega.
\]
The exclusion of all primes dividing \(d\) ensures every divisor of \(m\) is a unit. It can only decrease the expectation bounds used for the early prefix. We detail the argument to ensure no cyclic-modulus assumption is hidden.

PNT partial summation gives \(\mathbb E\log m_0\le(4\delta+o(1))\log d\), and hence \(\Pr(m_0\ge d)\le4\delta+o(1)\). The probability that some prime \(p>z_0\) has \(E_p\ge2\) is \(O(z_0^{-1})\). On their complement, a residue collision between distinct divisors of \(m\) either cancels all common large prime factors leaving two distinct integers below \(d\), which cannot be congruent, or has a differing large prime \(p>z_0\) occurring once in just one divisor. Removing its factor leaves two divisors \(a,b\) of \(m_{-p}\), with prescribed residue \(p\equiv b/a\pmod d\). The quotient is a unit; (even though \(d\) need not be prime) the uniform elementary estimate in any residue is
\[
 \sum_{\substack{z_0<p\le z\\p\equiv c\bmod d}}1/p
 \le d^{-4\delta}+(1+\log z)/d.
\]
For any fixed \(p\), conditioning on \(E_p=0\) compares the law of \(m_{-p}\) to that of \(m\) with factor at most 2 for nonnegative expectations. Summing over differing primes and then both residual divisors yields, as in [P, Eq. (7)], the bound
\[
 2\mathbb E\tau(m)^2\,[d^{-4\delta}+(1+\log z)/d]
 \ll d^{3\delta}(d^{-4\delta}+d^{\delta-1})=o(1).
\]
Here the Euler product bound \(\mathbb E\tau(m)^2\ll(\log z)^3\) follows by deleting the excluded prime factors from the positive product of [P]. Explicitly the removal estimate is applied for each fixed prime before dropping the indicator \(E_p=0\); all subsequently enlarged sums have nonnegative terms, preserving the upper bound. No independence between different residual arrays is needed.

Therefore except on probability at most \(4\delta+o(1)\), the prefix divisor map into \(G_d\) is injective, and the target set \(\mathcal T=\{a^{-1}\bmod d:a\mid m\}\) has exactly \(A\) elements. Its only prefix divisor congruent to 1 is 1. Nonempty large subsets and their matching prefix divisor then count actual eligible divisors one-to-one, just as before.

We now check the random center. Because \(z>d\) for large \(d\), every prime dividing \(d\) is below \(z\). Mertens and (6) give
\[
 \mathbb E\omega=\log\log z+O(1)-\sum_{p\mid d}1/p
               =\delta\log d+o(\log d),\qquad
 \operatorname{Var}(\omega)\le\mathbb E\omega.
\]
The subtracted sum is at most \(\omega(d)/2=o(\log d)\). Thus \(\omega/\log d\to\delta\) in probability. Along the fixed-prime divisibility subsequence, almost surely
\[
 W_d=\prod_{\substack{p\le z,\ p\nmid d\\E_p\ge2}}\frac{E_p+1}{2}
       \longrightarrow W_I.                                    \tag{9}
\]
Indeed only finitely many primes have \(E_p\ge2\); eventually each is below \(z\) and its modulus-divisibility flag is the limiting one. This statement uses the same independent geometric array for all moduli and does not require that the set \(I\) be finite. We have the uniform integrable bound \(W_d\le W_\varnothing\).

Put \(k_0=J_d-\omega\). From (6) and the preceding concentration, \(k_0/\log d\to 1/\log2-\delta>0\) in probability. This is exactly the positive logarithmic growth needed in (7), with a fixed \(c>0\) on an event of probability \(1-o(1)\). In particular no large-order torsion bound is being compared to a rank that might stay bounded.

## 5. Prime coupling and full marked law

At primes \(p>z\), all factors are automatically coprime to \(d\). The probability any such selected prime has multiplicity greater than one is \(O(1/z)\). The log-log prime bins of [P, §4] are now taken in \([\delta\log d,C_1\log d]\) with mesh \((\log d)^{-3}\), for a fixed \(C_1>10+2/\log2\). For \(P\ge z\), \(d\le(\log P)^{1/\delta}\). The classical Siegel–Walfisz theorem for **all** integer moduli in this range gives uniformly over reduced \(a\bmod d\) the same reciprocal-prime-bin estimate
\[
 \sum_{\substack{P<p\le Q\\p\equiv a\bmod d}}\frac1p
 =\frac{\log\log Q-\log\log P}{M}
 +O_\delta((1+\sqrt{\log P})e^{-c_\delta\sqrt{\log P}}).
\]
There are at most \(d\) reduced residues and \(O((\log d)^4)\) bins, so the total error is \(o(1)\). Independent Bernoulli-to-Poisson approximation with error \(O(\sum_{p>z}p^{-2})\), then coupling Poisson means with the summed mean error, and deleting the negligible event of two points in the same bin, gives the independent uniform \(G_d\)-label and homogeneous rate-one process exact bin agreement with probability \(1-o(1)\). Positions have error at most the mesh. The entire future construction is independent of the prefix and of \(H_d\). These steps are identical to the explicit coupling in [P, §4]; the hypotheses just verified are the only group/modulus inputs.

For any fixed window \(-J\le j\le J\), the first \(k_0+J+1\) future points occur below the last bin with probability \(1-o(1)\), by their Poisson count and \(k_0\le J_d\). Center the positions at future rank \(k_0\) (filtered total rank \(J_d\)). The interarrival spacings are iid mean-one exponentials independent of the prefix, so the centered ratios \(v_i=\exp(U_{k_0+i}-U_{k_0})\) can be coupled to the corresponding restriction \(-k_0<i\le J+1\) of the two-sided \(V_i\) independent of the prefix. This is valid also for random \(k_0\) because \(k_0\) is prefix-measurable only. The omitted preceding positive sum tends to zero in probability. The actual log-prime ratios differ multiplicatively from \(v_i\) by \(e^{O((\log d)^{-3})}\), uniformly in the included indices, by bin agreement.

Exactly as in [P], the prefix logarithm is negligible compared with the logarithm of the central prime. Indeed \(\mathbb E\log m\ll\log z=d^\delta\). The Poisson waiting sum to future rank \(k_0\), positive logarithmic size by §4, is at least \(k_0/2\) with probability \(1-o(1)\); that makes \(\log p_{J_d}^*\ge d^{\delta+c_2}\) with high probability for some fixed \(c_2>0\). Hence \(\log m/\log p_{J_d}^*\to0\) in probability by Markov.

On the good prefix event, each eligible divisor in class \(j\) uses a large nonempty subset whose maximal index is \(k_0+j\). There are \(2^{k_0+j-1}\) such subsets, with all preceding bits free, and one matching prefix divisor if its uniform product residue lies in \(\mathcal T\). For marked Poisson convergence their conditional intensity parameter is exactly
\[
 (A/M)2^{k_0+j-1}=W_d2^{j-1-\theta_d}.                            \tag{10}
\]
The deterministic mark on the uniform subset cube is \(v_j+\sum_{-k_0<i<j} b_i v_i\); this converges in distribution conditional on the coupled environment to \(\nu_j\) by the positive omitted-tail bound. The true divisor energy differs uniformly in the cube by at most the mesh multiplicative error times the tight sum of weights, plus \(\log m/\log p_{J_d}^*=o_{\Pr}(1)\).

Apply (7) conditional on the prefix and coupled positions, with \(k=k_0+J\) and arbitrary bounded continuous test functions of these marks in the finitely many rank classes. On \(W_d\le K\), the normalization \(2^k A/M=W_d2^{J-\theta_d}\) is bounded, and the rank condition \(k\ge c\log d\) holds with high probability. Thus the Laplace functional converges uniformly on this cutoff to the product of the conditional Poisson Laplace functionals (10) with their Bernoulli-convolution mark laws. Let \(K\to\infty\), using \(W_d\le W_\varnothing\), and use (9) and the two-sided spacing convergence. The true energies can replace the deterministic marks by the uniform error bound, tight expected hit count \(2^kA/M\), and uniform continuity on bounded energy windows. Failure of prefix injectivity contributes at most \(O(\delta)\) to each bounded test, all other coupling errors are \(o(1)\) for fixed \(\delta\), and the limiting expression with \(W_I,V\) is independent of \(\delta\). Let \(\delta\downarrow0\) after \(d\to\infty\). The canonical observable, namely one atom for every actual eligible integer divisor in the finite filtered rank window, is independent of the cutoff \(z\); on the good event it coincides exactly with the subset process. This proves the asserted marked process convergence, including all overlap between multiple matching divisors outside the good event by its vanishing-probability bound.

The passage from a finite rank window to the global statistics is the same explicit argument as [P, §7]. The probability of an early hit below rank \(J_d-J\) is at most \(2^{-J}\mathbb EW_\varnothing+o(1)+O(\delta)\), since each nonempty future subset product is uniform and no prefix-only success occurs on the injectivity event. Let \(d\to\infty,\delta\downarrow0\) then \(J\to\infty\). A hit at larger rank than \(J_d+J\) cannot have energy at most \(t\) unless \(\log p_{J_d+J+1}^*/\log p_{J_d}^*\le t\), whose probability converges to \(\Pr(V_{J+1}\le t)\to0\). The limit process has the same early and late controls, because \(\lambda_j\) sums geometrically on the left and each \(\nu_j\) is supported on \([V_j,\infty)\). Each \(\nu_j\) has no atom, by conditioning on all but \(N\) positive independent Bernoulli weights and bounding a fixed sum's antichain size by Sperner, then sending \(N\to\infty\). Consequently finite-window convergence gives the required joint probabilities for all \(t>0\). The limit is a proper finite positive-minimum law: the total intensity diverges to the right, is summable on negative indices, and \(V_j\to\infty\) on the right. Conditional Poisson void probabilities prove (2), with its stated marginal and continuity consequences.

Finally, with probability tending to one in the iterated \(d\to\infty,\delta\downarrow0\) sense, the earliest eligible divisor requires a prime above \(z\) (prefix injectivity event), and the filtered central prime is above \(z\) (positive \(k_0\)). Every excluded prime \(p\mid d\) is below \(z\) and hence precedes both these ranks. Therefore on this event \(R_d=R_d^*+H_d\) and \(p_{J_d+H_d}=p_{J_d}^*\), exactly. This proves the transfer (3) by an error event of arbitrarily small limiting probability, completing Theorem 1. No comparison of unadjusted ordinary and filtered indices is assumed outside this event.

## 6. Exact excluded-prime shift and its independent limits

The exact distribution of the excluded count for fixed \(d\) is a sum of independent Bernoulli variables \(C_p=1_{\{E_p\ge1\}}\) at \(p\mid d\), of means \(1/p\). Its law is independent of the filtered variables, as shown in §2. We classify both cases of Theorem 2.

Suppose first \(\mu_d=\sum_{p\mid d}1/p\to\mu<\infty\). For any fixed real cutoff \(B\), along the divisibility subsequence the set of primes \(p\le B\) dividing \(d\) eventually equals \(I\cap[2,B]\). Fatou (or increasing finite sums) gives \(\sum_{p\in I}1/p\le\mu\). The small-prime part of \(H_d\) then has the exact law of \(\sum_{p\in I,p\le B}C_p\). The remaining independent sum over \(p>B,p\mid d\) is within total variation \(O(\sum_{p>B}p^{-2})=O(1/B)\) of a Poisson variable with mean \(\sum_{p>B,p\mid d}1/p\), by the same elementary Bernoulli-to-Poisson product approximation. For fixed \(B\) this mean tends to \(\mu-\sum_{p\in I,p\le B}1/p\). Let \(B\to\infty\); the small-prime sum converges almost surely to the finite \(\sum_{p\in I}C_p\), using its summable means, and the remaining Poisson mean converges to the nonnegative residual parameter in (4). This proves (4), including the limiting independence between its two components, since all finite-cutoff components are independent and their limiting laws form the indicated convolution. Its independence from the filtered process and auxiliaries follows from fixed-\(d\) exact independence and the product convergence of their joint marginal laws. In particular the limiting correction can be realized with fresh independent Bernoulli and Poisson variables, independent of \(W_I,V\); even in the natural geometric model, the fixed primes in \(I\) never enter \(W_I\).

Suppose instead \(\mu_d\to\infty\). Then
\[
 \operatorname{Var}(H_d)=\sum_{p\mid d}(1/p)(1-1/p)
                         =\mu_d+O(1).
\]
The independent centered Bernoulli summands have absolute value at most 1, and their total variance tends to infinity. Lindeberg's condition is therefore immediate: for each fixed positive \(\varepsilon\), all centered summands have size less than \(\varepsilon\sqrt{\operatorname{Var}(H_d)}\) eventually. The triangular-array CLT proves \((H_d-\mu_d)/\sqrt{\mu_d}\Longrightarrow N(0,1)\). Again exact independence for each modulus and convergence of marginals give joint product convergence with the filtered pair and marked process. The replacement by (3) alters them only on an event of probability tending to zero (as just proved), so joint convergence (5) follows. The final statement for the raw rank follows from tightness of \(R_d-H_d-J_d\) and \(\sqrt{\mu_d}\to\infty\). This proves Theorem 2.

The subsequential parameter conditions are complete for describing any growing sequence after extraction: the unit-group dyadic phases are compact in \([0,1]\), the prime divisor indicators have a pointwise convergent subsequence, and the nonnegative extended means \(\mu_d\) have a convergent subsequence in \([0,\infty]\). The statements describe the limits whenever these parameters converge, not an assertion that every formally admissible triple occurs. In particular the prime-modulus case has \(I=\varnothing\) and \(\mu=0\), recovering [P].

## References and exact relation to earlier work

[E] P. Erdős, *Some unconventional problems in number theory*, Astérisque **61** (1979), 73–82, printed p.81, actual scan https://www.numdam.org/item/AST_1979__61__73_0.pdf . The original all-modulus density threshold question is Erdős #697.

[H] R. R. Hall, *On some conjectures of Erdős in Astérisque, I*, J. Number Theory **42** (1992), 313–319, DOI 10.1016/0022-314X(92)90096-8. Publisher abstract directly verified its solution; full primary PDF was inaccessible at tested publisher routes, as disclosed in [P]. Handbook of Number Theory II, J. Sándor and B. Crstici, 2004, Ch.4 §12, pp.363–364, Eqs. (247)–(249), credits the prior threshold \(1/\log2\), Gaussian-scale residue coverage and moving-parameter work. We do not assert first priority for any such coarse threshold.

[P] Companion prime-modulus paper, *A discrete prime-rank law and a marked point process for divisors equal to one modulo a growing prime*, January 1, 2027. Immutable primary manuscript: https://github.com/blakestone-x/math/blob/cc8266be2a8bc412f5609094911ada0e3b5444ee/Number-Theory/ErdosHall-DivisorsOneModuloGrowingPrime-ExactPrimeRankAndMarkedMinimalDivisorLaw-697-20270101/paper.md. Its prime-model CRT/natural-density transfer, early-prefix injectivity proof, Siegel–Walfisz prime-bin coupling, marked Boolean moment argument, and global minimum truncation are credited throughout. This companion supplies the specific new all-modulus determinant-torsion extension, complete filtered modification and separate ordinary-rank correction law. The original [P] proof was only for cyclic units at prime moduli; it explicitly did not assert the current all-moduli statement.

The standard inputs are CRT, elementary structure theorem for unit groups of prime powers, Mertens/PNT, Siegel–Walfisz in every fixed logarithmic modulus range, elementary Bernoulli-to-Poisson approximation and the bounded triangular-array central limit theorem. Our previous general finite abelian group Poisson phase is cited in [P], but its all-group criterion is not used as a black box for the growing arbitrary target or growing unit-group torsion here. We supplied the relevant uniform determinant bound and absorbed its exact subexponential size at fixed moment order.

Current targeted search and raw catalogue review for the prime-modulus scope found Hall's prior solved threshold and moving parameter work, not the fine marked process. Fresh targeted current searches on the all-modulus fine rank, marked minimum, and excluded-prime correction yielded the old threshold and unrelated #768; live AIRR 5,252 records at 18:30 UTC and WRS 14,045 record aliases no matching scope. Root independently rechecked the full own tree at eb5c31656669bfc3b37b270164eb635f4e40481a (87,629 paths, 18:34 UTC); no matching DivisorsOneModulo path beyond unpublished candidates. Full primary Hall body remains unavailable; absolute first-priority wording is expressly excluded. Independent mathematical cold reviews documented below.


Final mathematical receipt: root, combinatorics and discovery each independently read and cold-reconstructed the complete 28,473-byte mathematical version. All returned HARD. In particular all checked the fixed-integer unit-group torsion d^{o_r(1)} and its exact relation to k≥c log d in the weighted factorial estimate, reduced-residue prefix injectivity/Siegel–Walfisz, W_I convergence, exact compensated rank and denominator, independence of excluded-prime valuations, finite Bernoulli–Poisson and divergent Gaussian correction regimes. The only changes since the mathematical freeze are editorial source/receipt updates and the forthcoming immutable parent pin. Hall's full primary PDF remains inaccessible; no claim of first solution of the solved original threshold is made.
