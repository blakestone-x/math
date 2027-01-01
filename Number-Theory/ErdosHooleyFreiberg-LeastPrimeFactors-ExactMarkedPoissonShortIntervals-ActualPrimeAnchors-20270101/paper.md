# A marked Poisson process of the least prime factors in growing short intervals, including prime starting points

January 1, 2027. Candidate for independent mathematical review.

## Abstract

We determine the joint location-and-height law of exceptionally large least prime factors in short intervals. Write \(p^-(m)\) for the least prime factor. For a uniform integer \(n\in[X,2X]\), or independently for a uniform **prime** \(n\in[X,2X]\), let \(k=k(X)\) be any sequence with \(k\to\infty\) and \(k=o(\log X)\). Then the points
\[
 \left(\frac{j}{k},\frac{k}{\log p^-(n+j)}\right),\qquad j\in\mathbb Z,\quad j\ne0,\quad n+j\ge2,
\]
converge locally to a homogeneous Poisson random measure on \(\mathbb R\times[0,\infty)\) of intensity \(e^{-\gamma}\,dx\,dv\). The result is unconditional, joint over all fixed spatial windows and all least-factor thresholds, with convergence of all mixed moments of counts in fixed disjoint bounded rectangles. It remains true after imposing any fixed admissible congruence on the starting integer or prime. In the profinite integer model a stronger conditional approximation holds: even after revealing every residue at primes through \(k^3\) (up to a fixed window-dependent constant), the conditional finite-bin law is within \(O(\sqrt{\log k/k})\) of the limiting law in expected total variation. This follows from the elementary phenomenon that every later prime can delete at most one candidate within the window, and the total error in replacing the deletion vectors by independent Bernoulli vectors is summable.

Erdős, in his 1979 Acta paper p.78, requested the explicit density for the existence of a least prime factor above \(e^{ck}\) in a length-\(k\) interval. Its scalar limit \(1-\exp(-e^{-\gamma}/c)\) is already a consequence of the classical Hooley reduced-residue spacing law. More recently Freiberg's December 22, 2026 revision gives sharper second-order one-threshold count laws in the random-sieve model, and Gafni–Tao obtained the almost-all prime-gap roughness conclusion. We credit those results; the contribution here is the multilevel marked law, its conditional thinning construction, and its unconditional growing-window transfer including actual prime anchors, without any prime-tuple asymptotic assumption.

## 1. Exact statements and scopes

For \(z\ge2\) write
\[
 V(z)=\prod_{p\le z}(1-1/p),\qquad P_z=\prod_{p\le z}p.
\]
We use the usual natural logarithm and the Euler constant \(\gamma\).

Fix a finite collection of pairwise disjoint rectangles
\[
 R_\ell=I_\ell\times[a_\ell,b_\ell),\qquad
 I_\ell=(s_\ell,t_\ell],\quad 0\le a_\ell<b_\ell<\infty,
 \quad -\infty<s_\ell<t_\ell<\infty .
 \tag{1}
\]
Different rectangles may overlap in their spatial projections or their mark projections, but their interiors in the product must be disjoint; take the half-open convention literally so the rectangles themselves are disjoint. Put
\[
 \mu_\ell=e^{-\gamma}|I_\ell|(b_\ell-a_\ell).
\]
For an integer anchor \(n\), let \(C_{\ell,k}(n)\) be the number of integers \(j\ne0\) with \(n+j\ge2\) and \((j/k,k/\log p^-(n+j))\in R_\ell\).

**Theorem 1 (growing arithmetic windows).** Suppose \(k=k(X)\to\infty\) and \(k=o(\log X)\). Choose \(n\) uniformly from the integers in \([X,2X]\), or uniformly from the primes in that interval. Then
\[
      (C_{\ell,k}(n))_\ell\ \Longrightarrow\
                  (\operatorname{Pois}(\mu_\ell))_\ell,               \tag{2}
\]
with independent coordinates, and every mixed moment converges to the corresponding independent-Poisson mixed moment.

The same result holds on restricting the sample to any fixed residue class \(n\equiv a\bmod M\), with \(M\ge1\) fixed, arbitrary \(a\) for integer sampling and \((a,M)=1\) for prime sampling. Thus no fixed finite congruence information changes the limit.

In particular, this is convergence of the locally finite counting measures to the stated Poisson random measure, in the usual vague topology. Compact subsets of the state space allow bounded \(x\) and bounded \(v\), including \(v=0\); their expected mass stays bounded. We prove this consequence explicitly below. The condition \(k=o(\log X)\) is essential to the proof and is not dropped: the critical range \(k\asymp\log X\) can involve actual primes among the rare observations and is not asserted here.

We also consider the exact density model. Let \(U=(U_p)_p\) have independent uniform residues modulo every prime \(p\), and put, for each integer \(j\),
\[
 Q_j=\min\{p:U_p+j\equiv0\bmod p\}.
\]
Almost surely \(Q_j<\infty\) for all \(j\), since \(\sum_p1/p=\infty\); if a null event occurs use \(Q_j=\infty\). This models least prime factors of integer shifts exactly for every finite prime cutoff by the Chinese remainder theorem. The prime-rooted model instead chooses \(U_p\) independently uniformly among the nonzero residues modulo \(p\); \(Q_j<\infty\) almost surely for every \(j\ne0\), because for sufficiently large primes \(p>|j|\) the deletion probability is \(1/(p-1)\) and its sum diverges. Exclude \(j=0\) in both models.

