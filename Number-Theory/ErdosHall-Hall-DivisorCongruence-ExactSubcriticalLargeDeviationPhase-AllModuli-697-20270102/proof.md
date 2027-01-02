# Exact subcritical large-deviation rates for Hall's divisor congruence: one target versus simultaneous coverage

Blake Stone — January 2, 2027.

## Abstract

For a growing integer modulus \(m\), let \(A_m(Y)\) denote the natural density of integers having a nontrivial divisor below \(Y\) congruent to 1 modulo \(m\). Let \(B_m(Y)\) require every unit residue, and let \(B_m^{\rm top}(Y)\) require each unit residue to be represented by a squarefree divisor between \(Y^{(\log m)^{-22}}\) and \(Y\). We identify the exact logarithmic large-deviation rates below the classical Erdős–Hall threshold for all three events, unconditionally, uniformly across the choice of integer moduli. The one-target rate has a second transition at half the classical threshold, whereas the two simultaneous-coverage rates agree throughout. The proof uses the exact geometric valuation model, the exceptional-character-respecting conditional prime-residue coupling and finite-group coverage lemma of our preceding quantitative Gaussian paper, a Poisson-binomial large-deviation calculation, and high moments of the small-prime divisor count. The classical fixed-parameter threshold, its Gaussian window, and the group coverage mechanism are antecedents; the result here is the subcritical logarithmic rate, not a new qualitative threshold claim.

## 1. Definitions and theorem

Use natural logarithms. For every integer \(m\ge3\), write \(L=\log m\), \(M=\varphi(m)\), \(b=1/\log 2\). For \(Y>1\), set
\[
 \mathcal R_m(n,Y)=\{a\in(\mathbb Z/m\mathbb Z)^\times:
       d\mid n,\ 1<d<Y,\ d\equiv a\bmod m\text{ for some }d\}.
\]
Write \(A_m(Y)\) for the natural density of integers \(n\) with \(1\in\mathcal R_m(n,Y)\), \(B_m(Y)\) for the density with \(\mathcal R_m(n,Y)\) equal to the full unit group, and \(B_m^{\rm top}(Y)\) for the density with each unit residue represented by a squarefree \(d\mid n\) satisfying \(Y^{L^{-22}}<d<Y\). These events depend on finitely many divisibility conditions and are periodic for each fixed \(m,Y\); the limiting density in \(n\) is taken first.

Define
\[
 I_\alpha(s)=\alpha-s+s\log(s/\alpha),\quad s\ge0,
 \qquad I_\alpha(0)=\alpha.
\]

**Theorem.** Fix \(0<\alpha<b\), and put \(Y=\exp(m^\alpha)\). As \(m\to\infty\) through arbitrary integers,
\[
 -\frac{\log A_m(Y)}{\log m}\longrightarrow
 E(\alpha)=
 \begin{cases}
 1-\alpha,&0<\alpha\le b/2,\\
 I_\alpha(b),&b/2\le\alpha<b,
 \end{cases}                                                  \tag{1}
\]
where either expression agrees at \(b/2\). In contrast,
\[
 -\frac{\log B_m(Y)}{\log m},\quad
 -\frac{\log B_m^{\rm top}(Y)}{\log m}
 \longrightarrow I_\alpha(b).                                \tag{2}
\]
All probabilities are strictly positive for sufficiently large \(m\). In particular, simultaneous coverage and its high-squarefree strengthening have the same logarithmic rate, and below \(b/2\) that rate is strictly greater than the one-target rate. These are logarithmic equivalents, not assertions of a multiplicative asymptotic or a finite-sampling uniform density estimate.

Historically Hall [H, 1992, printed p.314 Eq.(4)] asks for the critical moving-parameter distribution in \(\alpha=b+\lambda/\sqrt{\log m}\); the exact fixed-parameter threshold predates this paper. Erdős–Hall [EH, 1976] proves a related Gaussian coverage theorem for finite random integer sampling and supplies the index-two character and iterative random-translate group method. Our preceding paper [G] proves a uniform rate for the fixed-modulus natural-density Gaussian transition and high-size squarefree coverage, explicitly crediting that antecedent as well as the qualitative one-target Gaussian consequence of the earlier fine prime-rank law [R]. This paper establishes the exponentially small subcritical probabilities on the \(\log m\) scale. It does not claim priority for those earlier results.

