# An alternative fixed-band proof of Pouly's power-free Mirsky block entropy asymptotic

**Attribution addendum (January 1, 2027).** The entropy asymptotic proved here is a special case of Brice Pouly, *How often do early blocks of the Möbius function recur?*, Hexagon 2612.02439v1, submitted December 15, 2026, Theorem 7.1 [5]. We discovered this exact prior after the initial publication. Pouly reports the same coefficient for the wider class of pairwise coprime regularly varying moduli with index \(0<\alpha<1\), plus almost-sure and \(L^1\) information convergence and stretched-exponential deviations. Our independently derived argument is retained as an alternative proof of the power-free entropy special case, not as a new theorem or stronger concentration estimate.

## 1. Statement and scope

For an integer \(r\geq2\), let \(X_j\) be the stationary binary process constructed by taking mutually independent uniform variables \(A_p\in\mathbb Z/p^r\mathbb Z\), one for each prime \(p\), and setting
\[
 X_j=\mathbf1\{j\not\equiv A_p\pmod {p^r}\text{ for all }p\}.
\]
Write \(C_m=\sum_{j=1}^mX_j\), with \(C_0=0\), and let \(H_r(N)=H(X_1,\ldots,X_N)\) denote Shannon entropy in nats. This is the ordinary length-\(N\) block Shannon entropy of the Mirsky measure, not topological word complexity or the entropy of a measure of maximal entropy.

Set
\[
 f_r(m)=\mathbb P(C_m\ge2)+(1-1/r)\mathbb P(C_m=1)
\]
for integers \(m\ge0\), and extend \(f_r\) to the nonnegative reals by linear interpolation on unit intervals. Define
\[
 \mathcal E_r=r\int_0^\infty f_r(t^{-r})\,dt.                         \tag{1}
\]

**Theorem.** For every fixed integer \(r\ge2\),
\[
 \boxed{\displaystyle H_r(N)=\mathcal E_r N^{1/r}+o(N^{1/r}) .}       \tag{2}
\]
The constant is finite, strictly positive and determined explicitly by the classical finite-dimensional Mirsky probabilities. For \(r=2\) the coefficient of a prime's singleton hit is one half; for general \(r\), it is \(1-1/r\). Thus the loss from merging the independent labeled prime layers is of precisely the same leading order as their total entropy, and cannot simply be neglected.

In particular, writing \(d_r=\prod_p(1-p^{-r})=1/\zeta(r)\), we have \(f_r(t^{-r})=(1-1/r)d_r t^{-r}\) when \(t\ge1\). This gives \(\mathcal E_r\ge d_r>0\). Since \(f_r\le1\), also \(\mathcal E_r\le r+d_r\). Stronger effective truncation of the integral follows directly from the proof.

The classical works on Mirsky measures, including Cellarosi–Sinai [1] and the general B-free framework [2], establish zero Kolmogorov–Sinai entropy and pure-point spectrum. That is a statement about \(H_r(N)/N\), not the scale or coefficient in (2). Variance and short-interval counting theorems [3] concern the scalar \(C_m\) rather than the full block entropy. Pouly's December 2026 theorem [5] gives (1)–(2) as a special case: his cost is \(f(k)=\min(1,(1-\alpha)k)\) and his coefficient is in the normalization \(\#\{b\in\mathcal B:b\le N\}\log N\). For \(\mathcal B=\{p^r\}\), \(\alpha=1/r\), our \(f_r(m)=\mathbb E f(C_m)\) is exactly his interpolated count function. Substitution \(t=u^r\) in his coefficient and the prime number theorem give (1). His squarefree numerical coefficient is approximately 2.182110138512359. We retain our fixed-band conditioning proof, which recovers most multiple-hit labels by a direct first-moment bound on accidental congruent pairs; Pouly's proof instead processes moduli increasingly and bounds simultaneous false candidate classes using disjoint witnesses (his (7.8)). His theorem and stronger conclusions have priority, and the present note does not establish those stronger concentration statements.

## 2. Natural-density interpretation and preliminary estimates