Let \(C_{\ell,k}(U)\) denote counts as in (1) with \(p^-(n+j)\) replaced by \(Q_j\). A fixed congruence condition in this model means that for every prime dividing a given fixed \(M\), \(U_p\) is set to \(a\bmod p\); for the prime-rooted model this requires \(a\) a unit modulo \(M\). Higher prime powers do not affect the model.

**Theorem 2 (density model and conditional approximation).** As \(k\to\infty\), equation (2) and mixed moment convergence hold also in both these probability models, including any fixed congruence condition. Consequently the limits describe iterated natural densities (first \(X\to\infty\) with fixed \(k\), then \(k\to\infty\)) among either integer or prime anchors, without any uniformity assumption on the outer limit.

For the unconditioned integer model fix \(A>1\) containing all spatial intervals in \([-A,A]\), and put \(y=(4Ak)^3\). Let \(\mathcal E_y\) be the sigma-field generated by \(U_p\), \(p\le y\). Then
\[
 \mathbb E\,d_{\rm TV}\left(\mathcal L((C_{\ell,k}(U))_\ell\mid\mathcal E_y),
                 \bigotimes_\ell\operatorname{Pois}(\mu_\ell)\right)
       =O_{(R_\ell),A}\left(\sqrt{\frac{\log k}{k}}\right).           \tag{3}
\]
Here \(d_{\rm TV}\) is total variation distance. This is a conditional finite-bin result; it does not claim total variation convergence of lattice point locations and prime-valued marks to continuous points. It also holds after prescribing fixed residue classes in the integer model, with a constant allowed to depend on that condition.

The prime-rooted model has the corresponding conditional approximation with an \(o(1)\) bound in place of the rate (3). We give a common proof.

For example define \(M_k(n)=\max_{1\le j\le k}\log p^-(n+j)/k\). Theorem 1 implies, for every \(c>0\),
\[
       \mathbb P(M_k(n)\le c)\ \longrightarrow\
                          \exp(-e^{-\gamma}/c).                       \tag{4}
\]
The same in density-model sampling is the old one-threshold question. The marked theorem also identifies the locations and the successive records: in a window of spatial length \(T>0\), the smallest \(r\) reciprocal heights \(v_1,\ldots,v_r\) converge jointly to successive arrival times of a Poisson process of rate \(Te^{-\gamma}\). Their locations are independent uniform points in that window, independent of those times. This follows from the homogeneous two-dimensional Poisson limit; ties have limiting probability zero. For actual prime anchors, with probability tending to one every observation in a fixed multiple of \(k\) is a composite integer other than the anchor: the standard prime-pair upper-bound sieve gives \(O(Xk/\log^2X)\) pairs of distinct primes within a distance \(O(k)\), which is \(o(X/\log X)\) here. For completeness we justify this estimate below. These are actual rare rough composites, not a model of prime gaps.

## 2. Counts at one and several thresholds: exact finite Euler factors

We first prove the mixed factorial-moment mechanism for both models and then the arithmetic transfer. Fix a positive integer \(r\), fixed positive heights \(c_1,\ldots,c_r\), and distinct integer shifts \(j_i\ne0\) with \(|j_i|\le Ak\). Define \(z_i=\exp(c_i k)\). The event
\[
           Q_{j_i}>z_i\quad(1\le i\le r)                             \tag{5}
\]
has an exact finite prime product. For each prime \(p\le z_{\max}\), let \(J_p=\{i:p\le z_i\}\), \(r_p=|J_p|\) and
\(\nu_p=|\{j_i\bmod p:i\in J_p\}|\). In the integer model with no fixed congruences the local factor is \(1-\nu_p/p\). For the prime-rooted model it is
\[
       1-\frac{|\{j_i\bmod p:i\in J_p,\ j_i\not\equiv0\bmod p\}|}{p-1}.
       \tag{6}
\]
At a prime dividing a fixed congruence modulus the factor is instead a zero-one indicator that all the relevant prescribed residues plus \(j_i\) are nonzero. All other local factors are unchanged.

Normalize the product by \(\prod_i V(z_i)\). At all primes greater than \(2Ak+2\), the active shifts are pairwise distinct modulo \(p\), and are nonzero modulo \(p\). Thus the normalized factors there are
\[
 \frac{1-r_p/p}{(1-1/p)^{r_p}},\qquad
 \frac{1-r_p/(p-1)}{(1-1/p)^{r_p}}                                  \tag{7}
\]
respectively. For either model they equal \(1+O_r(p^{-2})\) uniformly; this includes \(r_p=0\). Fixed modulus primes do not occur in this large range for large \(k\). Hence their product is \(1+O_r(k^{-1})\), even if the thresholds differ. At primes at most \(2Ak+2\), all thresholds exceed those primes once \(k\) is large, so all \(r\) shifts are active. The normalized local factors there are the standard truncated singular series for \(r\) shifts and, in the prime-rooted case, for the \(r+1\) distinct shifts with root \(0\), normalized by removal of the anchor. Specifically (6) divided by \((1-1/p)^r\) equals \((1-|\{0,j_1,\ldots,j_r\}\bmod p|/p)/(1-1/p)^{r+1}\).

We record a self-contained uniform averaging lemma. It is the familiar elementary CRT argument behind Gallagher's singular-series mean, and we do not claim priority for that method.