## 2. Exact model and imported coupling

Let \((V_p)\) be independent geometric variables over primes, \(\Pr(V_p=j)=(1-1/p)p^{-j}\). For each \(m,Y\), the events defining the three densities have exactly their probabilities in this model, by CRT. Prime \(p\) is selected if \(V_p\ge1\), independently with probability \(1/p\).

Put \(z=\exp(L^4)\). Fix a large constant \(C\) to be chosen depending on \(\alpha\) and the required error exponent, and let
\[
 W=Y^{1/(2CL)},\qquad W_0=W^{L^{-20}}.
\]
For sufficiently large \(m\), \(m<z<W_0<W<Y\). Let \(K_+\) count selected primes \(z<p\le Y\), \(K_-\) those in \(z<p\le W_0\), and \(K_T\) those in \(W_0<p\le W\). These count distinct primes. By Mertens,
\[
 \mathbb E K_+=\alpha L-4\log L+o(1),\quad
 \mathbb E K_-=\alpha L-25\log L-\log(2C)+o(1),\quad
 \mathbb E K_T=20\log L+o(1).                                 \tag{3}
\]
Counts on disjoint ranges are independent; in particular
\(\Pr(K_T\ge1)=1-o(1)\). The probability that any \(p>z\) has \(V_p\ge2\) is \(O(z^{-1})=\exp(-L^4+O(1))\).