All probability variables are defined on the countable product of finite prime-power residue groups with product Haar measure. Since \(\sum_p p^{-r}<\infty\), for every fixed \(N\) almost surely only finitely many prime layers have any hit in the block. The law just defined agrees with the limiting empirical law of length-\(N\) blocks of the deterministic sequence of \(r\)-free integers.

Indeed, truncation at primes \(p\le R\) produces exactly the same finite pattern law in the Haar model and in the limiting natural frequencies of integer translates, by the Chinese remainder theorem. For the Haar model the probability that any of the \(N\) positions is changed by a prime \(p>R\) is at most \(N\sum_{p>R}p^{-r}\). For an integer translate \(a\in[1,L]\), each position \(a+j\) can only be divisible by a prime power \(p^r\) with \(p\le(L+N)^{1/r}\). The number of such translates for a particular \(j,p\) is at most \(L/p^r+1\). Thus, dividing by \(L\), bounding the union over the \(N\) positions and taking the limit superior as \(L\to\infty\) gives at most \(N\sum_{p>R}p^{-r}\), since \(r\ge2\) and \(N\) is fixed. Letting \(R\to\infty\) proves the claim for every finite word. Consequently \(H_r(N)\) is also the Shannon entropy of the vector of actual natural block frequencies.

For later use, the prime number theorem gives
\[
 \vartheta(x)=\sum_{p\le x}\log p\sim x,\qquad
 \pi(x)\sim x/\log x.
\]
Partial summation implies, for \(z\ge2\) and fixed \(r>1\),
\[
 \sum_{p>z}\frac{\log p}{p^r}\ll_r z^{1-r},
 \qquad \sum_{p>z}p^{-r}\ll_r z^{1-r}/\log z.                \tag{3}
\]
For the first bound use \(\vartheta(x)\ll x\); for the second use \(\pi(x)\ll x/\log x\) in the same summation. All logarithms below are natural.

## 3. Isolate a band of relevant primes

Fix constants \(0<\epsilon<1<C<\infty\), and throughout the next four sections take \(N\to\infty\) with \(\epsilon,C,r\) fixed. Put \(y=N^{1/r}\),
\[
 I=\{p:\epsilon y<p\le Cy\},\qquad P=|I|.
\]
The prime number theorem gives
\[
 P\sim r(C-\epsilon)y/\log N.                                \tag{4}
\]
In particular \(P\to\infty\), \(P^2/N=o(1)\) for every fixed \(r\ge2\), and \(P\log N\asymp_{\epsilon,C,r}y\).

For every prime let \(R_p=\{j\in[N]:j\equiv A_p\pmod{p^r}\}\) be its raw hit set. Let \(S=[N]\setminus\bigcup_{p\notin I}R_p\) be the sites surviving the outside layers. Given \(S\), write
\[
 B_p=R_p\cap S\ (p\in I),\qquad U=\bigcup_{p\in I}B_p,\qquad W=S\setminus U .
\]
The set \(W\) is exactly the observed set of \(r\)-free positions, and its entropy equals \(H_r(N)\). Conditional on \(S\), the visible hit sets \(B_p\) are independent, because the variables \(A_p\), \(p\in I\), are independent of the outside variables determining \(S\). Also \(H(W\mid S)=H(U\mid S)\), since complementing within \(S\) is a deterministic bijection.

The outside entropy is small. For \(p\le\epsilon y\), the entropy of its raw set is at most \(r\log p\), the entropy of a uniform residue. If \(p>Cy\), then \(p^r>N\) and its raw set is empty or a singleton. Each specified singleton occurs with probability \(p^{-r}\) and the empty set has probability \(1-N/p^r\). Thus
\[
 H(R_p)=\frac{N}{p^r}\log p^r
      -(1-N/p^r)\log(1-N/p^r)
 \le \frac{N}{p^r}(r\log p+1).                              \tag{5}
\]
The inequality \(-(1-a)\log(1-a)\le a\) holds for \(a\in[0,1]\), by continuity at 1 and the elementary logarithm inequality. Since \(S\) is a deterministic function of all outside hit sets, (3), (5) and subadditivity give
\[
 H(S)\le r\vartheta(\epsilon y)+O_r(N(Cy)^{1-r})
       \le \big(r\epsilon+O_r(C^{1-r})+o(1)\big)y.           \tag{6}
\]
There is no issue with the infinite family in this step. Truncate the outside primes at \(R\); its finite survivor set entropy is bounded by the sum of the individual entropies. The truncated survivor set converges almost surely to \(S\), whose state space is finite for fixed \(N\). Entropy is continuous on this finite simplex, so the bound persists on letting \(R\to\infty\); the series in (5) converges.

