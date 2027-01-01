# A discrete prime-rank law and a marked point process for divisors equal to one modulo a growing prime

Research manuscript, January 1, 2027. Independent cold review requested.

## Abstract

The 1979 problem of Erdős on the density of integers possessing a nontrivial divisor congruent to one modulo \(q\) below \(\exp(q^\alpha)\) was solved by Hall in 1992, with threshold \(\alpha_0=1/\log 2\). We study a finer statistic instead of claiming the old threshold as new. For prime \(q\to\infty\), we determine the limiting law of the first eligible largest-prime rank to within a single rank, including its dyadic phase and a random correction for prime powers. We also determine the full joint law of that rank and the least eligible divisor, with the latter measured in units of the logarithm of the prime at rank \(\lfloor\log_2(q-1)\rfloor\). The limiting process is a marked Poisson process conditional on a two-sided exponential-spacing environment and the finite prime-power correction. The proof combines a uniform Boolean-matrix counting argument over cyclic groups, a prefix-residue injectivity estimate, and a Siegel–Walfisz coupling for logarithmic prime bins. We use natural density for each fixed \(q\) followed by \(q\to\infty\); no uniform finite-\(X\) statement is asserted.

## 1. Source and exact law

Erdős [E, printed p. 81] defines \(A(d,\alpha)\) as the density of integers possessing a divisor \(D\equiv1\pmod d\) with \(1<D<\exp(d^\alpha)\), and conjectures a threshold between 0 and 1. Hall [H, J. Number Theory 42 (1992), 313–319] proved the threshold \(\alpha_0=1/\log 2\). The publisher abstract directly confirms the solved threshold; the handbook [HB, Ch. 4 §12, Eqs. (248)–(249)] identifies its value and further moving-parameter estimates. The earlier Erdős–Hall work on divisor residues already gave Gaussian-scale coverage laws (see [HB, Eq. (247)]). We do not claim a first Gaussian transition, nor a new answer to the solved #697. The finer prime-rank process below is our scope.

For an integer \(n\), write its distinct prime factors in increasing order \(p_1(n)<p_2(n)<\cdots\). Put
\[
 J_q=\left\lfloor\frac{\log(q-1)}{\log 2}\right\rfloor,\qquad
 \theta_q=\frac{\log(q-1)}{\log 2}-J_q.
\]
The least eligible divisor is
\[
 D_q(n)=\min\{d:d\mid n,\ d>1,\ d\equiv1\pmod q\},
\]
with \(D_q=\infty\) if the set is empty. Define the first successful largest-prime rank
\[
 R_q(n)=\min\{r:\text{some eligible divisor has all prime factors among }p_1(n),\ldots,p_r(n)\},
\]
with \(R_q=\infty\) otherwise. Thus \(R_q\) is a rank of the largest prime factor of **some** eligible divisor, not necessarily of \(D_q\). We center at \(J_q\) and normalize the least divisor by
\[
 L_q(n)=\frac{\log D_q(n)}{\log p_{J_q}(n)}.
\]
On the exceptional set where \(p_{J_q}\) does not exist, define \(L_q=\infty\). For fixed \(q\), this exception has natural density zero. We use \(q\ge3\).

Hereafter each limiting distribution for fixed \(q\) is under natural density, namely uniform \(1\le n\le X\) followed by \(X\to\infty\). We make the existence of all required fixed-\(q\) distributions explicit in Section 2; no assertion is made for \(q=q(X)\).

Let \((E_p:p\text{ prime})\) be independent geometric valuations, with \(\Pr(E_p=a)=(1-1/p)p^{-a}\), \(a=0,1,\ldots\). Define
\[
 W=\prod_{p:E_p\ge2}\frac{E_p+1}{2}.
\]
Almost surely only finitely many factors occur, since \(\sum_p p^{-2}<\infty\). Moreover \(W\ge1\) and \(\mathbb EW<\infty\), since each factor has expected value \(1+O(p^{-2})\).

Independently take iid mean-one exponential variables \(A_i\), \(i\in\mathbb Z\), and build a two-sided spacing sequence \(T_0=0\), \(T_j-T_{j-1}=A_j\) for every integer \(j\). Write \(V_j=e^{T_j}\). Thus \(V_0=1\), \(V_j\to0\) as \(j\to-\infty\), \(V_j\to\infty\) as \(j\to\infty\), and \(\sum_{i<j}V_i<\infty\) almost surely for each \(j\). For each \(j\), let \(\nu_j\) be the following probability measure depending on \(V\):
\[
 \nu_j=\mathcal L\left(V_j+\sum_{i<j} B_i V_i\,\middle|\,V\right),               \tag{1}
\]
where \(B_i\) are independent fair Bernoulli variables (fresh for this measure). This is a random probability measure on positive reals, describing the energy of a uniform Boolean subset with prescribed largest index \(j\).