**Lemma 3.** In any of the four models (ordinary/prime-rooted and with/without a fixed congruence condition), let \(I_1,\ldots,I_r\) be fixed bounded intervals of positive length, not necessarily disjoint. Then for \(j_i/k\in I_i\), distinct nonzero \(j_i\), the normalized product just described has average \(1+o(1)\). Equivalently,
\[
 \sum_{\substack{j_i/k\in I_i\\j_i\ne0,\ {\rm distinct}}}
       \mathbb P(Q_{j_i}>e^{c_i k}\ \forall i)
       \ \longrightarrow\
       \prod_{i=1}^r\frac{e^{-\gamma}|I_i|}{c_i}.                    \tag{8}
\]
All thresholds and intervals are fixed in this limit, and the proof applies uniformly if the thresholds lie in any fixed compact subinterval of \((0,\infty)\).

**Proof.** Choose \(w=(\log k)/(4(r+1))\), so by the prime number theorem \(P_w\le k^{1/(2(r+1))}\) for large \(k\). First restrict the normalized product to primes at most \(w\). Its average over *independent uniform* residues \(j_i\bmod P_w\) is exactly one: at each prime, condition on any permissible base residue \(U_p\) (including a deterministic base residue at primes of \(M\)), and each independent uniform shift avoids its forbidden residue with probability \(1-1/p\). The joint probability is \((1-1/p)^r\). Averaging over the base residue and dividing by that factor proves that the local expectation is one. The CRT makes the prime averages multiply to one.

If \(j_i\) is uniform in its integer interval \(k I_i\), its residue law modulo \(P_w\) differs in total variation from uniform by \(O_{I_i}(P_w/k)\). This follows from the floor/ceiling count in each residue class; it is equally valid for negative shifts. The product of the \(r\) independent laws differs by the sum of these errors. The normalized truncated product is nonnegative and bounded by
\[
                \prod_{p\le w}(1-1/p)^{-r}
                    =O_r((\log w)^r)
\]
by Mertens' product theorem. Therefore the expectation of the truncated product over the boxes differs from one by \(o(1)\). Deleting zero shifts and coincident pairs costs another \(O_{r,I_i}(k^{-1}(\log w)^r)=o(1)\) in that average.

For a distinct nonzero tuple, all exceptional primes greater than \(w\) at which a collision occurs (including a collision with the prime root 0) divide the nonzero integer
\[
                  D=\prod_i j_i\ \prod_{i<i'}(j_i-j_{i'}).
\]
In the unrooted case one could omit the first product. Its absolute value is at most \((2Ak+2)^{r(r+1)/2}\), so
\[
 \sum_{\substack{p>w\\p\mid D}}\frac1p
 \le \frac{\log|D|}{w\log w}=O_{r,A}(1/\log\log k).
\]
For \(w>2r+2\), a large-prime factor is strictly positive, and is \(1+O_r(p^{-1})\) at such colliding primes and \(1+O_r(p^{-2})\) at all others (the root shift is included for the prime case). The threshold rule beyond \(2Ak+2\) is exactly (7). Since \(\sum_{p>w}p^{-2}\ll1/w\), multiplying all the normalized factors above \(w\) changes the truncated product by a uniform multiplicative factor \(1+O_{r,A}(1/\log\log k)\). If the truncated product is zero because of a local obstruction, the full product is also zero. This proves the average claim.

Finally the number of ordered tuples before excluding repetitions is \(\prod_i(|I_i| k+O(1))\), and by Mertens
\(V(e^{c_i k})\sim e^{-\gamma}/(c_i k)\), uniformly on compact positive threshold intervals. This proves (8). \(\square\)

The same proof works at a common prime cutoff \(y=(4Ak)^3\) instead of \(e^{c_i k}\) if we retain the corresponding unscaled expression: the normalized product still averages to one. In particular the number of survivors in a fixed spatial interval has first and second factorial moments asymptotic to \(L V(y)\) and \((L V(y))^2\), respectively, where \(L=|I|k+O(1)\). This observation will be used for the prime-rooted conditional approximation.

## 3. From threshold moments to a homogeneous marked process

For \(a=0\), use the convention \(e^{k/a}=\infty\) and \(V(\infty)=0\). A mark \(v_j=k/\log Q_j\) lies in \([a,b)\) with \(0\le a<b\) precisely when \(Q_j>e^{k/b}\) but \(Q_j\le e^{k/a}\). Its indicator is therefore the **difference** of the two indicators \(1_{Q_j>e^{k/b}}-1_{Q_j>e^{k/a}}\). This is exact including any equality at a prime cutoff, and the infinite upper cutoff contributes zero almost surely.

For every collection of nonnegative integers \(m_\ell\), expansion of
\(\prod_\ell(C_{\ell,k})_{m_\ell}\), where \((x)_m=x(x-1)\cdots(x-m+1)\), sums over ordered labelled shifts. Because the rectangles are disjoint, any repeated shift belonging to different rectangles contributes zero; shifts repeated within a rectangle are already excluded by the falling factorial. We may therefore restrict the expansion to all-distinct nonzero shifts, and then expand the mark indicators as finite differences of threshold indicators (5). For each term (8) applies, with \(r=\sum_\ell m_\ell\). Terms containing the infinite cutoff vanish. Recombining the products yields exactly
\[
             \mathbb E\prod_\ell(C_{\ell,k})_{m_\ell}
                \ \longrightarrow\ \prod_\ell \mu_\ell^{m_\ell}.
                \tag{9}
\]
Indeed for a factor \([a,b)\), the reciprocal threshold difference is \(b-a\), so this is the factorial moment of independent Poisson variables. In particular it is uniform in the model for any fixed congruence.