The entropy chain rule now gives
\[
 H(U\mid S)\le H_r(N)\le H(U\mid S)+H(S).                    \tag{7}
\]
It remains to determine the leading conditional entropy in (7).

## 4. Labeled hit entropy

Let \(\mathbf B=(B_p)_{p\in I}\) be the labeled vector, and let
\[
 J=\#\{p\in I:|B_p|=1\},\qquad M=\#\{p\in I:|B_p|\ge2\}.
\]
The letter \(M\) here denotes a random count, not a modulus.

For a given surviving set \(S=s\), the nonempty possible values of \(B_p\) are the intersections of \(s\) with the distinct residue classes modulo \(p^r\) meeting \(s\). They are pairwise distinct and each has probability \(1/p^r\). If \(q_p(s)=\mathbb P(B_p\ne\varnothing\mid S=s)\), the empty set has probability \(1-q_p(s)\). Therefore
\[
 H(B_p\mid S=s)=q_p(s)\log p^r
                 -(1-q_p(s))\log(1-q_p(s)).
\]
The second summand lies in \([0,1]\) in all cases, and uniformly in \(I\),
\[
 \log p^r=\log N+O_{\epsilon,C,r}(1).
\]
By conditional independence and averaging,
\[
 H(\mathbf B\mid S)=\log N\,\mathbb E(J+M)+O_{\epsilon,C,r}(P). \tag{8}
\]
We will show that exactly the singleton labels lose \((1/r)\log N\) each at leading order when only the union is observed:
\[
 H(U\mid S)=\log N\,\mathbb E\big(M+(1-1/r)J\big)+o(y).       \tag{9}
\]

## 5. Upper bound: encode the singleton union without labels

The vector of indicators indicating which band primes have visible multiplicity at least two takes at most \(2^P\) values, and hence costs at most \(P\log 2\) nats of information. Given that vector, encode the residue \(A_p\) for every such prime, using alphabets of size \(p^r\), which costs at most
\[
 \mathbb E M\,(\log N+O_{\epsilon,C,r}(1)).
\]
Given \(S\), these data determine all the multiple-hit sets \(B_p\).

Let \(U_1\) be the union of the singleton visible sets, and \(j=|U_1|\le J\). Allowing \(U_1\) to overlap the reconstructed multiple-hit sets does not cause any difficulty: their union still determines \(U\). Encode \(j\in\{0,\ldots,P\}\) first and then the unordered \(j\)-subset \(U_1\subset[N]\), for conditional alphabet size at most \(\binom Nj\). For \(j>0\), using \(j\log(P/j)\le P/e\),
\[
 \log\binom Nj\le j\log(eN/j)
       \le j\log(N/P)+P+P/e.                                \tag{10}
\]
The same final bound holds at \(j=0\). For large \(N\), \(P<N\), so \(j\log(N/P)\le J\log(N/P)\). By (4),
\[
 \log(N/P)=(1-1/r)\log N+O_{\epsilon,C,r}(\log\log N).
\]
Combining these conditional alphabet-size bounds using the entropy chain rule and \(P\log\log N=o(y)\) gives
\[
 H(U\mid S)\le\log N\,\mathbb E\big(M+(1-1/r)J\big)+o(y).
                                                                    \tag{11}
\]
This argument uses entropy bounds from conditional support sizes, and does not require any coding idealization.

## 6. Lower bound: detect multiple hits by their congruences

