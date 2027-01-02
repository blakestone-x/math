# Hall's divisor-congruence critical window: uniform Gaussian rate and simultaneous high-size coverage of every unit residue

Blake Stone — January 2, 2027.

## Abstract

In 1992 Hall solved Erdős's 1979 divisor-congruence density question, identifying the threshold \(1/\log2\), and explicitly conjectured a limiting distribution in its \((\log m)^{-1/2}\) parameter window. We prove a uniform quantitative Gaussian estimate in that window and, at the same time, show that exactly the same transition holds for simultaneously representing **every** unit residue by a nontrivial squarefree divisor near the top of the allowed logarithmic size range. This yields a joint common Gaussian limit for the first identity representative and the first full-residue coverage scale, and a Bernoulli limit for the covered fraction at criticality. The proof uses independent geometric prime valuations, a uniform prime-progression coupling with its possible exceptional quadratic character retained, and pairwise-independent finite-group subset products with a short random-translate coverage amplifier. The qualitative one-target Gaussian limit also follows from our earlier exact fine prime-rank/marked least-divisor law; we explicitly credit that implication and do not claim a first qualitative solution on its account. The distinctive statements are the explicit uniform Gaussian rate, simultaneous high-size squarefree coverage, and joint/covered-fraction conclusions, with an independent elementary quantitative proof.

## 1. Historical question and statement

For an integer \(m\ge3\), a real \(Y>1\), and an integer \(n\ge1\), let
\[
 \mathcal R_m(n,Y)=
 \{a\in(\mathbb Z/m\mathbb Z)^\times:
                \exists\,d\mid n,\ 1<d<Y,\ d\equiv a\pmod m\}.
\]
The trivial divisor 1 is excluded even for the identity class. Write \(A_m(Y)\) for the natural density of integers with \(1\in\mathcal R_m(n,Y)\), and \(B_m(Y)\) for the natural density of integers with \(\mathcal R_m(n,Y)=(\mathbb Z/m\mathbb Z)^\times\). We always take natural density in \(n\) for fixed \(m,Y\) first; no uniform finite \(n\)-sampling range is asserted. These densities exist because the events are finite unions and intersections of divisibility events and hence periodic (period dividing the least common multiple of the candidate divisors).

For fixed \(C>0\) put \(L=\log m\) and write \(B_m^{\rm top}(Y;C)\) for the density of integers \(n\) such that **every** unit residue \(a\) has a squarefree divisor \(d\mid n\) with
\[
                 Y^{L^{-C}}<d<Y,\qquad d\equiv a\pmod m.      \tag{1}
\]
This is a much stronger condition than full coverage, and automatically excludes 1. Its density likewise exists. Let \(\Phi\) be the standard normal distribution function, \(b=(\log2)^{-1}\), and for all real \(t\) let
\[
                Y_m(t)=\exp(\exp(b L+t\sqrt{bL})).
                                                                    \tag{2}
\]

**Theorem 1 (quantitative Gaussian transition).** There exist absolute constants \(C_*,C_1>0\) such that for all sufficiently large integers \(m\), uniformly in \(t\in\mathbb R\),
\[
 \left|A_m(Y_m(t))-\Phi(t)\right|
 +\left|B_m(Y_m(t))-\Phi(t)\right|
 \le C_1\frac{\log L}{\sqrt L}.                               \tag{3}
\]
For the stronger high-size coverage event, the same estimate holds uniformly for \(|t|\le\sqrt{10\log L}\):
\[
 \left|B_m^{\rm top}(Y_m(t);C_*)-\Phi(t)\right|
 \le C_1\frac{\log L}{\sqrt L}.                               \tag{4}
\]
We do not extend (4) to all \(t\in\mathbb R\), because raising both endpoints of a moving interval need not give a monotone event. In particular (4) holds for every fixed \(t\), including either sign.

Hall's historical notation is \(A(m,\alpha)=A_m(\exp(m^\alpha))\). In the actual 1992 publisher text [H, printed p.314, Eq. (4)], Hall proposes the moving parameter \(\alpha=1/\log2+\lambda(\log m)^{-1/2}\) and asks for a limiting distribution, explicitly noting the difficulty on the negative side. Equations (2)–(3) give the formula, including both signs and the central value:
\[
 \boxed{\ A(m,b+\lambda/\sqrt{\log m})
        =\Phi(\lambda\sqrt{\log2})
          +O\!\left(\frac{\log\log m}{\sqrt{\log m}}\right).\ } \tag{5}
\]
The same formula holds for the all-unit coverage density. Hall's fixed-parameter solution and his earlier moving one-sided bounds are prior. His Theorem 2 asks for all unit residues in a range with a very large lower size cutoff; (4) gives the simultaneous transition with the lower bound (1), far exceeding his \(\exp(\exp(\sqrt{\log m}))\) lower scale in this window. The latter notation is transcribed from the actual publisher OCR and the corroborating handbook account; the mathematical proof here requires only the explicit interval in (1).