For clarity, convergence of factorial moments here yields the whole joint distribution, without an unproved moment-determinacy step. The first moments give tightness on the finite-dimensional nonnegative integer lattice. All higher factorial moments bound the corresponding ordinary power moments, and the next higher order gives uniform integrability for any fixed monomial. Hence every subsequential probability limit \(Z\) has all joint factorial moments in (9). For nonnegative \(t_\ell\), the nonnegative series expansion gives by Tonelli
\[
 \mathbb E\prod_\ell(1+t_\ell)^{Z_\ell}
       =\sum_{\mathbf m\ge0}
           \frac{\prod_\ell t_\ell^{m_\ell}}{\prod_\ell m_\ell!}
                            \mathbb E\prod_\ell(Z_\ell)_{m_\ell}
       =\exp\left(\sum_\ell\mu_\ell t_\ell\right).
\]
The resulting exponential moments ensure absolute convergence of the PGF also for complex variables in any bounded polydisc; equality of its Taylor series, or the identity theorem, identifies the product of Poisson laws. Thus the subsequential limit is unique. This proves joint weak convergence and all mixed moment convergence in the exact density models.

The same proof applies whenever (8) holds in an arithmetic sampling regime. Counts on bounded rectangles with disjoint half-open interiors give the joint counts required for convergence of point processes. More explicitly, their finite first moments bound the expected mass of any fixed compact rectangle, giving tightness locally for nonnegative point measures; choosing a countable exhausting sequence of compact rectangles gives tightness in the vague topology. The boundaries of fixed rectangles have zero limiting intensity, since it is \(e^{-\gamma}\,dx\,dv\). Approximating a compactly supported continuous test function above and below by step functions on a refining rectangular partition, with the error bounded by its uniform modulus of continuity times the expected mass of an enclosing rectangle, proves Laplace-functional convergence to that of the homogeneous Poisson random measure. This proves the stated point process assertion, including the boundary \(v=0\). These conclusions also give (4) by the void event for \(I=(0,1]\), mark interval \([0,1/c)\); the boundary at \(v=1/c\) carries no limiting atom.

## 4. Exact uniform variance and late-prime coupling

We give the stronger conditional construction for the unrooted density model, independently of the moment proof. The point is to couple the marked deletions simultaneously at all future prime cutoffs, not just at one threshold.

For any consecutive integer block of length \(L\), let \(S\) be the number of its points surviving the primes \(p\le y\), i.e. \(Q_j>y\). In the unrooted model one has the useful exact estimate
\[
                         \operatorname{Var}(S)\le L V(y).             \tag{10}
\]
Here is an elementary proof (this classical reduced-residue variance inequality is not a priority claim). For \(y\ge2\), the pair survival probability at distance \(d>0\) equals \(V(y)^2\mathfrak S_y(d)\), where
\[
 C_y=\prod_{2<p\le y}\left(1-\frac1{(p-1)^2}\right),\qquad
 \mathfrak S_y(d)=2C_y\,1_{2\mid d}
       \sum_{\substack{r\mid d\\r\ {\rm odd}}}g_y(r).
\]
The multiplicative function \(g_y(r)\) is supported on odd squarefree \(r\) composed of primes at most \(y\), and takes value \(\prod_{p\mid r}(p-2)^{-1}\) (with \(g_y(1)=1\)). This follows by writing the local normalized pair factor as \(1-(p-1)^{-2}\) if \(p\nmid d\), and multiplying by \(1+1/(p-2)\) when \(p\mid d\); the prime 2 contributes zero or two. Since
\[
      \sum_{1\le h<L/(2r)}(L-2rh)\le L^2/(4r)
\]
(the decreasing summand is bounded by its integral from zero), the factorial second moment satisfies
\[
 \mathbb E(S)_2
 =4V(y)^2 C_y\sum_r g_y(r)
              \sum_{h:2rh<L}(L-2rh)
 \le L^2V(y)^2 C_y\sum_r g_y(r)/r=L^2V(y)^2.
\]
The final equality is the finite Euler product
\(\sum_r g_y(r)/r=\prod_{2<p\le y}(1+1/[p(p-2)])=1/C_y\).
Subtract the squared first moment \(L^2V(y)^2\) and add the mean to obtain (10). If the counted block excludes \(j=0\), the omitted single survivor changes the count by at most 1; the resulting bound for its difference from \(L V(y)\) in expected absolute value is
\[
         \mathbb E|S-LV(y)|\le\sqrt{LV(y)}+1.                           \tag{11}
\]

Fix the entire prime-residue prefix through \(y=(4Ak)^3\). It determines the surviving locations \(S_y\) among all the \(j\ne0\) with \(|j|\le Ak\). For every prime \(p>y\) the deletion vector at these sites (indeed at all the sites) is a categorical vector: it is zero or has exactly one coordinate one, because the distinct shifts differ in absolute value by less than \(p\). At each site its marginal deletion probability is \(1/p\). At distinct primes these vectors are independent, also conditionally on the revealed prefix.

