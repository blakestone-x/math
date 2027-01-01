# Gaussian fluctuations of prime-factor words: Kátai's 2023 Conjectures 2 and 3

Blake Stone — January 1, 2027

## Abstract

We establish the exact variance and Gaussian fluctuations of any fixed binary word in the increasing prime-factor labels of consecutive integers, and of the two neighbors of a prime. We give explicit constants and joint covariances, using a quantitative marked sieve approximation and controlling omitted factors in L². The prime-neighbor case uses classical Bombieri–Vinogradov. Earlier normality and sieve-model antecedents are explicitly credited.

## 1. Source and statements

For integer n≥2, sort the prime factors of n(n+1) with multiplicities in increasing order, and label each 0 if it divides n and 1 if it divides n+1. Their labels are unique by coprimality. For an odd prime q do the same for odd prime factors of (q−1)(q+1), labeled according to the two neighbors; exclude 2 because their gcd divides 2. For a fixed binary word w of length ℓ≥1 let K_w count contiguous occurrences, allowing overlap. The published convention starts j at 1 and compares positions j+1 through j+ℓ, thereby omitting the first otherwise possible window, a difference of at most one.

Source: I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, https://ac.inf.elte.hu/Vol_055_2023/doi/133_55.pdf . Section 3.2 Conjecture 2(A),(B), p.137, asks for second moment asymptotics and a Gaussian limit of 2^ℓ K_w(n)−2 log log x. Conjecture 3(C),(D), pp.137–138, asks analogous prime-neighbor assertions. The latter displays 2^k in places where k elsewhere denotes the entire prime-factor count; the intended center from the fixed word and normality frequency is 2^(-ℓ)2 log log x. We prove that well-defined normalization rather than claim the literal variable-length exponential denominator.

Sample uniformly either from integers 2≤n≤x or odd primes 3≤q≤x, set L=log log x, p_w=2^(-ℓ), and b_w(h)=1 when the suffix of w of length ℓ−h agrees with its prefix of length ℓ−h, otherwise zero.

**Theorem.** In both sampling models,
\[
 \mathbb E(2^\ell K_w-2L)^2\sim c_wL,\qquad
 (2^\ell K_w-2L)/\sqrt{c_w L}\Longrightarrow N(0,1),
 \quad c_w=2\left(2^\ell+2\sum_{h=1}^{\ell-1}b_w(h)2^{\ell-h}-2(\ell-1)\right)>0 .
\tag{1}
\]
Replacing L in the denominator by the individual log-log gives the same weak limit, and replacing the center by the individual log-log also gives the same second moment asymptotics. For a finite list of words, in a bi-infinite fair iid sequence let I_w(i) indicate a word starting at i. If w,v have lengths ℓ,r set
\[
 \Gamma_{wv}=\sum_{h=-(r-1)}^{\ell-1}\operatorname{Cov}(I_w(0),I_v(h)).
 \tag{2}
\]
Each overlapping pair contributes 2 raised to minus the union length, less p_wp_v, if the overlapping letters agree; otherwise −p_wp_v. The vector (K_w−2Lp_w)/√L has joint centered Gaussian limit with covariance 2(Γ+pp^T), including possible degenerate combinations; its mixed second moments converge to the same matrix. We do not claim separate full-word equidistribution Conjecture 4.

Earlier J.-M. De Koninck and I. Kátai, *Creating Normal Numbers Using the Prime Divisors of Consecutive Integers*, Uniform Distribution Theory 18 (2023), DOI 10.2478/udt-2023-0010, establish normality and density-one LLN for words, including broader products of linear forms. They are direct antecedents.

## 2. Quantitative marked prime list

Set z=x^(1/L^4). Use primes p≤z in the integer sample and odd primes p≤z in the prime sample. Mark once each p dividing one of the neighbors, ignoring multiplicities. The ideal model consists of independent categorical states none,0,1, with probabilities 1−2u_p,u_p,u_p, respectively, where u_p=1/p for integers and 1/(p−1) for primes. The possible empty probability zero (p=2 or p=3) is allowed. Let M count present primes. In this model it is a sum of independent Bernoulli variables. By Mertens, log log z=L−4 log L, convergence of squared probabilities, and 1/(p−1)−1/p=O(p^(-2)),
\[
 \mu=\mathbb EM=2L+O(\log L),\quad
 \operatorname{Var}M=2L+O(\log L),\quad U=\sum_{p\le z}2u_p=O(L).
 \tag{3}
\]