**Theorem 1.** For every sequence of primes \(q\to\infty\) with \(\theta_q\to\theta\in[0,1]\), the pair
\[
 (R_q-J_q,L_q)
\]
converges in law to \((R_\theta,L_\theta)\), as follows. Conditional on \(W,V\), independently for every \(j\in\mathbb Z\) take a Poisson point process of positive marks with finite intensity measure
\[
 \lambda_j\nu_j,\qquad \lambda_j=W\,2^{j-1-\theta}.                            \tag{2}
\]
Then \(R_\theta\) is the smallest index of a nonempty process and \(L_\theta\) is the smallest mark of all processes. Both are finite almost surely, and \(L_\theta>0\). For every \(j\in\mathbb Z\), \(t>0\), their joint survival law is
\[
 \Pr(R_\theta>j,L_\theta>t)
 =\mathbb E\exp\left(-W2^{j-\theta}
                  -W\sum_{h>j}2^{h-1-\theta}\nu_h((0,t])\right).               \tag{3}
\]
In particular
\[
 \Pr(R_\theta>j)=\mathbb E\exp(-W2^{j-\theta}),\quad
 \Pr(L_\theta>t)=\mathbb E\exp\left(-W\sum_{h\in\mathbb Z}
                                      2^{h-1-\theta}\nu_h((0,t])\right).       \tag{4}
\]
The second law is continuous on \((0,\infty)\). Formula (4) is a discrete mixed exponential law for the first rank at the exact unit-rank scale; the multiplicative random variable \(W\) is the correction for prime powers, not an unspecified shift.

The same proof gives convergence of all finite windows of the marked process of eligible choices of the large-prime subset, with each subset counted once, and with the smallest matching prefix divisor selected when it exists. This is made precise in Section 6. This marked process yields the global least eligible divisor, not just a minimum within a deterministic cutoff. The choice of phase subsequence is explicit: \(\theta_q\) may approach 1 from below, yielding the law indexed by \(\theta=1\) with the stated centering. No reflection or phase averaging is implicit.

## 2. Passage to the independent prime model

For fixed \(q\) the valuations \(v_p(n)\) at any fixed finite set of primes converge jointly in distribution to the independent \(E_p\), by CRT and truncation of the exponents. Explicitly, prescribing \(v_p=a_p\) uses residue conditions modulo \(\prod p^{a_p+1}\); its natural density is \(\prod (1-1/p)p^{-a_p}\), and the omitted exponent tails are bounded by \(\sum p^{-A}\) both arithmetically and in the model.

In the independent model infinitely many primes have \(E_p\ge1\) almost surely by Mertens and Borel–Cantelli. Infinitely many primes congruent to 1 modulo the fixed \(q\) are selected almost surely, since their reciprocal sum diverges by the prime number theorem in this fixed progression. Therefore \(p_{J_q},R_q,D_q\) are finite almost surely in the model. To transfer all their joint probabilities to natural density, truncate to primes \(\le H\), and retain the good event that at least \(J_q\) such primes are selected and at least one eligible divisor \(d\le H\) exists. On this event the least eligible divisor is determined by the truncated valuations, because any divisor using a prime \(>H\) is \(>H\); the first successful rank is determined too, since a successful rank with largest prime \(\le H\) is already known. The probability of the good event tends to 1 as \(H\to\infty\) in the model. For fixed \(H\) its complement has the same limiting natural density by CRT. Thus bounded test functions of these statistics can be approximated uniformly by truncated finite-coordinate functions with limiting error tending to zero. This proves the fixed-\(q\) natural-density law and identifies it with the independent model, even for events with boundary atoms. The same truncation applies to any finite prescribed prime-rank window. From now on we work in this probability model, with \(q\) varying.

We exclude the prime \(q\) itself in prefix and later factors; the event \(E_q>0\) has probability \(1/q\), hence can be discarded. This also ensures all considered divisor residues lie in the cyclic unit group
\[
 G=(\mathbb Z/q\mathbb Z)^\times,\qquad M=q-1.
\]

## 3. Early prefix: injectivity with quantified exceptional probability

