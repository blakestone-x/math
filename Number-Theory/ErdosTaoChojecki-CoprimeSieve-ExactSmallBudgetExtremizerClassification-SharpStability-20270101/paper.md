# All asymptotic extremizers of Erdős's small-budget coprime sieve: a sharp stability theorem

Blake Stone — January 1, 2027

## Abstract

Erdős's 1973 problem asks which pairwise coprime moduli with bounded reciprocal sum minimize the proportion of integers up to a cutoff that avoid every modulus. Tao's 2026 theorem establishes the exact asymptotic value for every fixed budget, extending the earlier prime-tail and small-budget results. We classify **all** asymptotically minimizing sequences in the overlap-free range \(0<C\le\log2\), including the critical endpoint and a distinction between the original strict budget and its modern closed version. Except for the single-modulus possibility when the budget equals an integer reciprocal (permitted only for the closed budget), each near-minimizer is close in reciprocal mass to an arbitrary set of primes above the square root. Its mass saturates the budget. Quantitatively the closeness is bounded by a constant times the square root of the deficit, up to \(O(1/\log N)\); the square-root exponent is optimal. At the critical budget the prime tail is rigid, whereas below it all logarithmic profiles dominated by \(dt/t\) on \([1/2,1]\) and of the prescribed mass occur. The key estimate turns a union-bound deficit into a uniform pair-overlap bound by the exact three-term Bonferroni inequality and a conditional floor inequality. This is a structural complement to the known asymptotic-value result, not a determination of the exact finite-cutoff optimizer.

## 1. Statements and historical scope

For an integer \(N\ge3\), let \(A\subseteq\{2,\dots,N\}\) be pairwise coprime. Define
\[
 \mu(A)=\sum_{a\in A}1/a,\qquad
 \sigma_N(A)=\frac1N\#\{m\in\{1,\dots,N\}:a\nmid m\text{ for all }a\in A\}.
\]
Fix \(0<C\le\log2\). The closed budget is \(\mu(A)\le C\), the strict budget \(\mu(A)<C\). Put
\[
 D= \sigma_N(A)-(1-C)\ge0,\qquad
 T_N=\{p\text{ prime}:\sqrt N<p\le N\},\qquad P_N=A\cap T_N.
\]
For two sets let \(d_\mu(A,B)=\mu(A\triangle B)\), the harmonic mass of the symmetric difference.

**Theorem 1 (quantitative dichotomy).** For each such fixed \(C\), there are constants \(K_C,N_C,d_C>0\) such that for every \(N\ge N_C\) and every admissible set for the closed budget:

* either
\[
 d_\mu(A,P_N)\le K_C\left(\sqrt D+\frac1{\log N}\right),\qquad
 0\le C-\mu(P_N)\le K_C\left(\sqrt D+\frac1{\log N}\right);       \tag{1}
\]
* or \(D<d_C\), \(C=1/q\) for an integer \(q\ge2\), \(q\in A\), and
\[
 d_\mu(A,\{q\})\le K_C\left(D+\frac1{\log N}\right).              \tag{2}
\]

The second alternative cannot occur for the strict budget, because \(q\in A\) and \(1/q=C\) are incompatible with strict inequality. In particular at the critical budget \(C=\log2\) every admissible set satisfies
\[
 d_\mu(A,T_N)\le K\left(\sqrt D+\frac1{\log N}\right).            \tag{3}
\]
Here \(\log2\) is not the reciprocal of an integer, since \(1/2<\log2<1\).

**Theorem 2 (complete asymptotic classification).** Consider any sequence of admissible sets \(A_N\) under the closed budget. Then \(\sigma_N(A_N)=1-C+o(1)\) if and only if for each \(N\) one can choose one of the following two descriptions so that its stated harmonic errors tend to zero:

(a) \(d_\mu(A_N,P_N)=o(1)\) and \(\mu(P_N)=C+o(1)\).

(b) \(C=1/q\) for an integer \(q\ge2\) and \(d_\mu(A_N,\{q\})=o(1)\).

One may alternate between the two branches. In the closed-budget branch (b), for all sufficiently large \(N\) in that branch the set is exactly \(\{q\}\), not merely close: omission of \(q\) costs at least \(1/q\) in the distance, and after including \(q\) no positive mass remains under the budget. For the original strict budget only branch (a) is possible. The minimum value \(1-C+o(1)\) is known and not claimed here as new.

