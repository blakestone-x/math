# A finite partial-automorphism realization of Cameron's half-derangement series for the rational order

## Abstract

For the infinite group of order-preserving permutations of the rationals, Cameron asked what sense could be attached to the alternating orbit series \(1-1+1-\cdots=1/2\). There is no nontrivial conjugation-invariant Borel probability on this group, so it cannot literally be a uniform derangement probability. We give a finite probabilistic realization that recovers not only one half but the entire sequence of orbit coefficients. Choose two independent uniform m-element subsets of an N-element ordered set and match them in increasing order. If \(m^{3/2}/N\to s\in(0,\infty)\), their number of fixed domain points tends to a mixed Poisson variable of mean \(s\sqrt E\), with E a standard exponential. The critical scale is exactly \(N^{2/3}\); below it fixed points vanish in probability and above it their count diverges in probability. Randomizing the critical parameter by \(s=\sqrt2|Z|\) with Z standard normal gives a geometric limiting fixed-point law of parameter one half, and every factorial-binomial moment tends to one, precisely matching Cameron's orbit series. This is an explicit finite approximation, not a putative Haar probability on the full infinite group.

## 1. Source and statements

For a finite permutation group G, if F_i is the number of orbits on ordered i-tuples of distinct elements, Burnside and inclusion–exclusion give
\[
 \Pr(g\text{ a derangement})=\sum_i(-1)^i F_i/i!
\]
for uniform g. Cameron's historical H8 [1], arising from Boston et al. (1993) [2], asks what this might mean for oligomorphic infinite groups. His concrete example is Aut(Q,<), where F_i=i! because the relative order type is the only invariant of an ordered tuple, and every finite increasing partial bijection of Q extends to a full order automorphism. This gives the formal alternating series \(1-1+1-\cdots\) with Abel and Cesàro value 1/2. Cameron's actual 2010 exposition [3] and 2013 lecture [4] ask whether this number can be interpreted as a derangement proportion. Another question of his about Borel summation for the infinite symmetric action on pairs is separate from the question of rational orders.

Our finite model is as follows. For each N≥1 and 0≤m≤N, choose independently two m-element subsets U,V of [N]={1,...,N}, each uniformly. Let f:U→V be the unique increasing bijection, pairing the i-th smallest elements. Set
\[
 D_{N,m}=\#\{u\in U:f(u)=u\}.
\qquad \text{(1)}
\]
These are exactly the fixed points of this finite partial order isomorphism on its domain. Each such partial map, after embedding the chain into Q, extends to an automorphism of Q, but we count only fixed domain points; the fixed points of a full extension are not part of the finite model.

**Theorem 1 (critical distribution).** Put s_N=m^{3/2}/N.
* If s_N→0, then D_{N,m}→0 in probability.
* If s_N→s∈(0,∞), then D_{N,m} converges in distribution to a Poisson variable with random mean s√E, where E has the standard exponential distribution. Every fixed positive integer factorial moment also converges.
* If s_N→∞, then D_{N,m}→∞ in probability.

In the critical case the probability of no fixed points converges to
\[
 \mathbb E e^{-s\sqrt E}
 =1-\frac{s\sqrt\pi}{2}e^{s^2/4}\operatorname{erfc}(s/2).
\qquad \text{(2)}
\]
This is continuous strictly decreasing from one to zero as s ranges from zero to infinity. Thus the finite model does not give a single universal limit without specifying how the domain size grows.

**Theorem 2 (full orbit-moment realization).** Let S=√2|Z| for a standard real normal Z, and independently sample the finite maps at size
\[
 m=m_N(S)=\min\{N,\lfloor(NS)^{2/3}\rfloor\}.
\qquad \text{(3)}
\]
Then
\[
 D_{N,m_N(S)}\Longrightarrow \mathrm{Geom}_0(1/2),\qquad
 \Pr(D=j)\to2^{-j-1}\quad(j=0,1,\ldots),
\qquad \text{(4)}
\]
where the geometric variable counts from zero. For every fixed nonnegative integer i,
\[
 \mathbb E\binom{D_{N,m_N(S)}}i\longrightarrow1=F_i/i!,
\quad
 \mathbb E(D_{N,m_N(S)})_{\underline i}\longrightarrow i!=F_i.
\qquad \text{(5)}
\]
In particular its fixed-point-free probability tends to one half. Moreover, within independent critical-scale mixtures of the law from Theorem 1, S=√2|Z| is the unique nonnegative mixing-scale distribution which matches all the moments in (5) (equivalently gives the stated geometric limit).