Fix a small constant \(\delta\in(0,1/20)\) throughout Sections 3–7, and send \(q\to\infty\) first. Define
\[
 z=\exp(q^\delta),\qquad z_0=q^{4\delta},\qquad
 m=\prod_{\substack{p\le z\\p\ne q}}p^{E_p},\qquad
 m_0=\prod_{\substack{p\le z_0\\p\ne q}}p^{E_p}.
\]
Small finite differences when either cutoff is nonintegral have no effect on the estimates. Put \(\omega=\omega(m)=\#\{p:E_p\ge1,p\le z,p\ne q\}\), \(A=\tau(m)\), and
\[
 W_q=A/2^\omega.
\]
Then \(W_q\to W\) almost surely, as \(z\to\infty\), because removing \(q\) can affect the finite product of exceptional prime powers only finitely often. Also \(W_q\le W\). Mertens gives \(\mathbb E\omega=\delta\log q+O(1)\) and \(\operatorname{Var}(\omega)\le\mathbb E\omega\), so \(\omega/\log q\to\delta\) in probability.

**Lemma 2.** Except on an event of probability at most \(4\delta+o(1)\), all positive divisors of \(m\) represent distinct classes in \(G\).

Proof. First, \(\mathbb E\log m_0=\sum_{p\le z_0,p\ne q}\log p/(p-1)\le(4\delta+o(1))\log q\), by PNT partial summation (indeed the standard Mertens estimate suffices). Markov therefore gives
\[
 \Pr(m_0\ge q)\le4\delta+o(1).                                      \tag{5}
\]
The probability of any squared prime \(p>z_0\) dividing \(m\) is \(O(z_0^{-1})\). On their complement, a collision between distinct divisors with no differing exponents at primes \(>z_0\) is impossible: cancel their common larger-prime factors, leaving two distinct positive divisors of \(m_0<q\) representing the same residue modulo \(q\). Any collision must therefore have some prime \(z_0<p\le z\) occurring in exactly one of its divisors. Write the two divisors as \(pa,b\), where \(a,b\mid m_{-p}\) and \(m_{-p}\) is \(m\) with the entire \(p\)-part removed. The congruence prescribes \(p\equiv b/a\pmod q\), since \(q\nmid m\).

We use the following uniform elementary bound for the total reciprocal weight of possible primes, or indeed integers, in any prescribed nonzero class:
\[
 \sum_{\substack{z_0<p\le z\\p\equiv c\ (q)}}\frac1p
 \le \frac1{z_0}+\frac{1+\log z}{q}.                               \tag{6}
\]
There is at most one integer in this class below \(q\); for the remaining terms \(p=c+jq\) with \(j\ge1\), sum \(1/(jq)\) up to \(z/q\).

Here we must not wrongly assume independence of the residual divisor array and the selection of its distinguished prime across different choices of \(p\). For each \(p\), the law of \(m_{-p}\) is the law of \(m\) conditional on \(E_p=0\), by prime independence. For any nonnegative function \(f\) this gives
\[
 \mathbb E f(m_{-p})
 =\frac{\mathbb E[f(m)1_{\{E_p=0\}}]}{1-1/p}\le2\mathbb E f(m).
\]
Independence of \(E_p\) and \(m_{-p}\) for that fixed \(p\) bounds the probability of any collision with a differing large prime by
\[
 \begin{split}
 &\sum_{\substack{z_0<p\le z\\p\ne q}}\frac1p
    \mathbb E\sum_{a,b\mid m_{-p}}1_{\{p\equiv b/a\ (q)\}}\\
 &\quad\le 2\,\mathbb E\sum_{a,b\mid m}
           \sum_{\substack{z_0<p\le z\\p\equiv b/a\ (q)}}\frac1p\\
 &\quad\le 2\,\mathbb E\tau(m)^2
         \left(\frac1{z_0}+\frac{1+\log z}{q}\right).                \tag{7}
 \end{split}
\]
The enlargement in the first line is valid because all terms are nonnegative; we dropped \(E_p=0\) only after replacing the conditional expectation by the displayed upper bound. The exact geometric Euler product is
\[
 \mathbb E\tau(m)^2=\prod_{p\le z,p\ne q}
      (1-1/p)\sum_{a\ge0}(a+1)^2p^{-a}
 =\prod_{p\le z,p\ne q}\frac{1+1/p}{(1-1/p)^2}
 \ll(\log z)^3=q^{3\delta}.
\]
Hence (7) is \(O(q^{-\delta}+q^{4\delta-1})=o(1)\). Combine with (5) and the repeated-prime exception to prove the lemma. \(\square\)

On the good prefix event define the target set
\[
 \mathcal T=\{d^{-1}\pmod q:d\mid m\}\subseteq G.                   \tag{8}
\]
It has exactly \(A=\tau(m)\) elements, every target represents one prefix divisor, and the only prefix divisor congruent to 1 is the trivial divisor 1. The identity target is included, but we will test only **nonempty** subsets of later primes. Thus every successful subset yields one nontrivial eligible divisor, without an extra atom from the empty subset. Even on the bad prefix event we may define \(\mathcal T\) by (8); only its exact cardinality and no-prefix-hit property are lost, and we will bound all effects of this event by \(4\delta+o(1)\).

The moving cutoff \(z=\exp(q^\delta)\) is important. A cutoff \(\exp((\log q)^C)\) would not put the modulus \(q\) in the classical Siegel–Walfisz range for any fixed constant exponent. We keep \(\delta>0\) fixed until the end.

## 4. Exact coupling of large-prime marks

Order the selected primes strictly above \(z\). With probability \(1-o(1)\) their valuations are all 1: \(\sum_{p>z}p^{-2}\to0\). We couple their logarithmic positions
\[
 u=\log\log p
\]
and residue classes in \(G\), for a finite moving interval in \(u\), to a rate-one Poisson process with independent uniform residue labels.

Choose \(C>10+2/\log2\). In \([\delta\log q,C\log q]\) partition the \(u\)-axis into intervals of length at most \(\Delta=(\log q)^{-3}\), the possible short last interval included. For each prime in this interval its selection \(1_{\{E_p\ge1\}}\) is an independent Bernoulli of parameter \(1/p\). The total variation distance from independent Poisson counts of the same means is \(O(\sum_{p>z}p^{-2})=o(1)\) by elementary one-coordinate Poisson approximation and product coupling. Thus the marked number of primes in each bin and residue \(a\in G\) is within \(o(1)\) in total variation of independent Poisson counts of means
\[
 b_{I,a}=\sum_{\log\log p\in I,\ p\equiv a\ (q)}1/p.
\]

We use the standard Siegel–Walfisz theorem with its exponent fixed in terms of \(\delta\). For \(P\ge z\), \(q\le(\log P)^{1/\delta}\). Thus uniformly for all real \(P\le Q\) with \(P\ge z\), all reduced \(a\bmod q\), partial summation of
\(\pi(t;q,a)=\operatorname{Li}(t)/M+O_\delta(t e^{-c_\delta\sqrt{\log t}})\)
gives
\[
 \sum_{\substack{P<p\le Q\\p\equiv a(q)}}\frac1p
 =\frac{\log\log Q-\log\log P}{M}
   +O_\delta((1+\sqrt{\log P})e^{-c'_\delta\sqrt{\log P}}).           \tag{9}
\]
For the error integral substitute \(v=\sqrt{\log t}\) and extend its upper endpoint to infinity; lower endpoint and upper endpoint terms satisfy the same bound, decreasing for sufficiently large \(P\). There are \(O((\log q)^4)\) bins and \(M\le q\) residues. The sum of absolute errors in (9) over all bins and labels is therefore \(o(1)\), since \(\sqrt{\log z}=q^{\delta/2}\). Independent Poisson variables of means \(b,b'\) can be coupled to agree with failure probability at most \(|b-b'|\), by the additive independent Poisson construction. We obtain the claimed coupling to a homogeneous rate-one Poisson process with iid uniform labels in \(G\), with probability \(1-o(1)\) of agreeing on all bin-label counts. Endpoints can be assigned half-open consistently; an exact prime on an endpoint contributes at most \(1/z\) to the bound, absorbed even after summing all bin-residue pairs.

The probability that some bin contains at least two Poisson points is \(O(\sum_I |I|^2)=O(\Delta\log q)=o(1)\). On the simultaneous good event every ordered selected prime in this interval can thus be matched to an ordered Poisson point with the same residue and \(u\)-coordinate error at most \(\Delta\). The Poisson point locations within bins can be sampled uniformly independently of all labels. The entire construction is independent of the prefix valuations \(E_p,p\le z\); this follows from independent disjoint-prime laws and taking the auxiliary Poisson coupling on the future variables alone.

Let
\[
 k_0=J_q-\omega.
\]
With probability \(1-o(1)\), \(k_0\to\infty\) linearly in \(\log q\) and \(k_0\le J_q\). For every fixed integer \(J>0\), the first \(k_0+J\) future points lie in the coupling interval with probability \(1-o(1)\), by the law of large numbers for the Poisson count there (mean \((C-\delta)\log q\), strictly greater than \(J_q+J\)). We may realize the Poisson process on an infinite half-line from \(\delta\log q\), using this finite interval only for the coupling. Its successive interarrival times are iid mean-one exponentials, independent of all labels and of the prefix. Center the positions at the \(k_0\)-th future point \(U_{k_0}\) and put
\[
 v_i=\exp(U_{k_0+i}-U_{k_0}),\qquad -k_0<i\le J.                   \tag{10}
\]
For every fixed set of indices the \(v_i\) have exactly the law of the corresponding \(V_i\) when these indices exist. Since \(k_0\) depends only on the prefix, the finite centered spacing law conditional on \(k_0\) is independent of that prefix. For the entire preceding sequence, couple by extending the preceding interarrivals by iid exponentials to the left: the vector \((v_i)_{-k_0<i\le J}\) can be treated as the corresponding restriction of a two-sided \(V\) independent of the prefix. Its omitted series tail tends to zero in probability as \(k_0\to\infty\), because almost surely \(\sum_{i<0}V_i<\infty\).

For actual primes \(p_{\omega+\ell}\) in this interval, agreement in the bins gives uniformly
\[
 \frac{\log p_{J_q+i}}{\log p_{J_q}}=v_i e^{O(\Delta)}
       \quad(-k_0<i\le J).                                       \tag{11}
\]
Moreover \(\log m/\log p_{J_q}\to0\) in probability. Indeed \(\mathbb E\log m\ll\log z=q^\delta\). Choose a fixed \(\epsilon>0\) less than one quarter of \(1/\log2-\delta\). With high probability \(k_0>(1/\log2-\delta-\epsilon)\log q\); the sum of its independent exponential waiting times is at least \(k_0/2\) with probability \(1-o(1)\), uniformly since \(k_0\to\infty\). Thus \(U_{k_0}\ge(\delta+c_\delta)\log q\) with high probability for some fixed \(c_\delta>0\). Then \(\log p_{J_q}\ge q^{\delta+c_\delta/2}\) for large \(q\), by the bin error. Markov for \(\log m\) proves the asserted ratio convergence. This shows that the prefix affects exactly the multiplicity correction and target residues, but contributes negligible logarithmic energy at the critical rank.

## 5. Uniform Boolean-subset Poisson lemma over cyclic groups

Here is the only new finite-group ingredient needed. It is a marked and arbitrary-target refinement of the Boolean-rank moment argument in our earlier finite-group subset-sum paper [P]. We supply its proof, in particular the rank-defect estimate which must remain uniform despite the growing target set.

**Lemma 3.** Let \(G\) be cyclic of size \(M\to\infty\), let \(\mathcal T\subseteq G\) be any nonempty deterministic set of size \(A\), and choose \(k\to\infty\) independent uniform \(g_1,\ldots,g_k\in G\). Write the group additively for this lemma. Suppose
\[
 2^k A/M\le C_0
\]
for a fixed \(C_0\). For every deterministic function \(h:\{0,1\}^k\setminus\{0\}\to[0,1]\), put
\[
 H=\prod_{a\ne0}(1-h(a)1_{\{\sum_i a_i g_i\in\mathcal T\}}),\qquad
 \mu=\frac{A}{M}\sum_{a\ne0}h(a).
\]
Then
\[
 \mathbb EH=e^{-\mu}+o(1),                                       \tag{12}
\]
uniformly in \(\mathcal T,h\) and \(M,A\) in the stated regime, as \(k\to\infty\). The conclusion applies to a finite union of mutually disjoint classes of subsets, with deterministic marks and arbitrary bounded nonnegative continuous test functions, by choosing \(h(a)=1-e^{-f(\text{mark}(a))}\) on the included classes, zero elsewhere.

Proof. Fix a moment order \(r\). For an ordered \(r\)-tuple of distinct nonzero binary column vectors \(a^{(1)},\ldots,a^{(r)}\), consider the \(k\times r\) matrix of these columns over the rationals. If its rational rank is \(s\ge1\), choose \(s\) independent columns and then an invertible \(s\times s\) integer minor \(D\) on some rows. The determinant has absolute value bounded in terms of \(r\) alone. Conditional on the labels in all other rows, the \(s\) selected linear forms have distribution uniform on a translate of the image of the group homomorphism \(D:G^s\to G^s\) (using the transpose if needed). Its kernel size is at most \(|\det D|^s\): multiplication by the adjugate shows that every kernel coordinate is annihilated by \(\det D\), and in a cyclic group that torsion subgroup has size at most \(|\det D|\). Hence every prescribed value of those \(s\) forms has conditional probability at most \(C_r/M^s\). Requiring all \(r\) forms to land in \(\mathcal T\) in particular requires those \(s\) forms to land there, so
\[
 \Pr(\text{all }r\text{ hit})\le C_r (A/M)^s.                      \tag{13}
\]
The power \(s\), rather than \(r\), is essential and makes the estimate uniform in a possibly large \(A\).

A rational rank-\(s\) matrix has all its rows in an \(s\)-dimensional real subspace of \(\mathbb R^r\) spanned by \(s\) members of \(\{0,1\}^r\); there are at most \(2^{rs}\) such spans. Projection onto some \(s\) coordinate columns is injective on the row span. Therefore its intersection with the binary cube has at most \(2^s\) elements. If equality holds, every binary pattern in the projected coordinates occurs in the intersection. Each of the remaining coordinates is a linear form on the \(s\) coordinates taking only values 0 and 1 on the full binary cube. Evaluation on each unit vector makes its coefficients 0 or 1; evaluation on sums of two unit vectors makes at most one coefficient 1. So this form is zero or a single coordinate projection. For \(s<r\), that would make one of the original columns zero or duplicate another, contradicting the tuple restriction. Hence for \(s<r\) the row-span intersection has at most \(2^s-1\) elements. The number of such tuples is at most \(C_r(2^s-1)^k\). Combined with (13) their total is bounded by
\[
 C_r(2^s-1)^k(A/M)^s
 \le C_r C_0^s(1-2^{-s})^k=o(1).                                 \tag{14}
\]
This argument is valid for cyclic groups of any order, including arbitrarily even composite order and all determinant torsion; it uses rational rank only for selecting the bounded-size minor.

For rank \(r\), call a tuple typical if its rows include all \(r\) singleton coordinate row patterns. Conditioning on labels outside one chosen row of each singleton makes the \(r\) sums mutually independent uniform elements of \(G\), since the matrix on these rows is the identity. Its probability of all hits is exactly \((A/M)^r\). There are at most \(r(2^r-1)^k\) atypical tuples, by failure of at least one singleton row; (13) with \(s=r\) shows their total contribution is \(o(1)\) by the same geometric gap. Also, when multiplying the full unrestricted \(r\)-fold sum \((\sum_{a\ne0}h(a))^r\) by \((A/M)^r\), the tuples with repeated columns contribute at most \(C_r 2^{(r-1)k}(A/M)^r=o(1)\). The estimates remain valid for all products of weights \(h\in[0,1]\). Thus the weighted distinct-tuple factorial sum equals \(\mu^r+o(1)\), uniformly for each fixed \(r\).

Finally use finite Bonferroni inequalities for the product defining \(H\). For deterministic \(h(a)\in[0,1]\), these are the ordinary inclusion-exclusion inequalities applied to independent auxiliary Bernoulli variables of probabilities \(h(a)\) conditional on the hit indicators. The signed sums through consecutive even and odd orders bracket \(\mathbb EH\); for each fixed order the factorial terms converge uniformly to \(\mu^r/r!\). Since \(0\le\mu\le C_0\), the remainders in the exponential series tend uniformly to zero as the truncation order tends to infinity. This proves (12) without an assumption about determinacy of a global moment sequence. \(\square\)

## 6. Finite rank windows of marked successes

Fix \(J>0\), and work on the good events of Sections 3–4. Consider all Boolean subsets of the first \(k=k_0+J\) future primes (large exponents are 1 on the good event). Classify a nonempty subset \(a\) by the largest index \(k_0+j\) it contains. For \(-J\le j\le J\) this means exactly \(a_{k_0+j}=1\) and all higher coordinates zero. There are \(2^{k_0+j-1}\) such choices, uniformly indexed by their lower free bits. They hit the target (8) precisely when their product can be multiplied by a divisor of \(m\) to be congruent to 1 modulo \(q\). On the prefix good event that divisor is unique. Let \(s(a)\) be the logarithm of the resulting eligible divisor divided by \(\log p_{J_q}\).

The residue coupling of Section 4 permits us to replace the true residue labels by independent uniform labels in \(G\), unconditionally simultaneously for all tests on those labels with error \(o(1)\) in probability. Crucially the coarse Poisson positions and all residue labels are independent, and are independent of the prefix. Conditional on the prefix and the entire relevant Poisson position sequence, apply Lemma 3 with deterministic mark for class \(j\)
\[
 s^*(a)=v_j+\sum_{-k_0<i<j} a_{k_0+i} v_i.                         \tag{15}
\]
The conditional intensity normalization is exact:
\[
 \frac{A}{M}2^{k_0+j-1}
 =W_q\,2^{j-1-\theta_q},\qquad
 \frac{A}{M}2^{k_0+J}=W_q 2^{J-\theta_q}.                        \tag{16}
\]
For any fixed upper cutoff \(K\) on \(W_q\), the second expression is bounded, so the uniform lemma applies. We may discard \(W_q>K\) at cost at most \(\Pr(W>K)\) and send \(K\to\infty\) afterwards. There is no conditioning on a successful residue event in the coupling. The good prefix event depends only on the prefix; we can apply the uniform bounds on it and use a direct probability bound for its complement. Repeated large primes and coupling failure were already discarded unconditionally.

Write \(\nu_{j,k_0}\) for the conditional law of (15) for a uniform choice of its lower bits. It equals the Bernoulli convolution of the finite preceding weights in (10) plus \(v_j\). As \(k_0\to\infty\), extend the two-sided sequence by the coupling described after (10). For each fixed \(j\), \(\nu_{j,k_0}\) converges weakly in probability to \(\nu_j\), since the omitted sum \(\sum_{i\le-k_0}V_i\) tends to zero and bounds the absolute energy error uniformly in all free bits. The centered sequence \(V\) has its fixed two-sided law independent of the prefix. The joint law \((W_q,V)\) thus converges to \((W,V)\) with independence: for example on this coupling use \(W_q\to W\), and the finite sequence dependence on \(k_0\) is exactly a random truncation of a \(V\) independent of all prefix factors.

For a family of bounded nonnegative continuous test functions \(f_j\) on the positive reals, Lemma 3 applied with \(h(a)=1-e^{-f_j(s^*(a))}\) on class \(j\in[-J,J]\) gives the conditional joint Laplace functional
\[
 \exp\left(-\sum_{j=-J}^J W_q 2^{j-1-\theta_q}
                  \int(1-e^{-f_j(t)})\,d\nu_{j,k_0}(t)\right)+o(1)              \tag{17}
\]
on each fixed cutoff \(W_q\le K\), uniformly in the admissible prefix and marks as \(k_0\to\infty\). The comparison is to a Poisson point process in each class, with independent classes conditional on the environment. In (17) \(k_0\) may be random; by the concentration after (10) its lower bound tends to infinity in probability, so the uniform error vanishes in expectation.

The true energy differs from \(s^*(a)\) by at most
\[
 (e^{O(\Delta)}-1)\sum_{-k_0<i\le J}v_i +\frac{\log m}{\log p_{J_q}}=o_{\Pr}(1), \tag{18}
\]
uniformly over every Boolean subset in the window, by (11), the prefix ratio estimate, and tightness of the two-sided positive sum through a fixed upper index \(J\). This compares all energies even though for the true matching prefix divisor, its value depends on the residue labels. Its logarithm is between 0 and \(\log m\), which is all that is used. The number of hits in the window is tight on \(W_q\le K\): in the independent future model its expected value is at most \(2^k A/M\) because every nonempty subset sum is uniform. Bin-coupling failure and other exceptional events have already been removed, so this tightness transfers. Consequently (18) allows replacement of \(s^*\) by the true marks in all bounded continuous Laplace tests: first restrict to a high-probability compact energy interval and bounded number of hits, use uniform continuity there, then let the bounds grow. Alternatively bounded Lipschitz tests already determine the law of finite point measures. Tests with intervals follow at continuity endpoints.

The complete argument shows that for each fixed \(J\), any bounded continuous test of the finite rank-window point measures jointly with the finite spacing environment and bounded continuous functions of \(W_q\) has a limiting expectation as in (17), up to an error at most \(O(\delta)\). Indeed our good prefix probability failure is at most \(4\delta+o(1)\), and bad-prefix observables are bounded. All other probabilistic errors disappear for fixed \(\delta\) and then \(q\to\infty\). The limiting expression, with \(W,V,\theta\), does **not** depend on \(\delta\). Let \(\delta\downarrow0\) after \(q\to\infty\): the law of the true rank-window process, which can equivalently be defined using only its actual eligible divisors and first-prime ranks where all later exponents are 1, has the exact limit (2). More precisely, to avoid dependence of the definition on the chosen prefix cutoff, one can define the true process as one atom for **each eligible divisor** whose largest-prime rank belongs to \([-J,J]+J_q\). On the good prefix and squarefree-future events this equals the subset process exactly, since each subset corresponds to a unique prefix divisor and distinct subsets give distinct integer divisors. Outside those events the probability is at most \(4\delta+o(1)\), regardless of possible extra atoms. This canonical process is independent of \(\delta\). This proves convergence of its Laplace functionals and the stated joint finite-window marked law along every phase subsequence. No assumption about a limit of independent models with an unspecified moving cutoff is needed.

## 7. Recovering the global first rank and least divisor

We verify both tails directly, because convergence of finite rank windows alone is not enough for a global minimum.

For the early tail \(R_q-J_q<-J\), on the good prefix event there is no nontrivial eligible divisor using prefix primes alone. If \(k_0-J\ge1\), an eligible divisor before rank \(J_q-J\) must come from a nonempty subset of the first \(k_0-J\) future primes and a matching prefix divisor. By the residue coupling, for fixed \(J\), the probability of such a hit conditional on the prefix is bounded by
\[
 \frac AM(2^{k_0-J}-1)\le W_q 2^{-J-\theta_q}.
\]
If \(k_0-J<1\), the early hit would require a prefix hit, which is absent on the good event; this case also has probability \(o(1)\) for fixed \(J\). Taking expectations, allowing coupling and prefix exceptions, and then taking \(q\to\infty\) followed by \(\delta\downarrow0\), gives
\[
 \limsup_{q\to\infty}\Pr(R_q-J_q<-J)\le2^{-J}\mathbb EW.             \tag{19}
\]
The bound also works for the probability of **any** hit with rank below the window, regardless of its mark. In the limit process, the expected number of points with indices \(j<-J\) is bounded by the same quantity because the intensities form a geometric series. Thus dropping all early points is justified in both actual and limiting laws.

For the upper tail of the first rank, finite-window convergence and (19) give (for example) the limit of the probability of no hits at ranks \(-J,\ldots,j\) as \(\mathbb E\exp(-\sum_{h=-J}^j\lambda_h)\), for each fixed integer \(j\). Let \(J\to\infty\) and use (19), obtaining \(\Pr(R_q-J_q>j)\to\mathbb E e^{-W2^{j-\theta}}\). In particular this upper tail tends to zero as \(j\to+\infty\), uniformly along the given phase subsequence, since \(W\ge1\).

For the global least divisor fix \(t>0\). Any eligible divisor of rank \(>J_q+J\) has logarithmic energy at least \(\log p_{J_q+J+1}/\log p_{J_q}\), since it contains that prime or a larger one. By (11), its probability of being at most \(t\) in this normalized scale is bounded by the probability the last ratio is \(\le t\), which converges to \(\Pr(V_{J+1}\le t)\). This statement uses only the centered spacing coupling, not the prefix injectivity good event, and holds for each fixed \(J\) because \(k_0\) is positive and the relevant Poisson points lie in the interval with high probability. As \(J\to\infty\) that limiting probability tends to zero, since \(V_j\to\infty\). No later prime can create an exception when the first excluded prime already has greater normalized logarithm. In the limit process \(\nu_j\) is supported on \([V_j,\infty)\), so for large positive \(j\) it contributes no mark at most \(t\). Combining this and (19), finite windows determine the joint events of no hits before a specified rank and no mark at most \(t\).

For completeness each conditional measure \(\nu_j\) is atom-free. With any \(N\) distinct preceding indices, conditioning on all other Bernoulli variables in (1), the subsets of those \(N\) positive weights giving one prescribed sum form an antichain under inclusion. Sperner's theorem bounds their number by \(\binom N{\lfloor N/2\rfloor}\), so the conditional point mass is at most \(O(N^{-1/2})\), uniformly in the conditioned sum and the weights. Let \(N\to\infty\). Hence no fixed energy \(t>0\) is a boundary atom in any finite-window limiting mark test. Conditional independent Poisson point measures, with support as above, also have no atoms at a fixed \(t\) in the union over countably many indices. This establishes the continuity claimed in (4).

The limit process has almost surely finitely many points at negative indices because \(\sum_{j\le0}\lambda_j<\infty\), and conditional on \(W,V\) the probability of no points at any index is zero since \(\sum_{j\ge1}\lambda_j=\infty\). Therefore its earliest occupied index is finite. Given \(V_j\to\infty\) for \(j\to+\infty\), every bounded energy interval contains points from only finitely many positive indices, and the total negative-index population is finite. All marks are positive. The global minimum is consequently positive, finite, and attained almost surely. Equations (3)–(4) follow by the conditional Poisson void probability: for every \(h\le j\) exclude its whole population, and for every \(h>j\) exclude the subset of marks in \((0,t]\). The former total intensity is \(\sum_{h\le j}\lambda_h=W2^{j-\theta}\), the latter sum has only finitely many nonzero terms by its support. The pure mark void formula follows similarly, with a summable negative-index tail. The truncation arguments show both arithmetic statistics converge jointly to these probabilities; tightness of the rank is given above and tightness of the positive mark follows the limiting proper positive finite law and convergence of its distribution function. This completes Theorem 1.

## 8. Discussion and scope

The rank statistic uses the first possible largest-prime rank, while the least integer divisor uses the least logarithmic energy. Their dependence is encoded by the common marked process, not by identifying the two optimizing subsets. Even if a successful divisor is first produced at an early rank, a later-rank success may have smaller energy, and the upper-tail argument in Section 7 is needed to recover the actual least divisor.

The dyadic phase \(\theta\) and discrete scale in (4) are necessary at order one, whereas the old threshold \(\alpha_0\) is an order-\(\log q\) statement in \(\log\log D\). Prime-square corrections are likewise visible at this finer scale. The mechanism is the exact hit-indicator factorial law for widely separated Boolean choices, not a claim of joint independence of all individual subset products. Nontrivial rank-dependent collections contribute negligible factorial mass by (14).

Our model is for prime moduli. The use of a cyclic unit group and the bounded determinant torsion in Lemma 3 are essential to our present proof. No extension to all composite moduli is claimed. In the natural-density interpretation, fix each modulus first, then pass to its phase-sequence limit. We give no explicit uniformity in \(X\) across rapidly growing moduli.

## References and priority scope

[E] P. Erdős, *Some unconventional problems in number theory*, Astérisque **61** (1979), 73–82. Actual original scan https://www.numdam.org/item/AST_1979__61__73_0.pdf , printed p.81, directly read. The original density threshold is the exact source of Erdős #697.

[H] R. R. Hall, *On some conjectures of Erdős in Astérisque, I*, J. Number Theory **42** (1992), 313–319, DOI 10.1016/0022-314X(92)90096-8, https://www.sciencedirect.com/science/article/pii/0022314X92900968 . The actual publisher abstract directly confirms resolution of the original threshold. The complete primary PDF was not accessible through tested publisher routes (HTTP 403); accordingly we make no claim on absolute priority over every detail of Hall's full text. We credit the known threshold and moving-parameter work explicitly. In particular the original problem is solved, not asserted open.

[HB] J. Sándor and B. Crstici, *Handbook of Number Theory II*, Springer, 2004, Ch.4 §12, pp.363–364, Eqs. (244)–(249), especially the Erdős–Hall Gaussian-scale law (247), Hall's threshold \(\alpha_0=1/\log2\) and further moving-parameter estimates (248)–(249). This secondary reference identifies the scope of the solved result, not a substitute for Hall's inaccessible complete text.

[P] Our previous finite-group subset-sum Poisson phase, *Random subset sums: exact Poisson phase in all finite abelian groups and complete binary residual law*, January 1, 2027, immutable repository commit fa4e981a5a491601c422ff0ebac1f51fb87090e3, Combinatorics/MaTangKoide-ErdosHall-RandomSubsetSums-ExactPoissonPhaseAllFiniteAbelianGroups-CompleteBinaryResidualLaw-20270101/paper.md. The finite-mean Boolean-rank approach is credited there; here Lemma 3 proves the required uniform arbitrary-target marked extension specifically for cyclic groups, and Sections 3–7 establish the new arithmetic process transfer.

Standard prime inputs used are Mertens's reciprocal-prime asymptotics, the PNT estimate \(\sum_{p\le x}\log p/(p-1)\sim\log x\), and the classical Siegel–Walfisz theorem uniformly for \(q\le(\log x)^B\) for each fixed \(B\), applied with \(B=1/\delta\). The latter is intentionally invoked only for \(p\ge\exp(q^\delta)\), with fixed \(\delta>0\). The probability law itself is unconditional.

Public current targeted searches returned Hall's already solved threshold, the earlier divisor-residue coverage Gaussian law, and the separate recent arXiv:2606.24872 result on Erdős #768 (having a divisor congruent to 1 modulo every prime factor of the integer), not the present growing-prime first-rank or marked minimum law. The own full tree at 18:00 and raw WRS 14,045 and live AIRR 5,252 screens found no exact matching manuscript; related own finite-group Poisson and divisor-multiplicity coverage work is explicitly distinct. Because Hall's full paper remains inaccessible, priority is stated as a scoped mathematical refinement rather than an absolute first. Independent cold proof and scoped source gate completed as below.


Final audit receipt: root, combinatorics and discovery independently reviewed the full 39,263-byte mathematical version and reconstructed all arguments, including fixed-δ prefix injectivity and δ↓0, the prime-bin residue coupling only in the valid Siegel–Walfisz range, uniform cyclic determinant bound for arbitrary target sets, weighted Boolean factorial sums, marked Cox law and global early/late rank controls. All returned HARD mathematical checks with no gap found. The Erdős 1979 actual original scan, p.81, was verified; Hall's 1992 primary publisher abstract verifies resolution and the cited handbook verifies the threshold and moving estimates, but the complete Hall PDF remains inaccessible via tested routes. The theorem is a fine-law refinement only, not an asserted first solution of #697 or of its Gaussian predecessor. Live AIRR at 18:30 UTC had 5,252 records and targeted full-record search no exact marked minimum; WRS 14,045 and latest available own tree also no exact scope. Only reference and audit metadata were changed after the mathematical freeze.