Replace the categorical vector by a vector of independent Bernoulli variables of the same marginal \(1/p\) at all these sites. If there are \(H\le 2Ak+1\) sites, elementary probability gives a total variation bound \(O(H^2/p^2)\): in the independent vector the probability of at least two successes is at most \(\binom H2/p^2\); its probability of exactly the given singleton differs from \(1/p\) by at most \((H-1)/p^2\); and the zero probability differs from \(1-H/p\) by at most \(\binom H2/p^2\) by the first two inclusion-exclusion bounds. Summing the deviations proves the claim. Thus a coupling, made independently at each prime, makes **all** deletion vectors agree with probability at least
\[
                     1-O\left(H^2\sum_{p>y}p^{-2}\right)
                       =1-O_A(k^{-1}).                               \tag{12}
\]
The infinite sum is absolutely convergent, so this assertion is valid for all later primes at once by the union bound (or by taking increasing finite products and passing to the countable product).

Under the replaced independent model, the first deletion prime after \(y\) is independent across sites. A location that survived \(y\) has, for every \(z\ge y\), tail probability \(V(z)/V(y)\) for its new least prime factor. Consequently its probability of giving a mark in \([a,b)\) is
\[
     \alpha_k(a,b)=\frac{V(e^{k/b})-V(e^{k/a})}{V(y)},                \tag{13}
\]
for all large \(k\) (every finite threshold here exceeds \(y\)). If the same location belongs to the spatial projections of multiple rectangles, the corresponding mark regions are disjoint, by (1), so it is a single categorical trial across its eligible bins. Its probability of contributing any point is \(O_{R_\ell,A}(\log k/k)\), by Mertens. Coupling this trial to independent Poisson variables with their respective bin means costs \(O((\log k/k)^2)\) in total variation: the sum of those independent Poisson variables has mean equal to the total success probability; the probability it exceeds one is \(O(\text{mean}^2)\), and the singleton and zero probabilities differ by the same order. Summing over \(O(k)\) candidate sites gives a total conditional error \(O(\log^2k/k)\), uniformly over the entire revealed prefix.

The resulting conditional bin counts are independent Poisson variables with random intensities
\[
             \lambda_{\ell,k}=\alpha_k(a_\ell,b_\ell)
               \#\{j\ne0:j/k\in I_\ell,\ Q_j>y\}.
\]
By the usual Mertens product error \(V(z)=e^{-\gamma}/\log z\,(1+O(1/\log z))\) and (11),
\[
 \mathbb E|\lambda_{\ell,k}-\mu_\ell|
 \le O_{R_\ell,A}(\log k/k)\,
              \big(O(\sqrt{kV(y)})+1\big)+O_{R_\ell}(k^{-1})
 =O_{R_\ell,A}\left(\sqrt{\log k/k}\right).                           \tag{14}
\]
The deterministic intensity is computed using
\((|I_\ell|k+O(1))V(y)\alpha_k(a_\ell,b_\ell)
   =\mu_\ell+O_{R_\ell}(k^{-1})\).
The removal of zero was included in (11). Independent Poisson laws with two nonnegative intensity vectors can be coupled by adding independent Poisson increments to the coordinatewise minima; their total variation distance is at most the sum of absolute intensity differences. Combining (12)–(14) proves (3). Under a fixed residue constraint with positive probability, the same expected error bound holds after conditioning, at cost at most the reciprocal of that fixed probability. The constraint is measurable in the revealed prefix for all large \(k\).

For prime-rooted Haar residues, exactly the same categorical vector argument works with marginal \(1/(p-1)\) at the nonzero shifts when \(p>y\). Its tail survival probability at a site is
\[
       \prod_{y<p\le z}(1-1/(p-1))
            =\frac{V(z)}{V(y)}(1+O(1/y)),                            \tag{15}
\]
uniformly for \(z\ge y\), since the extra normalized factor is \(1-1/(p-1)^2\). The intensity fluctuations only need \(o(1)\): by the last paragraph of Lemma 3, the first and second factorial moments of each bin's prefix survivor count are asymptotic to \(LV(y)\) and \((LV(y))^2\), and \(LV(y)\to\infty\). The normalized count therefore tends to one in \(L^2\) (and hence \(L^1\)). This works also under fixed congruences using the corresponding version of Lemma 3. Equations (12), (13) with (15), and the Poisson-bin argument now give the stated \(o(1)\) expected conditional total variation. No rate is claimed in that prime-rooted case.

## 5. Uniform arithmetic transfer, including actual prime roots

We now prove (8) for the arithmetic regime of Theorem 1. This is the substantive distinction from a purely profinite or random-sieve statement. All estimates are applied to fixed \(r\) as \(X\to\infty\).

Let \(H\le Ak\), \(z_{\max}=\max_i e^{c_i k}=X^{o(1)}\). For the tuple of distinct shifts use the same local exclusion sets as in Section 2, with only the active thresholds at each prime. In the integer sample \(n\in[X,2X]\) with fixed \(n\equiv a\bmod M\), primes dividing \(M\) give deterministic local conditions. If one fails there are no corresponding integers; otherwise omit those primes from the sieve. For the remaining primes the forbidden set has \(\nu_p\le r\) residue classes, so for squarefree \(d\) supported on the sieving primes the number satisfying all forbidden conditions at \(p\mid d\) is
\[
                 \frac{X}{M}\prod_{p\mid d}\frac{\nu_p}{p}
                               +O(\nu(d)),
                 \qquad \nu(d)=\prod_{p\mid d}\nu_p.                 \tag{16}
\]
The Chinese remainder theorem proves it by counting each of the \(\nu(d)\) classes modulo \(Md\); this bound is uniform in all shifts and thresholds. An inadmissible prime with all residues excluded makes the desired count zero, exactly as in the model; separate this case before the sieve.