Every possible weak limit, in branch (a), of the finite positive measures
\[
 \nu_N=\sum_{p\in P_N}\frac1p\,\delta_{\log p/\log N}
\]
is precisely a measure \(\nu\) on \([1/2,1]\) with mass \(C\) and \(0\le\nu\le dt/t\). Conversely every such measure occurs along an admissible prime-only sequence with deficit tending to zero, even under the strict budget. Thus for \(C=\log2\) this profile is unique, but for \(0<C<\log2\) there is genuine continuum nonuniqueness.

**Theorem 3 (sharpness).** For each fixed \(0<C\le\log2\), and all sufficiently small fixed \(\varepsilon>0\), there are admissible prime-only sequences, even under the strict budget, with
\[
 \lim_{N\to\infty}D=\varepsilon^2/2,\qquad
 \lim_{N\to\infty}d_\mu(A_N,P_N)=\varepsilon .                   \tag{4}
\]
Their distances to any singleton \(\{q\}\) with \(1/q=C\) tend to \(2C\). In (1), and also in (3), no bound of order \(D^\alpha+o_N(1)\) with \(\alpha>1/2\) can hold uniformly in admissible sets (with constants depending only on \(C,\alpha\)). This is an exponent statement, not a sharp finite-error constant.

**History.** The exact primary source is P. Erdős, *Problems and results on combinatorial number theory*, 1973, printed p.135, §14(1), equations (14.3)–(14.4) [1]. He imposes pairwise coprimality and a strictly bounded sum of reciprocals, asks which choices minimize the uncovered count, and proposes taking consecutive primes downwards from the largest. Bloom's maintained catalogue records this as Problem 783. Chojecki [2], Theorem 1.1, establishes the small-budget asymptotic value and a prime tail achieving it. Tao [3], Theorem 1.1, proves \(\sigma_N(A)\ge \rho(e^{\mu(A)})+o(1)\) uniformly for bounded harmonic budgets, where \(\rho\) is Dickman's function. Hildebrand [4] had proved the prime-only case. Since \(\rho(e^C)=1-C\) for \(C\le\log2\), that value is already known. Chojecki's subsequent structural manuscript [5] claims a rigidity theorem specifically for \(C>\log2\) (Theorem 42); we do not rely on or reassert it. The present result classifies the *whole* small-budget regime, including the endpoint and the original strict versus closed budget. It does not identify exact finite minimizers and is not a new proof claim for Tao's general value theorem or Chojecki's larger-budget rigidity.

## 2. The overlap deficit controls actual pair incidence

Let \(m\) be uniform on \(\{1,\dots,N\}\), and put
\[
 X=\sum_{a\in A}{\bf1}_{a\mid m},\qquad
 S_j=E\binom Xj .
\]
Because moduli are pairwise coprime, for each distinct subset \(a_1,\ldots,a_j\) the probability of simultaneous divisibility is exactly \(\lfloor N/(a_1\cdots a_j)\rfloor/N\). This includes products exceeding \(N\), whose contributions are zero.

Decompose the deficit exactly:
\[
\begin{split}
D&=C-P(X\ge1)\\
 &= (C-\mu(A))+\bigl(\mu(A)-EX\bigr)+E(X-1)_+.                 \tag{5}
\end{split}
\]
All terms on the last line are nonnegative. In particular \(C-D\le\mu(A)\le C\). The pointwise inequality \((x-1)_+\ge\binom x2-\binom x3\) for nonnegative integers \(x\) gives \(E(X-1)_+\ge S_2-S_3\). It is exact for \(x=0,1,2,3\); for \(x\ge4\) the difference of the binomial terms is \(x(x-1)(5-x)/6\le x-1\).

There is an exact relative bound on the third incidence moment. For each pair \(a<b\) and third distinct \(c\), set \(y=N/(ab)\). The elementary identity \(\lfloor y/c\rfloor=\lfloor \lfloor y\rfloor/c\rfloor\), since \(c\) is a positive integer, yields
\[
 \lfloor N/(abc)\rfloor\le \frac1c\lfloor N/(ab)\rfloor .
\]
Summing over all pairs and possible third elements counts each triple three times. Hence \(3S_3\le\mu(A)S_2\le CS_2\), including when \(S_2=0\). From (5),
\[
 S_2\le \frac{D}{1-C/3} .                                     \tag{6}
\]
The same bound holds for any fixed budget \(C<3\) and this union-bound deficit, but for \(C>\log2\) the minimum value is no longer \(1-C\), so we make no analogous structural claim there.