We will use two results from [G], stated here with their estimates before polynomial weakening. For either range \(z<p\le U\), \(U=Y\) or \(W_0\), conditional on its selection count \(K=k\le CL\), randomly order the selected primes. Their residue tuple is within total variation \(\exp(-cL^2)\), with \(c>0\) for all sufficiently large \(m\), of iid labels on the full unit group \(G_m\) of the following form:
\[
 \Pr(g=a)=(1-\lambda\chi(a))/M,\quad 0\le\lambda\le1,           \tag{4}
\]
where \(\chi\) is a nontrivial real character when its exceptional term occurs, and otherwise the law is uniform. Its proof in [G, §2.1] uses the exact conditional iid odds \(1/(p-1)\) conditioned on distinctness (collision \(O(L/z)\)); the effective prime progression estimate [MV, Thm.11.16 and Cor.11.17] for \(m\le \exp(2c'\sqrt{\log u})\), retaining the exceptional term \(-\chi(a)u^\beta/(M\beta)\); and partial summation, with one-class error \(O(\exp(-c''L^2))\). Here \(\log\log U=\alpha L+O(\log L)\), so the harmonic normalizer remains \(\asymp L\) exactly as required by that proof. In particular its error is superpolynomial in \(m^{-1}\), not merely \(o(1)\). This scope extension does not use ordinary Siegel–Walfisz in an invalid modulus range.

Second, [G, Lemma 2] proves for these iid labels that each nonempty subset product has probability at most \(2/M\) of matching any target. Furthermore, if \(k\ge \log_2 M+C_2\log L\), the entire group is represented by their subset products, allowing the empty product, with probability \(1-O(L^{-3})\), uniformly in \(\lambda,\chi\) and the group. The second assertion uses the sign-conditioned kernel, pairwise independence of distinct nonempty subset products on their respective cosets (a unimodular two-column minor), and a short sequence of independent random translates to reduce missing fractions within both cosets. This finite-group argument is independent of which prime interval supplies the labels. Its qualitative mechanism is credited in [G] to [EH,H].

Finally \(\log M=L+o(L)\), for example by Mertens' prime product as in [G, Eq.(8)].

## 3. A one-target lower bound uniform in the character bias

For the identity target, still under (4), condition on every label's character sign, if the exceptional character occurs. The independent labels have uniform kernel components. At least \(2^{k-1}-1\) nonempty subsets have positive parity: if at least one sign is negative, exactly half of all subsets have positive parity, and if all signs are positive, all subsets do. In the uniform case all nonempty subsets qualify. Write \(N\) for the count of these nonempty subsets whose product is the group identity. When \(k\ge2\), its conditional mean is at least \(2^{k-1}/M\) and at most \(2^{k+1}/M\). Indeed in the exceptional case each qualifying subset has probability \(2/M\), and \(2^{k-1}-1\ge2^{k-2}\). In the uniform case each has probability \(1/M\). For any two distinct qualifying nonempty subsets the two products are conditionally independent: two distinct nonzero binary membership rows have a determinant-\(\pm1\) two-column minor, so fixing other independent uniform kernel labels leaves a bijection onto two uniform kernel components. Thus
\(\mathbb E(N^2\mid\text{signs})\le \mu+\mu^2\) for conditional mean \(\mu\). Cauchy–Schwarz gives
\[
 \Pr(N>0\mid\text{signs})\ge \mu/(1+\mu)
            \ge c_0\min(1,2^k/M),\quad k\ge2.                \tag{5}
\]
This estimate also holds unconditionally, with absolute \(c_0>0\). In view of §2, actual distinct selected prime labels conditional on \(2\le k\le CL\) have the same lower estimate minus \(\exp(-cL^2)\). This latter error is negligible relative to the right side even if \(k=2\).

## 4. The count large-deviation input

For either \(K=K_+\) or \(K_-\), for each fixed real \(t\), independence and (3) yield
\[
 \frac1L\log\mathbb E e^{tK}
 =\frac1L\sum_{z<p\le U}\log(1+(e^t-1)/p)
 \longrightarrow\alpha(e^t-1).                              \tag{6}
\]
The quadratic Taylor error is \(O_t(z^{-1})\). For completeness the exact consequences used below are derived directly, avoiding any lattice-local asymptotic.

For \(s>0\), exponential tilt \(t=\log(s/\alpha)\) changes each independent Bernoulli probability \(1/p\) to \(e^t/(p-1+e^t)\). Its new mean is \(sL+O_t(\log L)\) and variance \(O_t(L)\), from (3). Consequently under that law \(K/L\to s\) in probability. Reversing the likelihood ratio on \(|K/L-s|<\delta\) gives
\[
 \liminf_{m\to\infty}\frac1L\log\Pr(|K/L-s|<\delta)
 \ge-I_\alpha(s)-|t|\delta.                                  \tag{7}
\]
For the upper bound on a small closed interval centered at \(s>0\), Markov with the same \(t\) gives
\[
 \limsup_{m\to\infty}\frac1L\log\Pr(|K/L-s|\le\delta)
 \le-I_\alpha(s)+|t|\delta.                                  \tag{8}
\]
At \(s=0\) use any \(t<0\), bounding \(\Pr(K/L\le\delta)\) by \(\exp(L[\alpha(e^t-1)-t\delta+o(1)])\); first let \(\delta\downarrow0\) then \(t\downarrow-\infty\). At the far right, for any desired finite error exponent \(D\), choose \(C\) so large that \(\Pr(K_+>CL)\le m^{-D}\) for all sufficiently large \(m\), from (6) at \(t=1\). This choice is consistent with (3) for \(K_-\).

It follows by covering the compact interval \([0,C]\) with finitely many such neighborhoods, and by (7) for the lower bound, that for any continuous nonnegative function \(h\) on \([0,\infty)\),
\[
 \frac1L\log\mathbb E[e^{-L h(K/L)};\ K\le CL]
 \longrightarrow-\inf_{0\le s\le C}
                    [I_\alpha(s)+h(s)]                      \tag{9}
\]
when the infimum has a positive interior minimizer (the stated case suffices here). For precision, at each \(s>0\) choose a neighborhood small enough that both \(|t|\delta\) and the oscillation of \(h\) are below any fixed \(\varepsilon>0\); at zero choose negative \(t\) large enough and then a small neighborhood, using continuity. Compactness provides a finite cover, giving the upper bound at error \(2\varepsilon\). For the lower bound take the minimizer and use (7) in a neighborhood contained in \((0,C)\), then shrink it. The same estimates also show, for fixed \(s>\alpha\),
\[
 \lim_{m\to\infty}-L^{-1}\log\Pr(K/L\ge s)=I_\alpha(s),          \tag{10}
\]
by upper Markov at \(t=\log(s/\alpha)>0\) and lower (7) at centers just above \(s\).

## 5. Small primes do not change the rate

Define \(S=\prod_{p\le z}p^{V_p}\), independent of the entire selection above \(z\). Let \(\tau(S)=\prod_{p\le z}(1+V_p)\). For every fixed positive integer \(r\),
\[
 \mathbb E\tau(S)^r
 =\prod_{p\le z}(1-1/p)\sum_{j\ge0}(1+j)^r p^{-j}
 \le \exp(C_r\sum_{p\le z}1/p)=L^{O_r(1)}.                   \tag{11}
\]
The Euler-factor inequality follows from
\((1-1/p)\sum_{j\ge0}(1+j)^r p^{-j}\le 1+C_r/p\), since the series \(\sum_{j\ge1}(1+j)^r 2^{-(j-1)}\) converges. Mertens then applies. Given \(\varepsilon>0\) and any desired \(D\), choose fixed \(r>(D+1)/\varepsilon\). Markov gives
\[
 \Pr(\tau(S)>m^\varepsilon)=O(m^{-D}).                        \tag{12}
\]

Similarly
\[
 \mathbb E e^{\log S/\log z}
  =\prod_{p\le z}\frac{1-1/p}{1-p^{-1+1/\log z}}\ll1.         \tag{13}
\]
Indeed for sufficiently large \(z\), put \(a=1/\log z\); the logarithm of the factor is \(\sum_{j\ge1}(p^{aj}-1)/(jp^j)\). The \(j=1\) sum is bounded by \(e a\sum_{p\le z}\log p/p=O(1)\); here \(p^a\le e\) and the usual Mertens estimate \(\sum_{p\le z}\log p/p=O(\log z)\) suffices. For \(j\ge2\), \(a\le1/4\), so \(p^{-j(1-a)}\le p^{-3j/4}\), and the double sum is bounded by a convergent series independent of \(z\). Therefore
\[
 \Pr(\log S>m^\varepsilon)
 \ll\exp(-m^\varepsilon/L^4),                               \tag{14}
\]
which is \(O(m^{-D})\) for every fixed \(D\). On the good event \(\log S\le m^\varepsilon\), a small-only nontrivial identity divisor must be \(d=jm+1\), \(j\ge1\), \(d\le \exp(m^\varepsilon)\). In the independent model the exact probability that \(d\mid S\) is \(1/d\) if all its prime factors are at most \(z\), and zero otherwise. Dropping the smoothness restriction and using the union bound,
\[
 \Pr(\exists d\mid S,\ d>1,\ d\equiv1\bmod m)
 \ll m^{-1+\varepsilon}+O(m^{-D}).                           \tag{15}
\]
For the explicit sum, \(\sum_{1\le j\le e^{m^\varepsilon}/m}(jm+1)^{-1}\le m^{-1}(1+m^\varepsilon)\). These estimates avoid a merely logarithmically small exceptional probability, which would swamp the subcritical rate.

## 6. Proof of the first rate

For an upper bound, discard the events in (12), (14), \(K_+>CL\), and the existence of a repeated selected prime above \(z\), all with probability \(O(m^{-D})\). Separately bound the small-only identity possibility by (15). Every remaining candidate divisor has a nonempty subset of the \(K_+\) distinct large primes, multiplied by a divisor of \(S\). Conditional on \(S\) and \(K_+=k\le CL\), the large-prime tuple is independent of \(S\) and satisfies §2. The probability of at least one identity among these candidates is at most \(\min(1,2\tau(S)2^k/M)+\exp(-cL^2)\). Nonunit divisors of \(S\) cannot contribute and may be included in the count as an upper bound. The tuple TV error is added **once after the union**, not once per target. Size restrictions can only reduce this probability. Consequently
\[
 A_m(Y)\le O(m^{-1+\varepsilon})+O(m^{-D})
          +\mathbb E\min(1,2m^\varepsilon2^{K_+}/M).          \tag{16}
\]
The \(O(m^{-D})\) includes the superpolynomial coupling error; choose \(D\) larger than 3 and enlarge \(C\) as necessary. Since \(\log M=L+o(L)\), the last expectation, restricted to \(K_+\le CL\), is bounded by
\[
 \exp(o(L))\,\mathbb E
       \exp[-L(1-\varepsilon-(K_+/L)\log2)_+].
\]
Apply (9); the omitted tail has probability \(O(m^{-D})\). The function \(x\mapsto x_+\) is 1-Lipschitz, so the infimum for \(\varepsilon>0\) differs by at most \(\varepsilon\) from
\[
 J=\inf_{s\ge0}\left[I_\alpha(s)+(1-s\log2)_+\right].          \tag{17}
\]
It follows that \(\liminf -\log A_m(Y)/L\ge\min(1,J)\) by letting \(\varepsilon\downarrow0\). In fact \(J<1\): evaluate at \(s=\alpha<b\), giving \(1-\alpha\log2<1\). Thus the lower bound on the rate is \(J\).

For the reverse bound choose \(s>0\) to minimize (17), so \(s<C\) for our large fixed \(C\). Choose \(0<\delta<\min(s,C-s)\). Conditional on \(K_-=k\) in \(|k/L-s|<\delta\), (5) gives probability at least \(c_0\min(1,2^k/M)-\exp(-cL^2)\) of a nonempty identity product from distinct primes \(z<p\le W_0\). Every such product is \(>1\), divides the sampled integer, is squarefree, and is strictly below \(Y\) because
\[
 W_0^k\le W^{CL}=Y^{1/2}.
\]
Here repetition elsewhere does not matter. The conditional success bound is at least \(\exp(-L[(1-s\log2)_++\delta\log2+o(1)])\) times a positive constant; the superpolynomial coupling error is negligible relative to that bound. Multiply by (7) for \(K_-\) and let \(\delta\downarrow0\). This proves \(\limsup-\log A_m(Y)/L\le J\).

It remains to evaluate (17). On \(s\ge b\), \(I_\alpha\) is strictly increasing because \(\alpha<b\), so its minimum is \(I_\alpha(b)\). On \(0<s<b\) the derivative of \(I_\alpha(s)+1-s\log2\) is \(\log(s/(2\alpha))\), giving the unique minimum \(s=\min(2\alpha,b)\) on \([0,b]\). If \(2\alpha\le b\), evaluation is \(1-\alpha\), since \(I_\alpha(2\alpha)=2\alpha\log2-\alpha\). Otherwise the value is \(I_\alpha(b)\). At equality they coincide. This proves (1).

## 7. Proof of both simultaneous coverage rates

For an upper bound on \(B_m(Y)\), again discard the small-prime divisor-count exception \(\tau(S)>m^\varepsilon\) and all \(p>z\) repeated valuations. Each unit residue represented by a divisor below \(Y\) must come from a divisor of \(S\) and a subset of the \(K_+\) large primes. So full coverage forces
\[
 M\le\tau(S)2^{K_+}\le m^\varepsilon2^{K_+}.
\]
This counts even the empty product and all size-ineligible candidates, harmless for an upper bound. Thus \(K_+/L\ge b(1-\varepsilon)+o(1)\). Choose \(\varepsilon>0\) sufficiently small that this lower endpoint exceeds \(\alpha\). By (10) and (12), then letting \(\varepsilon\downarrow0\),
\[
 \liminf -L^{-1}\log B_m(Y)\ge I_\alpha(b).                    \tag{18}
\]

For the lower bound on \(B_m^{\rm top}(Y)\), take any \(s>b\) with \(s<C\), and \(0<\delta<\min(s-b,C-s)\). Conditional on \(K_-=k\) in \(|k/L-s|<\delta\), for large \(m\) we have \(k\ge\log_2 M+C_2\log L\), since \(s-\delta>b\). By §2 the actual large-prime subset products, including the empty product, cover all unit classes with conditional probability \(1-O(L^{-3})-\exp(-cL^2)\). Independently, \(K_T\ge1\) has probability \(1-o(1)\). Select one prime \(p_T\) in that upper range whenever it exists. For each target unit choose a lower-range subset whose product equals that target divided by \(p_T\) modulo \(m\), then multiply that product by \(p_T\). Each resulting divisor is squarefree and has size bounded by
\[
 p_T>W_0=Y^{1/(2CL^{21})}>Y^{L^{-22}},
 \qquad p_T W_0^{k}\le W^{CL+1}<Y,
\]
for \(L>2C\), with the last strict bound following from \((CL+1)/(2CL)<1\). Products represent all unit residues, including identity. This construction does not require any exceptional unconditioned tail subtraction: its conditional success probability tends to one uniformly over the rare count range, and the upper-prime event is independent of the lower range. By (7),
\[
 \limsup -L^{-1}\log B_m^{\rm top}(Y)
 \le I_\alpha(s)+|\log(s/\alpha)|\delta.
\]
Shrink \(\delta\) and then let \(s\downarrow b\). Since \(B_m^{\rm top}(Y)\le B_m(Y)\le A_m(Y)\), this and (18) prove (2), and give positivity for all sufficiently large \(m\). The strict inequality of the two rates for \(\alpha<b/2\) follows from strict convexity on the interval in §6, since its unique interior minimizer \(2\alpha<b\) has strictly smaller objective than \(s=b\). 

## 8. Scope and sources

[H] R. R. Hall, *On some conjectures of Erdős in Astérisque, I*, Journal of Number Theory 42 (1992), 313–319, DOI 10.1016/0022-314X(92)90096-8. Actual official article OCR, especially printed p.314 Eq.(4) and §3 pp.317–318: https://www.sciencedirect.com/science/article/pii/0022314X92900968. The fixed-threshold and moving critical-window question are antecedents.

[EH] P. Erdős and R. R. Hall, *Proof of a conjecture about the distribution of divisors of integers in residue classes*, Mathematical Proceedings of the Cambridge Philosophical Society 79 (1976), 281–287, DOI 10.1017/S0305004100052270, especially pp.281–286, including the exceptional-character and finite-group coverage argument: https://citeseerx.ist.psu.edu/document?doi=d5fd59ee1c76795a0a924399f698010ae13a806a&repid=rep1&type=pdf. Not an antecedent for the exact theorem asserted here as far as our scoped source check establishes; its qualitative group and Gaussian ingredients are expressly credited.

[MV] H. L. Montgomery and R. C. Vaughan, Multiplicative Number Theory I, Theorem 11.16, (11.23)–(11.24), Corollary 11.17, actual author PDF p.378: https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf#page=21. This is the classical effective progression estimate imported through [G].

[G] B. Stone, Hall's divisor-congruence critical window: uniform Gaussian rate and simultaneous high-size coverage of every unit residue, January 2, 2027, §2.1 and Lemma 2. Immutable https://github.com/blakestone-x/math/blob/daf6836e229d28f5a90136993c4e0e85cda068bd/Number-Theory/ErdosHall-Renyi-DivisorCongruence-CriticalGaussianWindow-UniformAllUnitHighSizeCoverage-697-20270102/proof.md. The present theorem depends on its exact effective tuple coupling and group lemma; the probabilistic rates proved here are not consequences merely of its Gaussian approximation.

[R] B. Stone, Erdős–Hall divisors one modulo all growing moduli, exact prime-rank marked minimum and excluded-prime shift law, January 1, 2027. Immutable https://github.com/blakestone-x/math/blob/e2cc47df550a4ad8b80b28cab802c57bcc40c67c/Number-Theory/ErdosHall-DivisorsOneModuloAllGrowingModuli-ExactPrimeRankMarkedMinimumAndExcludedPrimeShiftLaw-697-20270101/paper.md. Its tight positive fine scale implies the qualitative one-target critical Gaussian law, not an exponentially small lower-tail asymptotic by itself.

The rate theorem assumes neither GRH nor a bound excluding exceptional real zeros. Its limits range over arbitrary integer moduli, but always after taking the natural density in the sampled integer. No multiplicative constants, polynomial prefactors, finite-sample quantitative uniformity in that integer, or above-threshold failure rates are claimed. No first qualitative threshold, first Gaussian law, or first finite-group amplifier is claimed.

Scoped prior gate: current targeted direct search found Hall's original publisher record and no matching exact rates; fresh January 2, 2027 09:50 UTC HTTP-200 registry screen (WRS 14,045 titles, AIRR 5,369 records, broad divisor/congruence/residue/modulus and Hall/prime aliases) found no matching result. Nearest WRS-P009034, Zixuan He, *Coprime submultiplicativity for distinct-divisor residue coverings*, actual PDF pp.1–2 directly read, proves a deterministic McNew–Setty conjecture about unions of classes modulo divisors of a fixed modulus, not these probabilities. Own canonical broad Hall deviation/subcritical gate clear, preceding [G,R] explicitly credited. Root, comb, and discovery independently cold-reconstructed the 21,315-byte mathematical freeze and returned HARD. All three checked the exceptional-character uniform identity lower bound, high-moment small-prime removal, tilted count LDP, and conditional full coverage with independent reserved prime. These are internal proof checks, not external peer review.