We also give two joint consequences. Under the natural-density law for fixed \(m,Y_m(t)\), define the covered fraction
\[
       Q_m(t)=|\mathcal R_m(n,Y_m(t))|/\varphi(m).
\]
For every fixed \(t\), \(Q_m(t)\) converges in distribution to a Bernoulli variable of parameter \(\Phi(t)\). More precisely, for any function \(f:[0,1]\to\mathbb R\) bounded in absolute value by one and with Lipschitz constant at most one,
\[
 \left|\mathbb E f(Q_m(t))-
       [(1-\Phi(t))f(0)+\Phi(t)f(1)]\right|
 \ll \frac{\log L}{\sqrt L}
                                                                    \tag{6}
\]
uniformly for \(|t|\le\sqrt{10\log L}\). The expectation refers to the exact fixed-modulus natural-density law.

For the first-hit version, let \(D_m(n)\) be the least \(d>1\) dividing \(n\) with \(d\equiv1\pmod m\), and \(F_m(n)\) the least positive integer \(Y_0\) for which every unit class has a divisor \(d>1\) with \(d\le Y_0\). Undefined values are assigned infinity. Under the fixed-\(m\) limiting natural-density law they are finite almost surely. In that law, put
\[
 X_m=\frac{\log\log D_m-bL}{\sqrt{bL}},\qquad
 Z_m=\frac{\log\log F_m-bL}{\sqrt{bL}} .
\]
Then
\[
                 (X_m,Z_m)\ \Longrightarrow\ (G,G),           \tag{7}
\]
where \(G\) is standard normal. In fact their joint cdf differs from
\(\Phi(\min(x,z))\) by \(O(\log L/\sqrt L)\) uniformly in \(x,z\). This asserts a common Gaussian-scale threshold, not tight fluctuations of the difference at the finer discrete prime rank scale.

## 2. Independent model and prime estimates

For each prime \(p\) take independent geometric valuations \(V_p\) with
\[
       \Pr(V_p=j)=(1-1/p)p^{-j},\quad j\ge0 .
\]
For any finite set of primes and fixed finite valuation thresholds, CRT gives exactly these joint probabilities in natural density. The entire law of the finite-divisor events in §1 is therefore exactly its probability in this model: only finitely many primes \(p<Y\) and finite valuation thresholds \(\lfloor\log Y/\log p\rfloor\) matter. All auxiliary random variables below live in the same independent model; we need not approximate the density by a uniform finite sample.

For the first hits, for fixed \(m\) the reciprocal sum of primes in each unit class diverges by the prime number theorem in progressions. Thus independent selection \(V_p\ge1\) eventually selects at least one prime in every class, almost surely. Consequently \(D_m,F_m\) are almost surely finite. Their finite-threshold probabilities agree with the corresponding natural densities by the preceding argument, which also identifies the fixed-\(m\) limiting joint law by truncation.

Write
\[
       M=\varphi(m),\quad G_m=(\mathbb Z/m\mathbb Z)^\times,
       j_m=\log_2 M,\quad z=\exp(L^4).
\]
All unit-group estimates below are valid for **every** finite abelian group; no cyclicity or bounded torsion assumption enters the proof. We use
\[
                j_m=bL+O(\log L).                             \tag{8}
\]
One elementary proof suffices: \(m/\varphi(m)=\prod_{p\mid m}(1-1/p)^{-1}\). For \(p\le L^2\) the full product is \(O(\log L)\) by Mertens' prime-product theorem, while for \(p>L^2\) dividing \(m\) there are at most \(L/\log2\) such primes and the log of their product is \(O(1/L)\). Thus \(\log(m/\varphi(m))=O(\log\log L)\), which is stronger than (8). In particular \(M\to\infty\).

The main proof considers the central range
\[
                         |t|\le\sqrt{10\log L},               \tag{9}
\]
so \(Y=Y_m(t)\) is large enough that all cutoff intervals introduced below are nonempty. Let \(A>10b+10\) be a fixed absolute constant, choose another fixed constant \(C_0\ge20\), and put
\[
             W=Y^{1/(2AL)},\qquad W_0=W^{L^{-C_0}}.            \tag{10}
\]
In the central range, \(z<W_0<W<Y\) for sufficiently large \(m\), uniformly. The independent selection counts in \((z,Y]\), \((z,W_0]\), and \((W_0,W]\) are denoted respectively by \(K_+,K_-\), and \(K_T\), counting each selected prime once, irrespective of exponent. From Mertens' theorem,
\[
 \begin{split}
 \mathbb E K_+&=bL+t\sqrt{bL}-4\log L+o(1),\\
 \mathbb E K_-&=bL+t\sqrt{bL}-(5+C_0)\log L-\log(2A)+o(1),\\
 \mathbb E K_T&=C_0\log L+o(1).
 \end{split}                                                   \tag{11}
\]
Indeed \(\log\log z=4\log L\); replacing \(Y\) by \(W\) subtracts \(\log(2AL)\), and by \(W_0\) subtracts another \(C_0\log L\). The errors are uniform because all lower endpoints tend to infinity. Each selection is an independent Bernoulli with probability \(1/p\), so the variance of \(K_\pm\) differs from its mean by at most \(\sum_{p>z}p^{-2}=O(z^{-1})\). Moreover
\[
 \Pr(K_T=0)\le e^{-\mathbb E K_T}\ll L^{-C_0},\quad
 \Pr(K_+>AL)\ll L^{-10},\quad
 \Pr(\exists p>z:V_p\ge2)\ll z^{-1}.                          \tag{12}
\]
The first uses independence, the third a union bound; the second follows, more strongly exponentially in \(L\), from \(\mathbb E e^{K_+}\le\exp((e-1)\mathbb E K_+)\) and the fixed choice of \(A\). The last probability can be taken over all primes \(p>z\), not just the finite ranges.