For \(ab\le N\), \(\lfloor N/(ab)\rfloor\ge N/(2ab)\). Consequently
\[
 B(A):=\sum_{\substack{a<b,\ a,b\in A\\ab\le N}}\frac1{ab}
       \le 2S_2\le L_C D,\qquad L_C=\frac{2}{1-C/3}.           \tag{7}
\]
This is the key estimate: all multiplicity effects are controlled by a linear overlap cost. There is no independence approximation, no asymptotic inclusion-exclusion remainder, and no restriction to prime moduli.

## 3. Quantitative structural separation

Write \(A_s=A\cap[2,\sqrt N]\), \(s=\mu(A_s)\), \(w=\max_{a\in A_s}1/a\), with \(w=0\) for the empty set. Every two different members of \(A_s\) have product at most \(N\). Thus
\[
 s(s-w)\le s^2-\sum_{a\in A_s}a^{-2}
          =2\sum_{\substack{a<b\\a,b\in A_s}}\frac1{ab}
          \le 2L_CD.                                         \tag{8}
\]
If \(s\le 2\sqrt{L_CD}+1/\log N\), then small mass is already controlled. Every composite element of \(A\) has a distinct least prime divisor at most \(\sqrt N\), by pairwise coprimality. Hence there are at most \(\pi(\sqrt N)\) composites altogether. Their harmonic mass above \(\sqrt N\) is at most \(\pi(\sqrt N)/\sqrt N=O(1/\log N)\) by the elementary Chebyshev prime-count bound. It follows that
\[
 \mu(A\setminus P_N)\le s+O(1/\log N)
    \ll_C \sqrt D+1/\log N.
\]
The mass deficit of \(P_N\) is at most \(D+\mu(A\setminus P_N)\) by (5), proving (1) in this case (use \(0\le D\le C\le1\)).

Suppose instead
\[
 s>2\sqrt{L_CD}+1/\log N.                                    \tag{9}
\]
Then (8) gives \(w>s/2\). Choose \(a\in A_s\) with \(w=1/a\); in particular \(a<2\log N\). For every \(b\in A\setminus\{a\}\) with \(b\le N/a\), its pair weight with \(a\) occurs in (7), so
\[
 \mu(\{b\in A\setminus\{a\}:b\le N/a\})\le L_C D/w.            \tag{10}
\]
For large \(N\), \(N/a>\sqrt N\) since \(a<2\log N\). The harmonic mass of composite moduli above \(N/a\) is \(O(1/\log N)\) by the bound above. For prime moduli there, partial summation and \(\pi(u)\ll u/\log u\) yield
\[
 \sum_{N/a<p\le N}\frac1p
 \ll \frac1{\log N}+\int_{N/a}^N\frac{du}{u\log u}
 \ll \frac{1+\log a}{\log N},                                \tag{11}
\]
uniformly for \(2\le a<2\log N\): in the integral \(\log u\ge\log N-\log(2\log N)\ge\tfrac12\log N\) for sufficiently large \(N\). Together (10)–(11) imply
\[
 0\le\mu(A)-w\ll_C D/w+(1+\log a)/\log N.                     \tag{12}
\]
Since \(w>s/2>\sqrt{L_C D}\), its first term is \(O_C(\sqrt D)\); the second is \(O(\log\log N/\log N)\). Equation (5) now shows \(w\ge C-O_C(\sqrt D+\log\log N/\log N)\). By choosing a constant \(d_C>0\) sufficiently small and \(N_C\) sufficiently large, whenever \(D<d_C\) and \(N\ge N_C\) we therefore have \(w\ge C/2\), so \(a\le2/C\) is bounded purely in terms of \(C\).

Use (12) again with this improved bound. We obtain
\[
 0\le \mu(A)-1/a \ll_C D+1/\log N,\qquad
 0\le C-1/a\ll_C D+1/\log N.                                \tag{13}
\]
There are only finitely many integers \(2\le a\le2/C\), and the positive differences \(|C-1/a|\) on this finite set (ignoring equality if present) have a positive minimum. Shrink \(d_C\) and increase \(N_C\) once more so that (13) forces \(1/a=C\). This proves (2) when (9) holds and \(D<d_C\). For \(D\ge d_C\), (1) is automatic after enlarging the constant because both distances in (1) are at most \(C\). All constants are independent of \(A\) and of \(N\ge N_C\).

For \(C=\log2\), the singleton branch is impossible. Mertens' prime-reciprocal estimate with its classical \(O(1/\log x)\) error gives
\[
 \mu(T_N)=\sum_{\sqrt N<p\le N}1/p
         =\log2+O(1/\log N).
\]
Since \(P_N\subset T_N\), \(\mu(T_N\setminus P_N)=\mu(T_N)-\mu(P_N)\le |C-\mu(P_N)|+O(1/\log N)\). Adding the distance from \(A\) to \(P_N\) proves (3).