The possible ambiguity in recovering the prime labels of multiple-hit sets is controlled uniformly in the arbitrary outside set \(S\). Call a band prime \(p\) bad if there are distinct sites \(x,x'\in U\) with \(x\equiv x'\pmod {p^r}\) but with at least one of \(x,x'\) outside \(B_p\). This definition is with respect to the actual random configuration \((S,\mathbf B)\), and does not require that the decoder identify the bad primes unaided.

Fix \(S=s\), a prime \(p\in I\) and a distinct congruent pair \(x,x'\in s\). If one of these two sites lies in \(B_p\), so does the other: by definition \(B_p=s\cap\{j:j\equiv A_p\pmod{p^r}\}\). Thus a pair witnessing badness must be produced by other primes in \(I\). If a single other prime \(q\neq p\) produced both sites, the nonzero difference \(x-x'\) would be a multiple of both \(p^r\) and \(q^r\), and therefore of their product, since the primes are distinct. But \(p^r q^r>\epsilon^{2r}N^2>N\) for large \(N\), an impossibility. Hence any bad pair is produced by two distinct primes \(q,q'\in I\setminus\{p\}\).

The probability that a specified \(q\) produces \(x\) and specified distinct \(q'\) produces \(x'\), conditional on \(s\), is exactly \(1/(q^r q'^r)\le\epsilon^{-2r}/N^2\). There are at most \(P^2\) such ordered choices. For each \(p\), the number of possible distinct congruent pairs in \([N]\) is at most \(N\lfloor N/p^r\rfloor\le\epsilon^{-r}N\), counting unordered pairs by the smaller entry. Union bounds, conditional on any \(s\), prove
\[
 \mathbb E(\#\{\text{bad primes}\}\mid S=s)
     \ll_{\epsilon,r}P^3/N=o(P).                             \tag{12}
\]
The same bound holds without conditioning. Critically, (12) includes all accidental congruences resulting from combining hits of different primes; no assumption of disjoint hit sets is used.

We now bound \(H(\mathbf B\mid U,S)\) by specifying the following extra data to an observer given \(U,S\).

First give the bad-prime indicator vector, at entropy cost at most \(P\log2\). For each bad prime give the whole visible-hit state (empty or identified by its residue modulo \(p^r\)), with conditional alphabet size at most \(p^r+1\). By (12), the resulting expected cost is \(o(P\log N)=o(y)\).

For every nonbad prime, inspect the set \(U\). If it contains at least two distinct sites in one residue class modulo \(p^r\), the definition of nonbadness guarantees that both belong to \(B_p\), and hence determines the true residue \(A_p\). There cannot be two different such classes for a nonbad prime, because \(B_p\) lies in a single residue class. Its entire visible set is then reconstructed as the intersection of this residue class with \(S\). Conversely, if no repeated residue class occurs in \(U\), then \(|B_p|\le1\), because \(B_p\subset U\).

It remains to resolve whether each of the latter primes has an empty or singleton set; these flags have entropy at most \(P\log2\). For each actual singleton among them, give its point within \(U\). Every band prime has at most \(K_\epsilon=\lceil\epsilon^{-r}\rceil+1\) hits in \([N]\), so deterministically
\[
 |U|\le K_\epsilon P.
\]
The singleton location has at most \(K_\epsilon P\) possibilities, even if several singleton labels coincide at the same location or coincide with a point in a reconstructed multiple-hit set. Every label is encoded with its own location when necessary: no injection or disjointness is asserted or required. Empty \(U\) simply implies no remaining singleton. Conditioning on the flags, alphabet sizes therefore give an entropy cost at most \(\mathbb E J\log(K_\epsilon P+1)\).

The entire labeled vector is now determined by \(U,S\) and the extra data. Conditional entropy is at most the entropy of those extra data, using the chain rule in the stated order and the support bounds just given. Since
\[
 \log(K_\epsilon P+1)=\tfrac1r\log N+O_{\epsilon,C,r}(\log\log N),
\]
we conclude
\[
 H(\mathbf B\mid U,S)\le \tfrac1r\log N\,\mathbb E J+o(y).    \tag{13}
\]
As \(U\) is a deterministic function of \(\mathbf B\), the chain rule reads
\[
 H(U\mid S)=H(\mathbf B\mid S)-H(\mathbf B\mid U,S).
\]
Substitute (8), (13) for the matching lower bound to (11). This proves (9). The bounds in (12), (13) were uniform in \(S\); they therefore remain valid without any regularity or concentration hypothesis on the outside pattern.

## 7. Compute the coefficient by a local Mirsky block law

For one fixed \(p\in I\) and its uniform residue \(A_p\), the raw set \(R_p\) is a (possibly empty) arithmetic progression inside \([N]\) with common difference \(p^r\). Let
\[
 m=\lfloor N/p^r\rfloor,\qquad \theta=N/p^r-m .
\]
Exactly a proportion \(\theta\) of all \(p^r\) possible residues has \(m+1\) raw hits and the others have \(m\) raw hits. This follows immediately by writing \(N=mp^r+d\) with integer \(0\le d<p^r\): precisely \(d\) residue classes contain \(m+1\) integers in \([N]\).

Given any such progression of length \(l\in\{m,m+1\}\), index it consecutively as \(x+i p^r\). For every outside prime \(q\notin I\), \(q\neq p\). Multiplication by \(p^r\) is invertible modulo \(q^r\). The congruence \(x+i p^r\equiv A_q\pmod{q^r}\) is thus equivalent to \(i\equiv D_q\pmod{q^r}\) for a uniform residue \(D_q\). The transformed residues remain mutually independent, and are independent of the chosen starting point and length (we condition on the raw progression). Therefore the conditional distribution of \(|B_p|\) on that progression equals the distribution of the count in a consecutive \(l\)-block in a Mirsky process with the primes in \(I\) omitted.

Couple this omitted-prime process to the full process by adding independent residues for the omitted primes. The probability that at least one of the \(l\) positions is altered is at most \(l\sum_{q\in I}q^{-r}\). Here \(l\le K_\epsilon\) and \(\sum_{q\in I}q^{-r}\le P/(\epsilon^r N)\). This bound tends to zero uniformly in \(p\) and in the conditioned progression, including \(l=0\). The expectation of any function of the count with values in \([0,1]\) thus differs between the two processes by \(o(1)\), uniformly. In particular,
\[
 \mathbb E\left[\mathbf1_{\{|B_p|\ge2\}}+(1-1/r)
                         \mathbf1_{\{|B_p|=1\}}\right]
  =(1-\theta)f_r(m)+\theta f_r(m+1)+o(1)
  =f_r((p/y)^{-r})+o(1).                                    \tag{14}
\]
Because \(f_r\) is linearly interpolated and hence continuous, its composition with \(t^{-r}\) is continuous on \([\epsilon,C]\). The prime number theorem (first on interval indicator functions, then by uniform approximation by step functions) yields
\[
 \frac{\log N}{y}\sum_{\epsilon y<p\le Cy}f_r((p/y)^{-r})
       \longrightarrow r\int_\epsilon^C f_r(t^{-r})\,dt.
\]
The uniform \(o(1)\) errors in (14) sum to \(o(P)\), which becomes \(o(y)\) after multiplying by \(\log N\). Consequently (9) gives
\[
 \frac{H(U\mid S)}{y}\ \longrightarrow\
                   r\int_\epsilon^C f_r(t^{-r})\,dt.        \tag{15}
\]

## 8. Remove the band and identify the natural constant

From (6), (7), (15),
\[
\begin{aligned}
 \liminf_{N\to\infty}\frac{H_r(N)}{N^{1/r}}
 &\ge r\int_\epsilon^C f_r(t^{-r})\,dt,\\
 \limsup_{N\to\infty}\frac{H_r(N)}{N^{1/r}}
 &\le r\int_\epsilon^C f_r(t^{-r})\,dt
                  +r\epsilon+O_r(C^{1-r}).
\end{aligned}
\]
The error constant for the large outside primes depends only on \(r\), by (3)–(6), and not on the chosen band. Since \(0\le f_r\le1\), the integral is integrable as \(t\downarrow0\). Since \(C_1\) is a Bernoulli variable of mean \(d_r\) and \(f_r(0)=0\), for \(t\ge1\) we have \(f_r(t^{-r})=(1-1/r)d_rt^{-r}\). Hence the tail integral is exactly \(d_r C^{1-r}/r\) when \(C\ge1\), and is integrable. First letting \(\epsilon\downarrow0\) and then \(C\uparrow\infty\) proves (1), (2).

For a purely finite formula for the terms in (1), let \(Z\subset[1,m]\). The probability that all positions of \(Z\) are free is the convergent product \(\prod_p(1-\nu_{p^r}(Z)/p^r)\), where \(\nu_{p^r}(Z)\) counts distinct represented residues. Inclusion-exclusion determines the probability of every finite binary word, and thus both \(\mathbb P(C_m=0)\) and \(\mathbb P(C_m=1)\). Since \(f_r(m)=1-\mathbb P(C_m=0)-\mathbb P(C_m=1)/r\), (1) is an explicit integral of finite-word probabilities, not a circular use of the unknown entropy.

One may cut the integral at \(t=\epsilon\) and \(t=C\) at known error no greater than \(r\epsilon+d_r C^{1-r}\). Inside the truncated interval only values \(m\le\lceil\epsilon^{-r}\rceil\) are needed. Truncating their finite-word probabilities at a prime cutoff \(R\), with error bounded by the probability of any omitted hit \(\le m\sum_{p>R}p^{-r}\), gives an effective approximation of the constant to arbitrary precision.

The alternative proof given here establishes ordinary entropy growth for the stationary Mirsky measure. It is not itself a sublinear Shannon–McMillan proof: Pouly [5, Theorem 7.1] already reports that stronger information concentration result. Neither our proof nor Pouly's stated frequency results in [5] gives a uniform maximal return-time bound for all admissible words.

## References and source scope

[1] F. Cellarosi and Ya. G. Sinai, *Ergodic properties of square-free numbers*, J. Eur. Math. Soc. 15 (2013), 1343–1374, DOI https://doi.org/10.4171/JEMS/394 ; arXiv https://arxiv.org/abs/1112.4691. Classical squarefree Mirsky system and entropy rate zero.

[2] E. H. el Abdalaoui, M. Lemańczyk and T. de la Rue, *A dynamical point of view on the set of B-free integers*, Int. Math. Res. Not. 2015, 7258–7286, arXiv https://arxiv.org/abs/1311.3752. Classical B-free dynamical framework. Also F. Cellarosi and I. Vinogradov, *Ergodic properties of k-free integers in number fields*, J. Mod. Dyn. 7 (2013), 461–488, arXiv https://arxiv.org/abs/1304.0214. These are direct predecessors for the probability model and its zero entropy rate.

[3] O. Gorodetsky, A. Mangerel and B. Rodgers, *Squarefrees are Gaussian in short intervals*, J. Reine Angew. Math. 795 (2023), 1–44, DOI https://doi.org/10.1515/crelle-2022-0066 . Their scalar short-interval count distribution and broad B-free variance framework are distinct from the full word entropy here.

[4] Prime number theorem and standard entropy chain rules are used in their elementary forms as explicitly displayed. The proof does not rely on a new estimate for short prime intervals or on any independence of the actual integer sequence beyond finite-modulus CRT and the known summable tail.

[5] B. Pouly, *How often do early blocks of the Möbius function recur?*, Hexagon 2612.02439v1, submitted December 15, 2026, [original PDF](https://hexagonmath.org/pdf/2612.02439v1), [version page](https://hexagonmath.org/2612.02439v1), [Zenodo DOI 10.5281/zenodo.25249576](https://doi.org/10.5281/zenodo.25249576). Actual §7, Theorem 7.1, pp. 11–14, Eqs. (7.1), (7.2), are the exact stronger entropy and information results. The proof in §7 and its coefficient identification in §8 were inspected directly. This preprint has priority over the independently derived argument above.

**Mathematical verification and corrected scope.** The independent combinatorics reviewer reconstructed the complete 19,756-byte mathematical core, including conditioning on all outside layers, the exact labeled entropy, singleton-union upper description, the \(O(P^3/N)\) bad-prime count and nonbad residue decoding, uniform local Mirsky progression law and removal of both band ends. The coordinating reviewer independently cold-read the bibliography-corrected version and confirmed the mathematics. These checks certify the internal proof, not novelty. A later search under Möbius recurrence rather than entropy-only terms identified Pouly's exact stronger result, so the current paper explicitly credits that prior work and retains the original proof as an alternate argument only.