For prime sampling first restrict to the fixed class \(a\bmod M\) with \((a,M)=1\), and write \(N_X\) for its number of primes in \([X,2X]\); by the prime number theorem in fixed progressions \(N_X\sim X/(\varphi(M)\log X)\). For \(p\nmid M\) count only the forbidden *nonzero* base residues, \(\nu'_p=|\{j_i\bmod p:i\in J_p,\ j_i\not\equiv0\bmod p\}|\). No sampled prime equals a sieving prime, since \(z_{\max}=X^{o(1)}<X\) for large \(X\). For a squarefree product \(d\) of the remaining sieving primes, the Chinese remainder theorem gives \(\nu'(d)=\prod_{p\mid d}\nu'_p\) unit residue classes modulo \(Md\), all inside the original fixed class. Their prime counts satisfy
\[
                 N_X\prod_{p\mid d}\frac{\nu'_p}{p-1}
                          + O(\nu'(d)E_X(Md)),                      \tag{17}
\]
where
\[
 E_X(q)=\max_{(u,q)=1}
     \left|\#\{X\le n\le2X:n\ {\rm prime},\ n\equiv u\bmod q\}
                                  -\frac{\operatorname{Li}(2X)-\operatorname{Li}(X)}{\varphi(q)}\right|
\]
can initially be used with the displayed Li main term in place of \(N_X\). More precisely, use \(N_X^*=(\operatorname{Li}(2X)-\operatorname{Li}(X))/\varphi(M)\) as the sieve sequence mass, then divide by \(N_X=N_X^*(1+o(1))\) at the end. This avoids accumulating any fixed-progression normalization error in (17). The weight \(\nu'(d)\le r^{\omega(d)}\). Again the case of a local factor zero is identically zero and is separated first. At primes dividing \(M\), deterministic conditions are as before.

We recall the standard form of the fundamental lemma of combinatorial sieve used here: for multiplicative local density \(g\) on squarefree moduli, with \(0\le g(p)<1\) and
\[
       \prod_{w<p\le z}(1-g(p))^{-1}
           \le C_0(\log z/\log w)^\kappa\quad(2\le w\le z),
\]
where \(\kappa,C_0\) are fixed, if \(D\) is the sieve level and \(s=\log D/\log z\to\infty\), upper and lower sieve weights supported on squarefree \(d\le D\), of absolute value at most one, give the count as the sequence mass times \(\prod_{p\le z}(1-g(p))(1+o(1))\), plus an error bounded by the sum of absolute remainders for those moduli. The relative \(o(1)\) is uniform in such density functions as \(s\to\infty\), with dependence only on the fixed dimension and constant. This is the classical fundamental lemma in dimension \(\kappa\) (see [IK], Chapter 6, or [FI], sieve fundamentals). We only require convergence as \(s\to\infty\), no sharp approximation at bounded \(s\).

For (16) take \(g(p)=\nu_p/p\), and for (17) take \(g(p)=\nu'_p/(p-1)\), with omitted primes assigned zero density. For primes \(p>2r+2\), in each case \((1-g(p))^{-1}\le(1-1/p)^{-r}(1+O_r(p^{-2}))\). For the finitely many smaller primes with \(g(p)<1\) the corresponding factor is bounded by a constant depending only on \(r\), since \(\nu_p,\nu'_p\) are integers. Mertens' theorem and the convergence of \(\sum p^{-2}\) give the required dimension bound uniformly with \(\kappa=r\), including all the varying threshold rules. If \(z_{\max}<2\) there would be no sieve, but for fixed positive thresholds and \(k\to\infty\) this is irrelevant.

For integer sampling choose \(D=X^{1/2}\). Then \(s=\log D/\log z_{\max}\to\infty\), and the sum of the CRT remainder bounds (16) is
\[
       O_r\left(\sum_{d\le D}r^{\omega(d)}\right)
           =O_r(D(1+\log D)^{r-1}).
\]
Here \(r^{\omega(d)}\le d_r(d)\), the \(r\)-fold divisor function, and the classical elementary bound \(\sum_{d\le D}d_r(d)\le D(1+\log D)^{r-1}\) follows by summing over the first \(r-1\) factors and using the harmonic sum bound. For \(r=1\) the same formula is immediate. Division by \(X/M+O(1)\) makes this \(O_{M,r}(X^{-1/2}\log^{r-1}X)\).

For prime sampling choose
\(D=X^{1/2}(\log X)^{-B}/M\), with \(B\) sufficiently large for the desired Bombieri–Vinogradov logarithmic saving; still \(s\to\infty\). The classical Bombieri–Vinogradov theorem, in its prime-counting version obtained from the \(\psi\) version by partial summation and disposal of higher prime powers, gives for any fixed \(L_0>0\)
\[
                    \sum_{q\le MD}E_X(q)\ll_{L_0} X(\log X)^{-L_0}
                                                                       \tag{18}
\]
by choosing \(B=B(L_0)\). The passage to prime counts here is uniform in the moduli: the usual maximal-in-\(t\) form for \(\psi(t;q,u)\) and partial summation on \([X,2X]\) yield it, and the prime-power error summed over this range is absorbed by the available \(\log^{-B}\) cutoff (even the crude bound \(O(\sqrt X\log^2 X)\) per modulus suffices). This is ordinary Bombieri–Vinogradov, not a hypothesis on consecutive prime tuples.

To absorb the weight \(r^{\omega(d)}\) in (17), note the trivial bound
\(E_X(Md)\ll_M X/\varphi(d)\) for \(d\le D\), by counting all integers in a residue class and bounding the Li main term. The Euler product gives
\[
 \sum_{\substack{d\le D\\d\ {\rm squarefree}}}
          \frac{r^{2\omega(d)}}{\varphi(d)}
    \le\prod_{p\le D}\left(1+\frac{r^2}{p-1}\right)
    \ll_r(1+\log D)^{r^2}.
\]
By Cauchy–Schwarz, (18), and this trivial bound,
\[
 \begin{split}
 \sum_{d\le D,\ d\ {\rm squarefree}} r^{\omega(d)} E_X(Md)
 &\le\left(\sum_{d\le D}E_X(Md)\right)^{1/2}
       \left(\sum_{d\le D,\ d\ {\rm squarefree}}
                           r^{2\omega(d)}E_X(Md)\right)^{1/2}\\
 &\ll_{M,r,L_0}X(\log X)^{(r^2-L_0)/2}.                            \tag{19}
 \end{split}
\]
Consequently, after division by \(N_X^*\) this remainder is smaller than any fixed inverse power of \(\log X\), on choosing \(L_0\) large enough and then \(B\). The multiplicative mass normalization \(N_X^*/N_X=1+o(1)\) at the end is uniform in the shifts.

The fundamental lemma at these levels therefore gives, in either actual arithmetic sampling regime, the probability of the tuple event (5) in the form
\[
      (1+o(1))\,\mathbb P_{\rm model}(Q_{j_i}>z_i\ \forall i)
                        +O_{M,r,L_1}((\log X)^{-L_1}),                \tag{20}
\]
for any desired fixed \(L_1>0\), uniformly in the shifts and over fixed thresholds. Here the \(o(1)\) depends on \(s\), which tends to infinity even if \(k/\log X\) tends to zero arbitrarily slowly, and on the fixed dimension parameters only. Inadmissible tuples give zero exactly. The relevant model in (20) is the one already proved in Section 2, with the finite congruence restriction if present. The integer-case power error is stronger than the displayed logarithmic error.

There are \(O_{r,A}(k^r)\) labelled tuples in (8), and \(k<\log X\) eventually. Choose \(L_1>r+1\). The absolute error term summed over all tuples tends to zero. The uniform relative error contributes \(o(1)\) times a bounded sum by (8) for the model itself. Thus (8) holds with actual integer or prime sampling in exactly the growing-window range stated in Theorem 1. Section 3 applies without change to yield the joint law, all mixed moments, and marked point process convergence.

For the iterated natural densities in Theorem 2 there is no approximation issue: for each fixed \(k\) and fixed thresholds, the tuple event is a finite congruence condition modulo a finite product of primes; integer natural density is exact by CRT and prime-relative natural density is exact by the prime number theorem in fixed arithmetic progressions. The same holds under a fixed starting progression and for the finite rectangle counts. Taking \(k\to\infty\) then gives the model law.

## 6. Composite interpretation and a sharp distinction from actual prime-gap statistics

For a prime anchor \(n\in[X,2X]\), the chance that another prime occurs within a fixed multiple of \(k\) tends to zero. Indeed the standard upper-bound sieve for two distinct prime translates gives for even nonzero \(d\), uniformly \(1\le |d|\le Ak\),
\[
 \#\{X\le n\le2X:n,n+d\text{ prime}\}
 \ll_A \frac{X}{(\log X)^2}
                  \prod_{\substack{p\mid d\\p>2}}\frac{p-1}{p-2}.
\]
Odd shifts give no pairs in this large range. This is the usual dimension-two upper-bound sieve, with both linear forms prime and hence free of primes below \(X^\varepsilon\) except for impossible small-prime endpoint cases. The local density has two forbidden residues except at primes dividing \(d\); the product gives the displayed factor. The same nonnegative squarefree expansion as in Section 4 bounds
\[
 \sum_{1\le d\le Ak}\prod_{\substack{p\mid d\\p>2}}\frac{p-1}{p-2}
 \le Ak\sum_{\substack{r\ge1\\r\ {\rm odd}}}
              \frac{\mu^2(r)\prod_{p\mid r}(p-2)^{-1}}r
 \ll_A k ,
\]
since the last Euler product \(\prod_{p>2}(1+1/[p(p-2)])\) converges. A union bound and the prime number theorem give the desired \(O_A(k/\log X)=o(1)\) probability. Fixed progressions only divide by a positive fixed proportion of the prime sample.

Thus for actual prime anchors, the point process from Theorem 1 can equivalently be formed from the composite integers in the surrounding punctured window, without changing its limit. This yields an exact scale and law for unusually rough composite neighbours of primes, not a theorem about the locations of the next primes themselves. No Hardy–Littlewood assumption, distribution of prime tuples, or prime-gap conjecture enters this composite marked limit.

## 7. Historical and current scope

[E] P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, actual rendered p.78, §3, https://www.renyi.hu/~p_erdos/1979-23.pdf#page=8 . The page defines the density of anchors having some \(m\) in a length-\(k\) interval with \(p^-(m)>e^{ck}\), says elementary sieve methods give a strictly decreasing continuous function, and requests its explicit determination. The printed lower endpoint appears as a literal letter \(b\), not \(n\), but the context defines the window beginning at \(n\); our stated length-\(k\) interpretation is explicit. The function of \(c\) alone is naturally the limiting density as \(k\to\infty\). We do not claim to be first to determine this scalar limit.

[H] C. Hooley, *On the difference between consecutive numbers prime to \(n\), II*, Publ. Math. Debrecen 12 (1965), 39–49, DOI10.5486/PMD.1965.12.1-4.06; and part III, Math. Z. 90 (1965), 355–364, DOI10.1007/BF01112354. The exponential reduced-residue spacing and joint successive gap law are classical, as independently described in the direct primary 2003 paper *Distribution of gaps between the inverses mod q*, Proc. Edinburgh Math. Soc. 46, 185–203, p.186, DOI10.1017/S0013091501000724. They already imply the one-threshold void limit in (4) when \(q=P_{\exp(ck)}\), by length-biased sampling of residual gaps and the uniform gap moments. No novelty is claimed for these fixed-threshold laws or spacing limits.

[GK] A. Granville and P. Kurlberg, *Poisson statistics via the Chinese remainder theorem*, Adv. Math. 218 (2008), 2013–2042, DOI10.1016/j.aim.2008.04.001. Broad unmarked Poisson spacing statistics for CRT sets, including reduced residues, are prior.

[MV] H. L. Montgomery and R. C. Vaughan, *On the distribution of reduced residues*, Ann. Math. 123 (1986), 311–333, DOI10.2307/1971274. Classical variance and higher-moment estimates. Equation (10) is reproduced by an elementary Euler-product argument, not claimed as new. The singular-series averaging mechanism in Lemma 3 is classical Gallagher-type averaging: P. X. Gallagher, *On the distribution of primes in short intervals*, Mathematika 23 (1976), 4–9, DOI10.1112/S0025579300016442, and corrigendum Mathematika 28 (1981), 86.

[F] T. Freiberg, *Biases in the distribution of primes in short intervals*, arXiv:2609.33692v2 (last revised Dec.22, 2026), direct actual primary PDF https://arxiv.org/pdf/2609.33692v2 , §12 and Corollary12.7, printed p.139. This treats the random sieve and its independent thinning, and for \(y\ge H^3\), bounded \(u=HV(y)\), obtains the full unmarked Poisson count with a sharper explicit second-order correction of order \(\log H/H\) and smaller error. It also obtains a corrected reduced-residue-rooted gap void law. It states explicitly that the uncorrected limits were known from Hooley and Granville–Kurlberg. Its actual-prime count laws at scale \(H\asymp\log N\) use Hardy–Littlewood; our theorem concerns actual *rough integer counts* (including prime anchors) only for \(k=o(\log X)\). We claim neither first random-sieve construction nor sharper one-threshold unconditional numerical errors than Freiberg. The distinct new statement is the simultaneous marked process across nested least-prime cutoffs, the quenched ALL-later-prime deletion coupling, and the growing actual prime/integer-rooted arithmetic transfer without prime-tuple hypotheses.

[GT] A. Gafni and T. Tao, *Rough numbers between consecutive primes*, arXiv:2508.06463, Thm1.1 and proof of high rough-number moments, https://arxiv.org/abs/2508.06463 ; actual 2025 result proves almost every consecutive prime gap contains a number with least prime factor at least its gap length and gives \(O(X/\log^2X)\) exception count. Their sieve/high-moment technique for roughness and the stronger conditional Hardy–Littlewood asymptotic are credited. We make no first qualitative rough-neighbour or first prime-gap theorem claim, nor a conditional asymptotic for gaps lacking rough numbers.

[BFT] W. Banks, K. Ford and T. Tao, *Large prime gaps and probabilistic models*, their random sieve model and local fixed-threshold Poisson phenomena are prior, as also directly discussed by Freiberg §12. No first random prime model claim.

[IK] H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53, 2004, Chapter 6 (fundamental lemma of sieve), standard Bombieri–Vinogradov and Mertens theorem. [FI] J. Friedlander and H. Iwaniec, *Opera de Cribro*, AMS Colloquium Publications 57, 2010, fundamental lemma of combinatorial sieve. Only standard unconditional inputs are used in the arithmetic transfer; no new prime distribution theorem is imported.

Targeted recent source searches for marked least-prime-factor point processes over short intervals, joint multi-threshold rough counts, prime-rooted marked laws and profinite conditional thinning found the direct antecedents above but no matching full marked theorem with the stated growing arithmetic range. Fresh scope receipt (1 January 2027): exact primary Freiberg v2 §12 Corollary 12.7 was read at printed p.139 and supplies much stronger single-threshold corrections in the reduced-residue model, fully credited above. Raw WRS 14,045 and live AIRR 5,249 entries had no matching marked least-prime/short-interval/prime-anchor theorem; the AIRR broad semantic hits were unrelated Gaussian pinning and Johnson graph papers. The fresh untruncated own tree at 74f8613 (87,281 paths) had zero exact marked least-prime/Freiberg/Poisson aliases. Two independent cold reconstructions passed the full mathematical core, including multi-threshold distinct-tuple averaging, endpoint-safe finite differences and moment determination, the exact conditional deletion coupling, and the weighted Bombieri–Vinogradov transfer to fixed-progressions of actual prime roots. This is an exact scoped unconditional result for k=o(log X), not the critical actual-prime interval regime.