We show the actual and ideal marked lists have total variation distance O_A(e^(−AL)) for every fixed A>0. For the prime sample use classical Bombieri–Vinogradov in the unweighted counting form, for every fixed B,
\[
 \sum_{d\le x^{2/5}}\max_{(a,d)=1}|\pi(x;d,a)-\pi(x)/\varphi(d)|
 \ll_B x(\log x)^{-B}.
 \tag{4}
\]
The li(x) version implies this by PNT with arbitrary log-power savings and Σ_{d≤D}1/φ(d)=O(log(2D)). Removing prime 2 changes each count and main term by at most one, so the additional total normalized error up to x^(2/5) is negligible.

For prescribed labels at a specified prime set D, CRT imposes one residue class modulo the squarefree product d: residues 0,−1 for integers and 1,−1 for prime sample, all reduced in the latter model. The ideal probability is ∏_{p∈D}u_p. Actual integer probability differs by O(1/x); prime probability differs by its maximum discrepancy in (4) divided by the sample size, including the negligible exclusion just described. For presence without label, sum over two possible labels.

### 2.1. Large selected sets

For fixed A choose a sufficiently large constant C_A and R=floor(C_A L). In both models,
\[
 \Pr(M>R)\ll_A e^{-AL}.
 \tag{5}
\]
The ideal factorial moment E binom(M,R)≤U^R/R!≤(eU/R)^R. For actual marks use the expansion of that factorial moment into joint presence events at R distinct primes with 2^R label assignments. Integer rounding error totals O((2z)^R/x)=x^(−1+o(1)). For primes, each modulus d≤z^R=x^o(1) uniquely determines its prime set and occurs at most 2^R=e^O_A(L) times, so (4) yields normalized total discrepancy O_A(e^(−AL)) by choosing B sufficiently large. The ideal main term has the claimed size for large C_A; M>R implies binom(M,R)≥1. This proves (5).

### 2.2. Exact configurations by Bonferroni