This gives a concrete finite partial-map analogue of the whole stabilized fixed-point moment sequence, rather than choosing an arbitrary probability of no fixed points. It does not assert that one particular finite approximation is canonical among all possible procedures.

## 2. Exact conditional combinatorics: overlap, bridge, gaps

Write C=|U∩V| and a=m−C. Conditional on m,N,
\[
 \mathbb EC=m^2/N,\qquad \operatorname{Var}C\le m^2/N
\qquad \text{(6)}
\]
by the hypergeometric law of their intersection. Read the elements of U∪V in increasing order, using a plus symbol for \(U\setminus V\), a minus symbol for \(V\setminus U\), and a common symbol for U∩V. Conditional on C=c, this word is uniform among words with a plus signs, a minus signs, and c common symbols: for any fixed union set all such assignments correspond to equally likely ordered pairs (U,V), and the number of union sets does not depend on the assignment.

Remove the common symbols. The remaining word is a uniform simple symmetric walk bridge of 2a steps, with a plus and a minus signs. There are g=2a+1 gaps before, between, and after those steps, including the initial and final gap. Conditional on the bridge, the c common symbols are distributed uniformly among weak compositions of c into the g gaps, independently of the bridge: each such composition inserts identical common symbols in a unique way to create the original word. Let z=Z_a be the number of gaps at height zero, i.e. times 0≤j≤2a at which the bridge height is zero. A common position is a fixed point of the increasing bijection exactly when the cumulative counts of U and V before it agree, or equivalently when its gap is at height zero. Thus D is the sum of the composition parts in these z designated gaps.

For a≥1 and z<g, the exact conditional distribution is
\[
 \Pr(D=f\mid c,a,z)=
 \frac{\binom{f+z-1}{z-1}\binom{c-f+g-z-1}{g-z-1}}
      {\binom{c+g-1}{g-1}},\quad 0\le f\le c.
\qquad \text{(7)}
\]
For z=g all common symbols are fixed, D=c; a=0 is this case. Formula (7) is also the beta-binomial distribution: conditional on a variable B with beta law of parameters (z,g−z), the count D is binomial(c,B). This follows from the beta integral of the binomial mass, or from the uniform Dirichlet law on g coordinates and the multinomial mixture, whose compositions all have equal probability. When z=g we use B=1. Consequently
\[
 \mathbb E[(D)_{\underline r}\mid c,a,z]
   =(c)_{\underline r}\frac{z^{\overline r}}{g^{\overline r}},
\qquad \text{(8)}
\]
where r is a nonnegative integer and rising and falling factorials are indicated. For z<g the beta mean and relative variance are
\[
 \mathbb E B=z/g,\qquad
 \frac{\operatorname{Var}B}{(z/g)^2}
 =\frac{g-z}{z(g+1)}\le1/z .
\qquad \text{(9)}
\]

## 3. Exact zero-gap distribution in a simple walk bridge

We give the bridge law directly, so no local time normalization is left implicit. For a≥1 let R_a be the number of excursions between consecutive visits to zero, so Z_a=R_a+1. For a uniform length-2a bridge,
\[
 \Pr(R_a\ge r)
  =\frac{2^r\binom{2a-r}{a}}{\binom{2a}{a}}
  =\prod_{j=0}^{r-1}\frac{2(a-j)}{2a-j},
 \qquad 1\le r\le a.
\qquad \text{(10)}
\]
To verify, a signed nonzero excursion of 2j steps has 2 Cat_{j-1} possibilities (choose sign and a positive primitive Dyck path). The generating function counting such excursions, z marking half the step length, is \(J(z)=1-\sqrt{1-4z}\), and satisfies \(J=z\,4/(2-J)\). By Lagrange inversion, the number of bridges with r excursions is
\[
 [z^a]J(z)^r=\frac ra[u^{a-r}](4/(2-u))^a
 =\frac ra 2^r\binom{2a-r-1}{a-r}.
\]
There are binom(2a,a) bridges in total. The proposed survival function in (10) has successive differences equal to this count divided by the total: its ratio at r+1 versus r is 2(a−r)/(2a−r), so their difference is the current value times r/(2a−r), the required factorial expression. It is one at r=1 and zero at a+1. This proves (10), including the terminal case.