### 2.1 A uniform conditional prime-residue coupling

For either range \(\mathcal P=\{p:z<p\le Y\}\) or \(\{p:z<p\le W_0\}\), let \(K\) be its selection count and \(H=\sum_{p\in\mathcal P}1/(p-1)\). Then \(H\asymp L\) in (9), by (11) and \(\sum_{p>z}1/p^2\ll z^{-1}\). Every such prime is coprime to \(m\) because \(p>z>m\).

Conditional on \(K=k\), the random unordered selected set has probability proportional to
\(\prod_{p\ \text{selected}}(p-1)^{-1}\), with exactly \(k\) distinct primes. This follows from the independent Bernoulli probabilities by dividing out \(\prod_{p\in\mathcal P}(1-1/p)\). Order the selected primes by a fresh uniform random permutation. Its resulting ordered law is exactly that of \(k\) iid draws from
\[
              \Pr(P=p)=\frac{1}{H(p-1)},\qquad p\in\mathcal P,
\]
conditioned on no repeated prime. For \(k\le AL\), the unconditioned collision probability is bounded by
\[
        \binom{k}{2}\sum_{p\in\mathcal P}
                 (H(p-1))^{-2}
        \le \frac{C k^2}{z H}=O(L/z).                          \tag{13}
\]
We used the maximum point probability \(O(1/(zH))\). The total variation distance between a law and its conditioning on an event of positive probability equals the event's failure probability, so (13) bounds the difference from iid sampling. The random order causes no difficulty because all subset-product and coverage events are invariant under permutation.

The residue of one iid draw is close to a simple one- or two-coset law on \(G_m\). We cannot drop the exceptional-zero term using the Siegel–Walfisz theorem: \(m=e^L\) exceeds every fixed power of \(\log z=L^4\). Instead use the explicit prime-progression estimate associated with Montgomery–Vaughan [MV, Theorem 11.16, formulas (11.23)–(11.24), and Corollary 11.17 (Page)]. There exists an absolute \(c>0\), and for each fixed modulus at most one exceptional nonprincipal real character \(\chi\) with real zero \(0<\beta<1\), such that uniformly for \(m\le\exp(2c\sqrt{\log u})\) and every unit \(a\bmod m\),
\[
 \psi(u;m,a)=\frac uM-\frac{\chi(a)u^\beta}{M\beta}
                 +O(u e^{-c\sqrt{\log u}}),                   \tag{14}
\]
with the exceptional term omitted when there is no such character. The character and zero, if present, are fixed for each modulus, including when \(u\) varies. The condition in (14) holds for all \(u\ge z\) and sufficiently large \(m\), since \(\sqrt{\log z}=L^2\). Removing prime powers changes the estimate by \(O(\sqrt u\log^2 u)\), absorbed after reducing \(c\). Thus it applies equally to the sum of \(\log p\) over primes.