For a marked configuration η of present set S of size at most R, prescribe labels there and absence elsewhere. Put v_η=∏_{p∈S}u_p. Expand absence by inclusion-exclusion over complementary primes, bracket with adjacent even and odd depths K−1,K, where K=floor(C'_A L). With an added subset T of size j the term is joint presence of T, with ideal probability v_η∏_{p∈T}2u_p. The ideal bracket width is at most v_η U^K/K!. Sum over configurations: Σ_η v_η≤∏(1+2u_p)≤e^U. Thus total ideal width is at most e^U(eU/K)^K=O_A(e^(−AL)) for large C'_A, without requiring strictly positive empty probabilities.

Sum absolute discrepancy terms across configurations, added sets, and all compatible labels in either bracket. The union contains at most R+K=O_A(L) primes. For integers the number of terms is at most (O(z))^(R+K+2)=x^o(1), so total rounding error is x^(−1+o(1)). For primes the modulus determines its union; a union of r primes has at most 2^r partitions into S,T and 2^r assignments of labels, hence each modulus contributes at most 4^(R+K)=e^O_A(L) copies of its maximum discrepancy. All moduli at most z^(R+K)=x^o(1)≤x^(2/5). By (4) with large B, divided by the sample size, this gives total normalized discrepancy O_A(e^(−AL)); excluding sample prime 2 introduces at most O(4^(R+K)x^(2/5)/π(x)), negligible. Empty modulus means probability one. The Bonferroni brackets now bound the total differences of exact configuration probabilities with |S|≤R, and (5) bounds all others. We obtain
\[
 d_{\rm TV}(\text{actual marked list},\text{independent list})\ll_A e^{-AL}.
 \tag{6}
\]
This is a quantitative fixed-threshold multi-root Kubilius approximation, not a first general sieve theorem.

## 3. Removed factors in L²

Deleting one symbol affects at most 2ℓ occurrences of a fixed length-ℓ word (at most ℓ old windows destroyed and ℓ−1 new ones crossing deletion). The full multiplicity word becomes the retained distinct-prime word by deletions preserving order and labels. We bound the second moment of their number by o(L), splitting large distinct primes and excess multiplicities. In the prime sample omit 2 throughout, as required by its original definition.

### 3.1. Large distinct primes

For either neighbor, primes p>x^(1/5) contribute at most a fixed constant because the integer is at most x+1. For z<p≤x^(1/5), sum of modeled expectations O(1+log L) follows from Σ1/p=4 log L+O(1) in this interval; 1/(p−1) gives the same estimate. For distinct primes the joint main term is the product by CRT (or reduced residue density). Integer rounding error totals O(x^(2/5)/x)=o(1). For prime sampling (4) applies to both prime and pair moduli at most x^(2/5); each pair modulus occurs at most twice under ordered pairs, so aggregate normalized discrepancy is o(1). Diagonals equal first moments. Apply separately to each neighbor and use Cauchy–Schwarz for their cross term; the total discarded distinct-prime count has second moment O((1+log L)^2)=o(L).

### 3.2. Excess powers

For each neighbor m write E(m)=Σ_p Σ_{a≥2}1_{p^a|m} (with p=2 omitted in prime sample). We show E E(m)^2=O(1). Primes p>x^(1/10) contribute at most a fixed constant to Ω(m). For smaller primes, truncate powers to p^a≤x^(1/5). Omitted powers contribute only if the least power above x^(1/5) of some p≤x^(1/10) divides m. That least power lies in (x^(1/5),x^(3/10)]. For integers its probability is at most its reciprocal plus O(1/x). For primes, Brun–Titchmarsh in reduced residue ±1 modulo that power bounds normalized probability by O(1/φ(p^a))=O(1/p^a), uniformly because the modulus is at most x^(3/10). Union over at most x^(1/10) primes gives O(x^(−1/10)). On this exception the squared omitted count is O(log² x) deterministically, since Ω(m)≤log(x+1)/log 2. Its expected contribution is o(1).

For retained powers of a single neighbor, a same-prime pair uses exponent max(a,b). Its main terms sum to
\[
 \sum_p\sum_{a,b\ge2}p^{-\max(a,b)}<\infty
\]
because the inner sum is O(p^(-2)); 1/φ(p^max(a,b)) obeys the same bound. Distinct primes give CRT main terms bounded by a constant times 1/(p^a r^b), summable for a,b≥2. Every retained power is at most x^(1/5), so all moduli at most x^(2/5). For integers at most x^(1/5) distinct powers are retained, so pair rounding errors total O(x^(2/5)/x)=o(1). For prime sampling each modulus with two distinct prime powers corresponds to at most two ordered pairs, while each same-prime modulus corresponds to O(log x) ordered pairs by choosing the smaller exponent. Prime residues are reduced. Hence (4) with a larger fixed B gives normalized aggregate discrepancy o(1). This proves bounded second moments separately for the two neighbors and jointly by Cauchy–Schwarz.

Consequently every fixed word-count difference between full and truncated distinct-prime strings is O(1+log L)=o(√L) in L². The same holds componentwise for a finite word list.

## 4. Independent fair string with random length

Conditional on the entire selected-prime set in the ideal model, its ordered labels are iid fair bits. Equivalently the ideal string is the first M bits of an infinite fair iid string constructed independently of M. Its count C_w(M)=Σ_{i=1}^{(M−ℓ+1)_+}I_w(i). Replace it by tilde C_w(M)=Σ_{i=1}^M I_w(i), changing the count by at most ℓ−1.

For a finite word list the centered indicator vector sequence at starts i is bounded, stationary and b-dependent, where b is the largest word length minus one. Its covariance sum is (2); counting pairs at bounded offsets gives covariance of a sum over m starts equal to mΓ+O(1), uniformly in positive integer m. The standard bounded finite-dependent CLT gives
\[
 (\widetilde C_w(m)-mp_w)_w/\sqrt m\Longrightarrow N(0,\Gamma).
 \tag{7}
\]
For completeness apply Cramér–Wold. Partition the centered scalar sequence into growing blocks of length o(√m) separated by b omitted positions. The blocks are independent and their centered sums bounded by a constant times block length; apply independent-array Lindeberg. The omitted o(m) positions have variance o(m) by finite dependence, so the variance of the block sum has the same normalized limit by Cauchy–Schwarz. If that limit is zero, convergence to zero follows directly by the normalized variance. This proves (7) and Γ positive semidefinite.

Independent bounded Bernoulli marks yield by Lindeberg and (3)
\[
 (M-2L)/\sqrt L\Longrightarrow N(0,2),\qquad M/(2L)\longrightarrow1
 \ \text{in probability}.
 \tag{8}
\]
The O(log L) centering error is negligible. The centered word noise in (7), at random M and scaled by √M (set zero when M=0), and length fluctuation (8) converge jointly to independent limits. Indeed conditioning on M, each word-noise characteristic function converges in probability to the same constant since M→∞ in probability, and is bounded by one. Multiplication by the length characteristic factor and averaging gives a factorized limiting transform. Joint Slutsky scales the word noise by √L instead, introducing √2.

Therefore
\[
 (\widetilde C_w(M)-2Lp_w)_w/\sqrt L
 =(\widetilde C_w(M)-Mp_w)_w/\sqrt L
 +(p_w)_w(M-2L)/\sqrt L
 \Longrightarrow N(0,2\Gamma+2pp^{\mathsf T}).
\]
Exact second moments follow directly: conditional word noise is centered and has covariance MΓ+O(1); the cross term with M−2L is zero. Thus
\[
 \mathbb E[(\widetilde C_w(M)-2Lp_w)(\widetilde C_v(M)-2Lp_v)]
 =\mu\Gamma_{wv}+O(1)+p_wp_v[\operatorname{Var}M+(\mu-2L)^2].
\]
Divide by L and use (3) and (log L)^2=o(L). Bounded endpoint corrections preserve both limits by their vanishing normalized L² norm and tightness. In particular
\[
 \Gamma_{ww}=p_w-p_w^2+
     2\sum_{h=1}^{\ell-1}(b_w(h)2^{-(\ell+h)}-p_w^2).
\]
Then 2·2^(2ℓ)(Γ_ww+p_w²) equals (1), strictly positive because Γ_ww≥0 and p_w>0.

## 5. Transfer to actual words and second moments

The total variation estimate (6) transfers all bounded tests of normalized truncated word counts, hence weak limits. To transfer second moments use (5) for a sufficiently large fixed A. Actual M≤O(log x) deterministically, so centered word-count products on M>R have absolute value O(log² x+L²), multiplied by probability O_A(e^(−AL)), giving expected contribution o(1) for A>3, since log x=e^L.

The ideal M must not be bounded deterministically by log x. Instead all its fixed-order falling factorial moments of order j are at most U^j, so E M^4=O(L^4). Cauchy–Schwarz with (5) bounds the ideal excluded centered products by O(L²)e^(−AL/2)=o(1). On M≤R=O_A(L), centered count products are O_A(L²), so (6) gives expectation difference o(1). These estimates prove convergence of all normalized mixed second moments for actual distinct-prime words and bounded normalized L² norms.

Finally Section 3 upgrades each to the full multiplicity word by o(√L) in L². Slutsky gives full joint weak convergence, and Cauchy–Schwarz after expanding the centered products gives the same mixed second moments. The omission or inclusion of the first possible word position changes each by at most one, with the same conclusion.

Outside n≤√x (or q≤√x), the individual log-log differs from L by at most log 2 and the exception probability tends to zero. Thus the ratio of positive square-root denominators tends to one in probability (ignore finitely many nonpositive log-log values). The individual center differs from L by a variable of squared mean O(1)+O(L² Pr(sample≤√x))=O(1), since individual logs are bounded below and the exception probability decays polynomially by PNT for primes. This proves the center replacement for second moments also. We make no separate second-moment claim with individual denominators beyond the source's (A),(C). Hence (1) and the joint result are established.

## 6. Attribution and scope

- I. Kátai, Some old and new problems on arithmetical functions, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, §3.2 Conjectures 2 and 3. The source credits A. Sofos, arXiv:2106.00298v3, for a separate prime-divisor gap CLT (Conjecture 1), not the ordered binary-label word question here.
- J.-M. De Koninck and I. Kátai, Creating Normal Numbers Using the Prime Divisors of Consecutive Integers, Uniform Distribution Theory 18 (2023), DOI 10.2478/udt-2023-0010, primary journal PDF https://pcwww.liv.ac.uk/~karpenk/JournalUDT/vol18/no2/01-2478-udt-2023-0010_pdf.pdf . Their normality and density-one results, including broader products of linear factors, are direct antecedents.
- Classical Kubilius and multivariate sieve approximations, Bombieri–Vinogradov, Brun–Titchmarsh, Mertens and the bounded finite-dependent CLT are essential standard methods. The specific quantitative marked-list estimate is supplied directly using Bonferroni and (4).
- Adjacent earlier own manuscript, Normality of moving-window prime-factor counts for all polynomials, immutable source https://github.com/blakestone-x/math/blob/9605e84165e6a7691cee2caaa293d8b31ea6f723/Number-Theory/DeKoninckKatai-MovingPrimeWindows-AllPolynomialCounts-ExactShiftNormality-MultiplicityGCD-20261231/manuscript.tex , Section 2, already gives fixed tuple labelled small-root total variation approximation at o(1) for moving prime windows, explicitly crediting Kubilius, Mangerel's labelled pair model, and Ford's shifted-prime approximation. The present fixed word-count CLT and covariance for actual integer and prime-neighbor strings are distinct from those count-digit normality theorems.

Initial current/historical targeted searches and own exact source-ID gate found the original conjectures, their LLN antecedents and adjacent prime-divisor gap and count models, not the exact word-count variance/CLT. Raw WRS 14,045 and AIRR 5,021 source-ID and semantic screens returned no matching word-fluctuation paper. Independent cold and final source-priority review requested before public integration. No first claim for the local sieve input, normality by concatenation, or general additive-function Erdős–Kac theorem; the ordered word statistic is nonadditive and the quantitative coupling controls its second moments.