For r=O(√a), taking logarithms in the product gives
\[
 \log\Pr(R_a\ge r)
 =-\frac{r(r-1)}{4a}+O(r^3/a^2).
\qquad \text{(11)}
\]
Indeed j/(2a−j)=j/(2a)+O(j²/a²), and the Taylor remainder in log(1−u) is quadratic in this regime. For all r≤a the elementary inequality log(1−u)≤−u gives the uniform bound
\[
 \Pr(R_a\ge r)\le e^{-r(r-1)/(4a)}.
\qquad \text{(12)}
\]
Consequently
\[
 Z_a/\sqrt{2a}\ \Longrightarrow\ W,\qquad
 \Pr(W>x)=e^{-x^2/2}\quad(x\ge0),
\qquad \text{(13)}
\]
the Rayleigh law. In particular W=√{2E} in distribution. Formula (12) also gives, for every fixed r, \(\mathbb E Z_a^{\overline r}\le K_r(a+1)^{r/2}\), with K_r finite uniformly in a≥0; take Z_0=1. This follows by summing the Gaussian tail at integer cutoffs, or by integrating it against r t^{r−1} and using the polynomial rising factor. The same bound gives convergence of every fixed moment in (13).

## 4. The deterministic critical law and both outer regimes

Suppose first s_N→s∈(0,∞). Then m→∞ and m/N→0. By (6), C/(m²/N)→1 in probability because m²/N→∞, and a/m→1. Conditional bridge convergence in (13), uniformly for integer a sufficiently large, yields jointly
\[
 \frac{Z_a}{\sqrt{2a}}\Longrightarrow W,\quad
 \frac{C}{\sqrt{2a}}\to\frac{s}{\sqrt2}.
\]
Here the second variable tends to a constant, and conditional on c,a the only remaining randomness is the bridge. Therefore, with g=2a+1,
\[
 CZ_a/g\Longrightarrow(s/\sqrt2)W=s\sqrt E.
\qquad \text{(14)}
\]
Also Z_a→∞ in probability and Z_a/g→0 in probability. The beta representation (9) implies B/(Z_a/g)→1 in probability: conditional Chebyshev on Z_a sufficiently large gives an arbitrarily small relative error, while its probability of being small tends to zero. Thus CB has the law limit in (14), and B→0 in probability. Conditional on C,B, the fixed count has binomial pgf (1−(1−u)B)^C for u∈[0,1]. Its logarithm differs from −(1−u)CB by o(1) in probability, by tightness of CB and B→0. Taking the bounded expectations gives the limiting pgf E exp(−(1−u)s√E), which characterizes the stated mixed Poisson law. At u=0 its zero mass is (2), evaluated by integrating the density of √E, namely 2x exp(−x²) for x≥0, and completing the square (or integrating by parts). This integral is strictly decreasing, continuous, tends to one at zero and to zero at infinity by dominated convergence.

For the subcritical case m^{3/2}/N→0, if m remains bounded the overlap satisfies Pr(C>0)≤m²/N→0. Otherwise m→∞, m/N→0, and Pr(a<m/2)=Pr(C>m/2)≤2m/N→0 by (6) and Markov. Conditional expectation using (8) and the bridge bound gives, on a≥m/2,
\[
 \mathbb E(D\mid C,a)\le K C/\sqrt m.
\]
Consequently Pr(D>0)≤Pr(a<m/2)+K E C/√m→0. This proves the first outer regime, including arbitrary sequences by separating bounded and diverging m subsequences.