Put \(U=Y\) or \(W_0\), according to the range, and
\[
 J=\int_z^U\frac{du}{u\log u},\qquad
 E=\int_z^U\frac{u^{\beta-1}}{u\log u}\,du
\]
with \(E=0\) when there is no exceptional character. Clearly \(0\le E\le J\). Stieltjes partial summation of (14) against \(1/(u\log u)\) gives
\[
 \sum_{\substack{z<p\le U\\p\equiv a\bmod m}}\frac1{p-1}
       =\frac{J-\chi(a)E}{M}+O(e^{-c' L^2})                    \tag{15}
\]
uniformly in \(a\) and \(U\), with \(c'>0\) absolute. For details, the main derivatives of \(u\) and \(u^\beta/\beta\) produce the displayed integrals. The endpoint error is \(O(e^{-c\sqrt{\log z}}/\log z)\); the integrated error is bounded by a constant times \(\int_z^\infty e^{-c\sqrt{\log u}}\,du/(u\log u)\), which is \(O(e^{-c'L^2})\) by the substitution \(v=\sqrt{\log u}\). Replacing \(1/p\) by \(1/(p-1)\) introduces an error \(O(z^{-1})\), also absorbed. The same formula with no exceptional term holds in the other case. In the exceptional case \(\chi\) is a nontrivial homomorphism \(G_m\to\{\pm1\}\), so \(\sum_{a\in G_m}\chi(a)=0\). Summing all the error terms in (15) therefore gives \(H=J+O(M e^{-c'L^2})\). Since \(M\le e^L\), \(J\asymp L\), the normalized one-label law differs in total variation by \(O(e^{-c''L^2})\) from
\[
                \Pr(g=a)=\frac{1-\lambda\chi(a)}M,
                   \qquad \lambda=E/J\in[0,1],               \tag{16}
\]
or from uniform in the nonexceptional case. Multiplying iid laws for \(k\le AL\) increases TV by at most \(k\) times the one-label bound (couple the labels independently). Together with (13), this proves that the entire ordered selected residue tuple conditional on \(K=k\le AL\) is within \(O(L^{-20})\) of the corresponding iid law (indeed the error is exponentially smaller). The estimate is uniform for either range.

The bias in (16) is deliberately retained. Conditional on its character sign, each label is uniform in one of the two cosets of \(H_0=\ker\chi\), with independent uniform kernel components after fixing any representatives. The minus coset has probability \((1+\lambda)/2\ge1/2\); the plus coset has the remaining probability, which may even be zero. This explicit coset form is all that will be needed. Hall [H, §3, pp.317–318] already recognized the exceptional-character distortion and index-two subgroup in his group argument. More specifically, Erdős–Hall [EH, pp.285–286] established an analogous exceptional-character reciprocal-prime residue bias in their distinct finite-integer Gaussian coverage theorem; we credit both precedents.

## 3. Elementary finite-group subset-product estimates

The following quantitative lemma uses only pairwise independence and a short coverage amplifier. Write the finite abelian group additively in its proof. Let its size be \(M\), and let the labels \(g_1,\dots,g_k\) be iid either uniform on the group, or distributed as (16) with a fixed nontrivial index-two character. For \(k=0\) the subset collection consists of the empty sum only; otherwise the nonempty subsets have sums \(\sum_{i\in S}g_i\).

**Lemma 2.** For every nonempty subset \(S\) and target \(a\),
\[
                          \Pr\Big(\sum_{i\in S}g_i=a\Big)
                                 \le 2/M.                     \tag{17}
\]
Moreover there exists an absolute \(C_2>0\) such that when \(M=\varphi(m)\), \(k\ge j_m+C_2\log L\), the set of all subset sums, including the empty sum, is the whole group with probability \(1-O(L^{-3})\), uniformly in the exceptional bias and group structure.

**Proof.** In the biased case fix all current label signs, and choose a representative for each sign. Then \(g_i=c_i+h_i\), where \(h_i\) are independent uniform elements of the kernel subgroup of size \(M/2\). A nonempty subset sum is uniform on a translate of that kernel lying in the prescribed parity coset, proving (17). In the nonexceptional case use the whole group as kernel, with one coset.

For distinct nonempty subsets \(S,T\), the two corresponding sums, conditional on signs, are independent and uniform on their respective prescribed cosets. Indeed the two binary coefficient rows have a unimodular \(2\times2\) minor: if both set differences are nonempty take their two exclusive columns; if one set is a proper subset of the other take one column in the smaller set and one exclusive column in the larger. These columns give determinant \(\pm1\). Holding the remaining independent kernel labels fixed, their two selected labels map bijectively onto the pair of kernel components, over **any** abelian group. Thus the two sums are independent, including when their target cosets coincide.

Set \(k_0=\lceil j_m+20\log_2 L\rceil\), where \(\log_2 L\) here denotes base-two logarithm, as throughout \(j_m\). Start with the first \(k_0\) labels. In the exceptional case their prescribed signs contain at least one minus label except with probability \(\le2^{-k_0}\). If a minus label is present, the \(2^{k_0}\) subsets split exactly equally between the two cosets (toggle that label). Thus for each target \(a\) the number of nonempty subset hits has conditional expectation at least \((2^{k_0}-2)/M\), and conditional variance at most its expectation, by the pairwise independence just proved (subsets of the wrong sign give constant zero indicators). In the nonexceptional case the expectation is \((2^{k_0}-1)/M\) and the same variance inequality holds. Chebyshev therefore bounds the probability of a missing target by \(O(L^{-20})\), uniformly over target and all good prescribed signs. Let \(Q\) be the set of all subset sums formed so far, including the empty sum, and let \(\epsilon_c\) be the fraction of coset \(c\) missing from \(Q\). Averaging over targets in each coset and applying Markov's inequality, the maximum \(\epsilon=\max_c\epsilon_c\) is at most \(L^{-10}\) with probability \(1-O(L^{-10})-O(2^{-k_0})\). This argument also works in the one-coset case. It is not a union bound over \(M\) targets.

Append a fresh independent label \(g\). The new subset image is exactly \(Q\cup(Q+g)\). Conditional on \(Q\) and the sign of \(g\), the missing set in coset \(c\) is the intersection of the former missing set in \(c\) and the translate by \(g\) of the former missing set in the coset \(c-\mathrm{sign}(g)\) (coset signs are interpreted additively modulo two). Uniformity within this translate gives the exact expected missing fraction
\[
                 \mathbb E(\epsilon_c^{\rm new}\mid Q,
                         \mathrm{sign}(g))
                      =\epsilon_c\epsilon_{c-\mathrm{sign}(g)}
                      \le\epsilon^2 .
\]
For one coset the same formula is simply \(\epsilon^2\). If \(\epsilon>0\), conditional Markov and a union bound over at most two cosets show
\[
       \Pr(\epsilon^{\rm new}>\epsilon^{3/2}\mid Q)
                          \le2\epsilon^{1/2}.
\]
If \(\epsilon=0\), full coverage persists deterministically. Iterating this step for
\(r=\lceil4\log L\rceil\) fresh labels, starting at \(\epsilon\le L^{-10}\), has total failure probability at most \(2r L^{-5}=O(L^{-4}\log L)\). On its complement the final maximum missing fraction is at most
\(L^{-10(3/2)^r}<e^{-L}\le1/M\) for all sufficiently large \(L\), since \(4\log(3/2)>1\). Any nonempty missing coset set would have fraction at least \(1/M\), so no target is missing. Choose a fixed \(C_2\) large enough that \(k_0+r\le j_m+C_2\log L\) for all large \(m\). Extra labels can only increase the subset image. This proves the lemma. ∎

The probabilistic group coverage mechanism is classical: Erdős–Rényi [ER] are the group antecedent, and Erdős–Hall [EH, pp.281–284, Lemma and proof] explicitly extend it to index-two prescribed sign counts, using a Fourier second-moment estimate for missing targets followed by iteratively adding independent labels. Our pairwise-independence version gives a direct uniform proof with slightly different elementary estimates. We make no first claim for the group coverage amplifier or its exceptional subgroup use. The new claim is the arithmetic window transfer and its exact quantitative scope, not first group coverage for random labels.

## 4. The low-rank side: exclude a small-divisor identity

Define the small-prime product, in the independent model,
\[
             S=\prod_{p\le z}p^{V_p},\qquad
             \Omega_S=\sum_{p\le z}V_p .
\]
Both are almost surely finite because there are finitely many primes up to \(z\), each with finite geometric valuation. We need the following simultaneous high-probability bounds:
\[
 \tau(S)\le L^{C_3},\quad \log S\le m^{1/2},\quad
 \not\exists\,d\mid S:\ d>1,\ d\equiv1\pmod m                  \tag{18}
\]
for a fixed absolute \(C_3\), with failure probability \(O(L^{-10})\).

For the first, choose \(v=\log(3/2)>0\). Independence and the geometric sum yield
\[
 \mathbb E e^{v\Omega_S}
  =\prod_{p\le z}\frac{1-1/p}{1-e^v/p}
  \ll\exp\left((e^v-1)\sum_{p\le z}\frac1p\right)
  \ll L^2 .
\]
In the first inequality the log expansions have bounded total \(O(\sum p^{-2})\) errors (the \(p=2\) factor is finite); in the second \(\sum_{p\le z}1/p=4\log L+O(1)\). Markov implies \(\Omega_S\le C_4\log L\) outside probability \(O(L^{-10})\) for \(C_4\) large enough, and \(\tau(S)=\prod(V_p+1)\le2^{\Omega_S}\). This gives the first bound with \(C_3=C_4\log2\). The second follows from \(\mathbb E\log S=\sum_{p\le z}\log p/(p-1)=O(\log z)=O(L^4)\), by prime Mertens or PNT partial summation, and Markov. On the second event any \(d>1\) dividing \(S\) is at most \(\exp(m^{1/2})\). For each integer \(d\), the independent model has \(\Pr(d\mid n)=1/d\) exactly, so union bounding the identity class up to that size gives
\[
 \Pr(\exists d\mid n:\ 1<d\le\exp(m^{1/2}),\ d\equiv1\bmod m)
 \le\sum_{1\le j\le\exp(m^{1/2})/m}\frac1{jm+1}
 \ll m^{-1/2}.
\]
This establishes (18). In particular we have not wrongly treated an eligible small-only divisor as if its residue were a random large-prime label.

Let \(C_5\) be fixed sufficiently large, to be chosen below. Condition on the entire small-prime product \(S\), which is independent of the large-prime selections in \((z,Y]\). On the event \(K_+\le j_m-C_5\log L\) and the good events of (12),(18), any eligible divisor \(d<Y\) not dividing \(S\) has form \(a\prod_{p\in T}p\), where \(a\mid S\) is a unit modulo \(m\), \(T\) is a nonempty subset of the selected large primes, and every such large prime occurs only once (the excluded repeat event in (12)). No larger prime is possible because \(d<Y\). Discarding the size condition can only enlarge the set. For each of the at most \(\tau(S)\) small-unit divisors \(a\), and each nonempty subset \(T\), (17) and the conditional tuple coupling of §2.1 bound the identity event by a union over these subsets in the ideal label model, then a **single** TV error for the whole event. Explicitly, conditional on \(S,K_+=k\le AL\),
\[
 \Pr(\exists\text{ such identity divisor})
       \le \frac{2\tau(S)(2^k-1)}M+O(L^{-20}).
                                                                    \tag{19}
\]
The repeat event may be removed using its unconditional bound in (12); one need not condition the tuple coupling further on squarefreeness. Choosing \(C_5\log2>C_3+10\) bounds the first term of (19) by \(O(L^{-10})\) on the stated low-count event. The small-only case is absent by (18). Removing all bad events thus gives
\[
                    A_m(Y)\le
              \Pr(K_+>j_m-C_5\log L)+O(L^{-10}).              \tag{20}
\]

There is also a deterministic count bound on the same low-count event:
\[
                  Q_m(t)\le \frac{\tau(S)2^{K_+}}M
                                  \le L^{-10} .               \tag{21}
\]
Indeed this counts every possible divisor by its small part and its large subset, even before requiring a unit residue or the size cutoff. Here the repeat event is excluded as in (12), and the bound does not require the small-only identity exclusion. Consequently
\[
 \Pr\big(Q_m(t)\le L^{-10}\big)
      \ge\Pr(K_+\le j_m-C_5\log L)-O(L^{-10}).                 \tag{22}
\]

## 5. The high-rank side: all unit residues, near the top

Use the selected primes in \((z,W_0]\) to form subset products. Conditional on \(K_-=k\), with \(j_m+C_2\log L\le k\le AL\), the tuple coupling and Lemma 2 show that the subset products (including empty product) cover all of \(G_m\), outside probability \(O(L^{-3})\), uniformly in the modulus. Independently the reserved top interval \((W_0,W]\) contains at least one selected prime \(q\), except with probability \(O(L^{-C_0})\) by (12). Fix any such prime. For each target unit \(a\) choose a subset of the lower primes with product congruent to \(a q^{-1}\), and multiply the product by \(q\). This yields a squarefree, nonempty divisor \(d\mid n\) representing \(a\), made of distinct primes bigger than \(z\). Regardless of higher exponents in \(n\), the constructed divisor is squarefree. If \(K_+\le AL\), it is bounded above by \(W^{AL}=Y^{1/2}<Y\); it is bounded below by \(q>W_0\). In view of (10), for all sufficiently large \(L\),
\[
 W_0=Y^{1/(2A L^{C_0+1})}>Y^{L^{-C_0-2}}.
\]
Take \(C_*=C_0+2\). Then every target is represented with the strict bounds (1). Altogether
\[
                B_m^{\rm top}(Y;C_*)\ge
          \Pr(K_-\ge j_m+C_2\log L)-O(L^{-3}).                \tag{23}
\]
All independence uses are within disjoint prime ranges; the global event \(K_+\le AL\) and repeat bounds were handled by their unconditional error, not by an unproved conditional independence claim. The use of a reserved large prime also ensures the identity representative is not the empty subset.

The same construction gives \(Q_m(t)=1\) on its good event, so
\[
       \Pr(Q_m(t)=1)\ge
          \Pr(K_-\ge j_m+C_2\log L)-O(L^{-3}).                \tag{24}
\]

## 6. Gaussian transfer and consequences

Still under (9), the Berry–Esseen inequality for independent bounded Bernoulli variables gives, for \(K=K_\pm\) of mean \(\mu\) and variance \(\sigma^2\),
\[
 \sup_v\left|\Pr\left((K-\mu)/\sigma\le v\right)-\Phi(v)\right|
       =O(L^{-1/2}).                                         \tag{25}
\]
Indeed \(\sigma^2=\mu+O(z^{-1})\asymp L\) by (11), and the sum of third absolute centered moments is at most \(C\mu=O(L)\). The constants are uniform in the range (9). By (8), (11), and the same variance bound, for either threshold \(k_m=j_m+O(\log L)\) appearing in (20),(23),
\[
 \frac{\mu-k_m}{\sigma}
   =t+O\!\left(\frac{\log L}{\sqrt L}\right)                   \tag{26}
\]
uniformly in \(t\) in (9). To check (26), the numerator is \(t\sqrt{bL}+O(\log L)\), and replacing the denominator by \(\sqrt{bL}\) incurs \(O((1+t^2)\!/\sqrt L)\), which is \(O(\log L/\sqrt L)\). Integer rounding of threshold contributes \(O(1/\sqrt L)\). Thus either tail probability in (20),(23) equals \(\Phi(t)+O(\log L/\sqrt L)\); the normal cdf is globally Lipschitz.

Because
\[
                B_m^{\rm top}(Y;C_*)\le B_m(Y)\le A_m(Y),
\]
the lower bound (23) and upper bound (20) prove (3)–(4) throughout (9). For \(A_m,B_m\), which are monotone in \(Y\) and hence in \(t\), the same rate holds outside (9) by comparison with its two endpoints and the Gaussian tail estimate
\(\Phi(-\sqrt{10\log L})\ll L^{-5}\). This proves Theorem 1. Substituting \(\alpha=b+\lambda/\sqrt L\) in \(\log\log Y=\alpha L\) identifies \(t=\lambda/\sqrt b=\lambda\sqrt{\log2}\) and proves (5). In particular \(A(m,b)\to1/2\), and the same holds for simultaneous all-unit coverage, without assumptions on the arithmetic type of \(m\).

For (6), equations (22),(24),(25)–(26) yield
\[
 \Pr(Q_m\le L^{-10})\ge1-\Phi(t)-O(\log L/\sqrt L),
 \qquad
 \Pr(Q_m=1)\ge\Phi(t)-O(\log L/\sqrt L).
\]
The events are disjoint for large \(L\); their probabilities thus equal the displayed leading terms up to the same error, and their complement has probability \(O(\log L/\sqrt L)\). Any Lipschitz test in (6) differs from \(f(0)\) by at most \(L^{-10}\) on the first event and equals \(f(1)\) on the second. This proves the quantitative Bernoulli law.

For the first hits, the event \(D_m<Y_m(t)\) is exactly the identity event and \(F_m<Y_m(t)\) the all-unit event (since the least integer maximum of the individual first representatives is the stated \(F_m\)). Their weak inequalities also obey the same uniform estimate, by taking a decreasing sequence of \(t'\) above \(t\) and using continuity of \(\Phi\) and continuity from above of probabilities. Thus both \(X_m,Z_m\) have cdf \(\Phi+O(\log L/\sqrt L)\), uniformly, and always \(X_m\le Z_m\). For \(x\le z\), the event \(\{Z_m\le x\}\) is contained in \(\{X_m\le x,Z_m\le z\}\) which is contained in \(\{X_m\le x\}\), giving the joint cdf estimate with leading term \(\Phi(x)\). When \(x>z\), the event is exactly \(\{Z_m\le z\}\). This proves (7) and its quantitative assertion. No independence claim is made about the two first hits; the common Gaussian limit is their exact diagonal coupling on this scale.

## 7. Relation to the preceding fine-rank laws

We explicitly verify why the *qualitative* one-target Gaussian law is already implicit in our earlier all-modulus fine marked minimum theorem [A, Theorem 1]. That result gives tight subsequential laws of
\[
    L_m^*=\frac{\log D_m}{\log p_{\lfloor\log_2\varphi(m)\rfloor}^*(n;m)}
\]
that are strictly positive and finite, where \(p_j^*\) is the \(j\)-th selected distinct prime coprime to \(m\). Every growing sequence admits a subsequence with convergent phase and prime-divisor indicator parameters, and every resulting \(L_m^*\) limit is positive and finite. Therefore \(\log L_m^*=O_{\Pr}(1)\) across arbitrary moduli, by the subsequence characterization of tightness (failure of uniform tightness would yield a contradicting parameter-convergent subsequence).

For the rank prime itself, the event \(p_{\lfloor j_m\rfloor}^*\le Y_m(t)\) is exactly that the number of selected distinct unit primes up to that cutoff is at least \(\lfloor j_m\rfloor\). Its mean is \(\log\log Y_m(t)+O(1)-\sum_{p\mid m}1/p=bL+t\sqrt{bL}+O(\log L)\) by Mertens and the elementary split used in (8). The variance differs from the mean by \(O(1)\); the independent Bernoulli CLT gives the cdf \(\Phi(t)+o(1)\). Therefore the normalized \(\log\log\) of that rank prime is asymptotically standard normal. The logarithmic size of \(D_m\) differs on the \(\log\log\) scale by \(\log L_m^*=O_{\Pr}(1)\). Slutsky gives the qualitative form of (5), without requiring independence.

This prior implication is fully credited and is not our new qualitative theorem. The fine-rank result is stronger in a different sense, retaining the discrete marked process on an \(O(1)\) rank window, and is not replaced by this work. Here the direct quantitative proof supplies the uniform explicit rate (3), the simultaneous high-size squarefree coverage (4), the covered-fraction law, and the joint first full-coverage threshold. Those conclusions are not statements of [A] or its prime-modulus parent; a fixed finite collection of marks for the identity class would not itself control simultaneous coverage of the growing unit group.

## References and exact scope

[E] Paul Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73–82, printed p.81, actual scan https://www.numdam.org/item/AST_1979__61__73_0.pdf . Original all-modulus fixed-threshold problem, Erdős #697.

[H] R. R. Hall, *On some conjectures of Erdős in Astérisque, I*, Journal of Number Theory 42 (1992), 313–319, DOI 10.1016/0022-314X(92)90096-8, actual publisher article https://www.sciencedirect.com/science/article/pii/0022314X92900968 . Direct publisher HTML OCR (printed pp.313–318, in particular p.314 immediately after Theorems 1–2, Eq. (4)) states the critical-window distribution conjecture around \(\alpha=1/\log2+\lambda/\sqrt{\log m}\), explicitly notes the unresolved negative side, and describes the prime-subset and exceptional-character/index-two technique in §3. The publisher PDF download was inaccessible at attempted routes; the publisher's full-text OCR, including these precise clauses, was directly read (January 2, 2027). The Handbook of Number Theory II, J. Sándor and B. Crstici, 2004, pp.363–364, Eqs. (247)–(249), corroborates the moving one-sided bounds and all-residue threshold. We do not claim first qualitative resolution of Hall's conjecture in view of [A]'s implicit stronger rank law.

[EH] P. Erdős and R. R. Hall, *Proof of a conjecture about the distribution of divisors of integers in residue classes*, Mathematical Proceedings of the Cambridge Philosophical Society 79 (1976), 281–287, DOI 10.1017/S0305004100052270, actual primary PDF https://citeseerx.ist.psu.edu/document?doi=d5fd59ee1c76795a0a924399f698010ae13a806a&repid=rep1&type=pdf#page=1 . The theorem on p.281 gives the Gaussian critical transition for the **finite sampling** count of integers n<x having some divisor in every reduced residue class, with modulus k on the scale 2^(loglog x+(c+o(1))sqrt(loglog x)). Its pp.281–284 lemma and proof give the index-two conditional group coverage and iterative extra-label method, and pp.285–286 use the exceptional-character harmonic prime bias. This historical Gaussian-scale work is closely related and explicitly credited. It is not the present fixed-modulus natural-density law for a separate divisor cutoff Y and its uniform quantitative rate, high-size squarefree coverage, or joint first thresholds.

[ER] P. Erdős and A. Rényi, *Probabilistic methods in group theory*, Journal d'Analyse Mathématique 14 (1965), 127–138. Group subset-product coverage antecedent credited by Hall; the quantitative elementary group bounds used here are fully proved above.

[MV] H. L. Montgomery and R. C. Vaughan, *Multiplicative Number Theory I. Classical Theory*, Cambridge Studies in Advanced Mathematics, chapter 11, Theorem 11.16, equations (11.23)–(11.24), Corollary 11.17, printed pp.378–379, actual author-hosted PDF https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf#page=21 . The stated effective uniform prime-progression estimate with its exceptional term was directly checked. It is crucial not to substitute a false Siegel–Walfisz range at \(z=\exp((\log m)^4)\).

[A] Earlier all-modulus fine-rank and marked least-divisor law, January 1, 2027, immutable manuscript https://github.com/blakestone-x/math/blob/e2cc47df550a4ad8b80b28cab802c57bcc40c67c/Number-Theory/ErdosHall-DivisorsOneModuloAllGrowingModuli-ExactPrimeRankMarkedMinimumAndExcludedPrimeShiftLaw-697-20270101/paper.md , actual Theorem 1 and §2. Prime-modulus parent https://github.com/blakestone-x/math/blob/cc8266be2a8bc412f5609094911ada0e3b5444ee/Number-Theory/ErdosHall-DivisorsOneModuloGrowingPrime-ExactPrimeRankAndMarkedMinimalDivisorLaw-697-20270101/paper.md . Both prior scope and the qualitative implication are expressly credited in §7.

The standard inputs CRT, prime Mertens/PNT, the effective exceptional-zero progression estimate, and Berry–Esseen are classical. The proof retains every possible exceptional character and works for every growing integer modulus. It does not presume GRH, a uniform natural-density approximation in growing finite integer intervals, exact first-rank coverage fluctuations, or a first fixed-parameter threshold result. Primary Hall PDF unavailable but publisher full-text OCR directly verified; no absolute priority claim is made. Current exact broad search of Hall/divisor residue critical Gaussian results and registry screen 09:33 UTC (WRS 14,045 and AIRR 5,368) found no external matching quantitative/all-unit high-size result. Own gate at e2cc47df found precisely [A] and its prime parent; their implicit qualitative Gaussian consequence is proved and credited. Root, comb, and discovery independently cold-reconstructed the complete mathematical argument (34,790-byte mathematical freeze; 36,280-byte attribution update adding the direct Erdős–Hall 1976 antecedent) and returned HARD. They specifically checked the effective exceptional progression term, conditional residue coupling and group signs, all-target amplification, small-only identity exclusion, reserved top range, uniform Berry–Esseen and joint law. Final scope frozen; not external peer review.