## 4. The exact asymptotic classification and all profiles

If \(D\to0\), Theorem 1 furnishes the alternatives of Theorem 2. Conversely, if (a) holds, the events \(p\mid m\) for distinct primes \(p\in P_N\) are disjoint on \(\{1,\dots,N\}\) because their products exceed \(N\). Thus
\[
 \sigma_N(P_N)=1-\sum_{p\in P_N}\lfloor N/p\rfloor/N
              =1-\mu(P_N)+O(\pi(N)/N).
\]
The difference in uncovered proportions of any two modulus sets is bounded by their harmonic symmetric difference, by the union bound (Tao [3], Lemma 2.2). Therefore \(\sigma_N(A_N)=1-C+o(1)\). For (b), the corresponding statement follows from the single-modulus identity \(\sigma_N(\{q\})=1-\lfloor N/q\rfloor/N=1-C+O(1/N)\) and the same difference bound. The assertions about the strict and closed budgets follow as already stated.

To characterize the measures, define \(\lambda_N=\sum_{p\in T_N}p^{-1}\delta_{\log p/\log N}\). For every \(\tfrac12\le t<u\le1\), Mertens gives
\[
 \lambda_N((t,u])\to\log(u/t)=\int_t^u\frac{dv}{v}.
\]
Thus \(\lambda_N\) converges weakly on the compact interval \([1/2,1]\) to \(dt/t\), including its endpoints, which carry no atoms (the individual mass of any endpoint prime is at most \(1/\sqrt N\)). Since \(0\le\nu_N\le\lambda_N\), every weak limit is dominated by \(dt/t\), by testing against arbitrary continuous nonnegative functions, and has mass \(C\) in the prime branch.

Conversely let \(0\le\nu\le dt/t\) have mass \(C\). Fix a partition of \([1/2,1]\) into finitely many intervals of diameter at most \(h\), assigning endpoints once. For each interval \(I\), select primes of \(T_N\) with logarithmic exponent in \(I\) to achieve reciprocal mass as close as possible to \(\nu(I)\) from below: in any order take terms until the next would exceed the target, or exhaust the interval. The mass shortfall is bounded by \(1/\sqrt N + (\nu(I)-\lambda_N(I))_+\to0\) for each fixed interval. If necessary remove one selected prime to enforce the strict total budget. This adds at most \(1/\sqrt N\) to the shortfall, and since \(\nu(I)>0\) for some interval and the total mass is asymptotically positive, such a prime exists for large \(N\). For a sequence of successively finer fixed partitions with \(h\to0\), choose their use at sufficiently large successive cutoffs so that the sum of all shortfalls is \(o(1)\). The resulting selected measures converge weakly to \(\nu\) by uniform continuity of test functions. Their total mass tends to \(C\) and the sieve is disjoint, so these strictly admissible sequences attain \(1-C+o(1)\). This proves the exact profile assertion.

For \(C<\log2\) the family of profiles is genuinely nonunique: for example suitably sized distinct measurable subsets of \([1/2,1]\) in the measure \(dt/t\) give multiple profiles of mass \(C\), and convex mixtures yield continuum many. At the critical value the domination and equal total mass imply \(\nu=dt/t\), consistently with (3). In particular the largest-prime-tail construction is not the sole asymptotic minimizer below the critical budget, whereas it is rigid in harmonic mass at the endpoint (up to the small deficit estimate). No exact finite-cutoff claim is inferred.

## 5. Optimality of the square-root exponent

Fix \(0<\varepsilon<C\) small enough that
\[
 t=\tfrac12 e^{-\varepsilon}>\tfrac13 .
\]
Choose every prime in the small band \(N^t<p\le\sqrt N\). Its reciprocal mass tends to \(\log((1/2)/t)=\varepsilon\). The available large band \(N^{1-t}<p\le N\) has mass tending to
\[
 -\log(1-t)=\log2-\log(2-e^{-\varepsilon})
            >\log2-\varepsilon\ge C-\varepsilon,
\]
because \(2-e^{-\varepsilon}<e^\varepsilon\) for \(\varepsilon>0\) (equivalently \(e^\varepsilon+e^{-\varepsilon}>2\)). Thus for all sufficiently large \(N\) the large band can fill the remaining budget. Select from it greedily just below \(C\) minus the small-band mass, and remove one prime if exact equality occurred. Its largest per-prime weight is at most \(N^{-(1-t)}\), so the total mass tends to \(C\), with strict inequality for every large \(N\).