For s_N→∞, we have m→∞, m²/N→∞, and C/√m→∞ in probability by concentration in (6). We show D→∞ in probability even if a is small. If a is sufficiently large then by (13), for each ε>0 there is a positive δ such that Z_a/√a≥δ except on an event of conditional probability ≤ε, uniformly for all a above some fixed A. Increasing A if needed also makes Z_a sufficiently large with the same error probability. From (9), B≥Z_a/(2g) outside a further conditional set of probability at most ε (with B=1 when z=g). Thus on that high-probability event CB≥c_δ C/√a≥c_δ C/√m, which tends to infinity. Conditional binomial variance is at most CB, so the count tends to infinity in probability on this regime. On the complementary region a≤A, g≤2A+1; every possible beta law in (7) has positive first parameter z≥1 and positive second parameter unless B=1, hence no atom at zero. A finite set of these distributions has Pr(B≤δ')→0 uniformly as δ'↓0. Since C→∞ in probability, CB→∞ there too and the same binomial estimate applies. Taking ε arbitrarily small proves the supercritical regime uniformly. In particular choosing a uniform partial increasing bijection of [N] of any size (not fixed m) gives derangement probability tending to zero: its size law is binom(N,m)^2/binom(2N,N), hypergeometric with mean N/2 and variance O(N), so the supercritical proof, or its conditional version, applies.

## 5. A uniform moment bound

We record a moment estimate to justify convergence of all factorial moments in the critical and randomized regimes. Put s=m^{3/2}/N and suppose m≥1. Formula (8), the bridge moment estimate after (13), and g=2a+1 give
\[
 \mathbb E(D)_{\underline r}\le K_r\mathbb E
            \frac{C^r}{(a+1)^{r/2}},\quad r\ge1.
\qquad \text{(15)}
\]
In the hypergeometric law,
\[
 \mathbb E (C)_{\underline j}
  = (m)_{\underline j}^2/(N)_{\underline j}
  \le(m^2/N)^j ,
\]
for j≤m (outside that range the factorial moment is zero), by ordered containment counting and (m−l)/(N−l)≤m/N. Expanding the ordinary r-th power in falling factorials gives E C^r≤K'_r[(m²/N)^r+m²/N], since the intermediate powers are bounded by one of these two. On a≥m/2 the right side of (15) is therefore bounded by K''_r(s^r+s): the second term is m^{2−r/2}/N≤m^{3/2}/N for r≥1.

On a<m/2 and m/N≤1/16, use a conditional union bound on the choice of a specified subset of U inside V:
\[
 \Pr(C\ge\lceil m/2\rceil)
  \le\binom m{\lceil m/2\rceil}(m/N)^{\lceil m/2\rceil}
  \le 2^{-m}.
\]
The quotient in (15) is at most m^r, so this exceptional part is uniformly bounded. If m/N>1/16, the elementary deterministic bound D≤m and inequality m≤256 s² yield D^r≤256^r s^{2r}. These estimates (and the trivial m=0 case) prove the uniform polynomial bound
\[
 \mathbb E(D_{N,m})_{\underline r}
   \le C_r(1+s^r+s+s^{2r})\qquad(0\le m\le N).
\qquad \text{(16)}
\]
It also bounds ordinary moments after expansion in falling factorials. Thus for bounded s, all moments are uniformly integrable by applying the estimate at a larger integer order. The critical weak limit from §4 therefore implies convergence of all fixed factorial moments. For the limiting Poisson mixture at scale s the r-th factorial moment is s^r Γ(1+r/2).

## 6. Matching every infinite rational-order orbit coefficient

Use S as in (3). Conditional on any fixed S>0, the finite size m_N(S) has m_N(S)^{3/2}/N→S, since the cap at N is eventually inactive. Thus the critical weak limit, applied conditionally, and bounded convergence for pgfs show that the unconditional limiting count is Poisson with random mean
\[
 \Lambda=S\sqrt E=2\sqrt{H E},
\qquad H\sim\mathrm{Gamma}(1/2,1),\quad E\sim\mathrm{Gamma}(1,1)
\qquad \text{(17)}
\]
independent, because S=2√H has precisely the half-normal scale √2|Z| specified. Since s_N(S)≤S always, the uniform bound (16) and the all-order moments of the half-normal S justify dominated convergence over S also for all factorial moments. By the gamma duplication formula,
\[
 \mathbb E\Lambda^r
 =2^r\frac{\Gamma((r+1)/2)\Gamma(1+r/2)}{\sqrt\pi}
 =\Gamma(r+1)=r!\qquad(r=0,1,2,\ldots).
\qquad \text{(18)}
\]
This is the standard exponential moment sequence. It determines the nonnegative distribution: expanding the moment generating function by Tonelli gives E e^{tΛ}=∑t^r<∞ for 0<t<1, so the mgf agrees with that of the standard exponential near zero, which uniquely determines the law. Consequently Λ has density e^{-λ} on λ≥0, and its Poisson mixture has point probabilities
\[
 \int_0^\infty \frac{e^{-\lambda}\lambda^j}{j!}e^{-\lambda}\,d\lambda
 =2^{-j-1}.
\qquad \text{(19)}
\]
This proves both (4) and (5). The finite model therefore reproduces the precise count of ordered tuple orbits, not merely the single Abel sum: for the rational order every F_i=i!, and the limiting factorial moment is exactly i!.

For uniqueness of the randomized scale, suppose an independent nonnegative S' has the property that its Poisson mixture with mean S'√E has geometric law (19), or that all its factorial moments equal r!. In either case, Tonelli for factorial moments of the mixture gives E(S')^r=r!/Γ(1+r/2) for each r, including finiteness. These are exactly the moments of S by (18); half-normal has finite exponential moments of every order, so moment expansion shows that any nonnegative variable with this sequence has the same mgf and hence the same law. This proves the claimed uniqueness within the independent critical-scale mixtures. No uniqueness of finite approximation conventions outside that family is asserted.

## 7. Why this is not an invariant uniform probability on Aut(Q,<)

There is a simple, rigorous obstruction to the literal interpretation. Let μ be a conjugation-invariant Borel probability on Aut(Q,<) (the usual permutation topology suffices). Fix a rational x and consider the distribution of g(x) under μ. For every order automorphism h fixing x, the variable (hgh^{-1})(x)=h(g(x)) has the same distribution. The point stabilizer acts transitively on the rationals below x and on those above x: increasing finite partial assignments extend to order automorphisms, for instance by the elementary back-and-forth construction for the countable dense linear order without endpoints. Each of these two orbits is countably infinite. An invariant probability on this countable set must give equal mass to each point of either orbit, hence zero mass to every point there. Thus g(x)=x almost surely. Intersecting the probability-one events over all countably many rational x gives g=id almost surely. Conversely δ_id is conjugation-invariant. This elementary result more generally applies to any countable permutation action whose point stabilizers have only infinite orbits off the fixed point.

Thus no conjugation-invariant probability on the full rational-order automorphism group assigns derangements probability one half. Theorems 1–2 give an explicit different sense of the number: a finite partial-order-map asymptotic, reproducing the full orbit coefficient sequence and its formally summed value. This respects the ambiguity Cameron highlighted rather than silently assuming a nonexistent invariant measure. Different choices of domain scale produce other limits, and the Gaussian randomization is singled out here by matching all coefficients in the specific independent-scale approximation.

## 8. Finite exact diagnostic

The supplementary integer script `BostonCameron-PartialOrder-DerangementBridgeExactCertificate.js` independently enumerates all ordered pairs of equal-sized subsets of [N] for 1≤N≤8, counts their fixed positions, and compares each fixed-count coefficient to the excursion-and-gap formula in §§2–3, including the all-common case. Exact BigInt replay gives `PASS 44 (N,m) cases; 17576 ordered subset pairs; 164 fixed-count coefficients`. This verifies the finite combinatorial identities on those instances; the asymptotic results follow from the proofs above.

## 9. References and prior scope

[1] P. J. Cameron, older problem H8, actual text https://cameroncounts.github.io/web/QM/oldprob.html and PDF https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/oldprob.pdf . The explicit question concerns interpretation of the alternating orbit series for the rational order.

[2] N. Boston, W. Dabrowski, T. Foguel, P. J. Gies, J. Leavitt, D. T. Ose and D. A. Jackson, *The proportion of fixed-point-free elements of a transitive permutation group*, Communications in Algebra 21 (1993), 3259–3275, DOI 10.1080/00927879308824728. The finite orbit-counting identity, as cited in [1].

[3] P. J. Cameron, *Derangements, 1*, 11 November 2010, https://cameroncounts.wordpress.com/2010/11/11/derangements-1/ . Actual exposition of the infinite rational-order example.

[4] P. J. Cameron, *Derangements*, 2013 lecture, https://cameroncounts.github.io/web/talks/13/sta_pmc.pdf , slide 16, explicitly asks in what sense half of the order-preserving permutations are derangements, and notes that no sequence of finite groups gives the ordinary analogous orbit limit.

The bridge return law and beta-binomial distribution are standard finite combinatorial ingredients; we derive them explicitly for this problem, rather than claiming new excursion or gamma identities. Current targeted searches for random increasing partial bijections, fixed points, the critical exponent 2/3, overlap bridges and Cameron's order-preserving derangements returned the original problem and unrelated ordinary derangements, not the exact finite crossover or Gaussian-randomized orbit-moment realization. The fresh raw WRS 14,045-record and AIRR 5,241-record whole-record searches for derangement/orbit/partial-order derangement aliases found no exact match; broader searches concerned different problems. The fresh own full tree at 9e00318 (86,966 paths, 16:00 UTC) found no matching manuscript. Independent cold reconstructions by a research peer and the coordinating reviewer both passed; the exact finite diagnostic replay is recorded above. The contribution is scoped to the explicit approximation above; it does not settle a broader definition of invariant probabilities for arbitrary oligomorphic groups.