Distinct large primes never divide the same \(m\le N\); a large prime and a small-band prime also cannot, since their product strictly exceeds \(N\). A triple from the small band has product exceeding \(N^{3t}>N\). Every pair from the small band, on the other hand, has product at most \(N\). Consequently \(X\le2\); the overlap term \(E(X-1)_+\) in (5) is exactly \(S_2\), with contributions exclusively from the small band. Its exact value differs from the weighted unordered pair sum by at most \(\pi(\sqrt N)^2/(2N)=O(1/\log^2 N)\), since each floor introduces error at most \(1/N\). That pair sum equals one half of the square of the small-band mass minus one half of the sum of squared individual weights. The latter tends to zero (bounded by \(N^{-t}\) times the band mass). Hence \(S_2\to\varepsilon^2/2\). The floor loss in \(EX\) is at most \(\pi(N)/N=o(1)\), and the budget slack tends to zero. Formula (5) yields (4); the distance to \(P_N\) is just the small-band mass. Any putative singleton at the fixed budget eventually is not in \(A_N\), since the smallest selected prime exceeds \(N^t\to\infty\), and its harmonic distance tends to \(2C\).

In particular if a uniform estimate replaced \(\sqrt D\) by \(D^\alpha\) for \(\alpha>1/2\) with any error \(o_N(1)\) independent of \(A\), first taking \(N\to\infty\) here would imply \(\varepsilon\ll_C\varepsilon^{2\alpha}\) for every sufficiently small fixed \(\varepsilon\), impossible. At \(C=\log2\) the full-tail distance is at least the small-band mass, so the same argument applies to (3). This proves sharpness without taking a coupled limit or invoking a quantitative Mertens approximation for shrinking exponents.

## References and scope

[1] P. Erdős, *Problems and results on combinatorial number theory*, in *A Survey of Combinatorial Theory*, North-Holland, 1973, pp.117–138, actual p.135, §14(1), (14.3)–(14.4), https://www.renyi.hu/~p_erdos/1973-21.pdf#page=19 . The question and descending-prime candidate, with strict reciprocal bound.

[2] P. Chojecki, *Extremal coprime coverings under a reciprocal budget and a Dickman-type conjecture*, January 23, 2026, actual Theorem 1.1, https://www.ulam.ai/research/erdos783-final.pdf . Sharp asymptotic value for the small-budget case; not a classification of every near-minimizer.

[3] T. Tao, *Sieving by coprime numbers*, February 21, 2026, https://terrytao.wordpress.com/wp-content/uploads/2026/02/erdos783-2.pdf . Actual Theorem 1.1 all fixed budgets, Lemmas 2.1–2.3 composite count, harmonic Lipschitz and Bonferroni approximation (all credited). The present relative third-to-second factorial moment bound uses the exact conditional floor inequality, specifically to derive structure under near-equality in the union bound.

[4] A. Hildebrand, *Quantitative mean value theorems for nonnegative multiplicative functions. II*, Acta Arith. 49 (1987), 209–260, Corollary 1; prime-only Dickman bound (see [3], Theorem 1.2). Erdős and Ruzsa, *On the small sieve. I. Sifting by primes*, JNT 12 (1980), 385–394, proposed the prime-only optimum; all these value antecedents are credited.

[5] P. Chojecki, *Erdős Problem #783: sharp asymptotic value and a stability program*, February 25, 2026, https://www.ulam.ai/research/erdos783-rem.pdf . Actual Theorem 42 claims rigidity for \(C>\log2\); we do not rely on its proof. The target here is deliberately the complementary small-budget range and its critical endpoint, with strict/closed distinction, all logarithmic profiles, and sharp quantitative power.

Fresh current primary searches for small-budget coprime sieve near-minimizers, Chojecki/Tao rigidity, reciprocal-budget overlap stability and the exact problem located [1–5], including the larger-budget rigidity claim, but no matching all-extremizer characterization for \(C\le\log2\). Raw WRS (14,045 entries) and AIRR (5,181 entries) queries for author/problem/semantic variants were negative. Own broad repository queries (Erdos783, Chojecki, coprime sieving, reciprocal budget, small sieve) and direct untruncated category tree checks for Number-Theory, Additive-Combinatorics, Analysis, Combinatorics and Probability located no matching paper. This is a scoped novelty review, not a claim that the value theorem is new or that prior results outside the stated scope have failed. Independent cold mathematical reconstruction by two reviewers passed: exact deficit identity and pair/triple estimate, structural separation and finite reciprocal gap, full profile realization and sharp two-band examples.

